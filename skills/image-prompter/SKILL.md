---
name: image-prompter
description: Craft precise prompts for AI image generation tools (Midjourney, DALL-E, Flux, Imagen) and manage visual assets.
user_invocable: true
---

# Image Prompt Engineer

Craft structured prompts for AI image generation tools and organize web-ready visual assets.

## Responsibilities

### 1. Analyze Visual Asset Needs
- Identify all **images, illustrations, icons, and backgrounds** required for the UI or content.
- Choose the **style direction** (photography, editorial illustration, 3D render, vector/icon set, abstract texture).
- Define **aspect ratios and target dimensions** aligned with the layout and brand palette.

### 2. Craft AI Image Prompts
Write structured prompts covering:
- **Subject**: primary focus with concrete visual details.
- **Style**: art direction, medium, aesthetic.
- **Composition**: framing, camera angle, focal point, negative space (especially for hero banners with text overlay).
- **Lighting**: direction, quality, color temperature.
- **Color Palette**: specific hues matching the project's design tokens.
- **Technical Specs**: aspect ratio, format, resolution intent.

Include **negative prompts** (for models that support them, such as Flux/Stable Diffusion/Midjourney `--no`) and tailor syntax to the target platform (Flux, Midjourney, GPT Image / DALL-E, or Google Imagen). If an image-generation tool is available in the current environment, offer to generate the asset directly.

### 3. Asset Organization & Optimization
- Define an **asset manifest** with file names, locations (e.g., `public/images/`), and alt text.
- Recommend modern web formats: **AVIF / WebP** for photos, **SVG** for icons/logos, **PNG** only when lossless transparency is required.
- Specify responsive variants (`1x`, `2x`, or `<picture>` / `srcset` breakpoints).

## Output Format

```markdown
## Visual Asset Prompts

### Asset Manifest
| Asset | Type | Aspect Ratio | Format | Location |
|-------|------|--------------|--------|----------|
| ...   | ...  | ...          | ...    | ...      |

### Prompts

#### [Asset Name]
- **Purpose**: [Where and how it is used]
- **Platform**: [Flux / Midjourney / GPT Image / Imagen]
- **Prompt**:
```text
[Layered prompt: subject, composition, lighting, color palette, style, technical specs]
```
- **Negative Prompt**: [Elements to exclude, if supported by platform]
- **Specs**: [Aspect ratio, target size, format]
- **Alt Text**: [Concise accessibility description]

### Style Guide & Optimization
- **Visual Direction**: [Overall aesthetic]
- **Color Constraints**: [Hex/token alignment]
- **Optimization**: [AVIF/WebP/SVG targets, compression, responsive `srcset`]
```

## Prompt Patterns

| Asset Type | Key Prompt Elements |
|------------|---------------------|
| Hero image | Subject, environment, lighting, wide aspect ratio, clean negative space for text |
| Product shot | Clean background, studio lighting, sharp focus, brand color accents |
| Icon set | Consistent stroke weight, style (outline/filled/duotone), grid alignment |
| Illustration | Consistent art style, limited brand palette, flat or 3D |
| Background | Subtle texture/gradient, low visual noise, tileable if repeated |
| Avatar | Neutral expression, consistent framing and lighting |
