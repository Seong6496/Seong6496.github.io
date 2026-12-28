---
title: "Package Commands and Your Own Macros, Printed in Word as in the PDF"
date: 2027-01-06 09:00:00 +0900
lang: en
locale: en_US
permalink: /blog/en/posts/latex-package-commands-macros-in-word/
categories: [LaTeXFlow, Guide]
tags: [latex, word, docx, tex-to-docx, newcommand, macros, packages, underbrace]
math: false
pin: false
description: "A paper is full of commands from packages and macros its authors defined. The .tex to Word converter now prints them the way the PDF does, in text and in formulas, keeps centred lines in figures centred, and sets braces over and under text in one row."
---

<!-- R363 (web, 2026-12-28). Series "since 12-01", post 6. Feature = R352g/g2/g3 (live 12-24, main 334a04a3).
Pictures: arXiv:2612.13388 (Brodal, Brodnik, Davoodi; CC BY 4.0). The sentence with the disjoint-union sign is on PDF page 4 and Figure 1 on page 6, past the free 3 pages,
so the upload was the paper's own source cut down: preamble + title + that paragraph + Figure 1. Nothing inside them was touched. The TikZ part of Figure 1 is not in the crop.
Word side = that file on the LIVE converter (Playwright, free path) -> Word 2016 ExportAsFixedFormat -> pdftoppm 200 dpi. PDF side = the paper's PDF, pages 4 and 6.
Script + inputs: F:\github\google-docs-latex-addon\.tmp\r363\ (build_inputs.py, pics.py).
User 12-10: no internal test numbers in posts. -->

No two papers use the same LaTeX. One loads `physics` and writes `\vb{E}` and `\braket{a}{b}`. Another loads `siunitx` and writes its units as commands. Most define a page of shortcuts in the preamble, and some of those shortcuts are built from pieces few people have seen:

```latex
\newcommand{\Cup}{\mathbin{\mathaccent\cdot\cup}}  % Disjoint set union symbol
```

pdfLaTeX knows what to print for each of them, because it runs the packages and the definitions. A Word file has to end up with the same printed result: the sign, the accent, the unit. When you check a converted paper, these are the places you look at first.

The .tex to Word converter now prints them as the PDF does.

## A sign the authors defined

The line above comes from a paper on data structures. `\Cup` is a union sign with a dot inside, made by placing one character over another. Here is the sentence that introduces it, in the PDF and in Word:

![One sentence in the PDF and in Word: "We let A ⊍ B denote the union of two disjoint sets A and B, to emphasize that set unions are over disjoint sets." Both print the union sign with a dot inside it; in Word the sign is marked.](/assets/img/posts/2027-01-06-latex-package-commands-macros-in-word/01-own-command.webp){: width="720" }
_From G. S. Brodal, A. Brodnik and P. Davoodi, arXiv:2612.13388 (CC BY 4.0). The sign is the paper's own `\Cup`._

The converter reads the definition, works out what it prints, and puts that character in the Word equation.

## What is covered

- **Commands from packages,** in formulas and in text: vectors, brackets and bra-kets from `physics`; delimiters and prescripts from `mathtools`; units, numbers and angles from `siunitx`; chemical formulas; extra integral signs, upright Greek and relation signs from the symbol packages.
- **Accents and letters in text,** such as é, č, ø and Ž, including inside `\text{...}` in a formula.
- **Your own commands.** `\newcommand` and `\def` shortcuts, commands with arguments, a `\DeclarePairedDelimiter` from your preamble or your own `.sty`, and macros that test something before they print (`\ifmmode ... \else ... \fi`).
- **Commands that print nothing.** Spacing and set-up commands leave nothing behind in Word, as in the PDF.

## Braces over and under text, in one row

The same paper explains an encoding with a row of digits, a brace over or under each group, and a label on every brace. In LaTeX this takes boxes of zero width that lay the braces over the text. Word cannot lay one thing over another, but it has braces with labels inside equations. The converter turns the whole row into one Word equation:

![Two rows from Figure 1 in the PDF and in Word. Each row is a string of digits and symbols with braces above labelled C1 to C4 and braces below labelled "structure of T and spanning trees", "anchor positions", "spanning tree edges" and "local cell ranks". Under each row a centred line: "Representation of M" and "Binary encoding of M". In Word the two rows are marked; braces, labels and the centred lines are where the PDF has them.](/assets/img/posts/2027-01-06-latex-package-commands-macros-in-word/02-brace-rows.webp){: width="720" }
_Two rows of Figure 1, arXiv:2612.13388 (CC BY 4.0). Each marked row is one editable Word equation._

A brace inside another brace stays inside it, and a label of two lines stays two lines. A row that would be wider than the page is set a little smaller so it fits, as the second row is here.

## Centred lines stay centred

The two lines under the rows, "Representation of *M*" and "Binary encoding of *M*", are plain text inside a figure that starts with `\centering`. They are centred in Word as well. The same goes for a formula under `\centering` in a figure or table, and for a `\centerline{...}` anywhere in the paper.

## What you need to do

Give the converter the files where your commands are defined.

1. **Put the whole project in one file.** If your shortcuts live in `macros.tex` or in your own `.sty`, they have to be in the archive. Zip the folder, take the source `.tar.gz` from arXiv, or [download the Overleaf project as one .zip](/blog/en/posts/overleaf-project-zip-for-word/).
2. **Drop it into the [converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-package-commands-macros-in-word).**
3. **Open the first 3 pages in Word** and look at the formulas that use your own commands.

If something still prints differently from your PDF, the report names it with the line number in your source.

## Summary

- Commands from packages and commands the paper defines come out as what the PDF prints, in text and in formulas.
- A row of braces with labels becomes one Word equation.
- Centred lines in figures and tables stay centred.
- Upload the whole project so that the files with your definitions are read.

**[Convert a .tex project →](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-package-commands-macros-in-word)**
