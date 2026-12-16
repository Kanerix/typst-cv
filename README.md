# Typst CV

Kasper Jønsson's A4 CV uses the portfolio's Recursive typeface, blue and rust
accents, and numbered sections. All CV sources, fonts, build scripts and
exports live in this repository. The portfolio links to the
[latest CV release](https://github.com/Kanerix/typst-cv/releases/latest);
it does not compile or host the CV attachments.

## Versions

Both versions share the content in `src/` and the same aligned timeline:

- Modern: no portrait, a cool paper background and expressive headings.
  Exported as `cv.pdf` and `cv.svg`.
- Traditional: a portrait, white paper and upright headings. Exported as
  `cv-traditional.pdf` and `cv-traditional.svg`. The portrait is bundled from
  `src/pfp.webp`, a local copy of the website's `src/lib/images/pfp.webp`, and
  embedded in both exports.

The modern version is the default when compiling without a `variant` input.
The invisible review note is retained in both versions.

## Browser access

Download either version from the
[release page](https://github.com/Kanerix/typst-cv/releases/latest).

- PDF: embedded fonts, selectable text and clickable links. Readers do not
  need to install Recursive or Typst. Browsers without PDF viewing can
  download it instead.
- SVG: a standalone vector page with lettering drawn as paths. Browsers can
  display it without fonts, JavaScript or a PDF plug-in. It retains its
  appearance when opened locally or offline, but its lettering cannot be
  selected or read by a screen reader. Use PDF for accessible text.

The exports have no remote fonts, images or other rendering dependencies.
Following external links requires an internet connection. No document format
can guarantee support in every historical browser. The portfolio's HTML
resume is a readable alternative if a browser cannot display either format.

## Build

Install [Typst CLI 0.15.1](https://github.com/typst/typst/releases/tag/v0.15.1).
Run from this directory, `typst-cv/` when checked out beside the portfolio:

```sh
sh build.sh
```

The script writes all four exports to this directory. Generated attachments
are ignored by Git. Node.js and pnpm are not required for the CV build.

To build only one version or format, run the corresponding command:

```sh
typst compile --ignore-system-fonts --font-path fonts --input variant=modern src/cv.typ cv.pdf
typst compile --ignore-system-fonts --font-path fonts --input variant=modern src/cv.typ cv.svg
typst compile --ignore-system-fonts --font-path fonts --input variant=traditional src/cv.typ cv-traditional.pdf
typst compile --ignore-system-fonts --font-path fonts --input variant=traditional src/cv.typ cv-traditional.svg
```

The bundled `fonts/Recursive.ttf` is the Recursive variable font from
[Google Fonts](https://github.com/google/fonts/tree/99c71a05dd6b9e1224bd42d3ecef52ad91f72f65/ofl/recursive).
Its SIL Open Font Licence is in `fonts/OFL.txt`. Compilation ignores system
fonts to avoid differences between development machines and CI. The PDF
embeds font subsets, while the SVG stores glyph outlines.

## Editing

- `src/cv.typ`: page layout, heading, contact links and document metadata.
- `src/helpers.typ`: palette, labels and timeline entries.
- `src/summary.typ`: introduction.
- `src/jobs.typ`: experience and technologies.
- `src/education.typ`: education.

The bachelor description and topic labels use ITU's official
[Software Development programme overview](https://en.itu.dk/Programmes/BSc-Programmes/Software-Development).
They describe programme content, not a record of completed courses or chosen
electives.

The layout uses explicit gaps between the name and role, section headings,
entry titles, organisations, descriptions and technical labels. Technical
labels stay together when wrapping. Both versions use the same body text
size and keep each timeline entry on one page. The invisible review note is
positioned outside the content flow so it does not affect visible spacing.

Keep content and references aligned with the portfolio's resume, about and
contact pages. The PDF layout is A4. If added content creates multiple pages,
give SVG output a page-number pattern such as `cv-{p}.svg` and update the
release workflow's attachment paths.

## Publishing

In the `Kanerix/typst-cv` repository, `.github/workflows/pipeline.yaml` runs
when `VERSION` changes or through manual dispatch. It installs Typst 0.15.1,
runs `build.sh`, and attaches both versions in PDF and SVG to a GitHub release
named from `VERSION`. Use a new version number for each release.

GitHub runs this workflow only when it is at the CV repository's root, not
when nested inside the portfolio checkout. The portfolio deployment uses its
own workflow and does not depend on Typst. Creating local exports does not
publish a release; the CV changes must be pushed separately when ready.

## Licence

The template is licensed under [Apache 2.0](LICENSE). Bundled fonts retain
their own licences.
