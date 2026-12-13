# Deploy: Cloudflare Workers Static Assets

Architektura i powody: docs/architecture.md §1. Ten plik to jednorazowa konfiguracja.
Po niej każdy push na `master` wdraża stronę sam (`.github/workflows/deploy.yml`):
build w GitHub Actions, potem `wrangler deploy` z gotowym `dist/`. Build nie potrzebuje żadnych sekretów.

```text
przeglądarka → Cloudflare (własna domena Workera „figielak-dev”) → pliki z dist/
```

Konfiguracja w repo: `wrangler.jsonc` (nazwa, katalog `dist/`, domena), `public/_redirects`
(301 ze starych adresów), `public/_headers` (cache `/_astro/*`).

## 1. Cloudflare

1. **Account ID:** panel Cloudflare → *Workers & Pages* → prawa kolumna *Account details*
   (albo adres panelu: `dash.cloudflare.com/<ACCOUNT_ID>/…`). Nie jest sekretem.
2. **Token API:** *My Profile → API Tokens → Create Token →* szablon **Edit Cloudflare Workers**.
   - *Account Resources:* tylko Twoje konto;
   - *Zone Resources:* *Specific zone* → `figielak.dev` (potrzebne do podpięcia własnej domeny);
   - ustaw datę ważności i zapisz ją w kalendarzu.
3. **DNS — usuń stare rekordy Cloud Run.** *DNS → Records:* skasuj rekordy `A`/`AAAA` (i ewentualny
   `CNAME`) dla `figielak.dev`, które wskazywały na Google (`216.239.x.x` itd.). Własna domena
   Workera nie powstanie, dopóki dla tej nazwy istnieje inny rekord. Strona będzie niedostępna od
   usunięcia rekordów do końca pierwszego deployu (krok 3) — zrób oba kroki od razu po sobie.

## 2. GitHub

Repo → Settings → Secrets and variables → Actions:

- **Secrets:** `CLOUDFLARE_API_TOKEN` (token z kroku 1).
- **Variables:** `CLOUDFLARE_ACCOUNT_ID`.
- **Do usunięcia** (zostały po Cloud Run i `.env`): Secrets `CONTACT_EMAIL`, `CONTACT_PHONE`, `HOMELAB_DOMAIN`; Variables
  `GCP_PROJECT_ID`, `GCP_WIF_PROVIDER`, `GCP_SERVICE_ACCOUNT`, `LASTFM_USER`, `CF_ACCOUNT_ID`,
  `CF_WEB_ANALYTICS_SITE_TAG`.

Albo z terminala: `gh secret set …` / `gh variable set …` / `gh secret delete …`.

## 3. Pierwszy deploy

Actions → **Deploy** → *Run workflow* (albo push na `master`). `wrangler deploy` tworzy Workera
`figielak-dev` i podpina domenę `figielak.dev` (rekord DNS i certyfikat zakłada sam Cloudflare).
Krok *Smoke test* sprawdza, czy `https://figielak.dev/` odpowiada.

## 4. Sprzątanie w Cloudflare

Reguły po starej architekturze, do zmiany albo usunięcia:

- **Rules → Redirect Rules:** `maths.figielak.dev/*` i `dashboard.figielak.dev/*` — zmień cel na
  `https://figielak.dev/` (301) albo usuń reguły razem z rekordami DNS tych subdomen.
- **Security → WAF → Rate limiting rules:** reguła dla `/private` i `/api/stats` — usuń (nie ma już
  takich adresów).
- **Caching → Cache Rules:** reguły dla `/_astro/*` i `/api/*` — usuń; cache plików ustawia
  `public/_headers`, a Workers Static Assets same cache'ują pliki na krawędzi.
- **Analytics & Logs → Web Analytics:** może zostać (beacon bez ciasteczek), ale nic go już nie czyta.

## 5. Sprzątanie poza Cloudflare

- **Google Cloud:** usługa Cloud Run `figielak-dev`, sekrety w Secret Manager, Firestore i konto
  `github-deployer` nie są już potrzebne. Najprościej usunąć cały projekt
  (`gcloud projects delete <PROJECT_ID>` albo *IAM & Admin → Settings → Shut down*).
- **Homelab:** agent wysyłający `POST /api/stats` dostaje teraz 404 — wyłącz go albo zmień mu cel.
- **Tokeny:** token GitHuba, klucze Last.fm, WakaTime, Hardcover i token Cloudflare Analytics
  służyły tylko starym endpointom — unieważnij je u dostawców.

## Sprawdzenie

```bash
curl -sI https://figielak.dev | grep -iE '^(HTTP|server)'          # 200, server: cloudflare
curl -sI https://figielak.dev/projects/ | head -1                  # 200
curl -sI https://figielak.dev/dashboard | grep -i location         # https://figielak.dev/
curl -sI https://figielak.dev/maths | grep -i location             # https://figielak.dev/
```

## Lokalnie

```bash
npm run build && npm run preview                       # podgląd Astro, http://localhost:4321
npm run build && npx wrangler dev                      # jak na Cloudflare, z _redirects i _headers
npm run build && npx wrangler deploy --dry-run          # sprawdza wrangler.jsonc bez wysyłania
```

`wrangler` nie jest zależnością projektu: `npx` pobiera go na żądanie, a w CI instaluje go
`cloudflare/wrangler-action`.

## Rozwiązywanie problemów

| Objaw | Przyczyna | Rozwiązanie |
|---|---|---|
| Krok *Deploy to Cloudflare* pada od razu, w logu `wrangler --version` 3.x | domyślny Wrangler akcji (3.90) nie czyta `wrangler.jsonc` | `wranglerVersion` w deploy.yml musi wskazywać Wranglera 4 |
| Deploy pada przy podpinaniu domeny (rekord DNS już istnieje) | w strefie został stary rekord `A`/`AAAA`/`CNAME` dla `figielak.dev` | usuń go (krok 1.3) i uruchom deploy ponownie |
| Deploy pada z `Authentication error` / `10000` | zły lub wygasły token albo brak uprawnienia do strefy | nowy token z szablonu *Edit Cloudflare Workers* ze strefą `figielak.dev` |
| Stare adresy zwracają 404 zamiast 301 | `_redirects` nie trafił do `dist/` | plik musi leżeć w `public/`; sprawdź `ls dist/_redirects` po buildzie |
