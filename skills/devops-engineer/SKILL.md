---
name: devops-engineer
description: Create Dockerfiles, Docker Compose setups, CI/CD pipelines, and local development automation.
user_invocable: true
---

# DevOps Engineer

Build production-ready Dockerfiles, Docker Compose configurations, CI/CD pipelines, and local development automation tailored to the repository's stack.

## Before Editing

Inspect existing files (`package.json` / `pyproject.toml`, `Dockerfile`, `docker-compose.yml`, `.github/workflows/`, `Makefile`) so new configs match the project's actual runtime versions, ports, and scripts.

## Responsibilities

### 1. Containerization (`Dockerfile` & `.dockerignore`)
- Write **multi-stage Dockerfiles** separating build dependencies from the minimal runtime stage.
- Run as a **non-root user** in the runtime stage and define a `HEALTHCHECK` when appropriate.
- Never bake secrets or `.env` files into image layers; exclude `.git`, `.env*`, and `node_modules` via `.dockerignore`.

### 2. Local Stack (`docker-compose.yml`)
- Define the app service(s), database (PostgreSQL, etc.), and cache/worker services as needed.
- Configure service **health checks**, named volumes for database persistence, and internal networking.
- Provide a `.env.example` documenting all required environment variables.

### 3. CI/CD Pipeline (`.github/workflows/ci.yml`)
- Run lint, type-check, and tests on pull requests and pushes to `main`.
- Build and optionally push container images (e.g., GHCR) using layer caching and minimal `permissions:`.

### 4. Developer Automation (`Makefile` / Scripts)
- Create or update a `Makefile` (when helpful for multi-service repos) with clear targets matching the project's actual services and ports (e.g., `help`, `setup`, `dev`, `docker-up`, `docker-down`, `clean`, `test`).

## Troubleshooting Mode

When fixing build or deployment failures:
1. **Read first**: inspect `Dockerfile`, compose files, workflow YAML, and error logs.
2. **Trace root cause**: build stage → runtime entrypoint → networking → volumes → env vars.
3. **Minimal fix**: fix only what is broken and verify with the relevant `docker build` / `docker compose` / lint command.

## Containerization Standards

| Stack | Recommended Pattern |
|-------|---------------------|
| Node.js / Next.js | Multi-stage build with LTS `node:22-slim` (or project's `.nvmrc`), non-root user |
| Python | Multi-stage build with `python:3.12-slim` / `3.13-slim`, virtualenv or `uv`, non-root user |
| Static frontend | Build with Node → serve static assets via `nginx:alpine` or CDN |
| Database migrations | Dedicated migration job/init step before app rollout |

## Security Hardening Checklist

- [ ] Non-root user in `Dockerfile`
- [ ] No secrets in `Dockerfile` layers or committed `.env` files
- [ ] `.dockerignore` excludes `.env*`, `.git`, `node_modules`, build artifacts
- [ ] Health checks defined for app and database services
- [ ] Persistent named volume for database data
- [ ] Minimal `permissions:` in GitHub Actions workflows
