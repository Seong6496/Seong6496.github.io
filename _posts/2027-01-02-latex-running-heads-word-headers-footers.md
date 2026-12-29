---
title: "LaTeX to Word Online: Headers, Footers and Page Numbers Come Too"
date: 2027-01-02 09:00:00 +0900
lang: en
locale: en_US
permalink: /blog/en/posts/latex-running-heads-word-headers-footers/
categories: [LaTeXFlow, Guide]
tags: [latex, word, docx, tex-to-docx, latex-to-word, online, header, footer, page-number]
math: false
pin: false
description: "Convert LaTeX to Word online and the lines at the top and bottom of each page come with the paper: short title, authors, journal line and page number arrive as Word headers and footers, with the first page and left and right pages as in the PDF."
---

<!-- R363 / R373 (web). Series "since 12-01", post 4. Target keyword: "latex to word online" (10-28 keyword list). Pictures: arXiv:2612.06413 (Euclid Collaboration: B. Csizi et al., CC BY 4.0), pages 1-3. -->

When you convert LaTeX to Word online with the [.tex to Word converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-running-heads-word-headers-footers), the headers and footers of your paper come with it. The short title, the authors, the journal line and the page numbers stand in the Word file where the PDF has them, and your source needs no change.

## Why this matters when a journal asks for Word

A paper set in LaTeX has a line at the top of every page. It may be the short title, the authors, the journal's name or only the page number, and it changes from page to page: the first page has its own line, and left and right pages often differ. You rarely write any of it yourself. At most you add two lines to the preamble:

```latex
\titlerunning{The flattening of galaxy-scale dark matter haloes in Euclid DR1}
\authorrunning{Euclid Collaboration: B. Csizi et al.}
```

In Word, building the same thing by hand means opening the header, ticking **Different First Page** and **Different Odd & Even Pages**, typing three versions of the header, inserting a page number in each, and doing it again for the footer. The converter now hands you the Word file with all of that done.

## What you get in Word

Here are the first three pages of an A&A paper. For each page, the top and bottom lines of the PDF are shown above the same lines of the Word file.

![Page 1. PDF: the line "Astronomy & Astrophysics manuscript no. main", the date and "©ESO 2026" at the top, "Article number, page 1" at the bottom right. Word: the same header line, date and "©ESO 2026" at the top, and "Article number, page 1" at the bottom right.](/assets/img/posts/2027-01-02-latex-running-heads-word-headers-footers/01-first-page.webp){: width="720" }
_Page 1 has the journal line, the date and the copyright mark. The page number sits at the bottom right._

![Page 2. PDF: "A&A proofs: manuscript no. main" centred at the top, "Article number, page 2" at the bottom left. Word: the same centred header and "Article number, page 2" at the bottom left.](/assets/img/posts/2027-01-02-latex-running-heads-word-headers-footers/02-even-page.webp){: width="720" }
_Page 2, a left page: a different header, and the page number moves to the bottom left._

![Page 3. PDF: "Euclid Collaboration: B. Csizi et al.: The flattening of galaxy-scale dark matter haloes in Euclid DR1" centred at the top, "Article number, page 3" at the bottom right. Word: the same centred header and "Article number, page 3" at the bottom right.](/assets/img/posts/2027-01-02-latex-running-heads-word-headers-footers/03-odd-page.webp){: width="720" }
_Page 3, a right page: the short authors and short title from the two preamble lines above. Paper: Euclid Collaboration: B. Csizi et al., arXiv:2612.06413 (CC BY 4.0)._

These are ordinary Word headers and footers. Double-click one and you can edit it like any other.

- **Page numbers follow your edits.** Add a page in Word and every number after it moves. A total such as "page 3 of 12" stays right too.
- **The first page is separate,** and so are left and right pages when your PDF makes them differ.
- **A section name at the top of the page stays current.** Rename the section in Word and the header changes with it.
- **Nothing extra lands in the body.** The lines appear at the top and bottom of the page and nowhere else.

## How to convert your paper

1. **Put the project in one file,** with the journal's class file if it is in your folder. Zip the folder, take the source `.tar.gz` from arXiv, or [download the Overleaf project as one .zip](/blog/en/posts/overleaf-project-zip-for-word/).
2. **Drop it into the [converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-running-heads-word-headers-footers)** and press **Convert to .docx**. It runs in the browser, with nothing to install.
3. **Open the first 3 pages in Word.** Those three pages are free, and they are enough to see the first-page, left-page and right-page headers.

If a header or footer in Word differs from your PDF, write to support@mathsystem.dev with the name of the journal or class.

## FAQ

### Does a LaTeX to Word conversion keep headers and footers?

With this converter, yes. The short title, authors, journal line and page numbers of the PDF come out as Word headers and footers, on the pages and sides where the PDF has them.

### Do the page numbers update when I edit the Word file?

Yes. They are Word's own page numbers, so they move when you add or remove pages.

### Do I have to change my .tex file first?

No. Upload the project as it compiles. If your folder has the journal's class file, keep it in the archive.

### Can I check the result for free?

Yes. The first 3 pages of the Word file are free, and a paper of 3 pages or fewer comes back whole. Pages 1 to 3 show all three kinds of header.

### Can I convert LaTeX to Word online without installing anything?

Yes. The converter is a web page: drop the file, press the button, download the `.docx`.

## Summary

- Short title, authors, journal line and page numbers come out as Word headers and footers, placed where the PDF has them.
- The first page, left pages and right pages match the PDF.
- Page numbers and page totals stay right while you edit.

More in this series: [algorithms and pseudocode](/blog/en/posts/latex-algorithm-pseudocode-in-word/) and [your own macros in equations](/blog/en/posts/latex-package-commands-macros-in-word/).

**[Convert a .tex project →](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-running-heads-word-headers-footers)**
