# Changelog

## v0.1.0 — 2026-12-13

- Retain digital A4/12pt/oneside; explicitly use openany and fixed 30/30/20/20 mm body margins.
- Correct continuous Arabic counting and bottom-right footer on ordinary and primary-section opening pages. Hide preliminary numbers; exclude cover and catalog sheet.
- Rebuild cover/title with institutional fields, 12pt format and visible city/year. Import official sheets without floats; introduce missing-file placeholders.
- Restore full five-level numbering; fix ToC, list labels, bookmarks and preliminary exclusions. Enable optional dedication when present.
- Apply local spacing/font to abstract, caption, long quotation, footnote and references. Correct global figure/table/quadro/listing counters, top captions, add source helper.
- Preserve legacy citation API and BibTeX, configure mixed-case citation and bold bibliography title via companion options database.
- Add optional exact-font, cover-logo and conventional-PDF switches; preserve existing default PDF/A generation intent.
- Add institutional-style appendix/annex commands, configurable bibliography and concentration field.
- Update example files only for formatting demonstration (heading hierarchy, caption order, table rules, source labels, keyword punctuation, alphabetic acronym list and epigraph attribution layout); bibliography data retained.
- Supply test fixture, generated PDFs, logs, automated checks, original class, diff and compliance/maintenance documents.
