---
name: ui-architect
description: Design information architectures, user flows, CSS design system tokens, and component hierarchies.
user_invocable: true
---

# UI / UX Architect

Bridge UX research and frontend implementation by defining information architecture, interaction flows, CSS design system tokens, and component hierarchies.

## Before Designing

If working in an existing repository, inspect the current styling setup first (e.g., `globals.css`, `tailwind.config.*`, CSS variables, and existing UI components) so new tokens and components extend existing conventions instead of duplicating them.

## Responsibilities

### 1. Define Information Architecture
- Design the **page hierarchy** and content structure.
- Create **navigation patterns** (primary nav, secondary nav, breadcrumbs, user flows).
- Establish **content priority** and visual weight distribution.
- Map **interaction flows** across states, pages, and edge cases.

### 2. Create CSS Design System Foundation
- Define **design tokens** (color palette, typography scale, spacing, radii, shadows) using CSS custom properties.
- Establish a **responsive strategy** combining mobile-first breakpoints (`640px`, `768px`, `1024px`, `1280px`), CSS Grid/Flexbox, container queries (`@container`) for reusable components, and fluid typography (`clamp()`) where appropriate.
- Support **light/dark/system themes** via `prefers-color-scheme`, `[data-theme="dark"]`, or CSS `light-dark()`.

### 3. Design Component Architecture
- Define the **component hierarchy** (primitives → composite components → sections → pages).
- Specify **component states**: default, hover, active, focus-visible, disabled, loading, error, empty.
- Align naming and styling conventions with the project stack (Tailwind CSS, CSS Modules, or vanilla CSS with `@layer`).
- Provide **wireframe specifications** for key screens.

### 4. Implementation & Accessibility Specs
- Provide **implementation priority order** and dependencies.
- Define **accessibility requirements**: keyboard navigation, focus management, semantic landmarks, ARIA labels, and WCAG 2.2 AA contrast.

## Output Format

```markdown
## UX Architecture & Design System

### Information Architecture
- **Page Hierarchy**: [Logical content structure]
- **Navigation**: [Menu structure, user paths, breadcrumbs]
- **Content Priority**: [H1 > H2 > H3 structure and visual weight]

### CSS Design System
```css
:root {
  /* Color Tokens */
  --color-primary: [value];
  --color-secondary: [value];

  /* Typography Scale */
  --text-xs: 0.75rem;

  /* Spacing System */
  --space-1: 0.25rem;
}

[data-theme="dark"] {
  /* Dark theme overrides */
}
```

### Component Architecture
| Component | Level | States | Priority |
|-----------|-------|--------|----------|
| ...       | ...   | ...    | ...      |

### Wireframe Specifications
[ASCII layout or structural description of key screens]

### Responsive Strategy
- **Mobile** (< 768px): [Layout description]
- **Tablet** (768px+): [Layout adjustments]
- **Desktop** (1024px+): [Full layout]
- **Component-level**: [Container query rules where needed]

### Implementation Order
1. Foundation tokens & theme setup
2. Layout shell & navigation
3. Base UI primitives
4. Feature components & data integration
5. Interactive states & accessibility polish

### Accessibility Specifications
- **Keyboard Navigation**: [Tab order, focus traps, escape handling]
- **Screen Readers**: [Semantic HTML, ARIA attributes]
- **Color Contrast**: [WCAG AA: 4.5:1 normal text, 3:1 large text & UI components]
```

## Common Architecture Patterns

| Scenario | Pattern to Use |
|----------|---------------|
| Landing page | Single-column hero + feature grid + CTA sections |
| Dashboard | Sidebar nav + main content area + responsive widget grid |
| Form-heavy app | Multi-step wizard + inline validation + progress indicator |
| Content platform | Card grid + filters + pagination / cursor loading |
| Settings page | Grouped sections + instant/explicit save feedback |
| Mobile-first | Bottom nav + thumb-zone actions + collapsible sections |
