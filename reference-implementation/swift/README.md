# PMN Swift Reference Implementation

This directory contains a Swift reference implementation of PMN (Password Manager Notation)
serialization and deserialization logic.

This implementation is provided for demonstration and specification validation purposes.

It is NOT intended to be the only valid implementation.

---

## Purpose

This Swift implementation exists to:

- Demonstrate PMN v1 serialization (export)
- Demonstrate PMN v1 deserialization (import)
- Validate PMN grammar and parsing semantics
- Serve as a starting point for other Swift implementations
- Provide concrete examples for the PMN specification

---

## Scope

This implementation covers:

- Record serialization into PMN text format
- Record deserialization from PMN text format
- Localized label mapping
- Best-effort parsing behavior

---

## Non-goals

This implementation does NOT aim to:

- Provide a complete password manager application
- Enforce strict schema validation
- Guarantee full recovery from all malformed PMN files
- Handle encryption or secure storage

---

## PMN Philosophy

PMN is designed as a human-readable, manually editable, and recoverable format.

Therefore, this implementation follows a **best-effort parsing philosophy**:

- Unknown fields are ignored
- Missing optional fields do not cause failure
- Header lines are ignored
- Records are recovered whenever possible

Strict validation is intentionally avoided.

---

## File Overview

| File | Description |
|------|------------|
| `Utilities_PMN.swift` | Serialization and deserialization logic |
| `Constants_PMN.swift` | PMN grammar and label constants |

---

## Localization

This implementation supports localized field labels as defined in:
```text
spec/localization.md
```
Labels are mapped to canonical internal keys.

---

## Forward Compatibility

Unknown fields are ignored by default.
This allows PMN files containing future extension fields to be partially imported.

---

## Version Compatibility

This implementation targets:

- PMN v1.0
- PMN v1.1 (planned behavior compatible)

Future PMN versions may require implementation updates.

---

## Security Notice

PMN files may contain sensitive information.

This reference implementation does NOT provide:

- Encryption
- Access control
- Secure file handling

Applications must implement appropriate security measures separately.

---

## License

This reference implementation follows the same license as the PMN specification repository.

---

## Final Note

This Swift implementation is a **reference**, not a mandate.

PMN encourages diverse implementations across languages and platforms,
as long as they follow the PMN specification.

---

## Relationship to the Specification

- Core grammar: `spec/pmn-v1.md`
- Localization rules: `spec/localization.md`
- Parsing philosophy: `spec/parsing.md`
- Versioning: `spec/versioning.md`

---

PMN is designed to be simple, tolerant, and human-friendly.

This implementation reflects that philosophy.