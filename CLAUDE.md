# CLAUDE.md

## Stack

Astro 7 + Tailwind v4 + TypeScript (strict), static build. Site language: Italian. Deployed on Netlify (build settings in netlify.toml); a push to main ships.
Dev server and Astro doc links: see AGENTS.md.

## Where things live

- Pages and layouts: src/pages, src/layouts
- Components: src/components
- Styles and design tokens: src/styles/global.css (imported in src/layouts/Layout.astro)

## Hard rules

- Tailwind v4 is CSS-first: tokens live in @theme in src/styles/global.css. Do not create tailwind.config.js.
- Use theme tokens, not arbitrary values like text-[#1a2b3c], unless no token exists.
- Components ship no JavaScript by default. Add client:* only when interaction needs it.
- Every page keeps a unique title, a meta description and one h1.
- Images go through astro:assets with alt text.
- Never read or edit .env files.
- Never push or deploy without asking.

## How to work

- At session start, read STATE.md if it exists.
- Before coding, restate the task: goal, constraints, done when.
- Done means ./check.sh prints GATE: PASS. Paste the output.
- Same error twice: stop and write what you tried to STATE.md.
