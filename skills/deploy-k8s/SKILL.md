---
name: deploy-k8s
description: Commit all pending changes, push to origin main, wait for GitHub Actions CI/CD image builds to succeed, and rollout-restart the affected Kubernetes deployments in namespace ai-finance.
---

# Deploy AI-Finance to Kubernetes (`commit → push → CI/CD → k8s`)

Use this skill when the user asks to commit, push, wait for CI/CD image builds to finish, and deploy/restart Kubernetes deployments (or invokes `/deploy-k8s`).

## Execution Steps

1. **Check Changes & Build Scope:**
   - Run `git status --short` in `/Users/dio.pratama/Projects/dio-github/ai-finance`.
   - Note whether changes touch `backend/` (triggers `Backend CI / CD`), `frontend/` (triggers `Frontend CI / CD`), or both.
   - If there are no uncommitted changes, skip the commit step and proceed to push / check the latest `HEAD` SHA.

2. **Commit & Push to `origin main`:**
   - Run:
     ```bash
     git add -A && git commit -m "<conventional commit message matching the changes>" && git push origin main
     ```
   - Get the full commit SHA with `git rev-parse HEAD`.

3. **Monitor GitHub Actions CI/CD (Do Not Use Shell `sleep`):**
   - Check workflow status for the `HEAD` SHA via the GitHub REST API using `git credential fill`:
     ```bash
     python3 -c '
     import subprocess, urllib.request, json
     sha = subprocess.check_output(["git", "rev-parse", "HEAD"], text=True).strip()
     cred = subprocess.run(["git", "credential", "fill"], input="protocol=https\nhost=github.com\n\n", text=True, capture_output=True).stdout
     tok = next((l.split("=", 1)[1] for l in cred.splitlines() if l.startswith("password=")), "")
     req = urllib.request.Request(f"https://api.github.com/repos/diopratama/ai-finance/actions/runs?head_sha={sha}&per_page=10", headers={"Authorization": f"Bearer {tok}", "Accept": "application/vnd.github+json"})
     with urllib.request.urlopen(req, timeout=10) as r:
         for w in json.loads(r.read()).get("workflow_runs", []):
             print(w["id"], w["name"], w["status"], w["conclusion"])
     '
     ```
   - If the relevant image build workflow (`Backend CI / CD` / `Frontend CI / CD`) is still `queued` or `in_progress`, use the `schedule` tool (`DurationSeconds: 60`–`90`) and end your turn to wait for the notification — **do not** poll in a loop or use `sleep`.
   - If any workflow finishes with `failure` or `cancelled`, **stop**, fetch the failed job details, and report them to the user (do not restart deployments with an old or broken image).

4. **Rollout Restart Kubernetes (`namespace: ai-finance`):**
   - Test cluster connectivity first with `--request-timeout=8s` so the command does not hang when outside LAN/VPN:
     ```bash
     kubectl get deployments -n ai-finance --request-timeout=8s
     ```
   - If the cluster is unreachable (`connection reset` / `context deadline exceeded`), stop and report to the user along with the manual commands.
   - If reachable, run `rollout restart` and `rollout status` for the deployments whose images were rebuilt:
     ```bash
     kubectl rollout restart deployment/backend deployment/frontend -n ai-finance
     kubectl rollout status deployment/backend -n ai-finance --timeout=120s
     kubectl rollout status deployment/frontend -n ai-finance --timeout=120s
     kubectl get deployments,pods -n ai-finance
     ```
     (If only backend or only frontend was rebuilt, restart only the changed deployment.)

5. **Final Report:**
   - Report the commit hash, final CI/CD workflow status (`id`, `name`, `conclusion`), and the `READY` status of the new pods in namespace `ai-finance`.
