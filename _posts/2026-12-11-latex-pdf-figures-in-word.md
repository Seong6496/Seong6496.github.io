---
title: "PDF Figures in LaTeX, Now Placed in the Word File"
date: 2026-12-11 09:00:00 +0900
lang: en
locale: en_US
permalink: /blog/en/posts/latex-pdf-figures-in-word/
categories: [LaTeXFlow, Guide]
tags: [latex, word, docx, tex-to-docx, figures, pdf, includegraphics]
math: false
pin: false
description: "Most LaTeX papers keep their plots as PDF files. Word can't take a PDF as a picture, so converted papers used to get an empty box. The .tex to Word converter now places PDF figures in the Word file, at the size and place your source gives them."
---

<!-- R315 (web, 2026-12-10). Series "since 12-01", post 1. Feature = R297 (gdla-main 688488e9, live 12-03).
Picture (R315c): arXiv:2509.01465 pages 3-4, Figure 1, Word 2016, Before = old bundle b5a0b0bd full conversion (.tmp/r315/full.js). After (R315d) = live output: page 3 = the live page's free download, page 4 = live bundle full conversion with the live page's own pdf.js render of Figure 1 (.tmp/r315/live.js, full_live.js). Earlier crop (R315/R315b): Before = old live bundle (main b5a0b0bd, engine f3e3d787) free preview; Now = the live page's free download (R297g, .tmp/r297g/docx/g_2509.01465_zip.docx). Script: R315 scratchpad crop.py.
User 12-10: no internal test numbers in posts (no project/figure counts, dpi, Word/schema counts). -->

If you made your plots in Python, MATLAB or R, they probably went into the paper as PDF files:

```latex
\begin{figure}
  \centering
  \includegraphics[width=0.6\textwidth]{figures/lattice.pdf}
  \caption{The unit cell of the snub square lattice}
  \label{fig:cell}
\end{figure}
```

pdfLaTeX takes a PDF figure as it is, so most papers keep their plots and diagrams this way. Word doesn't. You can't paste a PDF into a Word document as a picture, so when a journal or a co-author asked for a `.docx`, each of these figures needed a step by hand.

When we opened our program, our [.tex to Word converter](/blog/en/posts/latex-to-word-converter-open/) did the same thing you would have done: it left a box where the figure belonged, with the caption and number kept, and a line in the report naming the file. PNG and JPG figures went in; PDF figures waited for you.

## What changed

PDF figures are now placed in the Word file like any other figure. The converter takes each PDF named in `\includegraphics`, turns it into a picture and puts it where the figure is in your source, at the width you gave it (`width=0.6\textwidth`, `scale=0.8` and so on). The caption, the figure number and every `\ref` to it stay as they were.

Here is a page of an arXiv paper in Word, converted from the same source before and after the change:

![Part of the same page of the paper in Word, converted from the same source before and after the change. Before: the paragraph ending "can then be extracted as output", then an empty grey dashed box reading "[Image: Snub_Square_Tiling_Uni_Cell.pdf — insert here]" where the PDF figure belongs, the caption "Figure 1: The unit cell of the snub square lattice", the paragraph below it and, on the next page, section 2.2. After: the same paragraph, then the PDF figure, a lattice diagram with points O, A, B, C, D and E, placed in the Word file above the same caption; the paragraph below moves to the top of the next page, followed by section 2.2.](/assets/img/posts/2026-12-11-latex-pdf-figures-in-word/01-pdf-figure-before-after.webp){: width="720" }
_arXiv:2509.01465, pages 3 and 4 in Word 2016. Before: an empty box where the PDF figure belongs. After: the PDF figure is placed, with the text above and below it as in the paper._

Nothing about the source has to change. The `figures/` folder can stay as it is, file names and subfolders included.

## How to convert a paper with PDF figures

1. **Put the whole project in one file.** Zip the project folder, or take the source `.tar.gz` from arXiv. On Overleaf, [download the project as one .zip](/blog/en/posts/overleaf-project-zip-for-word/). The figures have to be in the archive; a `.tex` file on its own has no figures to place.
2. **Drop it into the [converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-pdf-figures-in-word).** While it works you will see a step for the PDF figures. A paper with many large PDF figures takes a little longer at this step.
3. **Read the report.** Under what was kept, it lists the PDF figures it placed. If something is missing, the report says which file and why.
4. **Open the first 3 pages in Word.** The free preview places every figure that falls in those pages, so you can check one of your own figures before paying. The report also tells you how many more PDF figures the full file will place.

## What to check in Word

- **Size.** A figure keeps the width from your source. Sub-figures sit side by side with their (a), (b) labels.
- **Multi-page PDFs.** `\includegraphics` shows the first page of a PDF unless you ask for another with `page=`. The Word file uses the same page.
- **Your browser.** Placing PDF figures needs a current version of Chrome, Edge, Firefox or Safari. On an older one the report says this browser could not prepare the PDF figures, and they stay boxes. Update the browser and convert again.

## EPS figures

EPS figures are still boxes in the Word file, with the caption and number kept and the file named in the report. To fix it, save the figure as PDF instead (most plotting tools do it in one line, for example `plt.savefig("plot.pdf")` in matplotlib, or `epstopdf plot.eps` on a TeX installation), change the file name in `\includegraphics` to the PDF, and convert again. The figure is then placed with the rest.

Drawings made in the source with TikZ or PGFPlots also stay boxes for now. Export the drawing from your compiled PDF as an image and paste it into the box; the numbering around it is already right.

## Try it on your paper

Zip the project, drop it in and open the first 3 pages. If one of your PDF figures doesn't come through, write to support@mathsystem.dev with the file name from the report.

**[Convert a .tex project →](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-pdf-figures-in-word)**
