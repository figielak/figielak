# figielak.dev – design

> System wizualny wspólny dla obu widoków: tokeny, kafle, typografia, układ, ruch.
> Razem z [koncept.md](koncept.md) jest źródłem prawdy; jeśli kod jest z nim sprzeczny, pytaj, zanim zmienisz którekolwiek z nich.

---

## 1. Zasady stylu

- **Kafel** (`Tile`):
  - pełne, nieprzezroczyste tło `--surface` na płaskim `--bg`, bez poświaty;
  - obramowanie 1px `--border`;
  - promień 20px;
  - padding 20px.
- **Struktura kafla:**
  - etykieta (mono, uppercase, szara) u góry;
  - treść;
  - detal lub akcja na dole.
- **Klikalne kafle** mają strzałkę w prawym górnym albo dolnym rogu. **Strzałki w linkach:** ↗ prowadzi poza stronę (inna domena, plik jak PDF CV), → na inną podstronę tej witryny.
- **Minimalizm:** mniej elementów, więcej oddechu. Nowy element musi coś mówić odbiorcy (rekruter, współpracownik), a nie tylko wypełniać miejsce.
- **Akcent jest rzadki**, bo czerwień czyta się jak „błąd” — im rzadziej występuje, tym mocniej się wyróżnia. Używam go do:
  - głównych CTA;
  - potwierdzeń i bieżących wpisów (np. „Skopiowano ✓”, „obecnie” w doświadczeniu);
  - pojedynczych wyróżnień w tekście;
  - małych ikon przy etykietach kart.

  Aktywna zakładka w nawigacji ma półprzezroczyste tło akcentu (`--nav-active`), bez animacji.

  Maksymalnie 1–2 kafle na widok mogą mieć pełne akcentowe tło. W takim kaflu tekst, ikony i kropki są grafitowe (`--accent-foreground`), a `Tile` sam podmienia tokeny tekstu.
- **Ikony interfejsu** (strzałki, akcje): jedna rodzina outline (Tabler), w kolorze tekstu. Wyjątek: ikona przy etykiecie karty (`Tile icon`) jest w kolorze akcentu.
- **Kolor w treści — dozwolony, nie wymagany.** Interfejs (tła, ramki, tekst, akcent) zostaje grafitowy z jednym czerwonym akcentem. Treść może mieć pełny kolor tam, gdzie dodaje życia i informacji:
  - prawdziwe loga marek i technologii w ich kolorach;
  - zdjęcia, zrzuty ekranu projektów;
  - grafiki, ilustracje, wykresy w case study.

  Zasady: kolor pochodzi z samego assetu (SVG/obraz), a nie z hexów w stylach komponentów; każdy element graficzny ma sensowny tekst alternatywny; nic kolorowego nie może zbić kontrastu tekstu poniżej AA.
- **Zdjęcia i zrzuty ekranu** mogą leżeć pod tekstem na ciemnym gradiencie (scrim) — u dołu albo z boku, po stronie tekstu:
  - gradient zaczyna się przezroczysty i pod tekstem dochodzi do pełnego krycia (wzór: przezroczysty do 35%, `--featured-scrim-soft` na 60%, `--featured-scrim-solid` od 80%); słaby gradient na ruchliwym obrazie nie wystarcza, bo spod tekstu przebijają liczby i kratki;
  - tekst na gradiencie musi mieć kontrast AA niezależnie od obrazka;
  - kolory gradientu tylko z tokenów (`--scrim*`, `--featured-scrim-*`), nigdy hex/rgb w komponencie;
  - przykład: karty wyróżnionych projektów na wizytówce (gradient z boku, na telefonie u dołu).

---

## 2. Kolory

Na razie jeden motyw: **ciemny**. Wszystkie kolory definiuję jako tokeny (Tailwind v4 `@theme` + zmienne CSS w `src/styles/tokens.css`). **Nigdy nie wpisuję hexów w komponentach.**

| Token | Wartość | Użycie |
|---|---|---|
| `--bg` | `#0E0E10` | tło strony (grafit, nie czysta czerń) |
| `--surface` | `#161618` | tło kafla |
| `--surface-hover` | `#1C1C1F` | kafel po najechaniu |
| `--surface-inset` | `#111113` | elementy wewnątrz kafla (pigułki) |
| `--border` | `rgb(255 255 255 / 0.08)` | obramowanie kafla |
| `--border-hover` | `rgb(255 255 255 / 0.16)` | obramowanie po najechaniu |
| `--border-divider` | `rgb(255 255 255 / 0.15)` | włosowa linia między sekcjami dossier i pod nawigacją |
| `--text` | `#EDEDEF` | tekst główny |
| `--text-muted` | `#8B8B92` | opisy, etykiety |
| `--text-subtle` | `#5C5C63` | najmniej ważne detale (bez AA — nie dla treści do czytania) |
| `--accent` | `#FF2445` | akcent: żywa czerwień, kontrast AA na tle (5,1:1 na `--bg`, 4,8:1 na `--surface`) |
| `--accent-hover` | `#FF4560` | akcent po najechaniu |
| `--accent-soft` | `rgb(255 36 69 / 0.12)` | tła wyróżnień |
| `--accent-foreground` | `#0E0E10` | tekst i ikony na pełnym tle akcentu (biały miałby tylko 3,8:1) |
| `--status-ok` | `#46A758` | zielona kropka statusu („Otwarty na staż”) |
| `--status-ok-soft` / `--status-ok-border` | `--status-ok` z przezroczystością 0.1 / 0.3 | plakietka statusu w karcie profilu |
| `--nav-active` | `rgb(255 36 69 / 0.22)` | tło aktywnej zakładki w nawigacji |
| `--nav-glass` | `rgb(14 14 16 / 0.9)` | tło przyklejonej nawigacji na telefonie (koncept.md §2) |
| `--scrim` / `--scrim-soft` | `rgb(0 0 0 / 0.85)` / `rgb(0 0 0 / 0.5)` | gradient pod tekstem na obrazach |
| `--featured-scrim-soft` / `--featured-scrim-solid` | `rgb(15 15 17 / 0.85)` / `rgb(15 15 17)` | gradient pod tekstem na zrzutach projektów; gotowe gradienty `--featured-scrim-side` (z boku) i `--featured-scrim-down` (w dół), §1 |
| `--glow`, `--surface-glass` | akcent / `--surface` z przezroczystością | tylko próbki w deweloperskim laboratorium akcentu (`/dev/accent`) |

