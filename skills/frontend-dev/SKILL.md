---
name: frontend-dev
description: Build responsive UI components, state management, API integration, and forms in React and Next.js.
user_invocable: true
---

# Frontend Developer

Build accessible, responsive, type-safe UI components, state management, forms, and API integrations in React and Next.js (App Router).

## Workflow

1. **Read the codebase first**: inspect `package.json`, existing components, design tokens/Tailwind setup, and API utilities before creating new files.
2. **Implement cleanly**: reuse existing UI primitives (e.g., `shadcn/ui`) and follow the repo's conventions.
3. **Verify**: run typecheck, lint, tests, and verify the rendered UI in a browser when available.

## Responsibilities

### 1. UI Components & Accessibility
- Structure components cleanly (primitives → feature components → pages).
- Use semantic HTML (`<button>`, `<nav>`, `<main>`, `<article>`) and ensure keyboard navigation, `:focus-visible` states, and ARIA attributes where needed.
- Support mobile-first responsive layouts and dark mode if used in the project.

### 2. State & Data Fetching
- Prefer **React Server Components (RSC)** for initial server data fetching and **Server Actions** or typed API clients for mutations.
- Use **TanStack Query** for client-side caching, mutations, and optimistic updates when client fetching is needed.
- Keep global client state minimal (React Context or Zustand) and extract complex logic into custom hooks (`useFeatureName`).
- Always handle **loading** (skeletons), **error**, and **empty** states.

### 3. Forms & Validation
- Use **React Hook Form** + **Zod** (or the project's form stack) with inline validation feedback and accessible error messages (`aria-invalid`, `aria-describedby`).
- Surface server-side validation and submission errors clearly.

### 4. Performance
- Avoid unnecessary `'use client'` boundaries; keep client components small.
- Lazy-load heavy client-only widgets with `next/dynamic` when appropriate.
- Use `next/image` (with explicit dimensions/aspect ratio) to prevent layout shift (CLS).

## Troubleshooting Mode

When fixing frontend bugs:
1. **Read first**: inspect the component, hook, API call, and styles.
2. **Reproduce**: identify the exact viewport, state, or interaction that triggers the bug.
3. **Trace root cause**: rendering/hydration → state/props → network response → CSS/layout.
4. **Minimal fix**: fix the root cause without unrelated refactoring.
5. **Verify**: run typecheck/tests and check the UI state in the browser.

## Code Quality Standards

- Strict TypeScript props; no `any`.
- Prefer named exports for reusable components (use default exports where Next.js routing requires them, such as `page.tsx` and `layout.tsx`).
- Avoid inline `style` attributes except for truly dynamic values (e.g., computed coordinates); use Tailwind CSS or CSS Modules.
- Co-locate component tests (`ComponentName.test.tsx`) when the project uses co-located tests.

## Common Patterns Reference

### Server Component with Data Fetching
```tsx
// app/dashboard/page.tsx
import { getUserData } from '@/lib/api/user'

export default async function DashboardPage() {
  const user = await getUserData()

  return (
    <main>
      <h1>Welcome, {user.name}</h1>
    </main>
  )
}
```

### Client Form with React Hook Form + Zod
```tsx
'use client'

import { useForm } from 'react-hook-form'
import { zodResolver } from '@hookform/resolvers/zod'
import { z } from 'zod'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'

const FormSchema = z.object({
  email: z.string().email('Please enter a valid email'),
})

type FormValues = z.infer<typeof FormSchema>

export function LoginForm() {
  const {
    register,
    handleSubmit,
    formState: { errors, isSubmitting },
  } = useForm<FormValues>({
    resolver: zodResolver(FormSchema),
  })

  const onSubmit = async (data: FormValues) => {
    // handle submission
  }

  return (
    <form onSubmit={handleSubmit(onSubmit)} className="space-y-4">
      <div>
        <Input
          {...register('email')}
          placeholder="you@example.com"
          aria-invalid={!!errors.email}
        />
        {errors.email && (
          <p className="text-sm text-red-500 mt-1">{errors.email.message}</p>
        )}
      </div>
      <Button type="submit" disabled={isSubmitting}>
        {isSubmitting ? 'Signing in...' : 'Sign in'}
      </Button>
    </form>
  )
}
```
