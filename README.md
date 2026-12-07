# CX Document Packages

## Introduction

A set of LaTeX document classes and packages for CX project documentation.

### Scope

This repository hosts the source files and examples for the CX project
documentation LaTeX packages and document classes.

### Goal

The goal of this project is to provide a native set of premade LaTeX tools that
ensure a consistent style across all CX project documents.

## Structure

```tree
cxdocpkg
├── README.md
├── CONTRIBUTING.md
├── CHANGELOG.md
├── ROADMAP.md
├── LICENSE
├── LICENSES
│   ├── CC-BY-4.0.txt
│   ├── LPPL-1.3c.txt
│   └── MIT.txt
├── .github
│   ├── ISSUE_TEMPLATE/       issue forms
│   ├── pull_request_template.md
│   └── workflows/build.yml   CI: build the examples
├── Dockerfile                reference TeX toolchain
├── Makefile                  build the examples in Docker
├── examples
│   ├── Makefile              build the examples locally
│   └── cxdoc.tex
└── src
    ├── cxdoc
    │   └── cxdoc.cls
    └── cxtrace
        └── cxtrace.sty
```

## Usage

See the files in `examples` for complete usage examples.

### Document class `cxdoc`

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

#### Metadata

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

#### Cover and back cover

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

#### Fonts

The class does not load any font package, so each document chooses its own
fonts.

## Contribution

See the [contributing](CONTRIBUTING.md)

## Roadmap

Planned work and ideas are listed in the [roadmap](ROADMAP.md).

## Licensing

See the [license file](LICENSE)

## Contact

<carlosmadrid@gmail.com>
