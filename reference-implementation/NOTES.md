# Reference Implementation Notes

This directory contains reference implementations of PMN (Password Manager Notation) serialization
and deserialization logic.

The purpose of these implementations is to demonstrate how PMN v1 files can be generated and parsed.
They are not the only valid implementations and should not be considered normative.

---

## Scope

The reference implementation demonstrates:

- PMN record serialization (export)
- PMN record deserialization (import)
- Field mapping from localized labels to canonical keys
- Best-effort recovery behavior

---

## Non-goals

The reference implementation does NOT aim to:

- Provide a complete production-ready password manager
- Enforce strict schema validation
- Guarantee recovery from all malformed PMN files

---

## Compatibility Policy

The reference implementation follows PMN v1 specification rules.

It MAY attempt to recover records from malformed or user-edited PMN files using best-effort strategies.
Such behavior is implementation-dependent and does not change PMN specification guarantees.

---

## Localization

The reference implementation supports localized labels as defined in `spec/localization.md`.
Label mappings are implementation-specific and may be extended.

---

## Forward Compatibility

Unknown fields are ignored by default.
This allows PMN files containing future extension fields to be partially imported without breaking.

---

## Warning

PMN files may contain sensitive information.
These reference implementations do not provide encryption, access control, or secure storage mechanisms.
Security handling must be implemented separately by applications.

---

## Purpose

This reference implementation exists to:

- Validate PMN grammar
- Demonstrate parsing semantics
- Serve as a starting point for other implementations
- Support PMN specification evolution