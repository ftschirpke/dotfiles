---
name: typst-talk-slides
description: Create Typst slides for a talk in my low-text, figure-focused style.
---

# Typst talk slides (low-text, figure-focused)

Write slides for research talks (compilers, MimIR, GPU programming, HPC audiences) as Typst source using touying.
The speaker carries the explanation; the slide carries one figure, one table, one listing, or a few keywords.

## What to deliver

- **Typst code only.** Create a single Typst document if possible with one `== Title` slide (or the few asked for).
  No PDF, no rendered image. Places where figures could be useful, enter placeholders and describe what I could place.
- **Calculate 1min per slide.** When having a time target, go for 1-2min per slide.
- **Bare minimum.** If a draft has helper functions, custom colours, footers, captions, or verdict lines, cut them.
  Prefer 10-25 lines per slide.
- **Say what you did not verify.** If you could not compile against their touying setup
  (packages are often not downloadable in a sandbox), say so in one line and flag estimated column widths.

## Content rules

- **One idea per slide.** Explain the concept, do not pitch the project. If asked to explain X, the slide is about X,
  not about why MimIR is good at X.
- **Text is keywords, not sentences.** No full-sentence bullets, no paragraphs. At most one short takeaway line under a
  table or figure, and only if it carries the point the table sets up.
- **Figure first.** If a diagram, table, or listing can make the point, use it and drop the bullets. Reference figures
  as `image("figures/<section>/<name>.drawio.pdf")`; if the figure does not exist yet, leave the `image(...)` call with
  a plausible path and tell the user what it should show.
- **Use what the audience already knows.** For an HPC or systems audience, anchor new concepts in C++, CUDA, Fortran, or
  MPI examples (e.g. `vector<T>`, `array<T, n>`, templates) rather than type-theory notation. Say what is and is not
  possible in the familiar language.
- **Classical names and examples.** Prefer the textbook term and the canonical example (Functions / Polymorphism /
  Type constructors / Dependent types; `sin(x)`, `max<T>`, `vector<T>`) over invented labels or contrived snippets.
- **Plain wording for takeaway lines.** Prefer "all four are just functions" over jargon ("the same λ") or vague words
  ("paradigm").
- **Headings can have no bullets.** A `===` heading with no bullets is fine as it is rendered as a higher-level bullet.

## Slide patterns

Slides are `== Title` under touying. Use these four shapes.

### Figure slide

```typst
== DSL Compiler Pipeline

#figure(
  numbering: none,
  image("figures/background/dsl-compl-pipeline.drawio.pdf", width: 50%),
)
```

### Keyword slide

Three or fewer `===` groups, at most three short bullets each.

```typst
== Domain-Specific Languages

=== Say What, Not How
- express one domain only: tensors, stencils, queries
- e.g. SQL, Halide, Devito, PyTorch

=== The Compiler Knows the Domain
- sees a matrix product, not three nested loops

=== But Every DSL Needs a Compiler
```

### Comparison / concept table

Empty top-left cell, bold header row, one rule under the header, first column left-aligned, rest centred.
Four to six rows, cells of a few words.
Use an existing deck colour (e.g. `better-red`) for the one cell that is the point.

```typst
== Calculus of Constructions

#[
  #show table.cell.where(y: 0): strong
  #set table(
    stroke: (x, y) => if y == 0 { (bottom: 0.5pt + black) },
    align: (x, y) => if x == 0 { left } else { center },
  )
  #figure(
    numbering: none,
    table(
      row-gutter: 3mm,
      columns: (26%, 24%, 25%, 25%),
      [], [Dependency], [Example], [C++],
      [Functions], [value on value], [`sin(x)`], [functions],
      [Polymorphism], [value on type], [`max<T>(a, b)`], [templates],
      [Type constructors], [type on type], [`vector<T>`], [templates],
      [Dependent types], [type on value], [`array<T, n>`], [#text(fill: better-red)[only constant `n`]],
    ),
  )
]

Calculus of Constructions: all four are just functions, even when `n` is a runtime value.
```

### Listing slide

Real code goes through the deck's `listing` helper (from `scripts.typ`) with codly; use `codly(highlights: ...)`
with the deck's named colours to point at parts of a signature. Keep a listing to what fits at the deck's raw size
(about 15 lines, about 75 columns at 15pt); cut or elide with `...` rather than shrinking the font.

```typst
== GPU-MimIR: Kernels

#listing(
  (
    ```Mim
    con kernel (m1: %gpu.GlobalM, block_id: Idx 256, thread_id: Idx 1024,
                data: %gpu.GlobalPtr «1024; I32», return: Cn [%gpu.GlobalM]) = ...
    ```,
  ),
  [],
  "",
)
```

## Pseudo-code: lovelace

For algorithms (not real Mim/CUDA/C++ code), use lovelace instead of a raw listing.
Check https://typst.app/universe/package/lovelace/ for the current version before writing the import;
0.3.1 was current in December 2026.

```typst
#import "@preview/lovelace:0.3.1": *

== Tiled Matrix Multiplication

#pseudocode-list[
  + *for each* tile $(i, j)$ *in parallel*
    + load tile of $A$ and $B$ into shared memory
    + *for* $k$ *in* tile
      + accumulate $A_(i k) dot B_(k j)$
    + *end*
  + *end*
]
```

- Each `+` item is one line; nesting indents. Lovelace has no keyword commands, so write keywords as `*while*`, `*if* ... *then*`, `*end*`.
- Keep it to about eight lines. Use maths and plain words, not language syntax.
- For options (line numbers, titles, line labels) read the lovelace manual rather than guessing parameter names.
- If a codly `show` rule or the deck's raw styling interferes, keep the pseudo-code outside `listing(...)`.

