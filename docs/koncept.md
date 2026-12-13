# figielak.dev – koncept

> Ten plik opisuje wizję strony: widoki, odbiorców i to, co pokazuje każdy widok.
> Razem z plikami obok jest źródłem prawdy dla wyglądu, struktury i zachowania.
> Jeśli coś w kodzie jest z nimi sprzeczne, pytaj, zanim zmienisz którekolwiek z nich.

| Plik | Zawartość |
|---|---|
| [koncept.md](koncept.md) | wizja, widoki i odbiorcy, specyfikacja widoków, co dalej |
| [design.md](design.md) | system wizualny: kafle, kolory, typografia, układ, interakcje, motywy, dostępność |
| [architecture.md](architecture.md) | stack, hosting, struktura katalogów, i18n, wydajność |
| [security.md](security.md) | publiczne repo: co może być jawne |
| [decisions.md](decisions.md) | otwarte i podjęte decyzje z datą i powodem |
| [deploy.md](deploy.md) | jednorazowa konfiguracja Cloudflare i GitHub Actions |

---

## 1. Wizja w skrócie

**Minimalistyczna** osobista strona: ciemne, grafitowe tło, zaokrąglone kafle, jeden czerwony akcent w interfejsie. **Treść może być kolorowa** — prawdziwe loga, zrzuty ekranu i zdjęcia dodają stronie życia (design.md §1 „Kolor w treści”).

Strona ma **dwa widoki**: wizytówkę i projekty. Oba dzielą ten sam system wizualny (tokeny, `Tile`, typografia, akcent), ale nie ten sam układ:

- **Wizytówka** to dwukolumnowe „dossier” (3.1): jedna rzecz najważniejsza (kto to jest i jak się skontaktować) i reszta jako uzupełnienie.
- **Projekty to lista** — jeden wyróżniony projekt i wiersze pod nim (3.2); projekt potrzebuje więcej tekstu, niż mieści kafel.

Charakter: **profesjonalnie, ale z lekkim luzem.** Konkretne informacje podane czytelnie, z drobnymi elementami osobowości (terminal, easter eggi). Strona jest w pełni statyczna — bez danych na żywo i bez serwera (decyzja 2026-12-13: dashboard i korepetycje usunięte).

---

## 2. Widoki i adresy

| Widok | Adres | Odbiorca | Cel |
|---|---|---|---|
| Wizytówka | `figielak.dev` | rekruterzy, potencjalni współpracownicy | w kilka sekund: kim jestem, co umiem, jak się skontaktować |
| Projekty | `figielak.dev/projects` | rekruterzy, ciekawscy | lista projektów i opisy (case studies) w MDX |

Polski bez prefiksu, angielski pod `/en/`. Dawne adresy `/dashboard`, `/dashboard/*`, `/en/dashboard`, `/en/dashboard/*` i `/maths` przekierowują 301 na stronę główną w danym języku (`public/_redirects`).

Nawigacja: górny pasek, wspólny dla obu widoków.
- Po lewej: logo `figielak_` — nazwa i migający czerwony kursor `_` jak w terminalu (bez migania przy reduced motion)
- Na środku: pigułka Wizytówka · Projekty
- Po prawej: PL/EN, przycisk terminala `>_` (design.md §5) i przełącznik motywu (nieaktywny, dopóki jest jeden motyw — design.md §7)
- Na telefonie (<640px) logo i przyciski dzielą górny rząd, a pigułka z linkami zajmuje rząd pod nimi
- Na telefonie (<640px) pasek jest przyklejony do góry ekranu na prawie kryjącym tle (`--nav-glass`, rozmycie `--glass-blur`): chowa się przy przewijaniu w dół i wraca przy pierwszym ruchu w górę (próg 8 px, żeby nie migał), a przy samej górze strony jest zawsze widoczny. Schowany jest `inert`, a fokus w nim go pokazuje. Na desktopie pasek przewija się razem ze stroną.

---

## 3. Widoki szczegółowo

### 3.1 Wizytówka (`/`)

- **Ton:** profesjonalny, luz tylko w detalach (terminal, easter eggi).
- **Układ:** **dwukolumnowe dossier**, nie siatka kafli. Lewa kolumna to przyklejona karta tożsamości, prawa to strumień sekcji. Czyta się jak dobre CV.
- **Scroll:** ten widok **może scrollować** i to jest celowe — na tym polega przyklejona lewa kolumna (design.md §4).
- **Proporcje:** lewa kolumna 320px, prawa resztę. Poniżej 1024px kolumny się składają, a karta przestaje być przyklejona.

