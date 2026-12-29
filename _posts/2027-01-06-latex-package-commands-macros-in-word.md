---
title: "LaTeX to Word Equation: Your Own Macros Print as in the PDF"
date: 2027-01-06 09:00:00 +0900
lang: en
locale: en_US
permalink: /blog/en/posts/latex-package-commands-macros-in-word/
categories: [LaTeXFlow, Guide]
tags: [latex, word, docx, tex-to-docx, latex-to-word, equation, macros, packages]
math: false
pin: false
description: "LaTeX to Word, equation by equation: commands from packages and the macros you defined yourself come out in Word as the PDF prints them, in text and in formulas. Upload the whole project so the files with your definitions come along."
---

<!-- R363 / R373 (web). Series "since 12-01", post 6. Target keyword: "latex to word equation" (10-28 keyword list). Pictures: arXiv:2612.13388 (Brodal, Brodnik, Davoodi; CC BY 4.0). -->

When you move a LaTeX paper to Word, an equation that uses your own macros or a package's commands should print the same sign the PDF prints. The [.tex to Word converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-package-commands-macros-in-word) now does that: upload the whole project, and the equations in the Word file show what your PDF shows.

## Why your own commands are the first thing to check

No two papers use the same LaTeX. One writes its vectors and brackets with a physics package. Another writes its units as commands. Most define a page of shortcuts in the preamble, and some of those shortcuts are built from pieces few people have seen:

```latex
\newcommand{\Cup}{\mathbin{\mathaccent\cdot\cup}}  % Disjoint set union symbol
```

Your PDF shows the right sign for each of them. A Word file has to end up with the same printed result: the sign, the accent, the unit. When you check a converted paper, these are the places you look at first.

## A sign the authors defined

The line above comes from a paper on data structures. `\Cup` is a union sign with a dot inside. Here is the sentence that introduces it, in the PDF and in Word:

![One sentence in the PDF and in Word: "We let A ⊍ B denote the union of two disjoint sets A and B, to emphasize that set unions are over disjoint sets." Both print the union sign with a dot inside it; in Word the sign is marked.](/assets/img/posts/2027-01-06-latex-package-commands-macros-in-word/01-own-command.webp){: width="720" }
_From G. S. Brodal, A. Brodnik and P. Davoodi, arXiv:2612.13388 (CC BY 4.0). The sign is the paper's own `\Cup`._

The same holds outside formulas. Accented letters in names, units in a sentence and the shortcuts you use in running text come out as the PDF prints them.

## Braces over and under text, in one row

The same paper explains an encoding with a row of digits, a brace over or under each group, and a label on every brace. In Word the whole row is one equation that you can edit:

![Two rows from Figure 1 in the PDF and in Word. Each row is a string of digits and symbols with braces above labelled C1 to C4 and braces below labelled "structure of T and spanning trees", "anchor positions", "spanning tree edges" and "local cell ranks". Under each row a centred line: "Representation of M" and "Binary encoding of M". In Word the two rows are marked; braces, labels and the centred lines are where the PDF has them.](/assets/img/posts/2027-01-06-latex-package-commands-macros-in-word/02-brace-rows.webp){: width="720" }
_Two rows of Figure 1, arXiv:2612.13388 (CC BY 4.0). Each marked row is one editable Word equation._

Braces, labels and labels of two lines stand where the PDF has them, and a long row still fits the page.

The two lines under the rows, "Representation of *M*" and "Binary encoding of *M*", are centred in the PDF, and they are centred in Word as well.

## How to convert your paper

1. **Put the whole project in one file.** If your shortcuts live in a separate file such as `macros.tex` or your own style file, it has to be in the archive. Zip the folder, take the source `.tar.gz` from arXiv, or [download the Overleaf project as one .zip](/blog/en/posts/overleaf-project-zip-for-word/).
2. **Drop it into the [converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-package-commands-macros-in-word)** and press **Convert to .docx**.
3. **Open the first 3 pages in Word** and look at the equations that use your own commands.

If something still prints differently from your PDF, the report names it with the line number in your source.

## FAQ

### Do my own macros work when I convert LaTeX to Word?

Yes. Shortcuts you defined in the preamble or in a file of your own come out as what they print in the PDF, as long as that file is in the upload.

### Is each LaTeX equation an editable equation in Word?

Yes. Inline and displayed formulas become Word equations that you can click and edit, not pictures.

### Do I need to upload more than main.tex?

If your definitions, chapters, figures or bibliography are in other files, yes: upload the project as one `.zip`. A single `.tex` that holds everything converts on its own.

### What if a command prints differently from my PDF?

The report lists it with its line number in your source, so you know where to look in the Word file. You can also write to support@mathsystem.dev.

### Can I check my equations for free?

Yes. The full report and the first 3 pages of the Word file are free, and a paper of 3 pages or fewer comes back whole.

## Summary

- Commands from packages and commands the paper defines come out as what the PDF prints, in text and in equations.
- A row of braces with labels is one Word equation.
- Centred lines stay centred.
- Upload the whole project so that the files with your definitions come along.

More in this series: [headers, footers and page numbers](/blog/en/posts/latex-running-heads-word-headers-footers/) and [algorithms and pseudocode](/blog/en/posts/latex-algorithm-pseudocode-in-word/).

**[Convert a .tex project →](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-package-commands-macros-in-word)**