## Reveals

- Bullets: `#pause` between items.
- Tables and grids: `#pause` is unreliable inside layout containers. Wrap cells in `uncover`, which keeps the space reserved:

```typst
#let row(n, ..cells) = cells.pos().map(c => uncover(str(n) + "-", c))
// in the table:  ..row(2, [Polymorphism], [value on type], [`max<T>(a, b)`], [templates]),
```

- If subslides are not generated, wrap the slide in `#slide(repeat: n)[...]`.
- Add reveals only when asked or when a table is built up row by row in the talk.

## Theming

### Colors

Try to use the colorblind-friendy colors:
```typst
#let better-red = rgb("#D81B60")
#let better-blue = rgb("#1E88E5")
#let better-yellow = rgb("#FFC107")
#let better-green = rgb("#004D40")
```

### Templates

Ask me if the work is for TUM or representing it, use the TUM slide template
in the `tum-template` directory here including the following files:
`presentation.typ`, `tum-logo-white.svg`, `tum-logo.svg`, `tum-theme.typ`.
With the TUM template, use `tum-blue` instead of `better-blue`, and the other `better-...` colors for figures and
highlighted table cells. Do not combine `tum-green` and `tum-orange`. Use `better-yellow` only as a fill, never for text.

Otherwise, look at the following defaults from one of my talks and
adjust/change them accordingly. Keep updating the package versions though.
```typst
#import "@preview/touying:0.7.4": *
#import themes.metropolis: * // TODO: consider changing the theme

#import "@preview/codly:1.3.0": codly, codly-init
#import "scripts.typ": auth-cite, auth-only-cite, auth-only-cite-wo, listing

#show: codly-init.with()
#codly(
  zebra-fill: none,
  display-icon: false,
  stroke: 0pt + black,
)

#import "@preview/numbly:0.1.0": numbly

#show raw: set text(font: "JetBrainsMono NF", size: 15pt)

#show: metropolis-theme.with(
  aspect-ratio: "16-9",
  // footer: self => self.info.title + ": " + self.info.subtitle,
  footer: self => self.info.title + " by " + self.info.author,
  config-info(
    title: [ABC],
    subtitle: [DEF],
    author: [Friedrich Tschirpke],
    date: [GHI],
    institution: [JKL],
    contact: [MNO],
  ),
  config-colors(
    // TODO: when changing theme, change colors
    primary: rgb("#eb811b"),
    primary-light: rgb("#d6c6b7"),
    secondary: rgb("#23373b"),
    neutral-lightest: rgb("#ffffff"),
    neutral-dark: rgb("#23373b"),
    neutral-darkest: rgb("#23373b"),
  ),
)
```

The theme changes often. Write slides so a theme swap touches only the preamble.

- Never hardcode colours, fonts, or sizes in a slide. Use the deck's named colours
  (`better-red`, `better-blue`, `better-yellow`, `better-green`) and theme colours; if a new colour is needed,
  propose adding a named `#let` to the preamble.
- Prefer `#strong[content]` and italic etc. for highlighting text - the `better-...` colors are for figures
- Do not depend on theme-specific functions inside slides (e.g. metropolis-only helpers).
  Stick to `== Title`, `===`, `#figure`, `table`, `#pause`, `uncover`, `#slide`.
- Size with percentages (`width: 60%`, `columns: (30%, 35%, 35%)`), not absolute lengths, so layouts survive a change
  of margins or aspect ratio.
- When asked to change the theme, edit only the `#import themes.<name>: *` line, the `#show: <name>-theme.with(...)`
  block, and `config-colors(...)`. Check the touying docs for the target theme's parameters and current version;
  do not assume the metropolis options carry over.
- Local overrides (e.g. `#show raw: set text(size: 13pt)` to fit a table) go inside the slide's `#[ ... ]` scope,
  never globally.

## Working with the user

- Start from the smallest version that makes the point; the user asks for cuts far more often than additions.
- When asked about wording, give one recommendation with a one-line reason and the alternative, not a list of options.
- When explaining a concept for a slide, give: a one-sentence definition, the contrast that makes it land for this
  audience, examples they know, then the slide snippet.
- British/European academic context; keep tone factual, no marketing language on slides.

## Script common styles

Copy the following styles for code listings and citations, or adjust them slightly according to your needs:

```typst
// Code Listings
// - group one or more code blocks in a simple box
// - wrapped in a figure with caption and label
#let listing(code_blocks, caption, code_label, offset: 0pt) = context {
  let count = 0
  let result = []
  for block in code_blocks {
    if count != 0 {
      result += [
        #v(-10pt + offset)
        #line(
          length: 100%,
          stroke: 0.5pt + black,
        )
        #v(-10pt + offset)
      ]
    }
    result += block
    count += 1
  }
  [
    #figure(
      numbering: if code_label == "" { none } else { "1" },
      {
        show text: it => text(font: "JetBrainsMono NF", it)
        set raw(theme: none)
        box(
          result,
          stroke: 0.5pt + black,
          inset: 2pt,
          radius: 3pt,
        )
      },
      caption: caption,
      kind: raw,
    ) #if code_label != "" { label(code_label) }
  ]
}

#let auth-cite(label) = {
  show regex("[A-Z]. "): none
  show regex(", .*"): none
  [#cite(label, form: "prose") et al.~#cite(label)]
}

#let auth-only-cite(label) = {
  show regex("[A-Z]. "): none
  show regex(", .*"): none
  [#cite(label, form: "prose") et al. ]
}

#let auth-only-cite-wo(label) = {
  show regex("[A-Z]. "): none
  show regex(", .*"): none
  [#cite(label, form: "prose")]
}

```
