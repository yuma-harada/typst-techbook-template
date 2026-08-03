#let techbook(config: (:), body) = {
  let title = config.title
  let subtitle = config.subtitle
  let author = config.author
  let edition = config.edition
  let publication-date = config.date

  set document(
    title: title,
    author: author,
  )

  set page(
    paper: config.paper,
    binding: left,
    margin: (
      top: 20mm,
      bottom: 20mm,
      inside: 22mm,
      outside: 18mm,
    ),
    numbering: none,
  )

  set text(
    font: "Noto Serif CJK JP",
    lang: "ja",
    size: 9pt,
  )

  set par(
    justify: true,
    leading: 0.8em,
  )

  set heading(numbering: "1.1")

  show heading: set text(
    font: "Noto Sans CJK JP",
  )

  show raw: set text(
    font: "DejaVu Sans Mono",
    size: 8pt,
  )

  // 表紙
  align(center + horizon)[
    #text(
      font: "Noto Sans CJK JP",
      size: 24pt,
      weight: "bold",
    )[#title]

    #if subtitle != "" [
      #v(5mm)
      #text(size: 13pt)[#subtitle]
    ]

    #v(20mm)
    #text(size: 12pt)[#author]

    #v(8mm)
    #text(size: 9pt)[
      #edition #h(1em) #publication-date
    ]
  ]

  pagebreak()

  // 目次以降でページ番号を開始する。
  set page(
    numbering: "1",
    number-align: center + bottom,
  )

  counter(page).update(1)

  outline(
    title: [目次],
    indent: auto,
  )

  pagebreak()

  body
}
