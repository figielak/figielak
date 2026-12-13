# figielak.dev

Wizja i widoki: @docs/koncept.md
System wizualny: @docs/design.md

Czytaj, gdy zadanie ich dotyczy: docs/architecture.md (stack, hosting, struktura, i18n),
docs/decisions.md
(dlaczego tak, nowe decyzje z datą), docs/deploy.md (konfiguracja wdrożenia).

## Stack

Astro + MDX, Tailwind v4, Fontsource, Sätteri + KaTeX,
rehype-mermaid, Typst (CV). Strona w pełni statyczna; hosting: Cloudflare Workers Static Assets
(deploy: docs/deploy.md).

## Zasady

- Kolory, promienie i odstępy interfejsu tylko z tokenów (src/styles/tokens.css). Nigdy hex/rgb w stylach komponentów.
- Kolorowa treść (prawdziwe loga, okładki, zdjęcia, grafiki) jest dozwolona, nie wymagana — kolor niesie sam asset (docs/design.md §1).
- Minimalizm: dwa widoki (wizytówka, projekty), bez danych na żywo i bez serwera. Nie przywracaj dashboardu, korepetycji ani `/api/*` bez wyraźnej prośby (docs/decisions.md, 2026-12-13).
- Kafle budowane na `<Tile>` (src/components/ui/Tile.astro).
- **Repo jest publiczne.** Żadnych danych osobowych (poza e-mailem i telefonem w źródłach CV w `cv/` oraz e-mailem w `src/lib/contact.ts` — decyzja właściciela), nazw hostów/domen homelabu, IP ani sekretów w kodzie, dokumentacji, commitach i ich wiadomościach. Projekt nie ma `.env`; token Cloudflare (`CLOUDFLARE_API_TOKEN`) jest tylko w GitHub Secrets. Przed każdym commitem sprawdź diff pod tym kątem — jeśli coś wycieknie, przepisz historię i od razu zmień ujawniony sekret.
- Układ: wizytówka to dossier (docs/koncept.md 3.1), projekty to lista (3.2).
- Kod i nazwy po angielsku, teksty UI przez i18n (PL/EN).
- Szanuj prefers-reduced-motion i kontrast AA.
- Zapytaj, zanim dodasz nową zależność albo zmienisz coś, co jest sprzeczne z dokumentacją w docs/ (koncept, design, architecture).

## Praca w repo

- CV: źródła Typst w `cv/`, PDF-y w `public/cv/` (commitowane) — po zmianie `npm run cv` (wymaga `typst`).
- Grafiki README są w `.github/assets/`: logo (`logo.typ` → `logo-dark.svg`, `logo-light.svg`) i social preview z Typsta (polecenie w nagłówku każdego `.typ`; korzysta ze zrzutu `home.webp`). Favicony i ikony leżą w `public/`. Na zrzutach nie może być danych osobowych (e-mail rozmyty).
- Podgląd: `npm run dev -- --host` (też w LAN). Laboratorium akcentu: `/dev/accent` (tylko w dev).
- Weryfikacja zmian: `npm run build` (typy nie są sprawdzane — `@astrojs/check` nie jest zainstalowany). Wygląd sprawdzaj na buildzie (`npm run preview` albo `npx wrangler dev` — z przekierowaniami jak na Cloudflare), bo dev potrafi serwować nieaktualne style; widoki w 1280×720, 1440×900, 800 px i 390 px.
- Formatowanie: projekt nie ma konfiguracji Prettiera — nie uruchamiaj `prettier --write` (domyślny styl przepisze pliki). Styl: taby, apostrofy, średniki, linie do ok. 100–120 znaków.
- Deploy: push na `master` uruchamia `.github/workflows/deploy.yml`. Nie pushuj ani nie rób force pusha bez wyraźnej prośby. Commit tylko na prośbę.
- Konfiguracja i typowe błędy wdrożenia: `docs/deploy.md`.
