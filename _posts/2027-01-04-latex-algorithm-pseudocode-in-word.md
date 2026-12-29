---
title: "LaTeX to Word Converter Online: Algorithms and Pseudocode Keep Their Layout"
date: 2027-01-04 09:00:00 +0900
lang: en
locale: en_US
permalink: /blog/en/posts/latex-algorithm-pseudocode-in-word/
categories: [LaTeXFlow, Guide]
tags: [latex, word, docx, tex-to-docx, latex-to-word, converter, online, algorithm, pseudocode]
math: false
pin: false
description: "A LaTeX to Word converter online that keeps algorithm blocks readable: the pseudocode reaches Word with its line numbers, the indents of nested blocks, Require and Ensure lines, comments and the rules around the caption, laid out as in the PDF."
---

<!-- R363 / R373 (web). Series "since 12-01", post 5. Target keyword: "latex to word converter online" (10-28 keyword list). Picture: arXiv:2612.10661 Algorithm 1 (K. Yang et al.; one algorithm shown, credited). -->

To get a LaTeX algorithm into Word, convert the paper with the online [.tex to Word converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-algorithm-pseudocode-in-word): the pseudocode arrives with its line numbers, indents and caption rules, laid out as in the PDF. Your source needs no change, and each step stays editable text in Word.

## Why pseudocode is hard to move by hand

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

## What you get in Word

This is Algorithm 1 of an IEEE journal paper: the PDF above, the Word file below.

![Algorithm 1 in the PDF and in Word. Both have a rule above and below the caption "Algorithm 1 Computation of the OTT of one event", bold Require and Ensure lines whose second line hangs under the first, line numbers 1 to 14 in a narrow column on the left, and three levels of indent under "for", "if" and the inner "for". In Word, lines 3 to 9 are marked: the "if" block with its nested "for" sits one and two levels in, as in the PDF.](/assets/img/posts/2027-01-04-latex-algorithm-pseudocode-in-word/01-algorithm-pdf-word.webp){: width="720" }
_Algorithm 1 from K. Yang et al., arXiv:2612.10661. The PDF column is narrow, so two lines wrap there that fit on one line in Word._

What carries over:

- **Line numbers,** in their own column on the left, numbered as in your PDF.
- **Indents for nested blocks.** Each level of `for`, `if` and `while` moves in by one step. A long line wraps under its own text, and its number stays where it is.
- **Require and Ensure lines,** bold, with the second line hanging under the first. If your paper calls them **Input:** and **Output:**, so does the Word file.
- **"end for" and "end if" lines** where your PDF prints them, and not where it leaves them out.
- **Comments** at the right of their line.
- **Rules above and below** the caption and under the last line, with "Algorithm 1" in bold.
- **Equation numbers inside the lines.** "(8)", "(9)" and "by (10)" in the picture are the numbers the PDF prints.

## How to convert your paper

1. **Put the project in one file.** Zip the folder, take the source `.tar.gz` from arXiv, or [download the Overleaf project as one .zip](/blog/en/posts/overleaf-project-zip-for-word/).
2. **Drop it into the [converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-algorithm-pseudocode-in-word)** and press **Convert to .docx**.
3. **Open the result in Word** and scroll to the algorithm. The first 3 pages are free, and a document of 3 pages or fewer comes back whole.

You can edit a step in place. If you add a line in Word, renumber the lines below it: the line numbers are plain text.

## FAQ

### How do I get a LaTeX algorithm into Word?

Convert the whole paper instead of retyping the block. The algorithm comes out with its caption, line numbers and indents, in the place it has in the paper.

### Can I edit the pseudocode in Word?

Yes. Every step is ordinary text, and the formulas inside the steps are Word equations.

### Are the line numbers kept?

Yes, as your PDF shows them. They are plain text, so after adding or deleting a step in Word you renumber by hand.

### Is there a LaTeX to Word converter online that I can try for free?

Yes. This one runs in the browser. The full report and the first 3 pages of the Word file cost nothing, and a paper of 3 pages or fewer is free in full.

### My algorithm is on page 5. Can I still see it for free?

The free file holds the first 3 pages. To check one algorithm, convert a short file that holds only that block and your preamble.

## Summary

- Algorithm blocks reach Word with line numbers, nested indents, Require and Ensure lines, comments and rules, as in the PDF.
- Long lines wrap cleanly, and every step is editable.
- The source needs no change.

More in this series: [headers, footers and page numbers](/blog/en/posts/latex-running-heads-word-headers-footers/) and [your own macros in equations](/blog/en/posts/latex-package-commands-macros-in-word/).

**[Convert a .tex project →](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-algorithm-pseudocode-in-word)**
