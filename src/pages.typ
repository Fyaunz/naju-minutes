#import "theme.typ": colors, fonts
#import "assets.typ": default-logo, icons, sized-logo
#import "components.typ": day-data, format-date, is-day
#import "compact.typ": is-compact
#import "i18n.typ": t, tr

#let join-names(names) = {
  let list = if type(names) == array { names } else { (names,) }
  list.filter(name => name != "").join(", ")
}

#let day-entry(it) = {
  v(2em)
  link(it.element.location(), context {
    let data = day-data(it.element)
    let size = 1.8em
    box(width: 100%, stroke: (bottom: 0.7pt + colors.muted.lighten(40%)), inset: (bottom: 0.4em))[
      #text(font: fonts.header, weight: "bold", size: size, fill: colors.muted)[#t("day") #data.number]
      #if data.title != none {
        h(0.4em)
        text(font: fonts.header, weight: "bold", size: size, fill: colors.muted, data.title)
      }
      #h(1fr)
      #text(font: fonts.header, weight: "bold", size: size, fill: colors.muted, str(it.element.location().page()))
    ]
  })
}

#let toc-entry(it) = {
  if is-day(it.element) { return day-entry(it) }
  let number = context if it.element.numbering != none {
    numbering(it.element.numbering, ..counter(heading).at(it.element.location()))
    h(0.5em)
  }
  let dots = repeat[ #h(0.4em) #text(fill: colors.muted, size: 0.9em)[.] #h(0.4em) ]

  v(0.8em)
  link(it.element.location(), box(width: 100%)[
    #text(font: fonts.header, size: 1.5em, fill: colors.text)[
      #number #it.element.body
    ]
    #box(width: 1fr, dots)
    #text(font: fonts.header, size: 1.5em, fill: colors.text, context it.element.location().page())
  ])
}

#let cover-agenda() = {
  v(3em)
  text(font: fonts.header, weight: "bold", size: 16pt, fill: colors.accent, tr("agenda"))
  set text(size: 8.7pt) // entries are 1.5em, so about 13pt
  show outline.entry: toc-entry
  outline(title: none, indent: 0pt, depth: 1)
}

#let cover-page(
  title: none,
  date: none,
  location: none,
  protocol-keeper: none,
  moderator: none,
  present: (),
  absent: (),
  logo: default-logo,
) = page(header: none, footer: none)[
  #block(
    width: 100%,
    stroke: (
      top: 4pt + colors.accent,
      bottom: 4pt + colors.accent,
    ),
    inset: (y: 2em),
  )[
    #grid(
      columns: (25%, 75%),
      gutter: 1.5em,
      align: (center + horizon, left + horizon),
      sized-logo(logo, 9em), text(font: fonts.header, weight: "bold", size: 4em, fill: colors.text, title),
    )
  ]
  #v(6em)
  #text(size: 1.3em)[
    #align(left + top, grid(
      columns: (auto, 1fr),
      column-gutter: 2.5em,
      row-gutter: 1em,
      [#icons.date *#tr("date"):*], format-date(date),
      [#icons.location *#tr("location"):*], location,
      [#icons.moderator *#tr("moderator"):*], moderator,
      [#icons.writer *#tr("protocol-keeper"):*], protocol-keeper,
      [#icons.attending *#tr("present"):*], join-names(present),
      [#icons.absent *#tr("absent"):*], join-names(absent),
    ))
  ]
  #context if is-compact() { cover-agenda() }
]

#let toc-page() = page(header: none, footer: none)[
  #v(2cm)
  #align(center)[
    #text(font: fonts.header, weight: "bold", size: 2em, tracking: 3pt, fill: colors.accent, upper(tr("agenda")))
    #line(length: 6.5cm, stroke: 0.7pt + colors.muted)
  ]
  #v(1.5cm)

  #show outline.entry: toc-entry
  #outline(title: none, indent: 0pt, depth: 1)
]
