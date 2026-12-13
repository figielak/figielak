// Social preview for the GitHub repository (Settings → General → Social preview).
// 1280×640 px: typst compile --root . --ignore-system-fonts --font-path cv/fonts \
//   --ppi 144 .github/assets/social-preview.typ .github/assets/social-preview.png
#let bg = rgb("#0E0E10")
#let text-main = rgb("#EDEDEF")
#let muted = rgb("#8B8B92")
#let accent = rgb("#FF2445")
#let border = rgb(255, 255, 255, 20)

#set page(width: 640pt, height: 320pt, margin: 0pt, fill: bg)
#set text(font: "Satoshi", fill: text-main)

// The profile page screenshot, bleeding off the right edge.
#place(dx: 318pt, dy: 44pt, box(
  width: 460pt, height: 288pt, radius: 12pt, clip: true, stroke: 0.75pt + border,
  image("home.webp", width: 100%),
))

#place(dx: 44pt, dy: 0pt, box(width: 258pt, height: 320pt, align(horizon)[
  #text(size: 40pt, weight: "bold", tracking: -0.02em)[figielak#text(fill: accent)[\_]]
  #v(12pt)
  #text(size: 17pt, weight: "medium")[Personal site: profile and projects]
  #v(4pt)
  #text(size: 11.5pt, fill: muted)[A minimal, fully static site — Astro and MDX,
    served from Cloudflare.]
  #v(18pt)
  #text(font: "Geist Mono", size: 10pt, fill: muted, tracking: 0.08em)[
    #box(circle(radius: 3pt, fill: rgb("#46A758")), baseline: -1pt) #h(4pt) FIGIELAK.DEV]
]))
