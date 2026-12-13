# figielak.dev – architektura

> Jak strona jest zbudowana: stack, hosting i struktura repo.
> Razem z [koncept.md](koncept.md) jest źródłem prawdy; jeśli kod jest z nim sprzeczny, pytaj, zanim zmienisz którekolwiek z nich.

---

## 1. Stack i hosting

- **Astro + MDX** z content collections dla projektów; `output: 'static'` — cała strona to pliki w `dist/`, bez serwera i bez `/api/*`.
- **Tailwind v4:** tokeny w `@theme`, zgodnie z design.md §2.
- **Fontsource** dla Geist Mono; Satoshi hostowany lokalnie.
- **Sätteri (`@astrojs/markdown-satteri`) + KaTeX:** wzory w case study. Sätteri parsuje matematykę (`features: { math: true }`), a własny plugin `src/plugins/katex.js` renderuje ją KaTeX-em przy buildzie. CSS KaTeX ładuję tylko na stronach, które go używają.
- **rehype-mermaid** (jeszcze niezainstalowany, instaluję go razem z pierwszym case study, które ma diagram — koncept.md §5): diagramy w projektach. Domyślnie renderuje przy buildzie przez Playwright, więc w GitHub Actions trzeba będzie doinstalować przeglądarkę; w razie problemów przechodzę na renderowanie po stronie klienta.
- **Typst:** źródło CV (`cv/cv-pl.typ`, `cv/cv-en.typ`, wspólny układ w `cv/template.typ`), kompilowane lokalnie (`npm run cv`) do PDF w `public/cv/`; PDF-y są w repo, więc CI nie potrzebuje Typsta. Jedna strona A4, jasne tło (druk, ATS), Satoshi i Geist Mono (statyczne OTF w `cv/fonts/`, bo Typst nie czyta woff2), jeden czerwony akcent, klauzula RODO w stopce. Treść to kopia wizytówki — zmieniając doświadczenie lub umiejętności, poprawiam oba miejsca.
- **Hosting: Cloudflare Workers Static Assets** (decyzja 2026-12-13, wcześniej Google Cloud Run).
  - `wrangler.jsonc` wskazuje `dist/` i własną domenę `figielak.dev`; nie ma kodu Workera, tylko pliki statyczne.
  - `public/_redirects`: 301 z usuniętych adresów (`/dashboard*`, `/maths`) na stronę główną.
  - `public/_headers`: `/_astro/*` z `Cache-Control: public, max-age=31536000, immutable` (pliki mają hash w nazwie).
  - Deploy: GitHub Actions przy pushu na `master` (`.github/workflows/deploy.yml`): build, potem `wrangler deploy` przez `cloudflare/wrangler-action`. Jednorazowa konfiguracja: `docs/deploy.md`.

---

## 2. Struktura katalogów

```text
src/
  assets/        # avatar, zrzuty projektów
  components/
    ui/          # Tile, TileLabel, LiveDot, Pill, IconLink, Nav, Dossier, DossierSection,
                 # ProfileCard, CopyValue, FeaturedCarousel, ProjectGallery, Terminal…
    views/       # treść widoków, wspólna dla PL i EN: Home, Projects, ProjectDetail
    dev/         # AccentPicker (tylko w dev)
  layouts/       # BaseLayout
  lib/           # contact, projects, sun; dev/ — kandydaci akcentu
  pages/
    index.astro
    projects/    # index.astro, [slug].astro (szczegóły projektu, case study tylko PL)
    en/          # te same widoki po angielsku
    dev/         # laboratorium akcentu /dev/accent (tylko w dev)
  content/projects/*.mdx   # schemat w src/content.config.ts
  plugins/       # katex.js
  scripts/       # terminal/
  i18n/          # pl.json, en.json
  styles/        # tokens.css, global.css
public/
  fonts/  cv/    # PDF-y CV
  _redirects  _headers   # reguły Cloudflare dla plików statycznych
cv/              # źródła Typst i fonty CV
docs/            # koncept.md, design.md, architecture.md (ten plik), security.md, decisions.md, deploy.md
wrangler.jsonc   # konfiguracja Cloudflare
```

---

## 3. Języki (PL/EN)

- Routing i18n w Astro:
  - `pl` jako domyślny bez prefiksu;
  - `en` pod `/en/...`.
- Wszystkie teksty UI trzymam w plikach i18n, nigdy wpisane na sztywno w komponentach.
- Przełącznik PL/EN w nawigacji zachowuje bieżący widok.

---

## 4. Wydajność

- Domyślnie zero JS; JS tylko w elementach interaktywnych (karuzela, galeria, kopiowanie e-maila, nawigacja na telefonie, terminal).
- Obrazy przez `astro:assets` (AVIF/WebP, właściwe rozmiary).
- Cel: Lighthouse 95+ na wizytówce.
