# cxdocpkg Roadmap

Ideas and planned work that are not scheduled yet, so they do not get lost.
Released and in-progress changes are tracked in the
[changelog](CHANGELOG.md).

Each item states the component it affects and its status:

- **Planned**: agreed, waiting for a release to be assigned.
- **Idea**: worth doing, still to be discussed or designed.

## Document class (`cxdoc`)

### Section heading style

- **Status**: Idea
- **Proposal**: a consistent heading style (e.g. with `titlesec`) matching
  the cover. Postponed until the cover design is defined.

## New packages

### `cxrev`: revision history

- **Status**: Planned
- **Proposal**: `\revision{<version>}{<changes>}{<date>}` to record each
  revision and `\makerevisions` to print the table where the author wants
  it, with a warning when the last revision does not match `\docversion`.
  Used by almost every document, but it is a helper, not part of the page
  layout, so it lives in a package instead of the class.

### `cxdraft`: drafting helpers

- **Status**: Idea
- **Proposal**: placeholders for unwritten content (e.g. `\placeholder{…}`,
  a visible "TODO" box) and an option that lists them as warnings in the
  compilation log. Useful for release candidates, not for final releases.
