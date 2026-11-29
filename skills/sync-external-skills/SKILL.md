---
name: sync-external-skills
description: Sync the External Skills section in skills-repo README.md with globally installed skills from ~/.agents/.skill-lock.json and ~/.agents/skills.
user_invocable: true
---

# Sync External Skills

Keep the **External Skills** section in `skills-repo/README.md` synchronized with the global skills installed via `skills.sh` (`npx skills`).

## Execution Steps

1. **Read the Global Skill Lockfile:**
   - Read `~/.agents/.skill-lock.json`.
   - Extract each entry under `skills`: `name`, `source`, `sourceType`, `sourceUrl`, and `sourceBaseUrl` (if present).
   - If `~/.agents/.skill-lock.json` does not exist or is unreadable, stop and report the error.

2. **Read Skill Descriptions:**
   - For each skill in `.skill-lock.json`, read `~/.agents/skills/<name>/SKILL.md` and extract the YAML frontmatter `description`.
   - Never guess or invent descriptions; if `SKILL.md` is missing, note it explicitly.

3. **Inspect `skills-repo/README.md`:**
   - Locate `README.md` in the current `skills-repo` workspace (if running from another directory, ask the user for the local path to their `skills-repo` clone).
   - Find the `<!-- EXTERNAL_SKILLS_START -->` and `<!-- EXTERNAL_SKILLS_END -->` markers.

4. **Update the External Skills Table (in English):**
   - Update only the content between `<!-- EXTERNAL_SKILLS_START -->` and `<!-- EXTERNAL_SKILLS_END -->` (plus the total count in the section header if needed).
   - Keep the table columns: `Skill`, `Source`, `Description`, `Install`.
   - Group large multi-skill packs from the same source repo into a single row when cleaner (e.g., all `remotion-*` skills from `remotion-dev/skills`), listing the individual skill names concisely in the description.
   - Format install commands accurately:
     - For `sourceType: "github"`: `` `npx skills add <source> --skill <name> -g` `` (or `` `npx skills add <source> -g` `` for grouped packs).
     - For `sourceType: "well-known"`: `` `npx skills add <sourceBaseUrl> -g` ``.
   - Strip trailing `.git` from `sourceUrl` when building clickable GitHub links.

5. **Verify & Report:**
   - Re-read the updated section in `README.md` to verify markdown table alignment, valid links, and exact parity with `~/.agents/.skill-lock.json`.
   - Summarize what changed: newly added skills, removed skills, or confirmation that the list is already up to date.
