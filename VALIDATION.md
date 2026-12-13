# Validation report — v0.1.0

## Build results

| Fixture | Engine / bibliography | Result |
|---|---|---|
| main.tex (provided project, with documented example formatting edits) | pdfLaTeX + BibTeX + latexmk, PDF/A generation requested | PASS, 31 pages |
| test_ppgem.tex (Portuguese, conventional PDF, placeholder official sheets) | pdfLaTeX + BibTeX + latexmk | PASS, 24 pages |

Actual toolchain: pdfTeX 1.40.26, TeX Live 2025/dev/Debian; BibTeX 0.99d; latexmk 4.86. Key packages: newtxtext 1.744, geometry 5.9, titlesec 2.17, fancyhdr 5.2, pdfx 1.6.5f, abntex2cite 1.9.7, totalcount 1.0a. The actual build command is the README command with a local PATH shim to the installed `bibtex.original` executable. Both final latexmk runs exited 0. Final logs and BibTeX logs are included; intermediate auxiliary files are excluded from delivery.

## Diagnostics

- Main: pdfx reports conversion of color commands to RGB (context-dependent informational warning).
- Main: pdfTeX reports supplied `declaracao_defesa.pdf` has PDF 2.0 version while output accepts PDF 1.7. The sheet was retained intact and renders correctly, but formal PDF/A validation is **not established**. For final submission request a compatible official PDF or obtain an institutionally authorized version; do not alter signed documents casually.
- Test: final log has no LaTeX/package warnings or overfull/underfull boxes detected by the log scan. Both fixtures: no unresolved citation or reference warnings, no fatal errors, no overfull/underfull boxes in final logs, no BibTeX errors.
- Original archived log had float overflow, header-height and page-style diagnostics; those are absent from revised logs. The original archive PDF was 30 pages; the revised main is 31, due to front matter and reflow. No recto/verso blank pages were introduced.

## Visual and programmatic checks

Both PDFs were rendered to contact sheets, and representative pages inspected at larger scale. Reviewed cover/title, catalog/approval placeholders and supplied sheets, dedication/epigraph, abstracts, lists, ToC, first and later chapter openings, long quotation, body paragraphs, footnote, figure/table/quadro, code, algorithm, references, appendix and annex. Corrected a Portuguese cover conditional and custom-float bottom caption during visual regression review and rebuilt both fixtures. A4 and footer assertions passed on all pages in both documents; see `validation-checks.txt` and `validate_pdf.py`.

Main: physical pages 1–17 have no class-generated printed number; physical page 18 (first textual page) prints 16, and physical page 31 prints 29. Test: same first-textual-page count; last physical page 24 prints 22. All visible class-generated numbers align at x≈538.58pt from the left (20mm from right edge), baseline near 10mm from bottom. Geometry directly sets the 30mm top/left and 20mm bottom/right body margins; imported official sheets have their own layouts. All fixture pages contain text, and the ToC links and bookmarks point within the PDF. Metadata title/author present. Both PDFs contain extractable text and the supplied citation is rendered with mixed-case surname. Figure numbering remains sequential across test chapters. Test appendix and annex names appear in ToC/bookmarks and appendix cross-reference resolves to A.

## Coverage limitations

- `exactfont` and XeLaTeX/LuaLaTeX branches are not validated with Times New Roman, which is absent as an installed system font (embedded fonts in supplied PDFs do not constitute installed fonts). Default newtx is a substitute, not strict institutional font compliance.
- PDF/A generation option is not independently validated (e.g., with veraPDF); accessibility tagging is not implemented. No full NBR standard certification, exhaustive citation type test, multi-page approval import test, or programme-specific rule verification.
- The original project's source has placeholders for abstracts, title, author, official sheets, bibliography and conclusion. It is a template rather than a completed dissertation; do not treat those as substantive academic content. The class cannot certify the supplied official sheets or factual reference data.
- The official 72-page guide was accessed via the web, with selected page renderings and text passages. Direct full PDF retrieval in the build container failed, and an exhaustive page-by-page review was not completed. Uploading the full PDF would enable a complete second audit. The compliance matrix is provisional where marked.
