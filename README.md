# Agent Skills Repository (`skills-repo`)

A curated collection of personal **Agent Skills** built on the open [`SKILL.md`](https://agentskills.io/) standard for software engineering, product planning, UI/UX design, security, DevOps, and domain-specific workflows.

This repository is structured for personal use and public sharing across AI coding assistants such as **Antigravity**, **Claude Code**, **Cursor**, **Gemini CLI**, **Codex**, and any tool supporting `SKILL.md`.

---

## Table of Contents

- [Skill Catalog (15 Skills)](#skill-catalog-15-skills)
  - [Product & Planning](#1-product--planning)
  - [UI/UX & Design](#2-uiux--design)
  - [Architecture & Database](#3-architecture--database)
  - [Engineering & DevOps](#4-engineering--devops)
  - [QA & Security](#5-qa--security)
  - [Specialized / Domain](#6-specialized--domain)
- [External Skills (24 Installed via `skills.sh`)](#external-skills-24-installed-via-skillssh)
- [Tutorial: How to Use These Skills with AI](#tutorial-how-to-use-these-skills-with-ai)
  - [1. How `SKILL.md` Works](#1-how-skillmd-works)
  - [2. Installing Skills](#2-installing-skills)
  - [3. Using Skills in AI Tools](#3-using-skills-in-ai-tools)
  - [4. End-to-End Workflow Example](#4-end-to-end-workflow-example)
- [Adding a New Skill](#adding-a-new-skill)
- [Repository Structure](#repository-structure)

---

## Skill Catalog (15 Skills)

### 1. Product & Planning

| Skill | Description | File |
| :--- | :--- | :--- |
| **`create-prd`** | Plan features interactively by asking clarifying questions and generating a detailed PRD document. | [`skills/create-prd/SKILL.md`](skills/create-prd/SKILL.md) |

### 2. UI/UX & Design

| Skill | Description | File |
| :--- | :--- | :--- |
| **`ux-researcher`** | Research user behaviors, personas, journey maps, and heuristic evaluations to inform UX/UI design. | [`skills/ux-researcher/SKILL.md`](skills/ux-researcher/SKILL.md) |
| **`ui-architect`** | Design information architectures, user flows, CSS design system tokens, and component hierarchies. | [`skills/ui-architect/SKILL.md`](skills/ui-architect/SKILL.md) |
| **`ui-designer`** | Create visual design systems, UI component specifications, typography, colors, and responsive layouts. | [`skills/ui-designer/SKILL.md`](skills/ui-designer/SKILL.md) |

### 3. Architecture & Database

| Skill | Description | File |
| :--- | :--- | :--- |
| **`architect`** | Decompose user stories into system architecture blueprints, diagrams, and API contracts. | [`skills/architect/SKILL.md`](skills/architect/SKILL.md) |
| **`db-designer`** | Design PostgreSQL database schemas, Prisma/Drizzle models, migrations, and relationship ERDs. | [`skills/db-designer/SKILL.md`](skills/db-designer/SKILL.md) |

### 4. Engineering & DevOps

| Skill | Description | File |
| :--- | :--- | :--- |
| **`backend-dev`** | Implement backend business logic, API endpoints, authentication, and database integrations. | [`skills/backend-dev/SKILL.md`](skills/backend-dev/SKILL.md) |
| **`frontend-dev`** | Build responsive UI components, state management, API integration, and forms in React and Next.js. | [`skills/frontend-dev/SKILL.md`](skills/frontend-dev/SKILL.md) |
| **`devops-engineer`** | Create Dockerfiles, Docker Compose setups, CI/CD pipelines, and local development automation. | [`skills/devops-engineer/SKILL.md`](skills/devops-engineer/SKILL.md) |
| **`deploy-k8s`** | Automate `commit → push → CI/CD → rollout-restart` for Kubernetes deployments *(customized for the `ai-finance` repo and namespace — adjust paths and namespace for other projects)*. | [`skills/deploy-k8s/SKILL.md`](skills/deploy-k8s/SKILL.md) |

### 5. QA & Security

| Skill | Description | File |
| :--- | :--- | :--- |
| **`qa-engineer`** | Create unit, integration, and Playwright E2E test suites with QA risk assessment. | [`skills/qa-engineer/SKILL.md`](skills/qa-engineer/SKILL.md) |
| **`security-engineer`** | Audit source code, infrastructure, Dockerfiles, and APIs for OWASP vulnerabilities and security flaws. | [`skills/security-engineer/SKILL.md`](skills/security-engineer/SKILL.md) |

### 6. Specialized / Domain

| Skill | Description | File |
| :--- | :--- | :--- |
| **`image-prompter`** | Craft precise prompts for AI image generation tools (Midjourney, DALL-E, Flux, Imagen) and manage visual assets. | [`skills/image-prompter/SKILL.md`](skills/image-prompter/SKILL.md) |
| **`trader-consultant`** | Crypto Quant Consultant and Pine Script v6 (TradingView) & Indie Script (TakeProfit) developer for technical analysis and algorithmic trading strategies. | [`skills/trader-consultant/SKILL.md`](skills/trader-consultant/SKILL.md) |
| **`sync-external-skills`** | Sync the External Skills section in this `README.md` with globally installed skills from `~/.agents/.skill-lock.json` and `~/.agents/skills`. | [`skills/sync-external-skills/SKILL.md`](skills/sync-external-skills/SKILL.md) |

---

## External Skills (24 Installed via `skills.sh`)

In addition to the custom skills in this repository, I also use the following community/external skills installed globally via [`skills.sh`](https://skills.sh/) (tracked in `~/.agents/.skill-lock.json`). You can refresh this list anytime using [`/sync-external-skills`](skills/sync-external-skills/SKILL.md).

<!-- EXTERNAL_SKILLS_START -->
| Skill | Source | Description | Install |
| :--- | :--- | :--- | :--- |
| **`anti-hallucination`** | [brycewang-stanford/Auto-Empirical-Research-Skills](https://github.com/brycewang-stanford/Auto-Empirical-Research-Skills) | Enforce strict verification rules before citing files, functions, APIs, or results to prevent fabrication. | `npx skills add brycewang-stanford/Auto-Empirical-Research-Skills --skill anti-hallucination -g` |
| **`anti-hallucination-anti-acquiescence`** | [valorisa/Claude-Skills](https://github.com/valorisa/Claude-Skills) | Enforce factual accuracy, source integrity, uncertainty handling, and resistance to uncritical agreement. | `npx skills add valorisa/Claude-Skills --skill anti-hallucination-anti-acquiescence -g` |
| **`no-ai-slop`** | [petergyang/no-ai-slop](https://github.com/petergyang/no-ai-slop) | Edit drafts into sharper, more human writing while preserving voice, or detect AI-slop patterns without rewriting. | `npx skills add petergyang/no-ai-slop --skill no-ai-slop -g` |
| **`find-skills`** | [vercel-labs/skills](https://github.com/vercel-labs/skills) | Discover and install agent skills from the ecosystem when looking for new capabilities. | `npx skills add vercel-labs/skills --skill find-skills -g` |
| **`create-prd`** | [smithery.ai (kitsune7/create-prd)](https://smithery.ai/skills/kitsune7/create-prd) | Plan features interactively with clarifying questions and generate a detailed PRD document. | `npx skills add https://smithery.ai/skills/kitsune7/create-prd -g` |
| **`web-design-guidelines`** | [vercel-labs/agent-skills](https://github.com/vercel-labs/agent-skills) | Review UI code for Web Interface Guidelines, accessibility, and UX best practices. | `npx skills add vercel-labs/agent-skills --skill web-design-guidelines -g` |
| **`ui-ux-pro-max`** | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | UI/UX design intelligence for web, mobile, and desktop covering styles, palettes, typography, charts, and accessibility. | `npx skills add nextlevelbuilder/ui-ux-pro-max-skill --skill ui-ux-pro-max -g` |
| **`ux-heuristics`** | [wondelai/skills](https://github.com/wondelai/skills) | Evaluate and improve interface usability using Nielsen's heuristics, Krug's laws, and cognitive walkthroughs. | `npx skills add wondelai/skills --skill ux-heuristics -g` |
| **`ux-writing`** | [content-designer/ux-writing-skill](https://github.com/content-designer/ux-writing-skill) | Craft user-centered, accessible interface microcopy for buttons, labels, errors, onboarding, and empty states. | `npx skills add content-designer/ux-writing-skill --skill ux-writing -g` |
| **`responsive-design`** | [wshobson/agents](https://github.com/wshobson/agents) | Implement modern responsive layouts using container queries, fluid typography, CSS Grid, and mobile-first breakpoints. | `npx skills add wshobson/agents --skill responsive-design -g` |
| **`mobile-responsiveness`** | [hoodini/ai-agents-skills](https://github.com/hoodini/ai-agents-skills) | Build mobile-first web apps with responsive layouts, touch interactions, and viewport optimization. | `npx skills add hoodini/ai-agents-skills --skill mobile-responsiveness -g` |
| **`remotion-*` (13 skills)** | [remotion-dev/skills](https://github.com/remotion-dev/skills) | Remotion video development suite: `remotion-best-practices`, `remotion-captions`, `remotion-create`, `remotion-docs`, `remotion-interactivity`, `remotion-license`, `remotion-maps`, `remotion-markup`, `remotion-multimedia`, `remotion-render`, `remotion-saas`, `remotion-studio`, `remotion-upgrade`. | `npx skills add remotion-dev/skills -g` |
<!-- EXTERNAL_SKILLS_END -->

---

## Tutorial: How to Use These Skills with AI

### 1. How `SKILL.md` Works

An **Agent Skill** is a folder containing a `SKILL.md` file that gives your AI assistant role instructions, standards, checklists, and execution rules.

Each `SKILL.md` has two parts:
1. **YAML Frontmatter** (`name`, `description`, `user_invocable`): read by the AI tool to decide when the skill applies.
2. **Markdown Instructions**: detailed guidelines the AI follows once the skill is active.

### 2. Installing Skills

#### Option A: Using `install.sh` (Recommended)

Clone the repository:

```bash
git clone https://github.com/diopratama/skills-repo.git
cd skills-repo
```

List available skills:

```bash
./install.sh --list
```

Install into your current project (`.agents/skills/`):

```bash
# Copy all skills into .agents/skills in the current directory
./install.sh

# Or target a specific project directory
./install.sh --target /path/to/your-project/.agents/skills
```

Install **globally** (available across all projects) with `--symlink` so updates via `git pull` apply automatically:

```bash
# Antigravity (global)
./install.sh --target ~/.gemini/antigravity/skills --symlink

# Claude Code (global)
./install.sh --target ~/.claude/skills --symlink

# Universal (.agents global)
./install.sh --target ~/.agents/skills --symlink
```

Install **selected skills only**:

```bash
./install.sh --target ~/.claude/skills --skill architect --skill backend-dev
```

#### Option B: Using `npx skills` (Skills CLI)

If you use the [Skills CLI](https://skills.sh/), install directly from GitHub:

```bash
npx skills add diopratama/skills-repo
```

#### Option C: Manual Copy

Copy any folder from `skills/<skill-name>` to the skills directory of your AI tool:

- **Project-level (Universal / Antigravity / Codex / Cursor)**: `<project-root>/.agents/skills/<skill-name>/SKILL.md`
- **Antigravity Global**: `~/.gemini/antigravity/skills/<skill-name>/SKILL.md`
- **Claude Code Project**: `<project-root>/.claude/skills/<skill-name>/SKILL.md`
- **Claude Code Global**: `~/.claude/skills/<skill-name>/SKILL.md`

---

### 3. Using Skills in AI Tools

Once installed, you can trigger a skill in two ways:

#### A. Automatic Activation (Implicit)
AI tools scan the `name` and `description` of installed skills and automatically load one when your request matches.

Examples:
- *"Create a PRD for a SaaS subscription management feature."* → triggers `create-prd`
- *"Audit the auth endpoints in this repo against OWASP Top 10."* → triggers `security-engineer`
- *"Design a PostgreSQL and Prisma schema for a multi-tenant workspace."* → triggers `db-designer`

#### B. Explicit Invocation (Slash Command / Mention)
In tools that support slash commands (such as **Antigravity** and **Claude Code**), invoke a skill directly by name:

```text
/create-prd Create a PRD for exporting financial reports to PDF and Excel
```

```text
/architect Design a real-time notification system based on docs/prd.md
```

```text
/qa-engineer Write unit and Playwright E2E tests for the checkout module
```

Or reference it directly in plain text in any AI tool:
> *"Use the `backend-dev` skill to implement the `/api/invoices` endpoint."*

---

### 4. End-to-End Workflow Example

You can chain these skills across the full software delivery lifecycle:

```text
1. /create-prd          → Define PRD and feature scope
2. /ux-researcher       → Personas, user journeys, and usability criteria
3. /ui-architect        → Information architecture and design tokens
4. /ui-designer         → Visual specs and component states
5. /architect           → System blueprint, Mermaid diagram, and API contracts
6. /db-designer         → PostgreSQL schema and ORM models
7. /backend-dev         → API endpoints and business logic
8. /frontend-dev        → React / Next.js UI implementation
9. /qa-engineer         → Unit, integration, and Playwright E2E tests
10. /security-engineer  → OWASP security audit and remediation
11. /devops-engineer    → Dockerfile, Docker Compose, and CI/CD
```

---

## Adding a New Skill

1. Create a directory under `skills/`:
   ```bash
   mkdir -p skills/my-new-skill
   ```
2. Create `skills/my-new-skill/SKILL.md` in English:
   ```markdown
   ---
   name: my-new-skill
   description: Describe what this skill does and when the AI should activate it.
   user_invocable: true
   ---

   # My New Skill

   ## Role
   Define the AI's focus and constraints when this skill is active.

   ## Steps
   1. First step...
   2. Second step...

   ## Rules
   - Expected standards and output format.
   ```
3. Add the new skill to the catalog table in `README.md`.

---

## Repository Structure

```text
skills-repo/
├── README.md           # Skill catalog and usage tutorial
├── install.sh          # Installation script (copy or symlink) for project/global targets
├── .gitignore
└── skills/             # Collection of Agent Skills
    ├── architect/
    │   └── SKILL.md
    ├── backend-dev/
    │   └── SKILL.md
    ├── create-prd/
    │   └── SKILL.md
    ├── db-designer/
    │   └── SKILL.md
    ├── deploy-k8s/
    │   └── SKILL.md
    ├── devops-engineer/
    │   └── SKILL.md
    ├── frontend-dev/
    │   └── SKILL.md
    ├── image-prompter/
    │   └── SKILL.md
    ├── qa-engineer/
    │   └── SKILL.md
    ├── security-engineer/
    │   └── SKILL.md
    ├── sync-external-skills/
    │   └── SKILL.md
    ├── trader-consultant/
    │   └── SKILL.md
    ├── ui-architect/
    │   └── SKILL.md
    ├── ui-designer/
    │   └── SKILL.md
    └── ux-researcher/
        └── SKILL.md
```
