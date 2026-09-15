# vinitjhala.com — Vinit Jhala's portfolio site

Single-page static portfolio for Vinit Jhala, FCCA, showing the AI tools built
for Finnacc (his accountancy practice) and Techrubix. Live at
https://www.vinitjhala.com (also vinitjhala.com and vinitjhala.vercel.app).

## What is in this repo

- `index.html` — the whole site. Self-contained: inline CSS, inline JS
  (mobile nav toggle, scroll-reveal), Google Fonts (Space Grotesk, Inter,
  IBM Plex Mono). No build step, no framework, no other assets.
- `deploy.ps1` — commit, push, wait for the live site to match.
- `.vercelignore` — keeps notes and scripts off the public site. Vercel serves
  the repo root, so anything not listed there becomes a public URL.

## Hosting pipeline (fully automatic)

GitHub `finnacc-uk/vinitjhala` (public, branch `main`)
  → Vercel project `vinitjhala` (team vinit-jhala-s-projects, git-linked)
  → www.vinitjhala.com (domain is registered with a third party, DNS points at Vercel).

A push to `main` triggers a production deploy. Nothing else is needed.
This folder is linked to the Vercel project (`.vercel/project.json`, gitignored),
so `vercel --prod` also works as a manual fallback if GitHub is ever unreachable.

## How to ship a change

1. Edit `index.html`.
2. Check it locally (open the file in a browser, or `python -m http.server 8080`).
3. Run `.\deploy.ps1 "Short description of the change"` — or plain
   `git add -A && git commit -m "..." && git push origin main`.
4. Confirm: `curl -sL https://www.vinitjhala.com | diff --strip-trailing-cr index.html -`
   prints nothing once the deploy is live (usually under a minute).

Vercel deploy history: `vercel ls vinitjhala`. GitHub records each deploy too:
`gh api repos/finnacc-uk/vinitjhala/deployments`.

## Conventions on the site

- British English, sentence case headings, dates as DD/MM/YYYY, £.
- Tone: practising accountant who builds tools, plain and specific, no hype.
  "Drafted, never sent" / "AI drafts, a human signs off" is the recurring rule.
- Colours and type are CSS variables at the top of `index.html` (`--ink`,
  `--cerulean`, `--paper`, `--display`, `--body`, `--mono`).
- Sections in order: hero + stats panel, story (#story), services (#services),
  building now (#building), build log (#work), skills and AI engineering
  (#engineering), automations (#automation), how I build (#approach),
  built on (#stack), about + contact (#about, #contact).
- Contact details on the page: vinit@finnacc.com, +44 7791 884843.

## Timeline

- 23/05/2026 — Vinit starts building software with AI (the story the site tells).
- 13–14/07/2026 — Site designed and written in a claude.ai chat (not a Claude
  Code session). Vinit uploaded `index.html` to GitHub by hand via the web
  "Add files via upload" button.
- 14/07/2026 00:55 — Repo created. 00:57 first commit; 01:59 Vercel project
  created and git-linked; first production deploy 01:59.
- 14/07/2026 08:37 — Second commit (copy tweaks: "clients" → "businesses",
  transactions 35,700 → 37,500, principles grid made auto-fit). Deployed 08:37.
  This is the version live today.
- 15/09/2026 — Repo cloned into this folder, Vercel link, deploy script and
  these notes added. From here on the site is worked on in Claude Code and
  deployed by git push.

Content on the live page is dated "Period ended 14/07/2026" with 52-day build
figures, six live products and 37,500+ transactions. Those numbers have not
been refreshed since July.

## Known gap

The original claude.ai chat that produced the site is not accessible from
Claude Code, so the design discussion is not captured here. The code itself
(both commits) and the deploy history are complete. If that chat is exported
or pasted in, fold anything useful into this file.

## Related

Other Vinit projects live in sibling Downloads folders (graspmagic, pracsflow,
billnext, ecashbook, mtdworks, scanwork, accyfi, fintracker) and follow the
Next.js + MongoDB Atlas + Vercel stack described in the mongo-atlas-vercel-stack
skill. This site is deliberately simpler: one HTML file, no stack.
