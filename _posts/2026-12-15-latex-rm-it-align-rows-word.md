---
title: "Old \\rm and \\it Inside align: Rows Now Stay Rows in Word"
date: 2026-12-15 09:00:00 +0900
lang: en
locale: en_US
permalink: /blog/en/posts/latex-rm-it-align-rows-word/
categories: [LaTeXFlow, Guide]
tags: [latex, word, docx, tex-to-docx, align, eqnarray, equations]
math: false
pin: false
description: "Older LaTeX papers switch fonts with \\rm or \\it inside align and eqnarray. The .tex to Word converter could run those rows together and print the & signs. Each row now stays its own row in Word, aligned as in your PDF."
---

<!-- R316 (web, 2026-12-11). Series "since 12-01", post 3. Feature = R312 (open scopes end at & / \\ / \end, live build 700b4b3, 12-09).
Picture: a short example document (not from a paper), Word 2016. Before = pre-R312 bundle (.tmp/r312/old_e3c12d76.bundle.js), After = live bundle 700b4b3 from mathsystem.dev. Sources + script: F:\github\google-docs-latex-addon\.tmp\r316\ (b2.json, probe.js, crop.py, p3/).
Probe (same folder, b3.json): eqnarray*, align*, split break on the old bundle and are rows on the live one; numbered align was rows on both.
User 12-10: no internal test numbers in posts. -->

Papers written before `\mathrm` and `\textit` became the habit switch fonts the older way. `\rm` turns on upright letters and `\it` turns on italics, and both stay on until something turns them off:

```latex
\begin{eqnarray*}
W &=& \int_a^b F(x)\, \rm d x \\
  &=& \Big[ \frac{1}{2} k x^2 \Big]_a^b \\
  &=& \frac{k}{2}\,(b^2 - a^2),
\end{eqnarray*}
```

You see it in arXiv sources, in older thesis templates and in lecture notes that have been copied forward for years. LaTeX still compiles it, because in TeX every cell of an `eqnarray` or `align` is a group of its own. The `\rm` before `d x` ends at the line break, and the next row starts fresh.

Until last week our [.tex to Word converter](/blog/en/posts/latex-to-word-converter-open/) let the `\rm` run on to the next closing brace instead. In a block like the one above, that swallowed the `\\` and the `&` signs that come after it. Word got the whole block as one long row, with the `&` signs printed as characters and every letter after the `\rm` upright.

## What changed

The converter now ends an open font switch where TeX ends it: at `&`, at `\\`, at `\end{...}` and at the end of the group. Each row goes to Word as its own row, lined up at the `=` signs.

Here is the same paragraph in Word, converted before and after the change:

![The same paragraph in Word, converted before and after the change. Before: one line reading "W = ∫ F(x) dx& = [½kx²]&= k/2 (b² − a²)," with the ampersands printed and k, x, a and b upright. After: three rows aligned at the equals signs, W = ∫ F(x) dx, then = [½kx²] from a to b, then = k/2 (b² − a²), with the letters in italics.](/assets/img/posts/2026-12-15-latex-rm-it-align-rows-word/01-rm-align-before-after.webp){: width="720" }
_A short example document opened in Word 2016. Top: the converter's output before the change. Bottom: the same source today._

The same rule covers the other old switches written the same open way: `\it`, `\bf`, `\sf`, `\tt`, `\cal` and `\color{...}`. It works the same in `eqnarray`, `align*`, `split` and `array`. A row that never had a font switch looks the same as before.

## What you need to do

The source stays as it is. You don't have to replace `\rm` with `\mathrm` before converting:

1. **Put the project in one file.** Zip the folder, take the source `.tar.gz` from arXiv, or [download the Overleaf project as one .zip](/blog/en/posts/overleaf-project-zip-for-word/).
2. **Drop it into the [converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-rm-it-align-rows-word).**
3. **Open the first 3 pages in Word.** If an aligned block falls on those pages, the free preview shows its rows before you pay for the full file.

If you converted an older paper before this change and an aligned derivation came out as one line with `&` in it, convert it again.

## Writing new LaTeX

For new work, `\mathrm{d}x` and `\mathit{x}` are the safer choice. They take an argument, so anyone reading the source can see where the font change ends. The converter handles both forms, so there is no need to change old sources by hand.

## Try it on your paper

Zip the project, drop it in and open the first 3 pages. If a row still runs into the next one, write to support@mathsystem.dev and paste that block from your source.

**[Convert a .tex project →](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-rm-it-align-rows-word)**