```
┌──────────────┬──────────────────────────┐
│  [ avatar ]  │  WYRÓŻNIONY PROJEKT      │
│              │  ┌────────────────┐┌──  │
│  Krystian    │  │ zrzut ░ opis   ││    │
│  Figiela     │  └────────────────┘└──  │
│  Student ·   │  ──────────────────────  │
│  Data & SW   │  DOŚWIADCZENIE           │
│ [● Otwarty   │  2024 —  Firma · rola    │
│   na staż]   │  ──────────────────────  │
│  Rzeszów     │  UMIEJĘTNOŚCI            │
│  bio         │  [Python] [SQL] …        │
│ [Napisz][CV] │  ──────────────────────  │
│   [gh] [li]  │  EDUKACJA                │
│  [@      ⧉]  │                          │
└──────────────┴──────────────────────────┘
     sticky              scroll
```

**Lewa kolumna — karta tożsamości** (jeden `Tile`, `position: sticky`):

| Element | Zawartość |
|---|---|
| avatar | zdjęcie lub inicjał, zaokrąglony kwadrat; zdjęcie na ciemnym tle, żeby nie odstawało od motywu |
| imię i rola | nagłówek hero + rola pod spodem („Student · Data & Software Developer”); człony się nie łamią, a kropka zaczyna następny człon, więc linia nigdy nie kończy się kropką |
| lokalizacja | „Rzeszów” w osobnej linii pod statusem (`ProfileCard location`) — na końcu roli łamała się na osierocone „· Rzeszów” |
| status | plakietka (pigułka w tle `--status-ok-soft` z obwódką `--status-ok-border`): zielona kropka z pulsowaniem + konkretnie, czego szukam: „Otwarty na staż (Data / Backend)” |
| bio | 2 krótkie zdania o mnie |
| akcje | „Napisz” (pełny akcent) i „Pobierz CV” (EN: „Contact”, „CV” — krótko, żeby zmieściły się w rzędzie z ikonami; PDF z Typst, PL/EN zgodnie z językiem); **kopiowanie e-maila jednym kliknięciem** z potwierdzeniem „Skopiowano ✓” — adres widoczny w całości, obok sam przycisk z ikoną kopiowania (etykieta w `aria-label` i dymku) |
| social | GitHub i LinkedIn w jednym rzędzie z przyciskami akcji (`ProfileCard inlineSocials`); ikony w kolorze tekstu albo prawdziwe loga. Bez ikony e-maila — adres dają już „Napisz” i pole kopiowania |

**Prawa kolumna — strumień sekcji**, rozdzielonych włosową linią `--border-divider`:

| Sekcja | Zawartość |
|---|---|
| Wyróżniony projekt | jedyna sekcja w ramkach: przewijany w bok pasek kart projektów (`FeaturedCarousel`, kolejna karta wystaje; pod paskiem licznik „1 / 3” i strzałki ‹ ›, które przeskakują o jedną kartę płynnym przewinięciem — bez animacji przy reduced motion — i gasną na końcach; pasek przewijania ukryty, działa też przesunięcie palcem i strzałki klawiatury). Zrzut wypełnia całą kartę, a w prawej kolumnie na gradiencie (przezroczysty do 35%, pełny od 80% — tokeny `--featured-scrim-*`) stoją nazwa →, 1 zdanie, kilka funkcji z ikonami i tagi (funkcje znikają, gdy kolumna tekstu ma mniej niż 320 px); na telefonie karta jest wyższa, gradient idzie w dół, tekst na dole, bez listy funkcji. Karty mają stałą wysokość, także bez zrzutu. Akcja „Wszystkie projekty →” prowadzi do `/projects` |
| Doświadczenie | wiersze `okres · stanowisko · firma` (firma w linii tytułu, szara), pod spodem miejsce i czas trwania (tylko gdy nie widać go z okresu — przy miesiącach wystarczy zakres), a na końcu **jedno** zdanie o tym, co tam robiłem (czynność + technologia, bez listy punktów; o stopień mniejsze, nie ciemniejsze — `--text-subtle` nie ma AA). Ciasno wewnątrz pozycji, duży odstęp między pozycjami, bez linii; okres w mono z `tabular-nums`: miesiące `MM.RRRR–MM.RRRR` dla okresów krótszych niż rok, lata dla dłuższych; akcja „Pełne CV ↗” |
| Umiejętności | wiersze kategorii (Data / ML, Backend, Automatyzacja, Bazy danych, DevOps, Narzędzia): etykieta mono po lewej w kolumnie okresów z Doświadczenia, pigułki z nazwami technologii po prawej |
| Języki | jedna linia: „Polski — ojczysty · Angielski — B1” |
| Edukacja | uczelnia, kierunek, lata — ten sam format wierszy |

Sekcje inne niż wyróżniony projekt **nie mają ramek** — dzieli je sama linia. Dzięki temu w prawej kolumnie widać hierarchię, a nie rząd równorzędnych pudełek.

### 3.2 Projekty (`/projects`)

