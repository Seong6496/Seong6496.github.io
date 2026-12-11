---
title: "Long Equations From LaTeX Now Break Across Lines in Word"
date: 2026-12-13 09:00:00 +0900
lang: en
locale: en_US
permalink: /blog/en/posts/long-latex-equation-wraps-in-word/
categories: [LaTeXFlow, Guide]
tags: [latex, word, docx, tex-to-docx, equations, line-break, subscripts]
math: false
pin: false
description: "A long LaTeX display full of subscripts and powers used to come out of the .tex to Word converter as one line that ran off the page. Word now breaks it at a plus or equals sign, with normal spacing, and the source needs no change."
---

<!-- R316 (web, 2026-12-11). Series "since 12-01", post 2. Feature = R313 (script base = last atom; live build 700b4b3, 12-09).
Picture: a short example document (not from a paper), Word 2016. Before = R312 bundle (.tmp/r313/old_r312.bundle.js), After = live bundle 700b4b3 from mathsystem.dev. Sources + script: F:\github\google-docs-latex-addon\.tmp\r316\ (b2.json, probe.js, crop.py, p2/).
User 12-10: no internal test numbers in posts. -->

Some equations are long because the math is long. A fitted polynomial, a sum written out term by term, an expansion you want the reader to see in full:

```latex
\[
p(x)=a_0+a_1x+a_2x^2+a_3x^3+a_4x^4+ \dots +a_{17}x^{17}+a_{18}x^{18},
\]
```

LaTeX keeps a display like this on one line, and you break it yourself if it doesn't fit. Word works differently. When an equation is wider than the page, Word breaks it at a `+`, `−` or `=` and continues on the next line, indented under the first.

That only works when Word can see those signs. Until this week, in equations like the one above, our [.tex to Word converter](/blog/en/posts/latex-to-word-converter-open/) tied each `+` to the term after it. Word saw one long block with nowhere to break, so the line ran past the right edge of the page. The spacing was tight too, because Word puts no space around a sign it doesn't treat as a sign.

## What changed

In TeX, a subscript or a power belongs to the single letter or number in front of it. In `+a_2x^2`, the `2` on `a` belongs to `a`, the power belongs to `x`, and the `+` stands on its own. The converter now reads it the same way. The `+` becomes a sign Word can break at, with normal space on both sides.

Here is the same paragraph in Word, converted before and after the change:

![The same paragraph in Word, converted before and after the change. Before: p(x) sits on a line of its own, "= a0+a1x" on the next, and the rest of the sum runs past the right edge of the page with no space around the plus signs. After: the equation starts on one line with normal spacing and continues on a second line that starts with "+ a12 x12", indented under the first.](/assets/img/posts/2026-12-13-long-latex-equation-wraps-in-word/01-long-equation-before-after.webp){: width="720" }
_A short example document opened in Word 2016. Top: the converter's output before the change. Bottom: the same source today._

The change applies to every equation in the file, inline ones included. Equations that already looked right before still look the same.

## What you need to do

The source stays as it is. Convert the paper again and the long displays break on their own:

1. **Put the project in one file.** Zip the folder, take the source `.tar.gz` from arXiv, or [download the Overleaf project as one .zip](/blog/en/posts/overleaf-project-zip-for-word/).
2. **Drop it into the [converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=long-latex-equation-wraps-in-word).**
3. **Open the first 3 pages in Word.** The free preview shows whether a long equation on those pages breaks the way you want before you pay for the full file.

If you converted a paper before this change and it has long sums, polynomials or expansions, it is worth converting it again.

## When you want the break somewhere else

Word picks the break itself: it fills the line as far as it can and continues at the last sign that fits. That is fine for a long sum. For a derivation where each step should start on its own line, tell LaTeX where to break, and the Word file keeps your lines:

```latex
\begin{multline*}
p(x)=a_0+a_1x+a_2x^2+a_3x^3+a_4x^4+a_5x^5+a_6x^6+a_7x^7+a_8x^8 \\
  +a_9x^9+a_{10}x^{10}+ \dots +a_{18}x^{18}
\end{multline*}
```

`multline`, `split` and `align` all work this way. [LaTeX Equation on Multiple Lines](/blog/en/posts/latex-equation-multiple-lines/) shows which one to use for which kind of equation.

## Try it on your paper

Zip the project, drop it in and open the first 3 pages. If a long equation still runs off the page, write to support@mathsystem.dev and paste that equation from your source.

**[Convert a .tex project →](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=long-latex-equation-wraps-in-word)**
