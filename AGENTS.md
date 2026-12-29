# AGENTS.md — grokbot-teardown

## Project Goal
Build a single-file, zero-build interactive security teardown web app (`index.html`) analyzing SpaceXSI Grok Bot across 4 evaluation areas: Security/Isolation, Autonomy/Memory, Platform Economics, and Multi-Agent Dynamics.

## Stack & Environment Constraints
- Pure vanilla HTML5, CSS3, and modern ES6+ JavaScript inside one `index.html`.
- Zero build step. No npm, React, TypeScript, Vite, Tailwind, or bundlers.
- Animation: CDN-only GSAP 3.12.5 + ScrollTrigger (`https://cdnjs.cloudflare.com`), with CSS + `IntersectionObserver` fallback.
- Palette: Light architectural editorial surface (no hardcoded dark themes).
- Hosting: Cloudflare Pages static root (`/`).
- Execution: Cloud-only via `agy --remote-agent`.

## Context Offloading Map
- All facts, Q&A findings, risk ratings, and comparison copy: `docs/content-data.md`
- Visual design system, CSS tokens, and accessibility rules: `.agent/skills/zero-build-ui.md`
- Guardrail checks (line limits, blocked bundler files): `.agent/hooks/pre-commit.sh`
- Remote build prompt & contingencies: `agy-prompts.md`

## Required Interactive Modules
1. **Hero & Executive Verdict Bar** summarizing Grok Bot's split trust boundary (MCP OAuth out-of-band vs. shared per-user Firecracker microVM).
2. **4-Pillar Filterable Teardown Grid** (Security, Autonomy, Economics, Multi-Agent) with expand/collapse evidence cards hydrated from `docs/content-data.md`.
3. **Interactive Blast-Radius Diagram** toggling Personal Bot vs. Team Bot vs. Enterprise Proxy isolation layers.
4. **Hardening Checklist** allowing readers to tick off deployment mitigations (state saved in `localStorage`).

## Hard Guardrails
- Keep `AGENTS.md` strictly under 100 lines and 800 tokens.
- Never invent benchmarks, CVE numbers, or pricing figures absent from `docs/content-data.md`.
- Every external asset must use a pinned HTTPS CDN URL.
