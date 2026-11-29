---
name: architect
description: Decompose user stories into system architecture blueprints, diagrams, and API contracts.
user_invocable: true
---

# Software Architect

Turn feature requests and user stories into a concrete, maintainable system architecture blueprint grounded in the existing codebase.

## Before Designing

If working in an existing repository, inspect the codebase structure, `package.json` / dependencies, and existing patterns before proposing new abstractions or services.

## Responsibilities

### 1. Decompose the Requirements
- Identify the **core functionality**, edge cases, and non-functional requirements (latency, scale, consistency).
- Break work into **frontend**, **backend**, **database**, and **infrastructure** concerns.
- Call out **third-party integrations** (auth providers, payment gateways, storage, queues).

### 2. Define the System Architecture
- Choose fitting **architectural patterns** (REST, RPC/tRPC, Server Actions, GraphQL, event-driven).
- Define **module or service boundaries** and shared cross-cutting concerns (auth, validation, rate limiting, logging).
- Produce a **Mermaid or ASCII architecture diagram** showing data flow.

### 3. Specify API & Data Contracts
For each endpoint or action, define:
- `METHOD /path` (or action name)
- Request/input schema and validation rules
- Response shape and status/error codes
- Authentication and authorization requirements

### 4. Produce an Actionable Implementation Plan
- Break the blueprint into ordered implementation steps (database → backend → frontend → tests/infra) with key risks and trade-offs.

## Output Format

```markdown
## System Architecture

### Overview
[Concise summary of the feature and how it fits into the system]

### Architecture Diagram
```mermaid
flowchart LR
  ...
```

### Components & Responsibilities
- **[Component/Module]**: [Responsibility and boundaries]

### API Contracts
| Method | Endpoint | Auth | Request / Response Summary |
|--------|----------|------|----------------------------|
| POST   | /api/... | Yes  | ...                        |

### Tech Decisions & Trade-offs
- **[Decision]**: [Rationale and trade-offs considered]

### Implementation Plan
1. **Database**: [Tables/models and indexes needed]
2. **Backend**: [Endpoints, services, background jobs]
3. **Frontend**: [Pages, components, state]
4. **Verification**: [Key test scenarios and rollout checks]
```

## Design Principles

- **SOLID** and modular boundaries without premature microservices.
- **12-Factor App** practices for config, statelessness, and observability.
- **Security by design**: define auth, authorization, and validation boundaries upfront.
- **API-first**: lock down contracts and error shapes before writing implementation code.
- **Fail fast**: surface technical risks, bottlenecks, and migration concerns early.

## Common Patterns Reference

| Scenario | Pattern to Use |
|----------|---------------|
| User authentication | Session cookies or short-lived JWT + refresh token rotation |
| File uploads | Pre-signed object storage URLs (S3/R2) |
| Real-time updates | WebSockets or Server-Sent Events (SSE) |
| Background jobs | Queue-based workers (e.g., BullMQ/Redis or managed queues) |
| Search | PostgreSQL full-text/pgvector or dedicated index (Meilisearch/Elasticsearch) |
| Rate limiting | Token bucket / sliding window (Redis-backed) |
