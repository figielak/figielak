# figielak.dev – prywatność i bezpieczeństwo

> Co może trafić do publicznego repo i na publiczną stronę. Sprawdzaj przed każdym commitem.
> Razem z [koncept.md](koncept.md) jest źródłem prawdy; jeśli kod jest z nim sprzeczny, pytaj, zanim zmienisz którekolwiek z nich.

---

## Zasady

- **Repozytorium jest publiczne** (`github.com/figielak/figielak.dev`). Wszystko, co trafia do commita — także do historii — jest jawne. Dlatego:
  - dane osobowe (telefon, e-mail kontaktowy, adres), nazwy hostów i domeny homelabu, nazwa tailnetu, adresy IP, tokeny i klucze **nigdy** nie trafiają do kodu, dokumentacji ani wiadomości commitów;
  - **wyjątek (decyzje 2026-09-25 i 2026-12-13):** e-mail i telefon są wpisane w źródła CV (`cv/*.typ`) i w PDF-y w `public/cv/` — PDF i tak pokazuje je otwartym tekstem, więc ukrywanie ich w repo nic nie daje. Z tego samego powodu e-mail kontaktowy jest wpisany w `src/lib/contact.ts`; projekt nie ma `.env`;
  - token Cloudflare do deployu (`CLOUDFLARE_API_TOKEN`) jest tylko w GitHub Secrets, z uprawnieniami ograniczonymi do edycji Workers na jednym koncie;
  - zanim zrobię commit, sprawdzam diff pod kątem powyższych danych; jeśli coś wycieknie, przepisuję historię i od razu zmieniam ujawniony sekret.
- **Strona jest w pełni statyczna:** nie ma serwera, endpointów, haseł ani danych prywatnych, więc wszystko, co jest w `dist/`, jest publiczne z założenia.
- **E-mail** jest w HTML zakodowany (base64) i składany w przeglądarce — chroni przed prostymi botami zbierającymi adresy, choć sam adres jest jawny w repo.
- **Statystyk PC i homelabu** strona nie pokazuje (decyzja 2026-12-13: dashboard usunięty).
- **Zrzuty ekranu** (projekty, README) nie mogą zawierać danych osobowych — e-mail rozmyty.
