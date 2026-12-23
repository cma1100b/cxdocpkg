# cxdocpkg Roadmap

Ideas and planned work, so they do not get lost. Released and in-progress
changes are tracked in the [changelog](CHANGELOG.md).

Each item states the component it affects and its status:

- **Planned**: agreed; the target release is given when known.
- **Idea**: worth doing, still to be discussed or designed.

## Towards v1.0.0

The packages needed to write complete documents come next, one minor
release each:

| Release  | Content                                    |
| -------- | ------------------------------------------ |
| `v0.3.0` | `cxrev` (released)                         |
| `v0.4.0` | `cxtrace` (released)                       |

v1.0.0 Isn't ready, there are still some functionalities missing, and there
is a need for revising the versioning strategy of each pacakge.

## Document class (`cxdoc`)

### Section heading style

- **Status**: Idea
- **Proposal**: a consistent heading style (e.g. with `titlesec`) matching
  the cover. Postponed until the cover design is defined.

## Traceability (`cxtrace`)

### Other traceability items

- **Status**: Idea
- **Proposal**: the rest of the traceability tree, defined like the
  requirements (one file per item, printed by the document), each one
  linked to the requirements it covers:

  ```text
  Requirement <-1..*----0..*- Test case <-1----0..*- Test result
  Requirement <-1..*----0..*- Use case
  Requirement <-1..*----0..*- Analysis validation
  Requirement --0..*-> Requirement   (precedence, done in v0.4.0)
  ```

  Still to be designed: the fields of each item and how the links are
  printed.

### Requirement extras

- **Status**: Idea
- **Proposal**: filter `\printrequirements` and `\listofrequirements` (e.g.
  by type or priority), and a traceability matrix between requirements and
  the other items once they exist.

## New packages

### `cxdraft`: drafting helpers

- **Status**: Idea
- **Proposal**: placeholders for unwritten content (e.g. `\placeholder{…}`,
  a visible "TODO" box) and an option that lists them as warnings in the
  compilation log. Useful for release candidates, not for final releases.
