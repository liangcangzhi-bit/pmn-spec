# PMN Localization Specification (v1)

This document defines how PMN (Password Manager Notation) handles localized labels and headers.

PMN v1 is designed to be human-readable for end users. Therefore, field labels and headers are localized
according to the exporting application's UI language.

---

## 1. Scope

This document covers:

- Localized field labels (e.g., `name`, `password`, `category`)
- Localized header strings (e.g., backup title and creation date line)
- Recommended import behavior regarding localization

This document does NOT define the PMN core grammar itself. See `pmn-v1.md` for the primary specification.

---

## 2. Terms

- **Label**: the localized field name used in a field line (e.g., `名前`, `password`).
- **Canonical Field Key**: the internal normalized key used by implementations (e.g., `name`, `id`, `memo`).
- **Locale**: the exporting application's language setting at the time of export.

---

## 3. Localized Labels in PMN v1

PMN v1 field lines use a localized label:

```text
・<LABEL>：<VALUE>
```

Where `<LABEL>` is localized (e.g., Japanese or English).

---

## 3.1 Reference label sets

The reference implementation uses the following localized strings.

### English labels

- name
- id
- password
- mail
- memo
- category

### Japanese labels

- 名前
- ID
- パスワード
- メール
- メモ
- カテゴリー

Implementations MAY support additional languages by providing the corresponding label mappings.

---

## 4. Header Localization

PMN v1 includes a localized header block. The header is informational and is ignored by the reference importer.

### Example (Japanese)

```text
★<APP_NAME>　バックアップ★
　　　作成日時：2026-01-03 21:37:39
```

### Example (English)

```text
★<APP_NAME> Backup★
   Creation date:2026-01-03 21:37:39
```

Implementations SHOULD NOT rely on header text for parsing records.

---

## 5. Import Expectations (PMN v1)

### 5.1 Same-locale expectation

PMN v1 assumes export and import occur under the same locale (language environment).
Mixed-language PMN files are not formally supported in v1.

---

### 5.2 Recommended importer behavior

Importers SHOULD be tolerant:

- Unknown labels SHOULD be ignored (forward compatibility).
- Header lines SHOULD be ignored.
- Record parsing MUST rely on field line syntax and parsing semantics, not the header language.

---

## 6. Mixed-Locale Files (Out of Scope for v1)

A PMN file may contain a mixture of languages (e.g., user-edited files).

PMN v1 does not guarantee successful import in such cases as part of the specification.

However, implementations MAY attempt to recover records using best-effort parsing strategies.
Such behavior is considered implementation-dependent and does not violate the PMN v1 specification.

Future versions may introduce canonical label modes or file-level locale/version markers
to support strict and mixed-locale parsing in a standardized manner.

---

## 7. Security Note

Localized labels do not provide security. PMN values may contain sensitive credentials.
Implementations should consider encryption-at-rest and secure sharing guidance separately.

---

## 8. Reference Mapping Table (Canonical Keys)

The following canonical keys are used by the reference implementation:

- name
- id
- password
- mail
- memo
- category