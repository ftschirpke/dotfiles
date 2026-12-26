#import "@preview/touying:0.8.1": *

#let tum-blue = rgb("#0065bd")
#let tum-darkblue = rgb("#003359")
#let tum-orange = rgb("#e37222")
#let tum-green = rgb("#a2ad00")
#let tum-ivory = rgb("#dad7cb")

#let latex-body-size = 11
#let latex-size(points) = points / latex-body-size * 1em

#let title-size = latex-size(24)
#let subtitle-size = latex-size(18)
#let section-size = latex-size(19)
#let slide-title-size = latex-size(15)
#let subheading-size = latex-size(12)
#let footer-size = latex-size(9)
#let caption-size = latex-size(8)

#let side-margin = 20mm
#let title-top-margin = 43.5mm
#let title-logo-top = 20mm
#let title-subtitle-gap = 8mm
#let logo-height = 10mm

#let logo(file) = image(file, height: logo-height)

#let short-title(info) = {
  let short = info.at("short-title", default: auto)
  if short == auto { info.title } else { short }
}

#let slide(title: auto, ..args) = touying-slide-wrapper(self => {
  let header(self) = grid(
    columns: (1fr, auto),
    column-gutter: 10mm,
    align: horizon,
    text(
      size: slide-title-size,
      if title == auto {
        utils.display-current-heading(level: 2, numbered: false)
      } else { title },
    ),
    logo("tum-logo.svg"),
  )
  let footer(self) = text(size: footer-size, grid(
    columns: (1fr, auto),
    strong(short-title(self.info)),
    context utils.slide-counter.display() + [ \/ ] + utils.last-slide-number,
  ))
  let self = utils.merge-dicts(self, config-page(header: header, footer: footer))
  touying-slide(self: self, ..args)
})

#let title-slide(..args) = touying-slide-wrapper(self => {
  let info = self.info + args.named()
  let self = utils.merge-dicts(
    self,
    config-common(freeze-slide-counter: true),
    config-page(
      header: none,
      footer: none,
      margin: (top: title-top-margin, bottom: side-margin, x: side-margin),
    ),
  )
  let details = ("author", "institution", "date")
    .map(key => (key, info.at(key, default: none)))
    .filter(((_, value)) => value not in (none, auto))
    .map(((key, value)) => if key == "date" and type(value) == datetime {
      (key, value.display("[day padding:none] [month repr:long] [year]"))
    } else { (key, value) })
  touying-slide(self: self, {
    place(top + right, dy: title-logo-top - title-top-margin, logo("tum-logo.svg"))
    block(spacing: 0pt, text(size: title-size, strong(info.title)))
    if info.at("subtitle", default: none) != none {
      v(title-subtitle-gap)
      block(spacing: 0pt, text(size: subtitle-size, strong(info.subtitle)))
    }
    v(1fr)
    for (key, value) in details {
      block(spacing: 0.8em, if key == "author" { strong(value) } else { value })
    }
  })
})

#let new-section-slide(level: 1, numbered: true, ..args) = touying-slide-wrapper(self => {
  let self = utils.merge-dicts(
    self,
    config-page(
      header: self => align(right, logo("tum-logo.svg")),
      footer: none,
    ),
  )
  touying-slide(self: self, align(horizon, text(
    size: section-size,
    utils.display-current-heading(level: level, numbered: numbered),
  )))
})

#let focus-slide(fill: auto, body) = touying-slide-wrapper(self => {
  let self = utils.merge-dicts(
    self,
    config-common(freeze-slide-counter: true),
    config-page(
      fill: if fill == auto { self.colors.primary } else { fill },
      header: self => align(right, logo("tum-logo-white.svg")),
      footer: none,
    ),
  )
  touying-slide(self: self, align(
    horizon,
    text(size: section-size, fill: self.colors.neutral-lightest, body),
  ))
})

#let tum-theme(
  aspect-ratio: "16-9",
  font: ("Nimbus Sans", "Liberation Sans"),
  font-size: 20pt,
  ..args,
  body,
) = {
  show: touying-slides.with(
    config-page(
      paper: "presentation-" + aspect-ratio,
      margin: (top: 30mm, bottom: 20mm, x: side-margin),
      header-ascent: 8mm,
      footer-descent: 8mm,
    ),
    config-common(
      slide-fn: slide,
      new-section-slide-fn: new-section-slide,
      zero-margin-header: false,
      zero-margin-footer: false,
      show-strong-with-alert: false,
    ),
    config-methods(
      init: (self: none, body) => {
        set text(size: font-size, font: font)
        show heading.where(level: 1): set heading(numbering: "1.")
        set list(marker: ([•], [▪]), body-indent: 0.6em)
        set enum(numbering: "1.a.")
        set footnote.entry(indent: 0pt, separator: line(length: 50.8mm, stroke: 0.6pt))
        show heading.where(level: 3): set text(size: subheading-size)
        show footnote.entry: set text(size: footer-size)
        show figure.caption: it => text(size: caption-size, {
          if it.numbering != none {
            strong(it.supplement + [ ] + context it.counter.display(it.numbering)) + [ ]
          }
          it.body
        })
        body
      },
      alert: utils.alert-with-primary-color,
    ),
    config-colors(
      primary: tum-blue,
      secondary: tum-orange,
      tertiary: tum-green,
      neutral-lightest: white,
      neutral-darkest: black,
    ),
    ..args,
  )
  body
}
