<div align="center">

<a href="https://figielak.dev">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/logo-dark.svg">
    <img src=".github/assets/logo-light.svg" alt="figielak" height="64">
  </picture>
</a>

<p>My personal site: a profile and projects. Minimal, fully static. Graphite, rounded tiles, one red accent.</p>

<p>
  <a href="https://figielak.dev/en/"><b>figielak.dev</b></a> ·
  <a href="https://figielak.dev/en/projects">Projects</a> ·
  <a href="https://figielak.dev/cv/cv-en.pdf">CV</a>
</p>

<p>
  <a href="https://github.com/figielak/figielak.dev/actions/workflows/deploy.yml"><img alt="Deploy" src="https://img.shields.io/github/actions/workflow/status/figielak/figielak.dev/deploy.yml?branch=master&style=flat-square&label=deploy&labelColor=161618"></a>
  <img alt="Astro 7" src="https://img.shields.io/badge/Astro-7-FF2445?style=flat-square&logo=astro&logoColor=white&labelColor=161618">
  <img alt="Tailwind CSS v4" src="https://img.shields.io/badge/Tailwind-v4-FF2445?style=flat-square&logo=tailwindcss&logoColor=white&labelColor=161618">
  <img alt="Cloudflare" src="https://img.shields.io/badge/Cloudflare-static%20assets-FF2445?style=flat-square&logo=cloudflare&logoColor=white&labelColor=161618">
  <a href="LICENSE"><img alt="MIT license" src="https://img.shields.io/badge/license-MIT-FF2445?style=flat-square&labelColor=161618"></a>
</p>

<table>
  <tr>
    <td width="50%"><a href="https://figielak.dev/en/"><img src=".github/assets/home.webp" alt="Profile page: sticky identity card on the left, featured projects and experience on the right"></a></td>
    <td width="50%"><a href="https://figielak.dev/en/projects"><img src=".github/assets/projects.webp" alt="Projects page: one featured project and a list below it"></a></td>
  </tr>
</table>

</div>

## Highlights

- **Two views, nothing more.** A profile that reads like a good CV and a projects list with
  case studies in MDX. Old addresses of removed views redirect to the home page.
- **Fully static.** No server, no API, no live data: `astro build` produces plain files that
  Cloudflare serves from the edge. JavaScript ships only with the few interactive parts.
- **A terminal on every page** — press <kbd>`</kbd>. Each command is its own module.
- **One design system:** colours, radii and spacing come only from tokens.
- **Bilingual** (PL/EN) without an i18n library, `prefers-reduced-motion` respected, WCAG AA
  contrast, CV typeset in [Typst](https://typst.app).

## How it works

```mermaid
flowchart LR
  B([Browser]) --> CF[Cloudflare<br/>Workers Static Assets]
  GA[GitHub Actions] -- astro build + wrangler deploy<br/>on push to master --> CF
```

| View | Path | For |
|---|---|---|
| Profile | [`/`](https://figielak.dev/en/) | recruiters and collaborators — who I am, what I do, how to reach me |
| Projects | [`/projects`](https://figielak.dev/en/projects) | a featured project, a list and case studies in MDX |

Polish lives at the root, English under `/en/`.

## Stack

[Astro](https://astro.build) 7 + MDX (static output) · Tailwind CSS v4 with custom tokens ·
Satoshi and Geist Mono · KaTeX · Typst · Cloudflare Workers Static Assets · GitHub Actions.

## Development

<details>
<summary><b>Getting started</b></summary>

Requires Node ≥ 22.12.

```sh
npm install
npm run dev              # http://localhost:4321  (add -- --host for your LAN)
```

| Command | What it does |
|---|---|
| `npm run dev` | dev server with live reload |
| `npm run build` | build into `dist/` |
| `npm run preview` | preview the build |
| `npx wrangler dev` | serve `dist/` as on Cloudflare, with redirects and headers |
| `npm run cv` | CV from Typst into `public/cv/cv-{pl,en}.pdf` (needs [`typst`](https://github.com/typst/typst)) |

</details>

<details>
<summary><b>Project structure</b></summary>

```text
src/
  components/
    ui/        # Tile, Dossier, Nav, Terminal… — building blocks of the design system
    views/     # whole views: Home, Projects, ProjectDetail
  content/     # projects as MDX
  layouts/     # BaseLayout
  pages/       # routes (Polish at the root, English under /en/)
  lib/         # contact details, projects, sun times
  scripts/     # terminal
  i18n/        # pl.json, en.json
  styles/      # tokens.css, global.css
cv/            # CV sources in Typst and fonts (PDFs in public/cv/)
docs/          # concept, design, architecture, security, decisions, deploy
.github/       # deploy workflow and README assets
public/        # fonts, CV PDFs, _redirects and _headers for Cloudflare
wrangler.jsonc # Cloudflare config
```

The README logo and social preview are generated with Typst: the command is at the top of each
`.typ` file in [`.github/assets/`](.github/assets).

</details>

<details>
<summary><b>Deployment</b></summary>

A push to `master` → GitHub Actions builds the site → `wrangler deploy` uploads
`dist/` to Cloudflare Workers Static Assets, served at `figielak.dev`. One-time setup and troubleshooting: [docs/deploy.md](docs/deploy.md).

</details>

The project docs are in Polish: [docs/koncept.md](docs/koncept.md) (vision and views),
[design.md](docs/design.md), [architecture.md](docs/architecture.md),
[security.md](docs/security.md) and [decisions.md](docs/decisions.md) are the source of truth;
[AGENTS.md](AGENTS.md) covers working in the repo.

## License

The code is available under the [MIT license](LICENSE). The content is not: texts about me, my
photo, the CV (`cv/`, `public/cv/`), project screenshots and case studies remain all rights
reserved. The fonts keep their own licenses (Satoshi — Fontshare Free Font License, Geist Mono —
SIL OFL).
