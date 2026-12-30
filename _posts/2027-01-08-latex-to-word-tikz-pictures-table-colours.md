---
title: "LaTeX to Word Free: TikZ Pictures and Table Colours, Before and After"
date: 2027-01-08 09:00:00 +0900
lang: en
locale: en_US
permalink: /blog/en/posts/latex-to-word-tikz-pictures-table-colours/
categories: [LaTeXFlow, Guide]
tags: [latex, word, docx, tex-to-docx, latex-to-word, free, tikz, tables]
math: false
pin: false
description: "Convert LaTeX to Word, free for the first 3 pages, and your TikZ diagrams, trees and plots arrive as Word drawings you can edit, and shaded tables keep their colours. Before-and-after pictures from five published papers, and how to check your own."
---

<!-- R374 (web). Series "since 12-01", post 7. Target keyword: "latex to word free" (10-28 keyword list). Pictures, all CC BY 4.0: arXiv:2209.00271, 2611.39064, 2612.13388, 2611.31265, 2611.35092. -->

When you convert LaTeX to Word with the [.tex to Word converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-to-word-tikz-pictures-table-colours), TikZ pictures now come out as drawings in the Word file, and table colours come out as shaded cells. The first 3 pages are free, so you can check your own paper before paying anything.

Below are five before-and-after pictures from published papers. In each one the original is at the top, the Word file as it used to be is in the middle, and the Word file now is at the bottom.

## TikZ pictures: from an empty box to a drawing

Until now a TikZ picture became a box in the Word file, with its caption and number, and you pasted an image in by hand. Now the picture itself is there.

![A tree diagram in three rows. Original: two trees side by side with an arrow between them; circles named v, v a to v e, some empty circles, letters on the lines and a dashed line at each root. Word before: an empty box that says to insert an image. Word now: the same two trees, with every circle, line and letter in place.](/assets/img/posts/2027-01-08-latex-to-word-tikz-pictures-table-colours/01-tikz-tree.webp){: width="720" }
_A tree. From G. Badkobeh, A. De Luca, G. Fici and S. Puglisi, arXiv:2209.00271 (CC BY 4.0)._

![A line plot in three rows. Original: six curves in different colours with round, square, triangle and diamond marks, two of them hollow, axis numbers written as fractions, axis labels, and a legend in one row above the plot. Word before: an empty box. Word now: the same curves, marks, axes and legend.](/assets/img/posts/2027-01-08-latex-to-word-tikz-pictures-table-colours/02-tikz-plot.webp){: width="720" }
_A plot with a legend. From M. Abraham and N. Avraham-Re'em, arXiv:2611.39064 (CC BY 4.0)._

![A graph on a grid in three rows. Original: a frame with grey and white cells, dotted grid lines, black dots joined by thick lines, and the labels M, r, c, c1 and c2. Word before: an empty box. Word now: the same grid, dots, lines and labels.](/assets/img/posts/2027-01-08-latex-to-word-tikz-pictures-table-colours/03-tikz-diagram.webp){: width="720" }
_A graph drawn over a shaded grid. From G. S. Brodal, A. Brodnik and P. Davoodi, arXiv:2612.13388 (CC BY 4.0)._

What you can do with the drawing in Word:

- **Edit the labels.** They are Word text and Word equations. Click one and type.
- **Move or restyle a shape.** Lines, boxes and arrows are Word shapes.
- **Keep the caption and number.** They stay with the picture, and references to the figure still point to it.

Not every picture can be drawn in full. The converter tells you which ones to look at:

- A picture drawn **in part** has the words "[TikZ picture]" next to it and is listed in the report. Compare it with your original.
- A picture that **cannot be drawn** keeps its box, caption and number, as before. Paste an image there.

## Tables: colours and formula cells

A table with shaded rows used to arrive in Word without the shading. Now the colours are there, for single cells, whole rows, whole columns and alternating rows.

![A results table in three rows. Original: the two rows named SD-Cache (Ours) have a light grey ground. Word before: the same table with no shading. Word now: those two rows are shaded as in the original.](/assets/img/posts/2027-01-08-latex-to-word-tikz-pictures-table-colours/04-table-colours.webp){: width="720" }
_Shaded rows. From Y. Chen, Y. Ji, C. Gordon, E. Hackett-Jones, H. Saratchandran and A. van den Hengel, arXiv:2611.31265 (CC BY 4.0). The green frames in the original are its link marks._

The second change is about cells that hold only a formula. Word used to put such a cell in the middle of its column, whatever the column said. Now the cell follows the column: left, centred or right, as in the original.

![A table of formulas in three rows. Original: the formulas in the Observable and Definition columns start at the left edge of their columns. Word before: the same formulas sit in the middle of their columns. Word now: they start at the left edge, as in the original.](/assets/img/posts/2027-01-08-latex-to-word-tikz-pictures-table-colours/05-table-formula-cells.webp){: width="720" }
_Formula cells that follow their column. From P. Li, Z. Liu, S. Pan, N. Strobbe and Q. Wang, arXiv:2611.35092 (CC BY 4.0)._

## How to check your own paper

Your source needs no change.

1. **Put the project in one file.** Zip the folder, take the source `.tar.gz` from arXiv, or [download the Overleaf project as one .zip](/blog/en/posts/overleaf-project-zip-for-word/).
2. **Drop it into the [converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-to-word-tikz-pictures-table-colours)** and press **Convert to .docx**.
3. **Read the report.** It says how many TikZ pictures were drawn, and gives the line number of each one to compare with your original. The report covers the whole paper, also on the free plan.
4. **Open the first 3 pages in Word** and look at the pictures and tables on them.

## FAQ

### Can I convert LaTeX to Word for free?

Yes. The full report and the first 3 pages of the Word file are free, and a paper of 3 pages or fewer comes back whole. It runs in the browser, with nothing to install.

### Can TikZ pictures be converted to Word?

Yes. Diagrams, trees, graphs and plots are drawn in the Word file as Word drawings. A picture that could only be drawn in part is marked, and one that cannot be drawn keeps a box where you can paste an image.

### Can I edit a converted TikZ picture in Word?

Yes. Labels are Word text and equations, and lines and boxes are Word shapes. Click the part you want to change.

### Do table cell colours survive the conversion?

Yes. Shaded cells, rows and columns, and alternating row colours, are shaded in Word as in the original.

### My picture is on page 9. How do I check it for free?

The report tells you for every picture whether it was drawn, whatever page it is on. To see one picture in Word, convert a short file with your preamble and that one figure.

## Summary

- TikZ pictures are drawn in the Word file, with labels you can edit.
- Pictures to check are marked in the document and listed in the report.
- Table colours come through, and a cell with only a formula follows its column.
- The first 3 pages and the full report are free.

**[Convert a .tex project →](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-to-word-tikz-pictures-table-colours)**
