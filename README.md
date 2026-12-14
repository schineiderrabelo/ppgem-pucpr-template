<<<<<<< HEAD
# PPGEM / PUCPR LaTeX Template — v0.1.1
=======
<<<<<<< HEAD
# PPGEM / PUCPR LaTeX Template — v0.1.0

=======
# PPGEM / PUCPR LaTeX Template — v0.1.1
>>>>>>> de4133f (Version 0.1.1)
>>>>>>> recovered-work
Thesis/Dissertation LaTeX template for the Graduate Program in Mechanical Engineering (PPGEM), Pontifical Catholic University of Paraná (PUCPR) developed by William Schineider Rabelo.

Contact: william.rabelo@pucpr.edu.br

## Installation and build

Keep `ppgem.cls` and `ppgem-options.bib` beside `main.tex`. The latter is a required companion: it supplies a collision-free subset of legacy ABNT bibliography options. Copy both when updating an existing project. Preserve your `references.bib`, chapters, frontmatter, and official sheets. Use a current TeX Live or MiKTeX with the packages listed in section 1 of the class. Do not overwrite actual academic content with the supplied template examples.

```sh
latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex
latexmk -pdf -interaction=nonstopmode -halt-on-error test_ppgem.tex
```

If latexmk is unavailable, run `pdflatex main`, `bibtex main`, then `pdflatex main` repeatedly until references, list totals and page numbers stabilize (normally 2–3 more passes). In the validation environment `/usr/bin/bibtex` pointed to a missing alternatives target; a temporary PATH shim pointed to the real `/usr/bin/bibtex.original`. No such shim should be necessary in a normal installation. Start with clean generated auxiliaries after changing the class (`latexmk -C`; note that it removes the compiled PDF too).

The default mode retains `pdfx` PDF/A-2b generation settings, not a certification. Keep `main.xmpdata` synchronized with your actual title, authors, language and keywords. Use `\documentclass[nopdfa]{ppgem}` for conventional PDF generation, if your submission policy permits it. The default pdfLaTeX fonts are the original newtx/TeX Gyre Termes family (Times-like). To use the actual institutional font, install Times New Roman legally on your machine, use `\documentclass[exactfont]{ppgem}` and compile with `latexmk -lualatex main.tex` or `latexmk -xelatex main.tex`. This optional branch was not tested with the genuine font here; validate all output before submission. No font files are distributed.

## Institutional names on the cover and title page (v0.1.1)

Store the university and program names in normal capitalization, without abbreviations, in `main.tex`:

```latex
\universidade{Pontifícia Universidade Católica do Paraná}
\university{Pontifical Catholic University of Paraná}
\programa{Programa de Pós-Graduação em Engenharia Mecânica}
\program{Graduate Program in Mechanical Engineering}
```

The class's shared `\ppgem@institutionheading` macro renders these names in uppercase, appends ` - PUCPR` and ` - PPGEM`, and includes the school name on both pages. The description paragraph on page 2 uses the original metadata without modification. When migrating from v0.1.0, remove any existing abbreviations from these four setters and restore normal capitalization; otherwise abbreviations may appear twice or remain in the description. Keep the rest of your actual `main.tex` unchanged. The same convention applies in Portuguese.

## Zotero integration: Citation Picker for Zotero (VS Code)

The class is compatible with citation pickers that insert standard LaTeX/BibTeX citation keys. The picker selects references and inserts commands into your `.tex` files; Zotero supplies the bibliography data, and `abntex2cite` formats citations and references using the existing ABNT author–date workflow. No changes to `ppgem.cls` are needed. This tutorial assumes the VS Code extension named **Citation Picker for Zotero** and a locally running Zotero desktop application. Exact extension settings, commands and shortcuts may vary by version; the desktop integration itself has not been tested here.

### 1. Set up the tools (one time)

