# cxdocpkg Roadmap

Ideas and planned work that are not scheduled yet, so they do not get lost.
Released and in-progress changes are tracked in the
[changelog](CHANGELOG.md).

Each item states the component it affects and its status:

- **Planned**: agreed, waiting for a release to be assigned.
- **Idea**: worth doing, still to be discussed or designed.

## Document class (`cxdoc`)

### Contact block without page style

- **Status**: Idea
- **Problem**: `\makebackcover` forces its own page, page style and
  position, so it breaks in `twocolumn` documents and is too much for short
  documents that only need the contact details at the end.
- **Proposal**: a helper (e.g. `\makecontact`) that typesets the same
  information as the back cover wherever it is called, with no page break,
  page style or positioning. `\makebackcover` can reuse it internally.

### Section heading style

- **Status**: Idea
- **Proposal**: a consistent heading style (e.g. with `titlesec`) matching
  the cover. Postponed until the cover design is defined.

## New packages

### `cxdraft`: drafting helpers

- **Status**: Idea
- **Proposal**: placeholders for unwritten content (e.g. `\placeholder{…}`,
  a visible "TODO" box) and an option that lists them as warnings in the
  compilation log. Useful for release candidates, not for final releases.

## Documentation

### Recommended font setup

- **Status**: Planned
- **Proposal**: the class does not load fonts; document in the README or in
  the examples a preamble snippet that sets Libertine and Inconsolata and
  works with pdfLaTeX, XeLaTeX and LuaLaTeX.

## Infrastructure

### Docker image for builds and CI/CD

- **Status**: Planned
- **Proposal**: an image with the reference TeX toolchain, used to build the
  examples with the three engines in CI.

### GitHub issue and pull request templates

- **Status**: Planned
- **Proposal**: `.github/ISSUE_TEMPLATE/` and
  `.github/pull_request_template.md`, the latter based on the code review
  checklist in [CONTRIBUTING.md](CONTRIBUTING.md).
