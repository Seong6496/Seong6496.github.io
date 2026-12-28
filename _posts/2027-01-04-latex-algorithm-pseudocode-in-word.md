---
title: "LaTeX Algorithms in Word: Pseudocode Laid Out as in the PDF"
date: 2027-01-04 09:00:00 +0900
lang: en
locale: en_US
permalink: /blog/en/posts/latex-algorithm-pseudocode-in-word/
categories: [LaTeXFlow, Guide]
tags: [latex, word, docx, tex-to-docx, algorithm, pseudocode, algorithmicx, algorithm2e]
math: false
pin: false
description: "An algorithm block from algpseudocode, algorithmic or algorithm2e now reaches Word with its line numbers, the indents of nested blocks, Require and Ensure lines and the rules around the caption, laid out as in the PDF."
---

<!-- R363 (web, 2026-12-28). Series "since 12-01", post 5. Feature = R352c5 algorithms (live 12-23, main 334a04a3).
Picture: arXiv:2612.10661 Algorithm 1 (Yang et al.; arXiv non-exclusive licence, one algorithm shown, credited). It is on page 5 of the PDF, past the free 3 pages,
so the upload was the paper's own source cut down: front matter + section headings + every equation + Algorithm 1 (so (8)-(11) keep their numbers). Nothing inside the algorithm was touched.
Word side = that file on the LIVE converter (Playwright, free path) -> Word 2016 ExportAsFixedFormat -> pdftoppm 200 dpi. PDF side = the paper's PDF, page 5.
Script + inputs: F:\github\google-docs-latex-addon\.tmp\r363\ (build_inputs.py, pics.py). The picture has no right-hand comment (the algorithm has none); the text mentions comments in one sentence.
User 12-10: no internal test numbers in posts. -->

Pseudocode is the part of a paper where layout carries meaning. The indent tells the reader which lines belong to the `for`, the line number is what the text refers to ("line 7"), and `Require` and `Ensure` say what goes in and what comes out. In the source it is a short block:

```latex
\begin{algorithm}
\caption{Computation of the OTT of one event $(j,t_0,m)$}
\begin{algorithmic}[1]
\Require set $\mathcal{G}_j$ of uncontrollable DERs, ...
\Ensure $\tau^{\star}$ and AC-verified witness dispatches ...
\For{$k=0$ to $H-1$}
  \State $t\gets t_0+k$; apply fallback mode $m$ ...
  \If{no battery}
    ...
  \EndIf
\EndFor
\State \Return $\tau^{\star}\gets H$
\end{algorithmic}
\end{algorithm}
```

Word has no algorithm block. If you rebuild one by hand, you type the numbers, push each line in with tabs, and fix the tabs again every time a line gets longer.

The .tex to Word converter now lays the block out for you, the way the PDF has it.

## What you get in Word

This is Algorithm 1 of an IEEE journal paper: the PDF above, the Word file below.

![Algorithm 1 in the PDF and in Word. Both have a rule above and below the caption "Algorithm 1 Computation of the OTT of one event", bold Require and Ensure lines whose second line hangs under the first, line numbers 1 to 14 in a narrow column on the left, and three levels of indent under "for", "if" and the inner "for". In Word, lines 3 to 9 are marked: the "if" block with its nested "for" sits one and two levels in, as in the PDF.](/assets/img/posts/2027-01-04-latex-algorithm-pseudocode-in-word/01-algorithm-pdf-word.webp){: width="720" }
_Algorithm 1 from K. Yang et al., arXiv:2612.10661. The PDF column is narrow, so two lines wrap there that fit on one line in Word._

What carries over:

- **Line numbers,** in their own column, with the numbering the source asks for: every line, every fifth line, or none.
- **Indents for nested blocks.** Each level of `\For`, `\If` and `\While` moves in by one step. These are paragraph indents, not typed spaces, so a long line wraps under its own text and the number stays where it is.
- **`Require` and `Ensure` lines,** bold, with the second line hanging under the first. If the paper renames them to **Input:** and **Output:**, Word has the new names.
- **End lines only where the PDF has them.** This paper loads `algpseudocode` with `noend`, so neither the PDF nor the Word file prints "end for" and "end if".
- **Comments on the right.** A `\Comment{...}` goes to the right margin of its line.
- **Rules above and below** the caption and under the last line, with "Algorithm 1" in bold.
- **Equation numbers inside the lines.** "(8)", "(9)" and "by (10)" in the picture are the paper's `\eqref` references, with the numbers the PDF prints.

The common packages are covered: `algpseudocode` and `algorithmicx`, `algorithmic`, `algorithm2e` and `algpseudocodex`. For `algorithm2e`, the vertical lines beside nested blocks are drawn in Word too.

## What you need to do

The source needs no change. Convert the paper and scroll to the algorithm:

1. **Put the project in one file.** Zip the folder, take the source `.tar.gz` from arXiv, or [download the Overleaf project as one .zip](/blog/en/posts/overleaf-project-zip-for-word/).
2. **Drop it into the [converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-algorithm-pseudocode-in-word).**
3. **Open the result in Word.** The first 3 pages are free, and a document of 3 pages or fewer comes back whole.

Each line of the algorithm is one Word paragraph with its own indent, so you can edit a step in place. The line numbers are typed text: if you add a line in Word, renumber the ones below it.

## Summary

- Algorithm blocks reach Word with line numbers, nested indents, `Require` and `Ensure` lines, comments and rules, as in the PDF.
- Indents are paragraph settings, so long lines wrap cleanly and the block is easy to edit.
- It works for `algpseudocode`, `algorithmicx`, `algorithmic`, `algorithm2e` and `algpseudocodex`.

**[Convert a .tex project →](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-algorithm-pseudocode-in-word)**
