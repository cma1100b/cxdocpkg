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
│   ├── cxdoc.tex
│   ├── cxtrace.tex
│   └── reqs/                 requirements used by cxtrace.tex
└── src
    ├── cxdoc
    │   ├── README.md         usage of the class
    │   └── cxdoc.cls
    ├── cxrev
    │   ├── README.md
    │   └── cxrev.sty
    └── cxtrace
        ├── README.md
        └── cxtrace.sty
```

## Usage

Each class and package has its own README with its usage:

| Component                               | Description                       |
| --------------------------------------- | --------------------------------- |
| [`cxdoc`](src/cxdoc/README.md)          | Document class: layout and covers |
| [`cxrev`](src/cxrev/README.md)          | Revision history                  |
| [`cxtrace`](src/cxtrace/README.md)      | Traceability items: requirements  |

See the files in `examples` for complete usage examples.

## Contribution

See the [contributing](CONTRIBUTING.md)

## Roadmap

Planned work and ideas are listed in the [roadmap](ROADMAP.md).

## Licensing

See the [license file](LICENSE)

## Contact

<carlosmadrid@gmail.com>