1. Install Zotero desktop and add your research sources to a collection dedicated to your thesis or dissertation.
2. Install **Better BibTeX for Zotero** (BBT): obtain its `.xpi` installer from the project's official release page and install it using Zotero's plugin manager (usually **Tools > Plugins** or **Tools > Add-ons**, depending on the version). Restart Zotero if prompted. BBT provides stable citation keys and automatic bibliography exports; it also supports the local integration used by many citation pickers.
3. In VS Code, open **Extensions** (`Ctrl+Shift+X` on Windows/Linux, `Cmd+Shift+X` on macOS). Search for and install **Citation Picker for Zotero**. Install **LaTeX Workshop** as well if you want to compile and view your PDF from VS Code.
4. Open the entire PPGEM project folder in VS Code, not just an individual chapter. Keep Zotero running when using the picker.

### 2. Connect your Zotero bibliography to the project

1. In Zotero, right-click your thesis collection and choose **Export Collection**.
2. Select **Better BibTeX** as the export format (not Better BibLaTeX, since this class uses BibTeX). Enable **Keep updated** if available in your installed BBT version.
3. Save the export as `references.bib` in the same directory as `main.tex`. Back up the existing file first. If you already cite entries from it, import or reconcile those entries in Zotero before replacing it; preserve their existing citation keys wherever possible. A new export replaces the destination file.
4. Add new sources to this collection in Zotero. With automatic export enabled, BBT should update the file as the collection changes. Otherwise, re-export it manually after adding or editing sources. Treat Zotero as the authoritative source for bibliography edits, because the next automatic export may overwrite manual changes to the `.bib` file.

Keep `ppgem-options.bib` unchanged: it is a separate, required class configuration file, not your Zotero bibliography. `references.bib` is already the class's default database, so no additional bibliography command is needed. If you choose a different filename, set `\ppgembibliography{my-zotero-library}` in the preamble (without the `.bib` extension).

### 3. Insert a citation while writing

1. Open a chapter, for example `chapters/cap1.tex`, and place the cursor where you want the citation.
2. Open the VS Code Command Palette (`Ctrl+Shift+P` on Windows/Linux, `Cmd+Shift+P` on macOS). Search for `Zotero` or `Citation Picker`, then run the extension's citation-picking command.
3. Search for a reference by author, title or keyword in the picker, select it and confirm. Ensure it is also included in the collection exported to `references.bib`.
4. If the extension offers a citation-format setting, select standard LaTeX/BibTeX output: `\cite{key}`. If it inserts only a citation key, wrap that key in `\cite{...}` yourself. If it inserts Markdown/Pandoc syntax (such as `[@key]`) or commands from another citation package, replace the syntax with the examples below. Avoid nested commands such as `\cite{\cite{key}}`.

Use these commands with the existing class:

| Purpose | LaTeX example |
|---|---|
| Parenthetical author–date citation | `\cite{knuth1984tex}` |
| Narrative author–date citation | `\citeonline{knuth1984tex}` |
| Citation with page locator | `\cite[p. 15]{knuth1984tex}` |
| Multiple references | `\cite{firstKey,secondKey}` |

`knuth1984tex` is the key in the supplied sample bibliography; `firstKey` and `secondKey` are placeholders. Replace them with actual keys in your exported file. For a direct quotation, use the actual page locator (15 is only an example). The class handles citation formatting; do not insert already formatted Zotero citation text into your chapter. Keep keys stable (pin them in BBT when appropriate) so that existing citations do not break after metadata edits.

### 4. Compile and check the result

Save the chapter and `references.bib`, and build the root document from the project directory:

```sh
latexmk -pdf -interaction=nonstopmode -halt-on-error main.tex
```

In LaTeX Workshop, build `main.tex` with a pdfLaTeX/BibTeX-compatible recipe (for example, latexmk). The default class workflow prints the bibliography automatically at `\backmatter`. Do not add `\printbibliography`, load `biblatex` or `natbib`, or switch to Biber merely to use Zotero.

### 5. Troubleshooting

| Problem | What to check |
|---|---|
| Picker cannot connect or find items | Keep Zotero open, verify the extension and required Zotero plugin are enabled, restart Zotero/VS Code, and check the extension's local connection settings. |
| Citation appears as `?` or is undefined | Verify that the exact citation key exists in the exported `references.bib` (including case); save files and rerun the complete build with BibTeX. |
| Reference is not printed | The default bibliography includes cited works; confirm the source is exported and cited. Use `\nocite{key}` only if an uncited entry is intentionally required. |
| Old citations stop working after export | Restore the original keys or update the affected LaTeX commands. Verify that the export did not omit older entries. |
| Zotero edits do not appear | Check BBT's automatic export configuration and destination, or re-export manually. Rebuild the document. |
| Wrong citation syntax or appearance | Use `\cite` or `\citeonline` and let `abntex2cite` format the output. Review Zotero metadata for missing authors, dates or other required fields. |

