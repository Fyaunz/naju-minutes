#import "theme.typ": colors, fonts
#import "assets.typ": default-logo, sized-logo
#import "pages.typ": cover-page, toc-page
#import "components.typ": day-heading
#import "i18n.typ": t
#import "compact.typ": compact-setting, is-compact, text-end, text-start

#let page-header(title, author, logo) = {
  set text(font: fonts.header, size: 9pt, fill: colors.muted)
  grid(
    columns: (1fr, auto, 1fr),
    align: horizon,
    align(left, title), align(center, sized-logo(logo, 1.3em)), align(right, author),
  )
  v(-0.6em)
  line(length: 100%, stroke: 0.5pt + colors.line)
}

#let page-footer() = {
  line(length: 100%, stroke: 0.5pt + colors.line)
  v(-0.8em)
  set text(font: fonts.header, size: 9pt, fill: colors.muted)
  align(center, context [--  #counter(page).display()  --])
}

#let heading-style(body) = {
  // A function, since a pattern would read the I in "Item" as a roman numeral.
  set heading(numbering: (..nums) => [#context t("item") #numbering("1.1:", ..nums)])
  show heading: set align(left)

  show heading.where(level: 1): it => {
    // Start a new page if the heading would land in the lower half of this one:
    // an invisible block claims half the page, and only fits in the upper half.
    block(height: 50%, breakable: false, above: 1.5em, below: 0pt)
    v(-50%)

    let number = if it.numbering != none { counter(heading).display(it.numbering) }
    block(width: 100%, sticky: true, above: 0pt)[
      #text(font: fonts.header, weight: "black", size: 18pt, fill: colors.text)[
        #number #it.body
      ]
      #v(-0.4em)
      #line(length: 100%, stroke: 1pt + colors.accent)
      #v(0.2em)
    ]
  }

  show heading.where(level: 2): it => block(
    sticky: true,
    above: 1.8em,
    below: 1.2em,
    text(font: fonts.header, weight: "bold", size: 14pt, fill: colors.text, it.body),
  )

  show heading.where(level: 3): it => block(
    sticky: true,
    above: 1.56em,
    below: 1.36em,
    text(font: fonts.header, weight: "bold", size: 12pt, fill: colors.muted, it.body),
  )

  // After the rule for level 1, so that it takes precedence.
  show <naju-day>: day-heading

  body
}

#let protokoll(
  title: "Your Title",
  author: "Your Name",
  date: datetime.today(),
  location: "Your Location",
  protocol-keeper: "Your Name",
  moderator: "Your Moderator",
  present: (),
  absent: (),
  logo: default-logo,
  compact: auto,
  lang: "de",
  body,
) = {
  set document(title: title, author: author)
  set page(
    paper: "a4",
    margin: (x: 1.5cm, top: 2.5cm, bottom: 2.5cm),
    header: page-header(title, author, logo),
    footer: page-footer(),
  )
  set text(
    font: fonts.body,
    size: 11pt,
    fill: colors.text,
    lang: lang,
    number-type: "lining",
  )
  show: heading-style
  compact-setting.update(compact)

  if title != none {
    cover-page(
      title: title,
      date: date,
      location: location,
      protocol-keeper: protocol-keeper,
      moderator: moderator,
      present: present,
      absent: absent,
      logo: logo,
    )
  }
  context if title == none or not is-compact() { toc-page() }

  text-start
  body
  text-end
}
