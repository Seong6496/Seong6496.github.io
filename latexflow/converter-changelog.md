---
layout: latexflow-doc
title: What's new — converter
permalink: /latexflow/converter-changelog/
description: Release notes for the LaTeXFlow web converter (LaTeX ⇄ Word) — what changed in each update, newest first.
---

<!-- R359: /latexflow/converter-changelog/ and not under /latexflow/tex-to-docx/: the blog deploy
     (tools/add-web-tools.sh) deletes and replaces latexflow/tex-to-docx/ with the web build, so a page there would be lost. -->

Changes to the **LaTeXFlow web converter** ([LaTeX ⇄ Word](/latexflow/tex-to-docx/)), newest first. Changes
to the add-on for Google Docs™ are on its own page: [What's new — add-on](/latexflow/changelog/).

---

## 2026-12-31

### LaTeX → Word

- **Citations come out in the paper's own style.** When the reference list is built from your `.bib`, a paper that cites by author and year now has "(Smith, 2020)" and "Smith (2020)" in the Word file, and a paper with letter labels has "[Smi20]". Before, these came out as numbers.
- **The reference style starts at "Same as the paper".** For a `.tex` + `.bib` upload, the Reference style option follows the paper unless you pick Numeric, Author–year or Alpha yourself.
- **Brackets and separators follow the paper**: round or square brackets, a comma or a semicolon between works. This holds for a paper that brings its own reference list too.
- **Very long reference entries are kept.** An entry with a very long author list is no longer left out, so the numbers after it stay right.

---

## 2026-12-29

### LaTeX → Word

- **TikZ pictures are drawn in the Word file.** Diagrams, trees, graphs and plots made with TikZ now stand in the Word file where they stand in the paper, as Word drawings. Their labels are Word text and equations, so you can edit them.
- **You can see which pictures to check.** A picture that could only be drawn in part is marked "[TikZ picture]" next to it and listed in the report, so you can compare it with your PDF. A picture that cannot be drawn keeps its box, caption and number, as before.
- **Table colours come through.** Shaded cells, rows and columns, and alternating row colours, are shaded in Word as in the PDF.
- **A table cell that holds only a formula follows its column**: left, centred or right, as in the PDF.
- **Tables that use the paper's own column types keep their columns**, with no empty columns added.
- **Invisible spacers stay invisible.** Text inside `\phantom` no longer prints in Word equations; only its space is kept.

---

## 2026-12-28

### LaTeX → Word

- **Running heads and feet keep their italic and bold.** Text set in italic, bold or small capitals in a header or footer, and its size, come out as in the PDF.
- **Math spacing and table row height follow the PDF.** A space set with `\mspace` in a formula keeps its width, and a table with a larger `\arraystretch` gets its taller rows.
- **Every author is kept in JHEP-style author lists**, with all affiliations and the e-mail line.
- **References are spaced as in the PDF.** Words on the two sides of a forced line break stay apart, and volume, issue and page numbers stay together.
- **More package commands become what the PDF prints**: acronyms (long form at first use, short form after), matrices of the `physics` package, and paired delimiters declared in the preamble.

---

## 2026-12-24

### LaTeX → Word

- **Commands come out as the PDF prints them, not as source.** This covers commands from packages and commands a paper defines itself, in the text and inside formulas: symbols and accents, delimiters, units, chemical formulas, and macros built with TeX tests.
- **Centred lines in figures and tables stay centred.** A line of text or a formula under `\centering` in a figure or table, and a `\centerline`, are centred in Word too.
- **Braces over and under text stay in one row.** A row of `\overbrace` and `\underbrace` groups with their labels becomes one Word equation, as in the PDF.

---

## 2026-12-23

### LaTeX → Word

- **Running heads and feet become Word headers and footers.** Page numbers, the running title and authors, a journal or preprint line, and a report number at the top of page 1 stand where the PDF has them. The first page and odd and even pages differ where the class makes them differ.
- **The title area follows the PDF.** Title, authors, affiliations, abstract and keywords come out in the order and form of the class, for the common journal and conference classes.
- **Algorithms are laid out as in the PDF**: line numbers, indents for nested blocks, `Require` and `Ensure` lines, comments on the right, and the rules above and below.
- **Far less LaTeX source in the Word file.** Many more commands, tables and environments now become what the PDF prints.

### Word → LaTeX

- Page headers and footers of the Word file are written to the .tex as fancyhdr commands.

---

## 2026-12-21

### Word → LaTeX

- **Word citations become LaTeX citations (beta).** Citations inserted with Word's **References › Insert Citation** become natbib `\citep` commands, and the .zip has a `references.bib` with their sources. Word's reference list becomes `\bibliography{references}`, so BibTeX builds it again. Overleaf compiles it as it is.

---

## 2026-12-21

### LaTeX → Word

- `\zcref` and `\zcpageref` (zref-clever) become Word cross-references.
- Macros built with TeX tests, such as `\if … \else … \fi` and `\newif` switches for revision marks, now print the branch LaTeX prints, not dark red source.
- Package warning and message commands inside macros no longer print anything.

### Word → LaTeX

- More .tex files compile as downloaded. This covers four cases:
  - math with a symbol such as `\neq` in a heading;
  - revision macros that use `\else`;
  - the author's own shortcuts such as `\R`;
  - `\texorpdfstring` in a document without hyperref.

### Both directions

- The free result says how many equations and cross-references are in the locked pages.
- The numbers under Word → LaTeX come from a newer set of papers, and the notes under both sets of numbers say exactly which papers.

---

## 2026-12-17

### Word → LaTeX

- A gallery shows Word → LaTeX results on the page, in five tabs.
- The progress steps follow the actual work: reading the document, equations, tables and figures, writing main.tex.
- When the .tex loads hyperref, links are no longer drawn in coloured boxes.
- LaTeX typed into the Word document converts more cleanly:
  - A `[` right after a command, such as `\includegraphics[width=…]` or `\left[`, no longer starts an equation.
  - Subscripts and superscripts such as `_\mathrm{h}` get braces, so the .tex compiles.
  - Commands the converter does not know get a fallback definition, so the .tex still compiles, and the report lists them.

---

## 2026-12-16

- **Word → LaTeX (beta).** Drop a .docx and get a .tex file. Word equations become LaTeX with their numbers, and tables, figures, captions and cross-references carry over. A report shows what was kept, what changed and what needs you. The full report and the first 3 pages are free.
- Two buttons at the top choose the direction: **LaTeX → Word** or **Word → LaTeX**. One pass or subscription unlocks both.

---

## 2026-12-15

### LaTeX → Word

- `\cancel`, `\bcancel`, `\xcancel`, `\hcancel` and `\cancelto` draw their strike lines in Word equations.
- `\symbf` and `\symbfit` give bold math, and `\ang` gives degrees, such as 30°.
- `Verbatim` blocks and `\Verb` become code. `tcblisting` boxes become code blocks with their title, and pandoc's highlighted code blocks keep their text.
- `\authornote` and `\correspondingauthor` become footnotes. ACM `CCSXML` blocks are no longer printed, and every department in an affiliation is kept.
- `\pdfbookmark`, `\hyperlink` and `\hypertarget` print only their text.
- `\orcidlink`, `\Needspace`, `\onecolumngrid`, `\twocolumngrid` and `\captionsetup` no longer leave text behind, and neither does `\xspace` in an equation.
- The report's count of commands left in dark red counts each command once, not the commands inside its arguments.

---

## 2026-12-14

### LaTeX → Word

- **`align` rows line up at the `=` sign in Word.** `gather` rows are centred across the page.
- A row is split only at its own `&`, so `cases` and matrices inside an `align` stay whole, and `\&` stays an ampersand.

---

## 2026-12-09

### LaTeX → Word

- **Long equations break across lines in Word,** before a `+` sign.
- In `align`, `split` and `eqnarray`, an old font switch such as `\rm` or `\it` no longer swallows the row breaks, and `&` no longer shows up as a character.
- In `\exp\Big( … \int … \Big)`, the integral no longer takes the closing bracket.

---

## 2026-12-07

- The converter loads faster: the page downloads about a third of the code it did before.

---

## 2026-12-05

- Prices are on the page, before you upload, and the footer links the refund policy.

---

## 2026-12-03

### LaTeX → Word

- **PDF figures are placed in the Word file.** Figures included as .pdf are drawn in your browser and placed where `\includegraphics` puts them, with their caption and number. A button skips the remaining figures if you do not want to wait.

---

## 2026-12-02

- For Overleaf users: a link under the upload box shows how to download the project as a .zip.

---

## 2026-12-01

The converter opened: **LaTeX → Word.**

- Drop a .tex file or the whole project as a .zip, and get an editable .docx.
- Equations become Word equations. Section, equation, theorem, figure and table numbers and every `\ref` and `\eqref` are Word fields.
- Citations and a numbered reference list come from your .bib, .bbl or `thebibliography`.
- PNG and JPG figures are placed, and `\input` files are read in place.
- A report lists what needs you, what was changed and what was kept, each with the line number in your source.
- The full report and the first 3 pages are free.
- If a file will not convert, the message gives an address to email the file to.
