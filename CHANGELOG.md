# cxdocpkg Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Fixed

- cxdoc: the footer title, the cover and the back cover date are no longer
  empty after `\maketitle`; the class keeps its own copy of the title,
  author and date.
- cxdoc: `\makecover` no longer fails when no `\logo` is given.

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
