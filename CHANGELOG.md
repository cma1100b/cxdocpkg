# cxdocpkg Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

## [v0.4.0] - 2026-12-23

### Changed

- cxtrace: **breaking change**. Requirements are defined apart from the
  document that prints them: the `requirement` environment only stores the
  ID, the fields (`\name`, `\type`, `\priority`, `\precedence`) and the
  description, and `\printrequirement`, `\printrequirements`,
  `\listofrequirements` and `\requirementstable` (a numbered table with a
  caption) print them. A printed requirement can be referenced
  with `\ref{<id>}`. The `rationale` and `verification` fields and the
  key-value interface are removed.

### Fixed

- `examples/Makefile` rebuilds the examples when a package or an included
  file changes, not only the class.

## [v0.3.0] - 2026-12-07

### Added

- cxrev: new package for the revision history. `\revision` records each
  revision and `\makerevisions` prints the table where it is called. With
  `cxdoc`, it warns if the last revision is not the `\docversion`.

### Changed

- The usage of each class and package is documented in its own README in
  `src/<name>/`; the main README links to them.
- CONTRIBUTING: releases reach `main` through a pull request from `dev`
  with a merge commit, which is tagged; `dev` keeps the linear history.

## [v0.2.0] - 2026-12-07

### Added

- cxdoc: `\makecover` inserts an optional cover page with the document
  metadata.
- cxdoc: `\contact{…}` sets optional contact details, shown at the end of
  the back cover. Lines can be split with `\\`.
- cxdoc: the PDF title and author metadata are taken from `\title` and
  `\author` (hyperref `pdfusetitle`).
- cxdoc: `\makecontact` typesets the contact details as normal,
  left-aligned text where it is called (e.g. at the end of a two-column
  document).
- cxdoc: in two-sided documents, `\makecover` adds a blank page after the
  cover, so page 1 is a right-hand page, and `\makebackcover` puts the
  back cover on a left-hand page.
- cxdoc: `\makebackcover[<text>]` adds a free text (e.g. a license or a
  legal notice) under the back cover metadata.
- cxdoc: `\makecover` warns if `\title`, `\docid` or `\docversion` is
  empty.
- README: usage section for `cxdoc`.
- CONTRIBUTING: Conventional Commits 1.0.0 is recommended for commit
  messages, with its mapping to changelog sections and version bumps.
- GitHub issue forms for bug reports and feature requests, and a pull
  request template with the code review checklist.
- `examples/Makefile`: `ENGINE=pdflatex|xelatex|lualatex`, `all-engines`,
  and `check`, which fails on LaTeX, package and class warnings in the logs.
- Docker image with the reference toolchain (TeX Live 2025). The root
  `Makefile` builds it and builds and checks the examples inside it.
- GitHub Actions workflow that builds and checks the examples in the Docker
  image with the three engines.

### Changed

- cxdoc: `\maketitle` is no longer redefined; it is the standard `article`
  command again. The former cover is now `\makecover`.
- cxdoc: project metadata (`\project`, `\docid`, `\docversion`, `\client`)
  starts empty instead of placeholder values, and empty values are not
  printed on the cover, header or back cover.
- cxdoc: the `plain` page style (used by `\maketitle`) now has the same
  header and footer as the rest of the document.
- cxdoc: the "Page X of Y" count in the footer is no longer a link.
- cxdoc: pages left blank by `\cleardoublepage` have no header or footer
  (`emptypage`).
- The examples are built by `examples/Makefile` into
  `examples/build/<engine>/`.
- The example uses the neutral `example-image` from `mwe` as logo.

### Removed

- cxdoc: the class no longer loads packages it does not use: fonts
  (`fontspec`, `unicode-math`, `libertine`, `inconsolata`), `inputenc`,
  `fontenc`, `titlesec`, `appendix`, `booktabs`, `xcolor`, `listings`,
  `subcaption`, `amsmath` and `pdfpages`. Documents that need them must
  load them.

### Fixed

- cxdoc: documents without `\title` or `\author` compile again; the footer
  and cover leave those fields empty.
- cxdoc: the footer title, the cover and the back cover date are no longer
  empty after `\maketitle`; the class keeps its own copy of the title,
  author and date.
- cxdoc: `\makecover` no longer fails when no `\logo` is given.
- cxdoc: the back cover is no longer counted in the "Page X of Y" total.
- cxdoc: the `oneside` and `10pt` options work; before, the class
  defaults (`twoside`, `11pt`) always took precedence.
- cxdoc: the rule under the cover title no longer overflows the margin.

## [v0.1.0] - 2026-11-23

Initial version

### Added

- README
- License information
- Preliminary document class and package
- Preliminary Example and Makefile
- Contributing
- Changelog
- .gitignore
- .editorconfig
