// Short protocols use a compact layout: the agenda goes on the cover, and the
// overviews follow the text without page breaks.
//
// Only the pages of the text itself are counted. Their number doesn't depend
// on the chosen layout, so the decision can't flip back and forth.

#let compact-setting = state("naju-compact", auto)
#let max-compact-pages = 3

// An empty block, so that the marker stays on the page where the text ends.
#let marker(label) = block(height: 0pt, above: 0pt, below: 0pt, [#metadata(none) #label])
#let text-start = [#metadata(none) <naju-text-start>]
#let text-end = marker(<naju-text-end>)

// Needs context.
#let is-compact() = {
  let setting = compact-setting.final()
  if setting != auto { return setting }
  let start = query(<naju-text-start>)
  let end = query(<naju-text-end>)
  if start.len() == 0 or end.len() == 0 { return true }
  let pages = end.first().location().page() - start.first().location().page() + 1
  pages <= max-compact-pages
}

#let overview-break() = {
  text-end
  context if not is-compact() { pagebreak() }
}