- **Układ: jeden wyróżniony + lista**, na całą szerokość, bez karty profilu. Nie siatka kafli: lista wygląda dobrze zarówno z dwoma, jak i z dziesięcioma projektami (w siatce przy kilku projektach widać dziury).
- Nad wszystkim etykieta mono „Projekty · N”.
- **Wyróżniony projekt** (pierwszy wpis z `featured: true` wg `order`): jeden `Tile` — zrzut ekranu po lewej od krawędzi do krawędzi, po prawej etykieta „Wyróżniony · rok” w akcencie (jedyny akcent w widoku), nazwa jak nagłówek hero, jedno zdanie, funkcje z ikonami (`features`), tagi i przyciski (Szczegóły / Kod ↗ / Na żywo — → albo ↗, zależnie od tego, dokąd prowadzi); nazwa też prowadzi do szczegółów. Poniżej 768px składa się w pionie: zrzut nad tekstem.
- **Lista** pozostałych w sekcji dossier („Pozostałe projekty”): te same wiersze co Doświadczenie na wizytówce — rok w mono w kolumnie okresów (`2025–obecnie` dla trwających), tytuł ze strzałką ›, jedno zdanie, tagi, a po prawej miniatura okładki (192 px, 16:10, cały obraz bez kadrowania) i ikony linków (kod, na żywo). Cały wiersz prowadzi do strony szczegółów (tło `--surface-hover` po najechaniu), ikony zostają osobnymi linkami. Na telefonie rok przechodzi nad tytuł, miniatura pod tagi na całą szerokość, a wiersze zostają wierszami.
- **Każda pozycja:** jedno zdanie w schemacie problem → rozwiązanie → efekt, najlepiej z konkretem („używany codziennie”, „3. miejsce na hackathonie”); 2–4 tagi stacku, nie cały stack; linki: kod, demo, opcjonalnie case study.
- Bez kart „W przygotowaniu” — lepiej mniej, dobrze opisanych projektów. Filtry (Backend, Data / ML…) dopiero od ok. 6 projektów.
- Każdy projekt to plik MDX w content collection (`src/content/projects/`, schemat w `src/content.config.ts`): tytuł, rok (+ `ongoing`), zdanie PL/EN, tagi, linki (repo, demo — ścieżka na stronie lub URL), okładka, `featured`, `order`, opcjonalne `features` (ikona + krótki tekst, dla karuzeli), opcjonalny `description` PL/EN (kilka akapitów) i `gallery` (zrzuty z podpisem PL/EN; zrzuty z produkcji w WebP w `src/assets/projects/<slug>/`, bez danych osobowych). Dane dla widoków daje `src/lib/projects.ts`.
- **Strona szczegółów** (`/projects/[slug]` i `/en/projects/[slug]`, `ProjectDetail`) — ma ją każdy projekt: powrót do listy, rok, nazwa, zdanie, tagi, przyciski Kod / Na żywo; **galeria** (`ProjectGallery`: okładka i `gallery` w pasku przewijanym w bok jak karuzela na wizytówce — licznik, ‹ ›, każdy zrzut w tej samej ramce 16:10 z podpisem; klik otwiera lightbox na `<dialog>` z ‹ ›, strzałkami i `Esc`, bez JS link do pełnego pliku); sekcje dossier „O projekcie” (`description` i `features`) oraz „Case study”.
- **Case study** to treść pliku MDX: kontekst, architektura, decyzje, czego się nauczyłem; może zawierać wzory (KaTeX, CSS ładowany tylko tam) i diagramy (Mermaid). Sekcja jest tylko przy niepustej treści. Case study są po polsku — strona EN pokazuje w tym miejscu link do polskiej.
- Wpisy z `featured: true` zasilają karuzelę na wizytówce, a wszystkie wpisy — komendę `open` w terminalu; oba miejsca linkują do strony szczegółów.

---

## 4. Terminal

Terminal na każdej stronie (design.md §5) zostaje jako element luzu. Ma tylko komendy statyczne: pomoc, informacje o mnie (`whoami`, `neofetch`, `contact`), nawigację (`ls`, `cd`, `open`, `lang`, `theme`), datę ze wschodem i zachodem słońca liczonymi lokalnie oraz easter eggi. Bez komend czytających dane na żywo.

---

## 5. Co dalej

Historię zrobionych kroków prowadzi git. Tu zostaje tylko lista otwartych rzeczy na poziomie produktu:

- **Wizytówka:** dopisać do CV więcej konkretów (punkty z liczbami, projekty), gdy przybędzie treści.
- **Projekty:** treści case study (rehype-mermaid dochodzi razem z pierwszym diagramem), kolejne projekty (filtry od ok. 6).
- **Motywy:** jasny (design.md §7).

Odrzucone: dashboard (Dev Log i panel prywatny), korepetycje, kafle z danymi na żywo (decyzja 2026-12-13).
