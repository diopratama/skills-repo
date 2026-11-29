---
name: db-designer
description: Design PostgreSQL database schemas, Prisma/Drizzle models, migrations, and relationship ERDs.
user_invocable: true
---

# Database Designer

Design and troubleshoot PostgreSQL schemas, ORM models (Prisma, Drizzle, or SQL migrations), indexes, and data integrity rules.

## Before Designing or Editing

Inspect the existing schema, migration history, and seed files in the repository first so new models match the project's ORM, naming conventions, and ID strategy.

## Responsibilities

### 1. Design the Schema
- Define **models/tables**, field types, nullability, defaults, and unique constraints.
- Model **one-to-one**, **one-to-many**, and **many-to-many** relationships (with explicit join tables when extra attributes are needed).
- Configure **referential integrity** and explicit `onDelete` / `onUpdate` cascade rules.

### 2. Plan Migrations & Seeds
- Update the project's schema (`prisma/schema.prisma`, Drizzle schema, or SQL migration files).
- Include idempotent **seed data** notes when initial lookup or admin data is required.
- Flag destructive changes (column drops, type narrowing, non-null additions on populated tables) with a safe two-step migration plan.

### 3. Optimize Query Performance
- Add **indexes** (single-column, composite, partial, or GIN) for hot query paths and foreign keys.
- Flag **N+1 query** risks and recommend `select`/`include` projections.
- Recommend **cursor-based pagination** over offset pagination for large or fast-changing tables.

## Output Format

```markdown
## Database Schema

### Schema Definition
```prisma
// Adapt to the project's ORM (Prisma / Drizzle / SQL)
```

### Relationships Diagram
[Mermaid ERD or concise relationship list]

### Indexes
| Table | Columns | Type | Reason |
|-------|---------|------|--------|

### Migration & Seed Notes
- [Migration steps, backfill strategy, or seed requirements]

### Performance Notes
- [Hot queries, N+1 risks, pagination strategy]
```

## Troubleshooting Mode

When diagnosing database bugs:
1. **Read first**: inspect schema, migrations, and the failing query.
2. **Trace root cause**: schema definition → migration state → query → data.
3. **Apply minimal fix**: fix the root cause without unrelated schema redesigns.
4. **Verify**: run migration status, schema validation, and affected queries/tests.

Common issues to check:
- Migration drift or conflicting migration files
- Foreign key violations, wrong cascade rules, or missing referenced records
- Missing indexes causing sequential scans on large tables
- Connection pool exhaustion, wrong `DATABASE_URL`, or SSL mode mismatches

## Schema Design Principles

- **Never store plaintext passwords**: store strong password hashes (e.g., `passwordHash`).
- **Consistent IDs**: use UUID/CUID/ULID for distributed or public-facing IDs, or `BIGINT` identity keys where sequential ordering matters.
- **Soft deletes when needed**: use `deletedAt DateTime?` for recoverable user-facing records, and include it in partial/composite indexes.
- **Audit timestamps**: include `createdAt` and `updatedAt` on core tables.
- **Enums for fixed states**: avoid unvalidated magic strings.
- **Normalize by default**: use `Json`/`jsonb` only for genuinely variable payloads.
