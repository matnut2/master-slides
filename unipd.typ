#import "@preview/polylux:0.4.0"
#import polylux: toolbox

#let unipd-palette = (
  main: rgb(155, 0, 20),
  gray: rgb(72, 79, 89),
  light-gray: rgb(237, 237, 238),
  font: "New Computer Modern Sans",
  header-logo: "MarchioBianco.png",
  title-background: "bg.svg",
  background-logo: "MarchioRosso.png",
  footer-wave: "bg_wave.svg",
)

#let palette-state = state("unipd-theme-palette", unipd-palette)
#let with-palette = f => context f(palette-state.at(here()))

#let unipd-author = state("unipd-author", none)
#let unipd-date = state("unipd-date", none)
#let unipd-progress-bar = state("unipd-progress-bar", true)

#let title-background = with-palette(palette => {
  place(image(palette.title-background, width: 100%, fit: "stretch"))
  place(
    bottom + right, dx:-2%, dy: -2%,
    image(palette.background-logo, height: 15%)
  )
})

#let unipd-theme(
  aspect-ratio: "16-9-extended",
  palette: unipd-palette,
  author: none,
  date: none,
  progress-bar: true,
  body,
) = {
  set page(margin: 0pt)
  set page(paper: "presentation-" + aspect-ratio) if aspect-ratio != "16-9-extended"
  set page(width: 1058.27pt, height: 595.28pt) if aspect-ratio == "16-9-extended"
  
  set text(font: palette.font, size: 24pt)
  show heading.where(level: 2): set text(fill: palette.main)
  show heading.where(level: 2): it => it + v(1em)
  set list(marker: text("•", fill: palette.main.darken(20%)))

  palette-state.update(palette)
  unipd-author.update(author)
  unipd-date.update(date)
  unipd-progress-bar.update(progress-bar)
  body
}

#let title-slide(
  title: none,
  subtitle: none,
  authors: none,
  date: none,
) = polylux.slide({
  // Background
  title-background

  // Normalize data
  if type(subtitle) == none {
    subtitle = ""
  }
  if type(authors) != array {
    authors = (authors,)
  }
  if type(date) == none {
    date = ""
  }

  // Feed footer with author and date
  if authors.at(0) != none { unipd-author.update(authors.join(", ")) }
  if date != none { unipd-date.update(date) }

  // Title, subtitle, author and date
  v(20%)
  align(
    center,
    box(inset: (x: 2em), text(size: 40pt, fill: white, title))
  )
  v(4%)
  align(
    center,
    box(inset: (x: 2em), text(size: 30pt, fill: white, subtitle))
  )
  v(5%)
  // TODO: Max 2 columns, last in a single column
  block(width: 100%, inset: (x: 2em), grid(
    rows: (auto,),
    columns: (1fr,) * authors.len(),
    column-gutter: 2em,
    ..authors.map(author => align(center, text(size: 30pt, fill: white, author)))
  ))
  place(bottom, dx: 7.5%, dy: -30%, text(size: 24pt, fill: white, date))
})

#let header = with-palette(palette => {
  place(rect(width: 100%, height: 12%, fill: palette.main))
  place(right, dx: -2%, dy: 1%, image(palette.header-logo, height: 10%))
  // Section name in header
  place(dx: 2%, dy: 4.5%, text(size: 34pt, fill: white, toolbox.current-section))
  // Progress bar
  place(top, context if unipd-progress-bar.get() {
    toolbox.progress-ratio(ratio => grid(
      rows: 4pt,
      columns: (ratio * 100%, 1fr),
      rect(width: 100%, height: 100%, fill: palette.main, stroke: none),
      rect(width: 100%, height: 100%, fill: palette.gray, stroke: none),
    ))
  })
})

#let footer = with-palette(palette => {
  place(bottom, image(palette.footer-wave, width: 100%))
  let cell(it) = align(center + horizon, text(size: 18pt, fill: white, it))
  place(bottom, grid(
    columns: (25%, 1fr, 15%, 10%),
    rows: (2em,),
    [],
    cell(context unipd-author.get()),
    cell(context unipd-date.get()),
    cell[#toolbox.slide-number ~/~ #toolbox.last-slide-number],
  ))
})

#let slide(title: none, body) = polylux.slide({
  header
  v(15%) // Space for header
  footer

  if title != none {
    v(7%)
    let title-text = with-palette(palette => text(palette.main, title))
    block(
      width: 100%, inset: (x: 4.5%, y: -.5em), breakable: false,
      outset: 0em,
      heading(level: 1, title-text)
    )
    v(.7em)
  }
  set text(size: 26pt)
  v(1fr)
  block(width: 100%, inset: (x: 2em), body)
  v(2fr)
})

#let new-section(title) = toolbox.register-section(title)

#let new-section-slide(title) = polylux.slide({
  new-section(title)
  
  header
  footer

  set align(center + horizon)
  let titletext = with-palette(palette => text(palette.main, title))
  heading(level: 2, titletext)
})

#let filled-slide(content) = polylux.slide(with-palette(palette => {
  set text(size: 44pt, fill: white)
  show: it => box(width: 100%, height: 100%, fill: palette.main, it)
  show: it => align(center + horizon, it)
  content
}))


#let (normal-block, alert-block, example-block) = {
  let make_block_fn(mk-header-color) = (title, body) => with-palette(palette => {
    show: it => align(center, it)
    show: it => box(width: 85%, it)
    let slot = box.with(width: 100%, outset: 0em, stroke: black,)
    stack(
      slot(
        inset: 0.5em, fill: mk-header-color(palette),
        align(left, heading(level: 3, text(fill: white, weight: "regular")[#title]))
      ),
      slot(
        inset: (x: 0.6em, y: 0.75em),
        fill: palette.light-gray, align(left, body)
      )
    )
  })

  (
    make_block_fn(palette => palette.gray),
    make_block_fn(palette => palette.main),
    make_block_fn(_ => rgb(0, 128, 0)),
  )
}

#let side-by-side(columns: none, gutter: 1fr, ..bodies) = toolbox.side-by-side(
  columns: columns,
  gutter: gutter,
  ..bodies.pos().map(b => align(center, b)),
)