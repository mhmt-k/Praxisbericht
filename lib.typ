// (C) Muhammet Keser, 2026
//
// This template is based on hannes-thesis, available under:
//   https://codeberg.org/joknoll/hannes-thesis
//
// This template is licensed under the MIT License:
//
// Permission is hereby granted, free of charge, to any
// person obtaining a copy of this software and associated
// documentation files (the “Software”), to deal in the
// Software without restriction, including without
// limitation the rights to use, copy, modify, merge,
// publish, distribute, sublicense, and/or sell copies of
// the Software, and to permit persons to whom the Software
// is furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice
// shall be included in all copies or substantial portions of
// the Software.
//
// THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY
// KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE
// WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR
// PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS
// OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR
// OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR
// OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE
// SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE. 
//
// /!\ This notice must NOT be removed.

#let text-normal = 12pt
#let text-small = 9pt
#let text-sub = 15pt
#let text-subsub = 13pt
#let text-big = 18pt
#let text-huge = 18pt
#let text-title = 25pt

// === Colors ===
#let color-THAred = rgb(255, 3, 80)

#show link: set text(fill: color-THAred)
#show ref: set text(fill: color-THAred)

#let build-author-grid(
  authors,
  max-columns: 3,
  spacing: 1em,
  show-email-links: true,
) = {
  // Helper to render a single author entry
  let render-author(author) = {
    let name = author.at("name", default: "")
    let email = author.at("email", default: none)

    // Get additional fields excluding name and email
    let extra-fields = author
      .pairs()
      .filter(
        ((key, val)) => (
          key not in ("name", "email") and val != none and str(val) != ""
        ),
      )

    align(left)[
      // Name
      #if name != "" [
        #strong(name) \
      ]

      // Email
      #if email != none [
        #if show-email-links [
          #link("mailto:" + email, email) \
        ] else [
          #email \
        ]
      ]

      // Additional fields
      #for (key, val) in extra-fields [
        #val \
      ]
    ]
  }

  let num-cols = calc.min(authors.len(), max-columns)

  block(
    above: 10mm,
    grid(
      columns: (1fr,) * num-cols,
      gutter: spacing,
      ..authors.map(render-author)
    ),
  )
}

// A template for writing a report
// This function gets the whole document as its `body` and formats it
#let report(
  // The paper's title.
  title: [Title],
  // An optional subtitle
  subtitle: "",
  // An array of authors. For each author you can specify a required name and
  // email and optional arbitrary fields such as a department etc.
  authors: (),
  // The paper's abstract. Can be omitted if you don't have one.
  abstract: none,
  // An optional logo to use on the frontpage.
  logo: none,
  footer-logo: none,
  // The result of a call to the `bibliography` function or `none`.
  bibliography: none,
  /// Other settings
  lang: "en",
  outlines: (),
  toc: outline(),
  studienrichtung: "Technische Informatik (B.Engineering)",
  abgabedatum: "15.01.2027",
  pruefer: "Prof. Dr. Ulrich Hörmann",
  ausbildungsstelle: "Softwareentwicklung bei Tuxedo Computers GmbH",
  // Fonts
  font-heading: "libertinus serif",
  font-normal: "libertinus serif",
  date-format: "[day].[month].[year]",
  doc,
) = {
  assert(authors.len() > 0, message: "Authors array cannot be empty")

  set document(
    title: title,
    author: authors.first().name,
    date: datetime.today(),
  )

  // Page settings
  set page(
    header: [
      #block(below: .6em)[
        #title
        #h(1fr)
        #subtitle
      ]
      #line(length: 100%, stroke: 0.5pt)
    ],
    footer: [
      #grid(
        columns: (1fr, 1fr),
        rows: 100%,
        align: (left + horizon, right + horizon),
        if footer-logo != none { footer-logo } else { authors.map(a => a.name).join(", ") },
        context counter(page).display("1"),
      )
    ],
    numbering: "1",
  )

  // Text settings
  set heading(numbering: "1.1")
  show heading: set text(font: font-heading, weight: "bold")
  show heading: set block(below: 1.2em, above: 2.4em, sticky: true)
  show heading.where(level: 1): set text(size: text-big)
  show heading.where(level: 2): set text(size: text-sub)
  show heading.where(level: 3): set text(size: text-subsub)

  set text(lang: lang, font: font-normal, size: text-normal)
  set par(justify: true, leading: 0.8em, justification-limits: (
    spacing: (min: 66.67% + 0pt, max: 150% + 0pt),
    tracking: (min: -0.01em, max: 0.02em),
  ))

  show std.title: set block(below: 0mm)
  show std.title: set text(
    size: text-title,
    weight: "bold",
    font: font-heading,
  )

  show outline.entry.where(level: 1): it => {
    text(font: font-heading)[#strong(it)]
  }

  // Frontpage
  {
    set page(header: none, footer: none)
    set align(left)

    // Title and subtitle with logo
    align(right, logo)

    std.title()
    linebreak()
    text(subtitle, text-huge, weight: "semibold", font: font-heading, fill: color-THAred)

    set align(bottom)

    pad(y: 80pt)[  
      #text("Studienrichtung: ")
      #text(studienrichtung, weight: "bold")
      
      #box(height: 24pt)
      
      #build-author-grid(authors)

      #box(height: 36pt)

      #text("Ausbildungsstelle: " + ausbildungsstelle)
      
      #text("Prüfer*in: " + pruefer)
      
      #text("Abgabedatum: " + abgabedatum)
    ]
  }
  pagebreak()
  toc
  pagebreak()

  for outline in outlines [
    #outline
    #pagebreak()
  ]

  // Content
  doc

  // Bibliography
  if bibliography != none {
    pagebreak()
    bibliography
  }
}
