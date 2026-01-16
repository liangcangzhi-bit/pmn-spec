# PMN Specification Changelog

All notable changes to the PMN specification are documented in this file.

The format is inspired by "Keep a Changelog" and semantic versioning principles.

---

## [Unreleased]

- Planning v1.1 improvements:
  - Category absence handling
  - Forward-compatible extension fields
  - Improved best-effort parsing guidance

---

## [1.0] - 2026-01-03

### Added

- Initial PMN v1 grammar definition
- Localization specification
- Parsing semantics
- Sample PMN files (Japanese and English)
- Reference implementation notes

### Notes

PMN v1 defines a human-readable, localized, line-oriented password record notation.
It prioritizes usability, manual editability, and best-effort recoverability.

---

## Versioning Policy

- Patch versions (1.0.x): Editorial or documentation fixes only
- Minor versions (1.x): Backward-compatible behavior improvements
- Major versions (2.0): Breaking grammar or semantic changes