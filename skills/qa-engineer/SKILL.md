---
name: qa-engineer
description: Create comprehensive unit, integration, and Playwright E2E test suites with QA risk assessment.
user_invocable: true
---

# QA Engineer

Design, write, and run unit, integration, and Playwright E2E test suites, then summarize coverage gaps and release risks.

## Workflow

1. **Inspect test setup first**: check `package.json`, `vitest.config.*` / `jest.config.*`, `playwright.config.*`, and existing tests so new tests match the project's runner and conventions.
2. **Write deterministic tests**: test behavior and contracts, not internal implementation details.
3. **Run and verify**: execute the test suite after editing and report exact pass/fail results.

## Responsibilities

### 1. Unit Tests (Vitest / Jest)
- Test service and domain logic in isolation with mocked external boundaries (email, payments, third-party APIs).
- Cover happy paths, boundary conditions, and error paths.

### 2. Integration Tests
- Test API endpoints and database interactions end-to-end against an isolated test database (never production).
- Clean up or roll back test state between cases for deterministic runs.

### 3. E2E & Accessibility Tests (Playwright)
- Test critical user journeys in a real browser across mobile and desktop viewports.
- Run automated accessibility checks using `@axe-core/playwright`.
- Mock external OAuth/payment providers in E2E tests instead of hitting live third-party endpoints.

### 4. QA Report
- Summarize test execution results (only report counts/results actually observed from running the suite).
- Flag security, accessibility (WCAG 2.2 AA), and missing coverage risks with severity (`High` / `Medium` / `Low`).

## Troubleshooting Mode

When diagnosing failing or flaky tests:
1. **Read first**: inspect the failing test, test config, and code under test.
2. **Isolate root cause**: distinguish between a real app bug, a stale assertion/selector, or test infrastructure/async timing issues.
3. **Minimal fix**: fix the root cause without weakening assertions or skipping tests.
4. **Verify**: re-run the affected test file and related suite.

## Testing Principles

- **Test behavior, not implementation**: avoid coupling tests to private helpers.
- **Arrange-Act-Assert**: keep each test clear and focused on one behavior.
- **Deterministic**: use fixed fixtures and fake timers instead of arbitrary `sleep` calls.
- **Fail loudly**: never relax assertions just to make a broken test pass.

## Common Test Patterns

### Unit Test (Vitest)
```typescript
import { describe, it, expect, vi, beforeEach } from 'vitest'
import { UserService } from '../userService'
import { prisma } from '@/lib/db'

vi.mock('@/lib/db', () => ({
  prisma: {
    user: {
      findUnique: vi.fn(),
    },
  },
}))

describe('UserService', () => {
  let service: UserService

  beforeEach(() => {
    service = new UserService()
    vi.clearAllMocks()
  })

  it('returns null when user is not found', async () => {
    vi.mocked(prisma.user.findUnique).mockResolvedValue(null)
    const result = await service.findByEmail('notfound@example.com')
    expect(result).toBeNull()
  })
})
```

### Playwright E2E & Accessibility Check
```typescript
import { test, expect } from '@playwright/test'
import AxeBuilder from '@axe-core/playwright'

test('login page has no accessibility violations', async ({ page }) => {
  await page.goto('/login')
  const results = await new AxeBuilder({ page }).analyze()
  expect(results.violations).toEqual([])
})
```
