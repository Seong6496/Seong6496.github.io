---
title: "LaTeX Running Heads Become Word Headers and Footers"
date: 2027-01-02 09:00:00 +0900
lang: en
locale: en_US
permalink: /blog/en/posts/latex-running-heads-word-headers-footers/
categories: [LaTeXFlow, Guide]
tags: [latex, word, docx, tex-to-docx, header, footer, page-number, fancyhdr]
math: false
pin: false
description: "The short title, the author line, the journal line and the page number at the top and bottom of a LaTeX paper now arrive in Word as real headers and footers: first page on its own, left and right pages different, page numbers as fields."
---

<!-- R363 / R363b (web, 2026-12-28). Series "since 12-01", post 4. Feature = R352c..c6 running heads (live 12-23, main 334a04a3).
Pictures (R363b): arXiv:2612.06413 (Euclid Collaboration: B. Csizi et al., CC BY 4.0); the head and foot lines of pages 1-3. (R363 used 2611.31411, CC BY-NC-ND: replaced.)
Word side = whole project .zip on the LIVE converter (Playwright, free path, "first 3 pages" file) -> Word 2016 ExportAsFixedFormat -> pdftoppm 200 dpi.
PDF side = pdflatex of the same source on 12-28 (so \today matches). Script + inputs: F:\github\google-docs-latex-addon\.tmp\r363\ (pics.py, pics_b.py).
User 12-10: no internal test numbers in posts. -->

A paper set in LaTeX has a line at the top of every page. It may be the short title, the authors, the journal's name or only the page number, and it changes from page to page: the first page has its own line, and left and right pages often differ. You rarely write any of it yourself. The class does it, and at most you add two lines to the preamble:

```latex
\titlerunning{The flattening of galaxy-scale dark matter haloes in Euclid DR1}
\authorrunning{Euclid Collaboration: B. Csizi et al.}
```

When the journal asks for a Word file, these lines have to exist in Word too. By hand that means opening the header, ticking **Different First Page** and **Different Odd & Even Pages**, typing three versions of the header, inserting a page-number field in each, and doing it again for the footer.

The .tex to Word converter now builds them for you.

## What it reads

The converter takes the running heads from two places.

- **What you wrote.** `\titlerunning` and `\authorrunning`, `\shorttitle` and `\shortauthors`, `\markboth` and `\markright`, `\pagestyle` and `\thispagestyle`, and fancyhdr's `\fancyhead`, `\fancyfoot`, `\lhead` … `\rfoot`.
- **What the class does without being asked.** An `amsart` paper prints the authors on left pages and the title on right pages, in capitals. An IEEE journal paper prints the line you gave to `\markboth`. An A&A paper prints the journal line on page 1. The converter knows these habits for the common article, journal and conference classes, and it reads the page style from a `.cls` or `.sty` that comes with your project.

## What you get in Word

Here are the first three pages of an A&A paper. For each page, the top and bottom lines of the PDF are shown above the same lines of the Word file.

![Page 1. PDF: the line "Astronomy & Astrophysics manuscript no. main", the date and "©ESO 2026" at the top, "Article number, page 1" at the bottom right. Word: the same header line, date and "©ESO 2026" at the top, and "Article number, page 1" at the bottom right.](/assets/img/posts/2027-01-02-latex-running-heads-word-headers-footers/01-first-page.webp){: width="720" }
_Page 1 has the journal line, the date and the copyright mark. The page number sits at the bottom right._

![Page 2. PDF: "A&A proofs: manuscript no. main" centred at the top, "Article number, page 2" at the bottom left. Word: the same centred header and "Article number, page 2" at the bottom left.](/assets/img/posts/2027-01-02-latex-running-heads-word-headers-footers/02-even-page.webp){: width="720" }
_Page 2, a left page: a different header, and the page number moves to the bottom left._

![Page 3. PDF: "Euclid Collaboration: B. Csizi et al.: The flattening of galaxy-scale dark matter haloes in Euclid DR1" centred at the top, "Article number, page 3" at the bottom right. Word: the same centred header and "Article number, page 3" at the bottom right.](/assets/img/posts/2027-01-02-latex-running-heads-word-headers-footers/03-odd-page.webp){: width="720" }
_Page 3, a right page: the short authors and short title from the two preamble lines above. Paper: Euclid Collaboration: B. Csizi et al., arXiv:2612.06413 (CC BY 4.0)._

These are Word's own headers and footers. Double-click one and you can edit it like any other.

- **The page number is a field.** Add a page in Word and every number after it moves.
- **A page total is a field too.** Where a class prints "page 3 of 12", the 12 is Word's own count of its pages, and it follows your edits.
- **The first page is separate,** and so are left and right pages when the class makes them differ. Word's two tick boxes are already set.
- **A section name in the head stays current.** If your class prints the current section at the top of the page, Word looks the heading up on each page, so the head changes when you rename the section.
- **The running-head commands are gone from the body.** They print nothing in the PDF's text, and nothing in Word's.

## What you need to do

The source needs no change. Convert the paper and look at the top of pages 1, 2 and 3:

1. **Put the project in one file,** with the journal's `.cls` if you have it in the folder. Zip the folder, take the source `.tar.gz` from arXiv, or [download the Overleaf project as one .zip](/blog/en/posts/overleaf-project-zip-for-word/).
2. **Drop it into the [converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-running-heads-word-headers-footers).**
3. **Open the first 3 pages in Word.** Those three pages are free, and they are enough to see the first-page, left-page and right-page headers.

If a head or foot in Word differs from your PDF, write to support@mathsystem.dev with the name of the class.

## Summary

- Short title, authors, journal line and page numbers come out as Word headers and footers, placed where the PDF has them.
- First page, left pages and right pages get their own versions when the class makes them differ.
- Page numbers and page totals are fields, so they stay right while you edit.

**[Convert a .tex project →](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-running-heads-word-headers-footers)**
