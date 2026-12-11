#import "theme.typ": colors, fonts
#import "compact.typ": overview-break
#import "i18n.typ": t, tr

// Dates

#let date(y, m, d) = datetime(year: y, month: m, day: d)

// The short format fits into the narrow date column of to-dos.
#let format-date(value, short: false) = {
  let format = if short { "short-date-format" } else { "date-format" }
  if type(value) == datetime { context value.display(t(format)) } else { value }
}

// Days
//
// A day is an unnumbered level-1 heading with the label <naju-day>. Its number
// and title are stored in a metadata element right before it, so that the
// heading and its entry in the agenda can show them separately.

#let day-counter = counter("naju-day")

#let day(..title) = {
  let title = title.pos().at(0, default: none)
  pagebreak(weak: true)
  day-counter.step()
  context {
    let number = day-counter.get().first()
    [#metadata((number: number, title: title)) <naju-day-data>]
    let body = if title == none [#t("day") #number] else [#t("day") #number: #title]
    [#heading(level: 1, numbering: none, body) <naju-day>]
  }
}

#let is-day(element) = element.at("label", default: none) == <naju-day>

// Needs context.
#let day-data(element) = query(selector(<naju-day-data>).before(element.location())).last().value

#let day-heading(it) = context {
  let data = day-data(it)

  block(
    width: 100%,
    stroke: (top: 1pt + colors.muted.lighten(40%), bottom: 1pt + colors.muted.lighten(40%)),
    inset: (y: 1.5em),
    above: 0pt,
    below: 2.5em,
    sticky: true,
  )[
    #if data.title != none {
      text(font: fonts.header, weight: "bold", size: 13pt, tracking: 2pt, fill: colors.muted, upper[#t("day") #data.number])
      v(0.2em)
    }
    #text(font: fonts.header, weight: "bold", size: 34pt, fill: colors.muted, if data.title == none [
      #t("day") #data.number
    ] else { data.title })
  ]
}

// Checkbox

#let checkbox = box(
  height: 0.8em,
  width: 0.8em,
  stroke: 1pt + colors.muted.lighten(40%),
  radius: 2pt,
  baseline: 20%,
)

// Panel shared by votes and to-dos

#let row-line = 0.5pt + colors.muted.lighten(50%)

#let panel(breakable: true, body) = block(
  width: 100%,
  fill: colors.bg-boxes,
  stroke: (left: 3pt + colors.accent),
  inset: (x: 1.2em, y: 1em),
  above: 1.8em,
  below: 1.8em,
  breakable: breakable,
  {
    set align(left)
    set text(number-width: "tabular")
    body
  },
)

// Table shared by the overviews of votes and to-dos

#let overview-table(columns: (), header: (), ..cells) = {
  set text(number-width: "tabular")
  table(
    columns: columns,
    stroke: none,
    align: left,
    table.header(..header.map(strong)),
    table.hline(),
    ..cells,
  )
}

// Votes

#let vote(caption, yes, no, abstention) = {
  show figure.where(kind: "vote"): it => panel(breakable: false, {
    strong(it.caption)
    [#metadata((caption: caption, yes: yes, no: no, abstention: abstention)) <vote-item>]
    it.body
  })
  figure(
    table(
      columns: (1fr, 1fr, 1fr),
      stroke: none,
      inset: (_, y) => (
        top: if y > 0 { 0.7em } else { 0pt },
        bottom: if y == 0 { 0.7em } else { 0pt },
      ),
      table.header(..(tr("yes"), tr("no"), tr("abstention")).map(label => text(fill: colors.muted, label))),
      table.hline(stroke: row-line),
      [*#yes*], [*#no*], [*#abstention*],
    ),
    caption: caption,
    kind: "vote",
    supplement: tr("vote"),
  )
}

#let vote-list() = context overview-table(
  columns: (auto, 1fr, auto, auto, auto, auto),
  header: ("number", "vote", "yes", "no", "abstention", "page").map(t),
  ..query(<vote-item>).map(item => {
    let vote = item.value
    let target = item.location()
    (
      counter(figure.where(kind: "vote")).at(target).first(),
      link(target, vote.caption),
      vote.yes,
      vote.no,
      vote.abstention,
      link(target, str(counter(page).at(target).first())),
    ).map(cell => [#cell])
  }).flatten(),
)

#let vote-page() = {
  overview-break()
  heading(numbering: none, outlined: false, tr("votes"))
  vote-list()
}

// Todos

#let todo-columns = (7.5em, 1fr, 2.5fr)

#let todo-entry(
  due: datetime.today(),
  assignee: "",
  todo-text: "Do This!",
) = (due: due, assignee: assignee, todo-text: todo-text)

#let todos(..items) = {
  let entries = items.pos().map(item => todo-entry(..item))

  panel(grid(
    columns: todo-columns,
    column-gutter: 1em,
    inset: (_, y) => (
      top: if y > 0 { 0.7em } else { 0pt },
      bottom: if y < entries.len() - 1 { 0.7em } else { 0pt },
    ),
    align: left + horizon,
    ..range(1, entries.len()).map(y => grid.hline(y: y, stroke: row-line)),
    ..entries.map(entry => (format-date(entry.due, short: true), entry.assignee, entry.todo-text)).flatten(),
  ))

  for entry in entries {
    [#metadata((due: entry.due, assignee: entry.assignee, text: entry.todo-text)) <todo-item>]
  }
}

#let todo(..fields) = todos(todo-entry(..fields))

#let todo-list() = context overview-table(
  columns: todo-columns,
  header: ("due", "assignee", "todo").map(t),
  ..query(<todo-item>).map(item => (format-date(item.value.due, short: true), item.value.assignee, item.value.text)).flatten(),
)

#let todo-page() = {
  overview-break()
  heading(numbering: none, outlined: false, tr("todos"))
  todo-list()
}
