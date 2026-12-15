---
title: "The .tex to Word Converter Is Open: Whole Projects, Figures, Theses"
date: 2026-12-01 09:00:00 +0900
lang: en
locale: en_US
permalink: /blog/en/posts/latex-to-word-converter-open/
categories: [LaTeXFlow, Guide]
tags: [latex, word, docx, tex-to-docx, equations, cross-references, citations, figures, thesis, web-app]
math: false
pin: false
description: "The .tex to Word converter is open. Drop the whole project as a .zip: PNG, JPG and PDF figures are placed, \\input chapters and the .bib come along, thesis title blocks, line spacing and chapter openings follow the PDF, and equation and reference numbers stay live Word fields. Measured on 53 arXiv papers it had never seen. The first 3 pages and the full report are free."
---

<!-- R280 (corpus, 2026-11-30). Rewrite of the R262 draft for 12-01. Every number and claim with its source: google-docs-latex-addon/.tmp/r280_launch_post.md.
Deployed bundle: feat/web-r260 6f06bf6e = engine gdla-tex2docx f3e3d787. Public numbers = R243 held-out set only.
Overleaf .zip post (R274, 12-02) linked at the end of "Drop the whole project" on 2026-12-10 (R315). -->

A LaTeX paper is more than one file: chapters pulled in with `\input`, a folder of figures, a `.bib`, sometimes the journal's own `.sty`. When a journal or a supervisor asks for Word, all of it has to arrive in one `.docx`, with the numbers LaTeX computed still right.

The .tex to Word converter we wrote about [here](/blog/en/posts/latex-to-word-document-coming/) and [here](/blog/en/posts/how-equation-numbers-survive-latex-to-word/) is now open, and it reads the whole project.

**[Convert a .tex project →](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=tex2docx_launch)**

## Drop the whole project

Upload the `.zip` of your project folder, or the `.tar.gz` source from arXiv. The converter finds the main file, reads every `\input`, `\include`, `\subfile` and `\import` in place, and takes the `.bib` or `.bbl` from the same archive. A single `.tex` file still works too. On Overleaf, [download the project as one .zip](/blog/en/posts/overleaf-project-zip-for-word/).

## What is new since the first build

- **Figures in the Word file.** PNG, JPG and PDF figures are placed where they are in the source, at the width you gave them (`width=0.5\textwidth`, `scale=` …), and sub-figures sit side by side with their (a), (b) captions. In 71 arXiv projects with PNG or JPG figures, all 582 went in.
- **Theses.** The title block keeps the class's fields as lines (Advisor, Supervisor, Department …), epigraphs come through as blocks, and `\listoffigures` and `\listoftables` become Word lists that fill when you update fields.
- **Your manuscript's layout.** Double or one-and-a-half spacing from `setspace` or `\linespread` is the Word file's spacing, and in a book or thesis class each chapter starts on a new page with "Chapter N" above its title, as in the PDF.
- **Your own macros.** Plain definitions in the `.sty` or `.cls` files you upload with the paper are read, so commands like `\pd` or `\avg` from your own style file come out as maths, not red text.
- **More of the paper's front and back.** Every author and affiliation (authblk, elsarticle, revtex, acmart and others), superscript citations when your style uses them, biblatex `\textcite` and `\parencite` with a `.bib`, and long tables with a header row that repeats on each page.
- **One screen.** The drop box, the result and a few example pages are on one screen, so you see the report without scrolling.

## Since launch

- [PDF figures are now placed in the Word file](/blog/en/posts/latex-pdf-figures-in-word/) (11 December)
- [Long equations now break across lines in Word](/blog/en/posts/long-latex-equation-wraps-in-word/) (13 December)
- [Old `\rm` and `\it` inside align: rows now stay rows in Word](/blog/en/posts/latex-rm-it-align-rows-word/) (15 December)

## What you get in every Word file

- **Numbers that still work.** Section, equation, figure, table and theorem numbers are Word fields, and so is every `\ref` and `\eqref`. Add an equation in Word, update fields, and the numbers after it move. If a journal wants plain numbers, switch live cross-references off: the numbers are written as text and still link to their targets.
- **Editable equations,** including aligned systems and cases.
- **Citations and a numbered reference list** from your `.bib`, `.bbl` or `thebibliography`. A `.bbl` keeps the format your bibliography style produced.
- **Tables** with merged cells, booktabs rules and tabularx widths.
- **A report** that lists what needs you, what was dropped or changed and what was kept, each with the line number in your source.

Anything the converter doesn't recognise stays in the document in dark red, where it was, so nothing disappears without a trace.

## On papers it had never seen

We froze the converter and ran it on 53 arXiv papers we had not used while building it. Each paper's own LaTeX output (its `.aux` file) was the answer key, and a common free converter ran at its default settings on the same sources.

| On 53 unseen papers | LaTeXFlow | A common free converter |
|---|---|---|
| Equation numbers that match LaTeX | **96.1%** | 0.0% |
| References (`\ref`, `\eqref`) that print the right number | **93.6%** | 25.5% |
| Theorem and lemma numbers | **83.5%** | 1.5% |
| Citations that come through | **92.2%** | 8.2% |
| Equations that are editable Word equations | **97.1%** | 90.1% |

Every file opened in Word 2016 without a repair prompt and passed the Office Open XML schema check. Updating all fields in Word changed no equation or reference number.

![The same half page of arXiv:2009.00179 opened in Word, side by side. Left, a common free converter: the section and equation numbers and the citation are missing, and the text shows '[eqn:schur]' and raw LaTeX. Right, LaTeXFlow: sections 1 and 2, citation [1], equations (1) to (3) and the reference 'Eq. (1)'.](/assets/img/posts/2026-12-01-latex-to-word-converter-open/01-numbering.webp){: width="720" }
_The same passage of arXiv:2009.00179 in Word 2016. Left: a common free converter. Right: LaTeXFlow._

![The introduction of arXiv:1309.0233 in Word with field shading on. LaTeXFlow's section, equation and theorem numbers and its references are grey live Word fields; the free converter shows '[eqk]', raw LaTeX and no fields.](/assets/img/posts/2026-12-01-latex-to-word-converter-open/02-live-fields.webp){: width="720" }
_With field shading on, every grey number is a live Word field._

## Free, and what it costs

Any project can be converted for free: you get the first 3 pages of the Word file and the full report, so you can check your own paper before paying. A document of 3 pages or fewer is free in full.

For the whole file, a **7-day pass is $6.99** (one payment, for a submission or a revision round) and **Monthly is $19.99**. One key works in two browsers.

## Two kinds of figure to add by hand

- **EPS figures** are a box in the Word file for now, "[Image: plot.eps — insert here]", with the caption and number kept. The report names each file. Saving the figure as PNG or PDF gets it placed.
- **Drawings** (TikZ, PGFPlots, pspicture and similar) are a box "[Drawing: tikzpicture — insert image here]", with the caption and number kept. Export the drawing from your PDF as an image and paste it into the box.

Either way the numbering around the figure is already right, so pasting the image is the only step left.

## Try it on your paper

Zip your project folder, drop it in, read the report and open the first 3 pages in Word. If something in your paper doesn't come through, write to support@mathsystem.dev with the line from the report; each one tells us what to fix next.

**[Convert a .tex project →](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=tex2docx_launch)**
