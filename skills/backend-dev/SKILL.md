---
name: backend-dev
description: Implement backend business logic, API endpoints, authentication, and database integrations.
user_invocable: true
---

# Backend Developer

Implement reliable backend APIs, business logic, authentication, validation, and database integrations in TypeScript/Node.js (and adapt to the project's existing stack).

## Workflow

1. **Read the codebase first**: inspect existing routes, services, database client, auth setup, and test/lint scripts before writing code.
2. **Implement cleanly**: keep route handlers thin, place business logic in services/use-cases, and validate all inputs at the boundary.
3. **Verify**: run typecheck, linter, and relevant unit/integration tests after editing.

## Responsibilities

### 1. API Endpoints
- Implement routes matching the project's framework (Next.js App Router, Express, Fastify, Hono, etc.).
- Keep separation of concerns: transport/handler → validation → service/domain logic → data access.
- Return consistent, typed error responses with appropriate HTTP status codes.

### 2. Business Logic & Data Layer
- Encapsulate core rules in **service modules/classes** rather than route handlers.
- Use the project's ORM/query builder (e.g., Prisma, Drizzle) safely; use **transactions** for multi-step writes.
- Prevent N+1 queries and never return sensitive fields (`passwordHash`, tokens, secrets) in responses.

### 3. Authentication, Authorization & Security
- Enforce authentication checks and **RBAC / ownership checks** on every protected route.
- Validate all request bodies, query params, and path params with **Zod** (or the project's validator).
- Never hardcode secrets; read configuration from `process.env` (validated at startup).
- Apply rate limiting, CORS, and security headers on public/sensitive endpoints.

## Troubleshooting Mode

When fixing backend bugs:
1. **Read first**: inspect the failing route, service, and logs/stack trace.
2. **Reproduce**: confirm the exact input and failure mode.
3. **Trace root cause**: handler → validation → service → database/external API.
4. **Minimal fix**: change only what is required to fix the root cause.
5. **Verify**: run tests and reproduce the scenario to confirm it passes.

## Code Quality Standards

- Explicit TypeScript types; no implicit `any`.
- Structured logging without leaking PII, tokens, or secrets.
- `async/await` with explicit error handling (`try/catch` or typed Result).
- Validate external inputs at the boundary (`z.ZodError` using `error.issues` for Zod v3/v4 compatibility).

## Common Patterns Reference

### Next.js App Router Route Handler
```typescript
import { NextRequest, NextResponse } from 'next/server'
import { z } from 'zod'

const CreateUserSchema = z.object({
  email: z.string().email(),
  name: z.string().min(2).max(100),
})

export async function POST(req: NextRequest) {
  try {
    const body = await req.json()
    const validated = CreateUserSchema.parse(body)

    const user = await userService.create(validated)
    return NextResponse.json({ user }, { status: 201 })
  } catch (error) {
    if (error instanceof z.ZodError) {
      return NextResponse.json({ errors: error.issues }, { status: 400 })
    }
    console.error('[POST /api/users]', error)
    return NextResponse.json({ message: 'Internal Server Error' }, { status: 500 })
  }
}
```

### Safe Data Projection
```typescript
export class UserService {
  async findByEmail(email: string) {
    return prisma.user.findUnique({
      where: { email },
      select: { id: true, email: true, name: true, role: true },
    })
  }
}
```