The picker and automatic export are optional conveniences; ordinary BibTeX citations work without either. Zotero metadata should still be reviewed for completeness and compliance with applicable PUCPR/ABNT requirements. In a cloud-hosted LaTeX project, such as Overleaf, use a supported synchronization method or upload the updated `.bib` file and edited `.tex` files; a local export does not automatically update a remote project.

## Maintenance map

| Task | Class section / interface |
|---|---|
| Margins and paragraph indentation | §2, `geometry` and `parindent` |
| Page number location and type | §2, `setfancyhf` and `fancypagestyle{plain}`; keep both synchronized |
| Fonts | §1, `exactfont` branch or newtx fallback; §5 reduced size |
| Language, metadata, degree | §3; retain `idioma`, `tipodocumento`, `universidade`, `university`, `programa`, `program`, `escola`, `school`, `cidade`, `ano`, `mes`, `orientador`, `coorientador`, `coorientadorUniversidade` |
| Month metadata | `\ppgemmonth{December}` preferred; legacy `\month{December}` works in the preamble only; primitive restored at document start. The month is not printed on the guide-style cover. |
| Concentration area | `\majorfield{...}`; default preserved |
| Headings and lists | §4 `titleformat`, `titlespacing`, `enumitem`; do not skip intermediate section levels |
| Captions and long quotations | §5; place `\caption` before the image/table, `\label` after caption, `\fonte{actual attribution}` below; use `longcitation` for long direct quotes |
| Front matter | §6–7; `\frontmatter` generates cover, title, sheets, optional files and ToC; `\mainmatter` enables page numbers; `\backmatter` prints references |
| Official sheets | `\pathfichacatalografica{catalogacao.pdf}` and `\pathdeclaracaoconclusao{declaracao_defesa.pdf}`; `NONE` creates a placeholder, missing file warns. Single-page PDFs expected; multi-page originals require deliberate handling. |
| Optional cover logo | `coverlogo` class option; disabled by default to match guide illustration; assets retained |
| Dedication, epigraph, acknowledgments | Remove the corresponding optional `.tex` file to omit the page; no manual class editing needed. |
| Abstracts | Separate files, single-paragraph content; semicolon-separated keywords and final period supplied by author |
| Conditional lists / ToC | §7, totalcount; rebuild to stabilize. Any-occurrence threshold retained from original. |
| Bibliography | §8 `\ppgembibliography{references}` (stem or compatible BibTeX list); `ppgem-options.bib` is auto-injected; do not manually include it again. |
| Post-textual material | After `\backmatter`, use `\appendixchapter{Title}` and `\annexchapter{Title}` with optional `\label`. Standard book `\appendix` remains available, but does not supply institutional prefixed centered labels; prefer the new commands. Optional `backmatter/glossary.tex`. |
| Code | §9; academic monochrome default; original named `codeSnippet` remains available. |

The primary workflow is still `\frontmatter` → `\mainmatter` → chapters → `\backmatter`. The class options are fixed at A4, 12pt, oneside, openany. Unsupported options warn. Essential packages include geometry, setspace, babel, newtx or fontspec, caption, titlesec, fancyhdr, hyperref/pdfx, bookmark, pdfpages, abntex2cite, totalcount. Additional packages are retained for project compatibility (algorithm, algpseudocode, listings, acronym, TikZ, graphicx, lipsum, etc.).

## Future regression tests

Run both builds, inspect `main.log` and `test_ppgem.log`, then run `python validate_pdf.py` with PyMuPDF installed. The Python test intentionally uses the current fixture page counts, so update its expected counts only after a reviewed layout change. Open the rendered PDFs and check special pages, heading levels, floats, long quotation and bibliography. Verify exact fonts and PDF/A with an independent validator before final submission. Do not submit the placeholders or sample chapter text.
