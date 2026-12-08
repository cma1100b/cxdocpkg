<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Package `cxrev`: revision history

Records the revisions of a document and prints them in a table. It works
with any class; with `cxdoc`, it warns at the end of the compilation if the
last revision is not the `\docversion`.

```latex
\usepackage{cxrev}

% In the preamble or the document, oldest first
\revision{v0.1}{Draft for internal review}{2026-11-23}
\revision{v1.0}{First release}{2026-12-07}

\begin{document}
\makerevisions   % "Revision history" section with the table
```

See [`examples/cxdoc.tex`](../../examples/cxdoc.tex) for a complete
example.

## Commands

| Command                                   | Result                            |
| ----------------------------------------- | --------------------------------- |
| `\revision{<version>}{<changes>}{<date>}` | Adds a row to the table           |
| `\makerevisions`                          | Unnumbered section with the table |

The table can span several pages, but, like any `longtable`, it cannot be
used in two-column mode. The version, changes and date are free text.

## Labels

The labels can be redefined, e.g. to translate them:

| Command                | Default            |
| ---------------------- | ------------------ |
| `\revisionsname`       | `Revision history` |
| `\revisionversionname` | `Version`          |
| `\revisionchangesname` | `Changes`          |
| `\revisiondatename`    | `Date`             |
