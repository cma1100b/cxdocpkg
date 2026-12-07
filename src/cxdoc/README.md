<!-- SPDX-License-Identifier: CC-BY-4.0 -->

# Document class `cxdoc`

`cxdoc` extends the standard `article` class (A4, 11pt, two-sided by
default) with a common page layout, header and footer, and optional cover
and back cover helpers. It does not redefine standard commands, so
`\maketitle`, `abstract`, `\tableofcontents`, etc. work as in `article`.
Unknown class options are passed to `article`:

```latex
\documentclass{cxdoc}            % defaults
\documentclass[titlepage]{cxdoc} % \maketitle on its own page
\documentclass[oneside]{cxdoc}   % one-sided layout
```

See [`examples/cxdoc.tex`](../../examples/cxdoc.tex) for a complete
example.

## Metadata

Every field is optional; empty fields are not printed.

| Command            | Used in                          |
| ------------------ | -------------------------------- |
| `\title{…}`        | Cover, footer, PDF metadata      |
| `\author{…}`       | Cover, PDF metadata              |
| `\date{…}`         | Cover, back cover                |
| `\project{…}`      | Cover, header, back cover        |
| `\docid{…}`        | Cover, header, back cover        |
| `\docversion{…}`   | Cover, header, back cover        |
| `\client{…}`       | Cover, back cover                |
| `\logo{<file>}`    | Cover                            |
| `\contact{…}`      | Back cover, `\makecontact`       |

`\title`, `\author` and `\date` are the standard commands; the class keeps
a copy of their values, so they are still available after `\maketitle`.

## Cover and back cover

| Command                  | Result                                        |
| ------------------------ | --------------------------------------------- |
| `\makecover`             | Cover page, without header or footer          |
| `\maketitle`             | Standard `article` title                      |
| `\makebackcover[<text>]` | Back cover page: metadata and optional text   |
| `\makecontact`           | Contact details as normal text, in place      |

In two-sided documents (the default), `\makecover` adds a blank page after
the cover, so page 1 is a right-hand page, and the back cover always goes
on a left-hand page. The back cover is not counted in the footer page total.
`\makecover` warns (it is not an error) if `\title`, `\docid` or
`\docversion` is empty.

Combine them as needed:

| Wanted                                | How                                  |
| ------------------------------------- | ------------------------------------ |
| Cover and title on the first page     | `\makecover` + `\maketitle`          |
| Cover and a separate title page       | `titlepage` option + both commands   |
| No cover                              | `\maketitle` only                    |
| Short or two-column document          | `\makecontact` at the end            |

## Fonts

The class does not load any font package, so each document chooses its own
fonts.
