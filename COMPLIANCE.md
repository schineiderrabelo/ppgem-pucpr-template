# PUCPR compliance audit — 2026 guide

Source: [SIBI/PUCPR, Guia para normalização de trabalhos acadêmicos, 2026](https://archivum.grupomarista.org.br/pergamumweb/download/280858A8-A8EF-4D8A-A0FC-D769DFCD307E.pdf). Page numbers are printed guide pages. The official guide was accessible through web extraction and selected page images; direct PDF download in the build container failed. The entire contents outline and selected portions across the guide were consulted; exhaustive line-by-line review and independent access to the referenced NBR/IBGE standards are not established. Therefore this is a scoped audit, not certification. M = mandatory within guide; R = recommendation; O = optional; C = conditional; U = user override. Status refers to original class, with correction/remaining issue in last column.

| Requirement | Guide | Original implementation | Status | Correction / remaining issue |
|---|---|---|---|---|
| A4 (M) | 2.1 p7 | book A4, geometry A4 | Compliant | Retain. |
| One-sided or duplex (M alternatives) | 2.1 p7 | oneside | Compliant | Explicit openany, no recto blanks. |
| Margins 30 mm top/left; 20 mm bottom/right (M) | 2.1 p7 | top 20 mm includehead, headsep mutated; cover 15/20 mm | Partially compliant | Set body margins directly; fixed cover geometry. Imported institutional PDFs have their own formatting. |
| Black text; illustration color allowed (M) | 2.1 p7 | black links, colorful code | Partial | Monochrome listing default; original colored style still available. |
| Times New Roman or Arial (M) | 2.2 p7 | newtx, not actual TNR | Partial | Retain tested pdfLaTeX fallback; exact font option requires locally installed fonts and Unicode engine, untested here. |
| Main 12 pt (M) | 2.2 p7 | 12pt book, oversized cover | Partial | 12pt cover and headings. |
| Reduced text 9/10 pt (M) | 2.2 p8 | caption 10; footnotes, quotations use footnotesize | Partial | Explicit 10pt. |
| Main 1.5 spacing (M) | 2.2 p8 | set after cover | Partial | Set at document start. |
| Single spacing notes/quotations/captions/references (M) | 2.2 p8 | inconsistent | Partial | Explicit local spacing. |
| Paragraph 1.25 or 1.5 cm (R) | 2.2 p8 | book default | Partial | 1.25 cm; zero extra paragraph skip chosen. |
| Arabic numbering (M) | 2.3 p8 | Arabic then resets | Partial | Count continuously from title page. |
| Numerals upper right 20 mm (M/U) | 2.3 p8 | top right, plain style center | Intentionally overridden | Bottom right in both fancy and plain styles; footer baseline 10 mm from bottom chosen to preserve text margin. |
| Cover excluded, title page counted, hide until first textual page (M) | 2.3 p8 | reset before acknowledgments | Noncompliant | Cover 0, title 1, no reset after. |
| Catalog page excluded (M) | 2.3 p8, 3.3.1 p20 | decrement before float ships | Partial | Decrement after dedicated catalog page; digital equivalent chosen. |
| Unnumbered titles centered uppercase bold (M) | 2.4.1 p9 | mostly matches | Partial | Shared chapter style, exceptions dedication/epigraph. |
| Five levels, primary new page; typography varies by level (M) | 2.4.2 pp9–10 | duplicate paragraph format; broken hierarchy | Partial | Restore book hierarchy and distinct levels; author must supply sentence case for lower levels. |
| Alphabetical alíneas, 1.25 cm, hanging text (M) | 2.5 p11 | enumitem partly configured | Partial | Retain; punctuation/case author responsibility. |
| Illustration titles above, source below, 10pt, single spacing; sequential by type (M) | 2.6 pp11–14 | below figure in sample; colon; chapter numbers | Noncompliant | Global sequential counters, dash, top caption setup, source helper; placement must be explicit in source. |
| Tables open sides, horizontal lines; quadros grid (M) | 2.6.1.3–4 pp13–15 | sample table vertical rules | Noncompliant | Update example only; arbitrary tabular author responsibility. |
| Cover institutional fields, upper bold 12 (M) | 3.1 p17 | logo header, city/year invisible in original PDF | Noncompliant | Cover text within body, no logo by default; optional logo switch. |
| Spine (C) | 3.2 p18 | absent | Not applicable | Digital only. |
| Title page metadata, single-spaced nature block (M) | 3.3 p19 | double spacing, missing visible city/year | Partial | Author, title, programme, institution, degree, advisor, location/year. |
| Librarian catalog after defense (M/C) | 3.3.1 p20 | floating PDF with overflow | Partial | Nonfloating fit-to-page import, warning placeholder when absent. |
| Errata (O) | 3.4 p21 | absent | Not implemented | Optional errata file. |
| Approval page/official equivalent (M) | 3.5 p22 | floating PDF | Partial | Dedicated import; verify official signed document separately. |
| Dedication lower right, no title (O) | 3.6 p23 | disabled; titled | Noncompliant | Auto include when file exists. |
| Acknowledgments (O) | 3.7 p24 | optional titled page | Compliant | Retain; no ToC entry. |
| Epigraph lower right, 7.5cm indent, source separated (O) | 3.8 p25 | mandatory input, full width | Partial | Optional file; narrow right-aligned block; author separates source. |
| Abstracts distinct pages, single paragraph, 12pt, no indent, single spacing (M); 150–500 words (R) | 3.9–10 pp26–27 | no local format | Partial | Local format; content length and equivalence author responsibility. |
| Keywords separated with semicolons, final period (M) | 3.9 p26 | commas in sample | Partial | Correct sample; author provides punctuation. |
| Illustration lists optional, suggested from three occurrences (R/O) | 3.11 p28 | any occurrence, no type prefix | Partial | Keep legacy any-occurrence policy; prefix types, separate lists. |
| Abbreviations alphabetically; symbols in order of appearance (O) | 3.12–13 pp29–30 | manual lists, 0.5 spacing symbols | Partial | Normal single spacing symbols; author orders items. |
| ToC excludes all preliminaries, typography matches headings, flush-left numeric identifiers (M); aligned titles (R) | 3.14 p31 | bypasses own guard, misaligned titles | Noncompliant | No preliminary entries; independent list writes; common number width. |
| Introduction, development, conclusion (M structure) | 3.15 pp32–34 | sample intro/conclusion only | Partial | Author content; class supports sections. |
| References 12pt, single spacing, left aligned, consistent author names, matching citations (M) | 3.16 p35, ch5 pp54–67 | bibjustif, older bst | Partial | left aligned, bold title option, case option; full NBR 6023:2025 coverage unverified. |
| Glossary alphabetic (O) | 3.17 p36 | glossary path means acronyms | Not implemented | Optional post-text glossary file distinct from acronyms. |
| Appendix and annex labels A, B ... AA and dash (O) | 3.18–19 pp37–38 | stock appendix only | Partial | appendix and annex commands; manual content attribution. |
| Index (O) | 3.20 p39 | no explicit support | Requires verification | Standard book/index packages can be used; not tested. |
| Short direct quote, quotation marks and location; indirect, apud (C) | ch4 pp40–53 | older cite workflow | Partial | Keep public commands; author supplies page/location, quotation punctuation; full edge cases unverified. |
| Long direct quote, 4cm recommended indent, 9/10pt, justified, single spaced (C) | 4.2 p41 | flushright italic | Noncompliant | 4cm, 10pt, normal type, 1.5cm surrounding space. |
| Author-date case and separators (M when selected) | 4.8 pp43–46 | uppercase parenthetical, ampersand | Partial | Set legacy bst mixed-case and e option; check output; complex cases remain unverified. |
| Numeric citation alternative (O) | 4.9 pp47–50 | author-date only | Not applicable | Preserve selected author-date workflow. |
| Special citations, translations, electronic sources and biblical sources (C) | ch4–6 pp40–70 | author data and legacy bst | Requires verification | No claim for all reference types; consult guide and standards, audit bibliography manually. |
| Equations and mathematical references | 3.15; no separate rule verified | amsmath/newtxmath | Requires verification | Preserve numbered equation handling; no invented institutional requirement. |
| Hyperlinks, metadata, PDF/A (user digital goals) | user specification | pdfx loaded, no xmpdata | Partial | Preserve PDF/A generation mode by default; metadata file supplied for sample; formal PDF/A/accessibility validation not performed. |

Referenced standards (guide §1.2): NBR 14724:2024, 6024:2012, 6027:2012, 6028:2021, 6034:2004, 10520:2023, 12225:2004, 6023:2025, 6022:2018 and IBGE tabular presentation. The full texts were not independently retrieved; particularly important for bibliographic edge cases, indexes, tables and final submission certification. No programme-specific rule was supplied.
