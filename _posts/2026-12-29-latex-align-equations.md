---
title: "LaTeX align: Line Up Equations at the Equals Sign"
date: 2026-12-29 09:00:00 +0900
translations: { en: /blog/en/posts/latex-align-equations/, ko: /blog/posts/latex-align-equations/ }
lang: en
locale: en_US
permalink: /blog/en/posts/latex-align-equations/
categories: [LaTeX, Tutorial]
tags: [latex, align, aligned, amsmath, split, gather, intertext, equation-numbers, google-docs, equations]
math: false
pin: false
description: "Line up equations at the equals sign with LaTeX align: & before the sign, \\\\ between rows, align* for no numbers, aligned for one number. Several columns, text between rows, numbering one row, and the three errors that stop the build."
---

<!-- Sources: .tmp/r326 (2026-12-14). Every picture is pdflatex output from tex/*.tex made by make_figs.py (MiKTeX, amsmath + mathtools); the error messages in section 8 are copied from the .log files of tex/e1..e3. Section 9 picture and steps: 12-05 post (measured 2026-11-24, live LaTeXFlow). Section 10 picture (R332, 2026-12-15): .tmp/r326/conv/align-sample.tex converted on the live converter mathsystem.dev (bundle = main 96f3ef22, R328), Word 2016 ExportAsFixedFormat -> PDF -> pdftoppm 200 dpi -> .tmp/r332/crop.py. -->

To line up equations at the equals sign in LaTeX, put the rows in an `align` environment from the `amsmath` package, write `&` just before each `=`, and end every row except the last with `\\`. Use `align*` when the rows need no numbers, and `aligned` inside `equation` (or inside `\[ … \]`) when the whole block should get a single number.

The sections below show each case with the compiled output, then the errors you are most likely to meet. For one long formula broken over lines rather than several equations lined up, see [LaTeX Equation on Multiple Lines](/blog/en/posts/latex-equation-multiple-lines/).

## 1. The basic align

`align` needs `amsmath` in the preamble:

```latex
\usepackage{amsmath}
```

Then each row is one line of the derivation, `&` marks the point that lines up, and `\\` ends the row:

```latex
\begin{align}
  (a+b)^2 &= (a+b)(a+b) \\
          &= a^2 + ab + ba + b^2 \\
          &= a^2 + 2ab + b^2
\end{align}
```

![Compiled output: (a+b)² = (a+b)(a+b), then = a² + ab + ba + b², then = a² + 2ab + b², with the three equals signs exactly under each other and the numbers (1), (2), (3) at the right margin](/assets/img/posts/2026-12-29/01-align.png){: width="520" }

Three things decide the result:

- **`&` goes before the `=`**, not after it. LaTeX puts the left side flush right against the `&` and the right side flush left after it, so `&=` keeps the normal spacing around the sign. `=&` lines up the rows too, but the space after the sign is lost.
- **Rows two and three start with `&`** because they have no left side. The spaces before them in the source are only for reading; they change nothing in the output.
- **Every row gets a number.** That is what `align` does on its own; sections 2, 3 and 7 change it.

## 2. align*: the same, without numbers

Add a star and the numbers go away. Nothing else changes:

```latex
\begin{align*}
  (a+b)^2 &= (a+b)(a+b) \\
          &= a^2 + ab + ba + b^2 \\
          &= a^2 + 2ab + b^2
\end{align*}
```

![Compiled output of align*: the same three rows lined up at the equals signs, with no equation numbers](/assets/img/posts/2026-12-29/02-align-star.png){: width="320" }

This is the usual choice for a worked derivation that nothing else in the text refers to.

## 3. aligned: one number for the whole block

When the rows belong together as one result, number the block once. Put `aligned` inside `equation`:

```latex
\begin{equation}
\begin{aligned}
  (a+b)^2 &= (a+b)(a+b) \\
          &= a^2 + ab + ba + b^2 \\
          &= a^2 + 2ab + b^2
\end{aligned}
\end{equation}
```

![Compiled output: the three rows lined up at the equals signs, and a single number (1) at the right margin, level with the middle row](/assets/img/posts/2026-12-29/03-aligned.png){: width="520" }

`aligned` builds a block that has to sit inside a maths display: `equation` for a numbered block, `\[ … \]` or `equation*` for no number. That is also why it is the form to use wherever only one maths block is allowed, such as between `$$ … $$` in Google Docs™ (section 9).

## 4. align, align*, aligned, split or gather

The same two equations in each environment:

![Five compiled blocks with a label above each. align: a number on every row, (1) and (2). align*: no numbers. aligned inside equation: one number (3), centred on the block. split inside equation: f(x) = (x+1)² and = x² + 2x + 1, one number (4). gather: x + y = 5 and 2x − y = 4 centred, not lined up, numbers (5) and (6)](/assets/img/posts/2026-12-29/04-compare.png){: width="620" }

| Environment | Lines up at `&` | Numbers | Where it goes |
|---|---|---|---|
| `align` | yes | one per row | on its own |
| `align*` | yes | none | on its own |
| `aligned` | yes | from the outer environment | inside `equation`, `\[ … \]`, `$$ … $$` |
| `split` | yes, one column only | one, from the outer `equation` | inside `equation` only |
| `gather` / `gather*` | no, rows centred | one per row / none | on its own |

`split` is for one formula that runs over two or more rows; `aligned` is for several equations shown as one block. In practice they look alike, but `split` allows only one `&` per row and only inside `equation`, while `aligned` takes several columns (next section) and works inside any maths display.

## 5. Several columns: & and &&

Each extra pair of `&` starts another aligned column. In `align`, odd `&` signs mark alignment points and even ones separate the columns, so two systems side by side look like this:

```latex
\begin{align}
  x + y  &= 5,  &  a - b  &= 1, \\
  2x - y &= 4,  &  3a + b &= 11
\end{align}
```

For a note after each row, use `&&`: the double sign skips a column, so the note starts in its own column, lined up from row to row:

```latex
\begin{align*}
  f(x) &= x^2 + 1  && \text{for every real } x \\
  g(x) &= \sqrt{x} && \text{for } x \ge 0
\end{align*}
```

![Compiled output. Top: two systems side by side, x + y = 5 and 2x − y = 4 on the left, a − b = 1 and 3a + b = 11 on the right, each column lined up at its own equals sign, numbers (1) and (2). Bottom: f(x) = x² + 1 and g(x) = √x lined up at the equals signs, with the notes "for every real x" and "for x ≥ 0" starting at the same position](/assets/img/posts/2026-12-29/05-columns.png){: width="440" }

`\text{…}` comes from `amsmath` and keeps the words upright with normal spaces.

## 6. Text between rows: \intertext and \shortintertext

To put a sentence between two rows without breaking the alignment, use `\intertext{…}` right after a `\\`. The rows below it still line up with the rows above. `\shortintertext{…}` from the `mathtools` package does the same with less space around a short word:

```latex
\usepackage{mathtools}   % loads amsmath too
...
\begin{align}
  f(x) &= x^2 - 4x + 3 \\
\intertext{and completing the square gives}
  f(x) &= (x-2)^2 - 1, \\
\shortintertext{so}
  f(2) &= -1.
\end{align}
```

![Compiled output: f(x) = x² − 4x + 3 (1); the sentence "and completing the square gives" at the left margin; f(x) = (x − 2)² − 1, (2); the word "so" with less space around it; f(2) = −1. (3). All three equals signs are in the same column](/assets/img/posts/2026-12-29/06-intertext.png){: width="540" }

Closing the `align` and opening a new one after the sentence also works, but then each block lines up on its own and the equals signs no longer form one column.

## 7. Numbering one row, and referring to a row

Inside `align`, each row can be handled on its own:

- `\notag` (or `\nonumber`) removes the number from that row.
- `\label{…}` names that row's number, and `\eqref{…}` prints it in the text with its parentheses.
- `\tag{…}` replaces the number with your own mark.

```latex
\begin{align}
  (a+b)^2 &= (a+b)(a+b) \notag \\
          &= a^2 + 2ab + b^2 \label{eq:square} \\
  (a-b)^2 &= a^2 - 2ab + b^2 \tag{$\ast$}
\end{align}
By \eqref{eq:square}, $(3+1)^2 = 9 + 6 + 1 = 16$.
```

![Compiled output: the first row (a+b)² = (a+b)(a+b) with no number; the second row = a² + 2ab + b² numbered (1); the third row (a−b)² = a² − 2ab + b² marked (∗); below, the sentence "By (1), (3+1)² = 9 + 6 + 1 = 16."](/assets/img/posts/2026-12-29/07-numbering.png){: width="540" }

Put `\label` and `\notag` before the `\\` of their row. After the `\\` they belong to the next row. Compile twice so the reference picks up the number.

## 8. Three errors that stop the build

These are the messages pdflatex prints for the three most common mistakes, copied from the log:

![Three error messages in red, each under a grey label. "& inside equation": ! Misplaced alignment tab character &. "blank line inside align": ! Paragraph ended before \align was complete. "align inside $$ ... $$": ! Package amsmath Error: Erroneous nesting of equation structures;](/assets/img/posts/2026-12-29/08-errors.png){: width="620" }

**`Misplaced alignment tab character &`.** An `&` appeared outside an environment that aligns. The usual cause is copying rows into `equation`, or into `\[ … \]`, without `aligned`. Use `align`, or wrap the rows in `aligned`:

```latex
\begin{equation}
\begin{aligned}
  (a+b)^2 &= a^2 + 2ab + b^2
\end{aligned}
\end{equation}
```

**`Paragraph ended before \align was complete`.** There is an empty line inside the environment. LaTeX reads an empty line as the end of a paragraph, which a maths display cannot contain. Delete the empty line; if you want space in the source, put a `%` on that line.

**`Erroneous nesting of equation structures`.** `align` was placed inside `$$ … $$`, `\[ … \]` or `equation`. `align` is a display on its own and cannot sit inside another one. Take the outer delimiters away, or keep them and change `align` to `aligned`:

```latex
\[
\begin{aligned}
  f(x) &= x^2 - 4x + 3 \\
       &= (x-2)^2 - 1
\end{aligned}
\]
```

## 9. The same alignment in Google Docs™

Google Docs™ has no `align`, and its own equation editor holds one line per equation. With the free [LaTeXFlow add-on](https://workspace.google.com/marketplace/app/latexflow/59137436133?flow_type=2&utm_source=blog&utm_medium=post&utm_campaign=latex-align-equations), the `aligned` form from section 3 works as it is. Type it in the document between `$$` signs on one line, with `\tag{…}` after `\end{aligned}` if the block needs a number:

```
$$\begin{aligned} a + b &= 5 \\ 2a - b &= 4 \end{aligned} \tag{2}$$
```

Then open **Extensions → LatexFlow → Open Equation Panel**, and on the **Scan** tab press **🔍 Scan Document** and **⚡ Convert All**. Each block becomes one equation image with its rows lined up at the `&`:

![After Convert All and centring in Google Docs™: "Expanding the square:" followed by f(x) = (x + 1)² and = x² + 2x + 1 with the equals signs exactly under each other; then "A numbered system:" with a + b = 5 and 2a − b = 4 aligned on their equals signs and one number (2) beside both lines](/assets/img/posts/2026-12-05/02-aligned-converted.png){: width="680" }

The converted block keeps its LaTeX, so **↩ Revert to LaTeX** on the same tab brings the source back for editing. The full walkthrough, including the Tab-key workaround without an add-on, is in [How to Align Equations in Google Docs™](/blog/en/posts/align-equations-in-google-docs/).

## 10. A .tex paper going to Word

When the paper is written in LaTeX and has to be sent as a Word file, drop the `.tex` (or the project `.zip`) into the [LaTeX to Word converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-align-equations). The `align` rows stay lined up at `=` with their numbers at the right margin, and each `\eqref` is a Word cross-reference to the right number:

![A short .tex example opened in Word 2016 after conversion. Inside a red box: (a+b)² = (a+b)(a+b), then = a² + ab + ba + b² numbered (1), then = a² + 2ab + b². numbered (2), with the three equals signs in one column. Below: "The middle step (1) only collects terms; (2) is the result." and the aligned system x + y = 5, 2x − y = 4 with one number (3)](/assets/img/posts/2026-12-29/10-converter-align-word.png){: width="720" }

The equations are Word equations you can edit, and the report and the first 3 pages are free.

## 11. FAQ

### How do I align equations in LaTeX?

Load `amsmath`, put the rows in `\begin{align} … \end{align}`, write `&` before each `=` and `\\` at the end of every row but the last (section 1).

### What is the difference between align and aligned?

`align` is a display environment that numbers every row. `aligned` is a block that goes inside another display (`equation`, `\[ … \]`, `$$ … $$`) and gets at most one number, from that outer display (sections 3 and 4).

### How do I use align without numbering?

Use `align*` for no numbers at all (section 2), or `\notag` on the rows that should not have one (section 7).

### Is "tex align" the same as LaTeX align?

Yes. `align` comes from the `amsmath` package, which every current LaTeX distribution and Overleaf include. Plain TeX has its own `\eqalign`, but in a LaTeX document `align` is the one to use.

### Why do I get "Misplaced alignment tab character &"?

An `&` is outside an aligning environment, usually rows copied into `equation` or `\[ … \]`. Use `align`, or wrap the rows in `aligned` (section 8).

## Summary

1. `\usepackage{amsmath}`, then `\begin{align} … \end{align}` with `&=` and `\\`.
2. `align*` for no numbers, `\notag` for one row, `aligned` inside `equation` for one number per block.
3. `&&` for another column or a note, `\intertext` for a sentence between rows.
4. No empty lines inside, and no `align` inside `$$` or `\[ … \]`; use `aligned` there.
5. In Google Docs™, type `$$\begin{aligned} … \end{aligned}$$` and convert it with [LaTeXFlow](https://workspace.google.com/marketplace/app/latexflow/59137436133?flow_type=2&utm_source=blog&utm_medium=post&utm_campaign=latex-align-equations): Scan and Convert All are free.
6. A `.tex` paper going to Word: the [LaTeX to Word converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=latex-align-equations) keeps `align` rows lined up at `=` with their numbers.
