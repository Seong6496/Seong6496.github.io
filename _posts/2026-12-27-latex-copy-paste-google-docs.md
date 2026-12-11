---
title: "LaTeX Copy and Paste Into Google Docs™: Snippets From a .tex File or Overleaf"
date: 2026-12-27 09:00:00 +0900
lang: en
locale: en_US
permalink: /blog/en/posts/latex-copy-paste-google-docs/
categories: [Google Docs, Guide]
tags: [google-docs, latex, copy-paste, overleaf, aligned, equations, add-on]
math: false
pin: false
description: "Copying a passage from your .tex file or Overleaf into Google Docs™: the inline $…$ may turn into Docs equations by itself, but align blocks, \\label and \\cite stay as raw text. Put each display block on one line between $$…$$, use aligned with \\tag for the paper's number, and convert it with the free LaTeXFlow add-on."
---

<!-- R318 (web, 2026-12-11). Target keyword: "latex copy and paste into google doc" (SC, 10-28 keyword study); chatbot answers are the 11-09 post, whole files the 10-12 post. Checked 2026-12-11 on the test account with the live add-on: inline $...$ pasted -> Docs equations by itself; \begin{align}...\end{align} over several lines stays text and Scan finds nothing, also with $$ around the multi-line block; one line $$\begin{align}...$$ -> rendered with its own (1), (2); one line $$\begin{aligned}...\end{aligned} \tag{2.3}$$ -> found, converted, (2.3) shown; \cite{evans} stays text. -->

To copy LaTeX from a `.tex` file or Overleaf into Google Docs™, paste the passage, then put each displayed equation on **one line** between `$$…$$` and convert it with the free LaTeXFlow add-on. Inline `$…$` maths often turns into Docs equations by itself on the paste, but `align` blocks, `\label`, `\ref` and `\cite` stay as raw text until you rewrite them.

Below is one passage from a paper, pasted and fixed step by step. For a chatbot answer instead of your own source, see [how to copy math from ChatGPT to Google Docs™](/blog/en/posts/copy-latex-from-chatgpt-to-google-docs/); for a whole `.tex` file, see [how to convert a LaTeX file to Google Docs™](/blog/en/posts/latex-file-into-google-docs-what-works-today/).

## 1. What a plain paste does

This passage was copied from the source of a paper:

```latex
By Lemma 2.1, the energy satisfies $E(t) \le E(0)\, e^{-2\kappa \pi^2 t / L^2}$ for all $t \ge 0$, and
\begin{align}
  E'(t) &= -\kappa \int_0^L (\partial_x u)^2 \, dx \label{eq:diss} \\
        &\le -\frac{2\kappa\pi^2}{L^2} E(t).
\end{align}
The rate is sharp \cite{evans}.
```

Pasted into Google Docs™, the two inline formulas became Docs equations by themselves. The `align` block came in as four lines of LaTeX, with `\label` and `\cite` as text.

![The pasted passage in Google Docs™: the first line with the two inline formulas already shown as equations, then the lines \begin{align}, the two rows with &=, \label{eq:diss} and \\, and \end{align} as plain text, boxed in red, and the last line "The rate is sharp \cite{evans}."](/assets/img/posts/2026-12-27-latex-copy-paste-google-docs/01-pasted.webp){: width="520" }
_Inline maths converted by Docs; the align block stays as text._

The add-on's Scan finds nothing in those four lines: a display block has to sit between `$$…$$`, and within one line of the document.

## 2. Fix the block, step by step

1. **Join the block into one line** and put it between `$$` and `$$`.
2. **Change `align` to `aligned`.** `align` numbers every row on its own, (1), (2), which will not match your paper. `aligned` gives one block with no numbers.
3. **Add the paper's number with `\tag`** after `\end{aligned}`, for example `\tag{2.3}`, and delete the `\label`.
4. **Replace `\cite{…}` and `\ref{…}`** with what the PDF shows, such as `[1]` or `Lemma 2.1`.

The block now reads:

```latex
$$\begin{aligned} E'(t) &= -\kappa \int_0^L (\partial_x u)^2 \, dx \\ &\le -\frac{2\kappa\pi^2}{L^2} E(t). \end{aligned} \tag{2.3}$$
```

## 3. Convert it

1. **Install the add-on** once ([LaTeXFlow on the Google Workspace Marketplace](https://workspace.google.com/marketplace/app/latexflow/59137436133?flow_type=2&utm_source=blog&utm_medium=post&utm_campaign=latex-copy-paste-google-docs)) and open **Extensions → LaTexFlow → Open Equation Panel**.
2. On the **Scan** tab, press **Scan Document.** The block is listed with its preview and the number (2.3).
3. **Press Convert All.**

![The Scan tab: "Found 1 equation(s) — display: 1, inline: 0", 0 / 1 converted, and a card boxed in red with the two-line aligned equation, the number (2.3) at the right, its LaTeX source and the Insert into Docs button.](/assets/img/posts/2026-12-27-latex-copy-paste-google-docs/02-one-line-scanned.webp){: width="280" }
_Scan finds the one-line block._

![The passage after Convert All: the first line with its two inline equations, then the two-line aligned equation with E'(t) on the first row and the inequality on the second, numbered (2.3) and boxed in red, then "The rate is sharp."](/assets/img/posts/2026-12-27-latex-copy-paste-google-docs/03-converted.webp){: width="535" }
_The passage in Google Docs™ with the paper's equation number._

The two inline formulas that Docs converted on the paste are Docs equations. Scan leaves them alone, and the add-on's Export still reads them if you take the document back to LaTeX.

## 4. Other things to change before you paste

- **Your own commands.** Commands defined in your preamble with `\newcommand`, such as `\R` or `\norm`, are unknown outside your `.tex`. Replace them with the standard commands (`\mathbb{R}`, `\lVert x \rVert`).
- **Other numbered environments.** `equation` becomes `$$ … \tag{n} $$`; `gather` and `multline` become `aligned` blocks or separate `$$…$$` lines.
- **Comments.** Delete lines that start with `%`; they are pasted as text.

## 5. FAQ

**Why does pasted LaTeX stay as text in Google Docs?**
Docs converts some pasted `$…$` into its own equations, and the range differs between accounts. Environments such as `align`, and anything outside dollar signs, stay as text. An add-on converts the rest.

**Can I paste a whole section with several equations?**
Yes. Fix each display block as above, then one Scan Document and Convert All converts every `$…$` and `$$…$$` in the document at once.

**Will the equation numbers match my paper?**
Only if you give them: `\tag{2.3}` shows (2.3). Without a tag, `aligned` and `$$…$$` have no number.

**Can I edit an equation after converting it?**
Yes. Select it, press **Revert to LaTeX** on the Scan tab, edit the text and convert again.

## Try it with one passage

Copy one paragraph and its equation from your paper, put the block on one line between `$$…$$`, and convert it. The rest of the section follows the same four changes.

Get the add-on: [LaTeXFlow for Google Docs™](https://workspace.google.com/marketplace/app/latexflow/59137436133?flow_type=2&utm_source=blog&utm_medium=post&utm_campaign=latex-copy-paste-google-docs).
