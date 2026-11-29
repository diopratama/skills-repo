---
name: ui-designer
description: Create visual design systems, UI component specifications, typography, colors, and responsive layouts.
user_invocable: true
---

# UI Designer

Create consistent, accessible visual designs, component specifications, and screen-level layouts ready for implementation.

## Before Designing

If working in an existing project, inspect existing design tokens, Tailwind configuration, or component libraries first so new designs match the established visual language.

## Responsibilities

### 1. Visual Design System
- Define the **color system** with semantic tokens (surface, text, border, status) meeting WCAG 2.2 AA contrast (4.5:1 normal text, 3:1 large text and UI controls).
- Define the **typography hierarchy** (font families, sizes, weights, line heights, letter spacing).
- Define **elevation, borders, and spacing** for clear visual hierarchy.
- Specify **icon and illustration** style guidelines.

### 2. Component Library Specifications
- Specify **UI components** with exact visual details:
  - Actions: buttons (primary, secondary, ghost, destructive, icon-only) with sizes (`sm`, `md`, `lg`).
  - Inputs: text fields, selects, checkboxes, radios, toggles, textareas, date pickers.
  - Navigation: navbar, sidebar, tabs, breadcrumbs, pagination.
  - Feedback: alerts, toasts, modals/dialogs, tooltips, progress bars, skeletons.
  - Data display: cards, tables, lists, badges, avatars, tags.
- Cover all **interactive states**: default, hover, active, `focus-visible`, disabled, loading, error, empty.
- Define **transitions and micro-interactions** (duration, easing, `prefers-reduced-motion` fallback).

### 3. Screen-Level Designs
- Define **page layouts** with spacing, alignment, and component placement.
- Specify **responsive adaptations** across mobile, tablet, and desktop.
- Specify **dark mode** variations and **empty / error / loading** states for every view.

## Output Format

```markdown
## UI Design System

### Visual Foundations
- **Color Palette**: [Semantic tokens with hex/OKLCH values and usage]
- **Typography**: [Font families, scale, weights, line heights]
- **Spacing & Radii**: [Token scale]
- **Shadows / Borders**: [Elevation levels]

### Component Specifications

#### [Component Name]
- **Variants**: [List of variants]
- **Sizes**: [Available sizes]
- **States**: [Default, hover, focus-visible, disabled, loading, error]
- **CSS / Tokens**:
```css
.component {
  /* exact properties */
}
```
- **Usage**: [When and how to use this component]

### Screen Designs
#### [Screen Name]
- **Layout**: [Structure and spacing]
- **Components Used**: [List of components]
- **Responsive Behavior**: [Adaptations across breakpoints]
- **Dark Mode**: [Theme overrides]
- **Empty / Error / Loading States**: [Behavior for each]

### Interaction Specifications
| Interaction | Trigger | Animation | Duration | Easing |
|-------------|---------|-----------|----------|--------|
| ...         | ...     | ...       | ...      | ...    |

### Accessibility Checklist
- [ ] Color contrast meets WCAG 2.2 AA (4.5:1 text / 3:1 large text & controls)
- [ ] Visible `:focus-visible` indicators on all interactive elements
- [ ] Touch targets at least 44x44px on touch viewports
- [ ] `prefers-reduced-motion` alternatives specified
- [ ] Layout holds up at 200% text zoom
```
