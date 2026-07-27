# archives/

Immutable **snapshots** of retrieved materials (PDF/HTML) for reproducibility. Prefer write-once; do not silently overwrite.

## What belongs

- Byte-stable copies of opinions, AOs, CRS reports, FEC pages
- Optional `SHA256SUMS` or per-file `.sha256`
- `ACCESS_LOG.md` entries (URL, UTC time, tool/browser)

## Source-quality requirements

- Archive the official file when available.
- If only HTML exists, save complete page + note dynamic content risk.
- Do not archive materials in violation of license/ToS; government works preferred.

## File-naming

Match sibling folders but prefix with retrieval date and keep forever:

`2026-07-27__scotus__08-205.pdf`
`2026-07-27__fec__ao-2010-09.pdf`

If a new version appears, add a **new** dated file; never replace quietly.

## Copyright / quotation

Archives support verification; they are not a license to republish entire works in product.

## Verification

Checksum on write and on later `verified` promotion. Broken links without archives block verification.

## Canonical vs research aid

**Canonical archive of evidence.** Working copies may also sit in `primary/` etc.; if both exist, archives are the checksummed record of what was reviewed on a date.
