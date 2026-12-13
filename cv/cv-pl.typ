#import "template.typ": *

#show: cv.with(
  lang: "pl",
  name: "Krystian Figiela",
  role: "Student · Data & Software Developer · Rzeszów",
  status: [Otwarty na staż (Data / Backend)],
  contact: (
    link-mono("mailto:krystian.figiela000@gmail.com", "krystian.figiela000@gmail.com"),
    link-mono("tel:+48696273167", "+48 696 273 167"),
    link-mono("https://figielak.dev", "figielak.dev"),
    link-mono("https://github.com/figielak", "github.com/figielak"),
    link-mono("https://www.linkedin.com/in/krystian-figiela/", "linkedin.com/in/krystian-figiela"),
  ),
  consent: [Wyrażam zgodę na przetwarzanie moich danych osobowych dla potrzeb niezbędnych do
    realizacji procesu rekrutacji (zgodnie z Rozporządzeniem Parlamentu Europejskiego i Rady (UE)
    2016/679 z dnia 27 kwietnia 2016 r. w sprawie ochrony osób fizycznych w związku z przetwarzaniem
    danych osobowych i w sprawie swobodnego przepływu takich danych oraz uchylenia dyrektywy
    95/46/WE (RODO)).],
)

#section[O mnie][
  Studiuję Inżynierię i Analizę Danych na Politechnice Rzeszowskiej. Programuję od technikum,
  od małych narzędzi po własny homelab.
]

#section[Doświadczenie][
  #entry("02.2026–05.2026", [Młodszy konsultant wdrożeniowy], org: [BMM],
    meta: [Głogów Małopolski])[
    Analizowałem procesy w szpitalach, konfigurowałem pod nie ścieżki obiegu i akceptacji
    dokumentów, a po wdrożeniu szkoliłem i wspierałem personel.
  ]
  #entry("2025–obecnie", [Koło Naukowe Machine Learning], meta: [Politechnika Rzeszowska],
    current: true)[
    Zespołowe projekty z analizy danych i uczenia maszynowego (przygotowanie danych, budowa
    i ocena modeli) oraz udział w hackathonach.
  ]
  #entry("2023, 2024", [Praktyki zawodowe], org: [MF-COMP], meta: [2 miesiące])[
    Obok diagnostyki i naprawy sprzętu stworzyłem dla serwisu program w Pythonie automatyzujący
    przyjmowanie zgłoszeń, z którego korzystano na co dzień.
  ]
]

#section[Projekty][
  #entry(link("https://figielak.dev", "figielak.dev"), [Strona osobista],
    meta: [Astro · TypeScript · MDX · Cloudflare · GitHub Actions])[
    Statyczna wizytówka i projekty z opisami w MDX, po polsku i angielsku, z własnym systemem
    wizualnym na tokenach; deploy z GitHub Actions na Cloudflare.
  ]
  #entry("Homelab", [Serwer domowy], meta: [Docker · Raspberry Pi · Linux · Tailscale])[
    Usługi w Dockerze za Caddy, DNS z blokadą reklam i dostęp tylko przez Tailscale; własny agent
    co minutę zbiera zużycie maszyny i stan usług.
  ]
]

#section[Umiejętności][
  #row("Data / ML", pills(("Pandas", "NumPy", "scikit-learn", "Jupyter", "Matplotlib")))
  #row("Backend", pills(("Python", "FastAPI", "Flask")))
  #row("Automatyzacja", pills(("GitHub Actions",)))
  #row("Bazy danych", pills(("SQL", "Firestore")))
  #row("DevOps", pills(("Docker", "Linux", "Google Cloud Run", "Cloudflare")))
  #row("Narzędzia", pills(("Git", "Claude", "Copilot")))
]

#section[Edukacja][
  #entry("2025–obecnie", [Inżynieria i Analiza Danych], meta: [Politechnika Rzeszowska · Rzeszów],
    current: true)[]
  #entry("2020–2025", [Technik informatyk], meta: [Zespół Szkół Technicznych · Leżajsk])[]
]

#section[Języki][
  Polski — ojczysty · Angielski — B1
]
