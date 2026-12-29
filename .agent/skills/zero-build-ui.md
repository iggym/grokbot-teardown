---
name: zero-build-ui
description: Light architectural editorial UI rules for zero-build single-file HTML/CSS/JS apps deployed on Cloudflare Pages.
---

# Zero-Build UI Skill

## Design Tokens (`:root`)
Use a crisp, light editorial palette:
- `--bg-page: #F7F7F5;`
- `--bg-card: #FFFFFF;`
- `--bg-subtle: #EFEEE9;`
- `--ink-primary: #141413;`
- `--ink-secondary: #52524E;`
- `--border-hairline: #DCDCD6;`
- `--accent-safe: #1F6F54;`
- `--accent-warn: #A35C00;`
- `--accent-risk: #A82B2B;`

## Layout & Responsiveness
- CSS Grid (`repeat(auto-fit, minmax(280px, 1fr))`) and Flexbox only.
- Mobile-first container with `max-width: 1120px; margin: 0 auto; padding: 1.5rem;`.
- Clear typographic hierarchy using system UI sans-serif + monospace for technical tags.

## JavaScript & Accessibility
- Single inline `<script>` block hydrating cards, filters, diagram toggles, and `localStorage` checklist state.
- Every interactive control must use semantic `<button>` or `<input>`, visible `:focus-visible` outlines, and `aria-expanded` / `aria-pressed` attributes.
- Respect `prefers-reduced-motion: reduce`; provide `IntersectionObserver` fallback if GSAP CDN fails.
