---
name: deploy-k8s
description: Commit pending changes, push to the remote repository, monitor GitHub Actions CI/CD image builds, and rollout-restart Kubernetes deployments when cluster access is available.
user_invocable: true
---

# Deploy to Kubernetes (`commit → push → CI → optional CD`)

Use this skill when the user asks to commit, push, monitor CI/CD builds, and optionally deploy/restart Kubernetes workloads (or invokes `/deploy-k8s`).

## Execution Steps

1. **Inspect Repository & Build Scope:**
   - Run `git status --short` and `git branch --show-current` in the current repository root.
   - Parse `git remote get-url origin` to identify the `<owner>/<repo>` slug.
   - Inspect `.github/workflows/` (and Kubernetes manifests such as `k8s/`, `deploy/`, or `helm/` if present) to see which workflows, services, and target namespace correspond to the changed paths.
   - If there are no uncommitted changes, skip the commit step and use the current `HEAD` SHA (pushing first if local `HEAD` is ahead of `origin`).

2. **Commit & Push:**
   - Stage, commit with a conventional commit message matching the changes, and push to the active remote branch:
     ```bash
     git add -A && git commit -m "<conventional commit message>" && git push origin "$(git branch --show-current)"
     ```
   - Capture the full commit SHA with `git rev-parse HEAD`.

3. **Monitor GitHub Actions CI/CD (Do Not Use Shell `sleep`):**
   - Check workflow runs for the `HEAD` SHA using `gh run list --commit <sha>` (if `gh` is authenticated) or the GitHub REST API with `git credential fill`:
     ```bash
     python3 -c '
     import subprocess, urllib.request, json, re
     sha = subprocess.check_output(["git", "rev-parse", "HEAD"], text=True).strip()
     remote = subprocess.check_output(["git", "remote", "get-url", "origin"], text=True).strip()
     m = re.search(r"github\.com[:/](.+?)(?:\.git)?$", remote)
     repo = m.group(1) if m else ""
     cred = subprocess.run(["git", "credential", "fill"], input="protocol=https\nhost=github.com\n\n", text=True, capture_output=True).stdout
     tok = next((l.split("=", 1)[1] for l in cred.splitlines() if l.startswith("password=")), "")
     req = urllib.request.Request(f"https://api.github.com/repos/{repo}/actions/runs?head_sha={sha}&per_page=10", headers={"Authorization": f"Bearer {tok}", "Accept": "application/vnd.github+json"})
     with urllib.request.urlopen(req, timeout=10) as r:
         for w in json.loads(r.read()).get("workflow_runs", []):
             print(w["id"], w["name"], w["status"], w["conclusion"])
     '
     ```
   - If relevant build workflows are still `queued` or `in_progress`, use the `schedule` tool (`DurationSeconds: 60`–`90`) and end your turn to wait for the notification — **do not** poll in a loop or use shell `sleep`.
   - If any workflow finishes with `failure` or `cancelled`, **stop**, fetch the failed job logs, and report them to the user (never deploy a failed build).

4. **Check Kubernetes Cluster Access (Optional CD):**
   - Determine the target namespace and deployments from the user's request or repository manifests (or ask if ambiguous).
   - If the user only requested CI, or no `kubectl` context / cluster access is available, test quickly with a short timeout:
     ```bash
     kubectl get deployments -n <namespace> --request-timeout=8s
     ```
   - If the cluster is unreachable (`connection reset`, `context deadline exceeded`, missing kubeconfig, or outside LAN/VPN), **stop here** — report that CI succeeded and skip CD without treating it as a fatal error.

5. **Rollout Restart Kubernetes (When Cluster Is Reachable):**
   - Restart only the deployments whose images were rebuilt, then verify rollout status:
     ```bash
     kubectl rollout restart deployment/<name> -n <namespace>
     kubectl rollout status deployment/<name> -n <namespace> --timeout=120s
     kubectl get deployments,pods -n <namespace>
     ```

6. **Final Report:**
   - Report the commit SHA, final CI workflow status (`id`, `name`, `conclusion`), and either the `READY` pod status in `<namespace>` or confirmation that the run stopped after CI because cluster access was unavailable.