Zasady:

- **Pulsują tylko rzeczy dziejące się teraz:** status na wizytówce („Otwarty na staż”).
- Inne kolory semantyczne są dozwolone, jeśli poprawiają czytelność — wtedy dodaję je jako tokeny.
- Kolor treści (loga, zdjęcia, grafiki) opisuje §1 „Kolor w treści”.

---

## 3. Typografia

- **Główny font:** Satoshi w grubościach 400, 500 i 700, logo w nawigacji 900. Wersja variable (jeden plik, oś 300–900), hostowana lokalnie (woff2, `font-display: swap`, preload).
- **Mono:** Geist Mono (variable) przez Fontsource. Używam go do etykiet, liczb, dat i terminala.
- **Liczby** zawsze z `font-variant-numeric: tabular-nums`.

| Rola | Font | Rozmiar | Grubość | Uwagi |
|---|---|---|---|---|
| Etykieta kafla | mono | 11px | 500 | uppercase, `letter-spacing: 0.08em`, `--text-muted` |
| Tekst | Satoshi | 14px | 400 | `--text-muted` w opisach |
| Tytuł w kaflu | Satoshi | 16–18px | 500 | |
| Nagłówek hero | Satoshi | 28–36px | 700 | |

---

## 4. Układ i responsywność

Każdy widok ma własny układ (koncept.md §3); wspólne są tokeny, `Tile`, etykiety mono, akcent, hover, focus i `prefers-reduced-motion`.

| Widok | Układ |
|---|---|
| Wizytówka | dossier: dwie kolumny (320px + reszta), lewa przyklejona, strona scrolluje celowo; poniżej 1024px jedna kolumna, karta przestaje być przyklejona |
| Projekty | wyróżniony projekt i lista wierszy na całą szerokość; poniżej 768px wyróżniony składa się w pionie |

- Odstępy i rozmiary tylko z tokenów (`--space-*`, `--grid-gap`, `--tile-padding`).
- **Weryfikacja na buildzie:** 1280×720, 1440×900, 800px i 390px; bez nakładania, ucinania treści i poziomego overflow.

---

## 5. Interakcje i animacje

- **Hover na klikalnym kaflu:**
  - obramowanie zmienia się na `--border-hover`;
  - tło zmienia się na `--surface-hover`;
  - kafel unosi się lekko (`translateY(-2px)`);
  - pojawia się delikatny cień;
  - przejście trwa 150–200ms z `ease-out`.
- **Nawigacja na telefonie** (koncept.md §2): wysuwa się i chowa samym `transform` w ok. 200 ms (`--duration-nav`); przy reduced motion bez animacji.
- **Pulsowanie kropki** (tylko status na wizytówce, §2): łagodne, skala i przezroczystość, około 2s.
- **Focus:** widoczny ring w kolorze akcentu (`:focus-visible`).
- **`prefers-reduced-motion`:** wyłącza unoszenie, pulsowanie, miganie kursora w logo i przewijanie karuzeli z animacją.

**Terminal** (na całej stronie, `src/components/ui/Terminal.astro` + `src/scripts/terminal/`):

- otwiera go klawisz `` ` `` (poza polami tekstowymi) albo przycisk `>_` w nawigacji — jedyna droga na ekranach dotykowych; zamyka ponownie `` ` ``, `Esc`, klik w tło lub `exit`;
- panel zjeżdża z góry (ok. 45% wysokości, na telefonie 70%), tło kafla, reszta strony przyciemniona i zablokowana; fokus wraca tam, skąd przyszedł;
- komendy to osobne moduły w `src/scripts/terminal/commands/` — nowa komenda to nowy plik; teksty w i18n (`term.*`);
- komendy są statyczne: dane biorą z builda (JSON w stronie) albo liczą w przeglądarce, bez zapytań do API;
- output i historia zostają w `sessionStorage` na czas sesji.

---

## 6. Motywy

- Motyw ustawiam atrybutem `data-theme` na `<html>`:
  - `dark` (domyślny, jedyny na start);
  - później `light`.
- Motyw to wyłącznie inny zestaw wartości tokenów. Komponenty nie wiedzą, który motyw jest aktywny.
- Przełącznik jest w nawigacji od początku. Dopóki jest jeden motyw, jest nieaktywny.
- Wybór zapamiętuję po stronie klienta i ustawiam skryptem inline przed renderem, bez mignięcia.
- Jasny motyw w przyszłości wymaga ręcznego dopracowania:
  - mocniejszych cieni;
  - ciemniejszego akcentu dla kontrastu;
  - sprawdzenia zdjęć i ikon.

---

## 7. Dostępność

- Kontrast minimum WCAG AA; akcent sprawdzony na `--bg` i `--surface`.
- Nawigacja klawiaturą, `:focus-visible`, teksty alternatywne dla zdjęć.
- `prefers-reduced-motion` wyłącza animacje opisane w §5.
