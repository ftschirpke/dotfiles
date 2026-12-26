#import "@preview/touying:0.8.1": *
#import "tum-theme.typ": *

#show: tum-theme.with(
  aspect-ratio: "16-9",
  config-info(
    title: [Example Presentation],
    subtitle: [Subtitle],
    short-title: [Example],
    author: [Friedrich Tschirpke],
    institution: [TUM School of Computation, Information and Technology],
    date: datetime.today(),
  ),
)

#title-slide()

= Slide Types

== Keywords

=== Say What, Not How
- express one domain only
  - tensors, stencils, queries
- e.g. SQL, Halide, PyTorch

=== The Compiler Knows the Domain
+ sees a matrix product
+ not three nested loops

== Table

#figure(
  caption: [Everything is a function],
  table(
    columns: (30%, 30%, 30%),
    stroke: (x, y) => if y == 0 { (bottom: 0.5pt + black) },
    align: (x, y) => if x == 0 { left } else { center },
    row-gutter: 3mm,
    table.header([], [*Dependency*], [*Example*]),
    [Functions], [value on value], [`sin(x)`],
    [Polymorphism], [value on type], [`max<T>(a, b)`],
    [Dependent types], [type on value], text(fill: tum-orange)[`array<T, n>`],
  ),
)

== Code

```cpp
struct student {
    std::string name;
    int year;
    double average_grade;
};
```

`sizeof(std::string) == 32` usually#footnote[64-bit CPU, libstdc++]

#focus-slide[Questions?]
