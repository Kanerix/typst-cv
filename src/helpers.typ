#let bg = rgb("#edf1f5")
#let fg = rgb("#172536")
#let muted = rgb("#526174")
#let primary = rgb("#3156c8")
#let accent = rgb("#b34e2c")
#let rule = rgb("#cdd6df")
#let variant = sys.inputs.at("variant", default: "modern")
#assert(("modern", "traditional").contains(variant), message: "CV variant must be modern or traditional")
#let traditional = variant == "traditional"

#let invisible-text(body) = place(top + left, {
  set text(size: 1pt, fill: rgb(0, 0, 0, 0))
  set par(spacing: 0pt)
  body
})

#let label(body) = text(
  size: 8pt,
  fill: muted,
  tracking: 0.03em,
  variations: (MONO: 1, CASL: 0, CRSV: 0),
  body,
)

#let section-title(number, title) = block(
  width: 100%,
  above: 24pt,
  below: 18pt,
  breakable: false,
)[
  #line(length: 100%, stroke: 0.6pt + rule)
  #pad(top: 14pt)[
    #grid(
      columns: (124pt, 1fr),
      column-gutter: 14pt,
      align: left + horizon,
      label(number + " / Background"),
      heading(level: 2, text(size: 18pt, weight: 550, title)),
    )
  ]
]

#let entry(title: "", subtitle: "", location: "", date: "", description: [], tags: ()) = block(
  width: 100%,
  breakable: false,
  above: 0pt,
  below: 24pt,
)[
  #grid(
    columns: (104pt, 6pt, 1fr),
    column-gutter: 14pt,
    row-gutter: 10pt,
    align: (x, y) => left + if y == 0 { horizon } else { top },
    label(date),
    circle(width: 6pt, height: 6pt, fill: accent, stroke: none),
    heading(level: 3, text(size: 13pt, weight: 550, title)),
    [],
    grid.cell(colspan: 2)[
      #pad(left: 3pt)[
        #block(inset: (left: 17pt), stroke: (left: 0.6pt + rule))[
          #stack(
            dir: ttb,
            spacing: 12pt,
            text(fill: primary, size: 9.5pt)[#subtitle#if location != "" [, #location]],
            text(fill: muted, description),
            if tags.len() > 0 {
              label(tags.map(tag => box(tag)).join(" / "))
            },
          )
        ]
      ]
    ],
  )
]
