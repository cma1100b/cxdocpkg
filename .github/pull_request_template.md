<!-- SPDX-License-Identifier: MIT -->
<!--
Before opening the pull request:
- Target the `dev` branch.
- Use a Conventional Commits style title, e.g. `feat(cxdoc): add \contact`.
- See CONTRIBUTING.md for the full guide.
-->

## Description

<!-- What does this change do, and why? -->

Closes #

## Code review checklist

- [ ] **Builds cleanly**: `make` (or `make all-engines check` in
      `examples/`) succeeds with no errors and no new warnings (including
      overfull/underfull boxes and undefined references). The PDF output
      was checked visually.
- [ ] **Readable**: follows `.editorconfig`; sections and non-obvious macros
      are commented; names are meaningful.
- [ ] **Safe**: no `\write18` or `--shell-escape` requirements; no reading or
      writing files other than the document's own auxiliary files; no network
      access.
- [ ] **Namespaced**: internal macros use the package prefix and `@`; kernel
      or third-party commands are not redefined globally unless documented
      and guarded.
- [ ] **Backwards compatible**: existing documents and options keep working,
      or the breaking change is documented and comes with a MAJOR version
      bump.
- [ ] **Dependencies**: any new `\RequirePackage` is justified and available
      in a standard TeX Live installation.
- [ ] **Single responsibility**: the change belongs to the component it
      touches (`cxdoc` for layout and style, `cxrev` for the revision
      history, `cxtrace` for traceability items).
- [ ] **Documented**: the package `README.md` and `examples/` are updated
      for user-facing changes.
- [ ] **Licensed**: SPDX identifiers are correct; new `.cls`/`.sty` files
      include the copyright and maintainer blocks.
- [ ] **Versioned**: the `\Provides…` date and version are updated if
      behaviour changed.
- [ ] **Clean history**: the branch is rebased on `dev`, history is linear
      and commit messages describe the changes.
