# Remote Agent Execution Prompt & Contingencies

## Primary `/goal` Prompt (for `agy --remote-agent`)
~~~text
/goal Read AGENTS.md, docs/content-data.md, and .agent/skills/zero-build-ui.md. Build a complete, single-file, zero-build index.html web app implementing all 4 required interactive modules (Executive Verdict Bar, 4-Pillar Filterable Teardown Grid, Interactive Blast-Radius Diagram toggling Personal/Team/Enterprise modes, and localStorage Hardening Checklist). Use only ground-truth facts from docs/content-data.md. Run ./.agent/hooks/pre-commit.sh to confirm guardrails pass before finishing.
~~~

## 4-Tier Contingency Plan
- **Plan A (Default):** Execute `/goal` via `agy --remote-agent`, push `index.html` to GitHub, and deploy the static root `/` directly to Cloudflare Pages (no build command, output directory `/`).
- **Plan B (CDN Blocked):** Strip GSAP/ScrollTrigger `<script>` tags and drive all reveal animations via pure CSS transitions + `IntersectionObserver`.
- **Plan C (Token Limit Hit):** Split into two passes: Pass 1 writes HTML structure + CSS design system + static data JSON inside `index.html`; Pass 2 adds filtering, Blast-Radius diagram toggles, and `localStorage` checklist logic.
- **Plan D (Hosting Mirror):** Enable GitHub Pages on `main` branch root (`/`) as an instant zero-config backup URL.
