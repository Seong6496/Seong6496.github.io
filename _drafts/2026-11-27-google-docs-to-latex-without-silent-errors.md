---
title: "Equations That Compile but Are Wrong: Checking a Google Docs™ to LaTeX Conversion"
date: 2026-11-27 09:00:00 +0900
lang: en
locale: en_US
permalink: /blog/en/posts/google-docs-to-latex-without-silent-errors/
categories: [Google Docs, Reference]
tags: [google-docs, latex, export, equations, conversion, docx]
math: false
pin: false
description: "We converted the same Google Docs™ documents to LaTeX two ways: the usual free route (download as .docx, run a converter) and LaTeXFlow Export. The free route compiled every time, and that was the problem: 5 of 25 equations came out wrong with no warning, and documents with typed LaTeX or equation images lost all of their math. What we measured, where the free route is fine, and how to export without silent errors."
---

<!-- DRAFT (R201, 2026-11-03). Numbers: the R194 report in the addon repo .tmp (measured 2026-11-03). User rule: no competitor or product names in title, headings or body — the alternative is "the usual free route". Doc B is excluded from claims except the one fair line in section 5. Not scheduled; date is a placeholder. -->

The equations a converter gets wrong usually still compile. That is what makes them dangerous: the `.tex` builds, the PDF looks finished, and the missing square root turns up weeks later, in a reviewer's comment or in print.

We took the same Google Docs™ documents to LaTeX two ways on 3 November 2026 and checked every equation by hand:

- **The usual free route:** File › Download › Microsoft Word (.docx) in Google Docs™, then a widely used open-source document converter, current release, default settings, run on the command line.
- **LaTeXFlow Export:** the add-on's Export / Import tab, Full document, then Convert to LaTeX.

Both routes produced a `.tex` that compiled for each of the three documents below. What differed was what was *in* it.

## 1. The results

| Document | Usual free route | LaTeXFlow Export |
|---|---|---|
| **A** — 25 equations made with Docs' own equation editor | Compiles. **20 of 25 right, 5 wrong**, 0 warnings | Compiles. **25 of 25** match what Docs shows. "Nothing skipped" |
| **C** — 6 equations converted to images with LaTeXFlow Scan, 6 typed as LaTeX (`$…$`, `\(…\)`, `$$…$$`, `\[…\]`) | Compiles. **0 of 12 become math**: the images stay pictures, the typed LaTeX comes out as escaped text | Compiles. **12 of 12 become math** (8 inline, 4 display). A price written as `$5` stays a price |
| **D** — a full paper, about 3,500 words, 199 equations typed as LaTeX | Compiles. **0 of 199 become math**: every `$` is escaped, so the whole paper's maths prints as visible LaTeX source | Compiles. **199 of 199 become math**. 8 warnings shown, all saying the same thing: a citation has no entry in the bibliography (none had been saved for this document) |

Times for LaTeXFlow Export were 4.6 s (A and C) and 5.6 s (D).

<!-- TODO shot: side by side, the compiled PDF of document A from both routes, cropped to E01 (the quadratic formula) — left: the root missing, right: correct. Use .tmp/r194/p/cA/A.pdf and .tmp/r194/l/cA PDF. -->

## 2. The five that compiled anyway

Document A is the fairest test for the free route: every equation was built with Docs' own editor, so the `.docx` holds real Word-format equations, which converters handle well. Twenty came out right, including sums, integrals, limits, accents and Greek letters. These five did not:

| # | What Docs shows | What the free route wrote | What was lost |
|---|---|---|---|
| E01 | the quadratic formula, x = (−b ± √(b²−4ac)) / 2a | `x = \frac{- b \pm}{2a}` | the whole square root |
| E02 | 1 / (σ√(2π)) e^… | `\frac{1}{\sigma}e^{…}` | `\sqrt{2\pi}` |
| E03 | √(1/2) | `\(\)` | everything — an empty equation |
| E04 | x̄ (a bar over x) | `\underline{x}` | the bar moved below the letter |
| E22 | ∫₀^∞ e^(−x²) dx = √π / 2 | `= \frac{}{2}` | `\sqrt{\pi}` — an empty numerator |

Four of the five are the same shape: a root inside a fraction, or a fraction inside a root. A root on its own (`\sqrt[n]{x}`) came through. None of the five produced a warning, and the file compiled without complaint. The only way to find them was to compare each equation with the document.

LaTeXFlow reads Docs' equations directly from the document instead of from a `.docx` copy, and all 25, these five included, came out as Docs shows them.

<!-- TODO shot (optional): Docs view of E01–E04 next to the free route's PDF of the same lines. -->

## 3. When the maths is not a Docs equation

Many documents never use Docs' equation editor. The maths is typed as LaTeX between dollar signs, pasted from a chatbot, or already converted to images by an add-on. In a `.docx` copy, none of that is an equation any more:

- **Typed LaTeX** is ordinary text, so the converter escapes it: `$a^2+b^2=c^2$` becomes `\$a\^{}2+b\^{}2=c\^{}2\$`, and the PDF shows the dollar signs and carets.
- **Equation images** stay images. Their LaTeX survives only inside the picture's alt text, where it is escaped too.

That is why documents C and D came out with no maths at all on the free route — 0 of 12 and 0 of 199 — while still compiling.

LaTeXFlow Export reads all three kinds in the same pass: Docs equations, LaTeX typed between any of the four delimiters, and equation images made with LaTeXFlow Scan (it takes the LaTeX back from the image). In C and D every one of them became maths in the `.tex`.

## 4. Warnings you can see

Across the three documents the free route reported **0 warnings**. LaTeXFlow writes what it could not do into two places: the sidebar, and a comment block at the top of the `.tex`.

In document D those were 8 lines saying a `\cite{…}` key had no entry in the bibliography — true, because no `.bib` had been saved for that document. Adding one in the sidebar's Bibliography (.bib) box fixes it. The same document also had 4 commands left over from an earlier LaTeX import (an affiliation line and two table commands) that Export printed as visible code rather than guessing; they are easy to spot in the PDF and to fix in the `.tex`.

A warning you can read is a fix you can make before the file goes anywhere. A wrong equation that compiles is one you have to find yourself.

## 5. When the free route is fine

It is a good route when:

- **the document already lives in Word**, or you have a `.docx` and no Google Docs™ copy;
- **you are offline**, or converting **many files in a batch** from the command line;
- the content is mostly **structure**: in our tests it kept headings, nested lists, list numbering that continues, merged table columns, strikethrough and sub/superscripts well (we could not compare LaTeXFlow on that document — see below), and in document A it wrote `\log` upright where LaTeXFlow wrote it as plain letters.

It is also free and needs no add-on permission. And to be complete: on one of our four test documents, LaTeXFlow could not open the document at all, while the free route produced a file. We are looking into why; it is not counted in the table above.

What the free route cannot know is what was lost: check every equation that contains a root, a fraction or an accent, and do not use it on documents whose maths is typed LaTeX or images.

## 6. Exporting with LaTeXFlow, step by step

1. In the Google Docs™ document, open **Extensions → LatexFlow → Open Equation Panel**.
2. Go to the **Export / Import** tab. Export needs a license key; activate it once in the License section.
3. Optional: paste your `.bib` into **Bibliography (.bib)** so that citations resolve.
4. Choose **Full document** and press **Convert to LaTeX**.
5. Read the summary line and the warnings under it.
6. Press **Download .tex**, or **Open in Overleaf** to send the file straight to a new project.

<!-- TODO shot: the sidebar after Convert to LaTeX on document D — the summary with 199 text equations and the 8 citation warnings listed (live v17). -->

The full walkthrough with every screen is in [Google Docs™ to LaTeX: Exporting a Document with LaTeXFlow, Step by Step](/blog/en/posts/latexflow-export-import-walkthrough/). License keys are in the [LaTeXFlow store](https://teolemma.lemonsqueezy.com/?utm_source=blog&utm_medium=post&utm_campaign=google-docs-to-latex-without-silent-errors); what Export converts is in the [Export & Import guide](/latexflow/export/).

## 7. FAQ

**Can I convert Google Docs™ to LaTeX for free?**
Yes: download the document as .docx and run a document converter on it. Check every equation afterwards — in our test 5 of 25 came out wrong without a warning, and typed LaTeX or equation images did not become maths at all.

**Why does my converted LaTeX compile but show the wrong equation?**
Because a converter that drops part of an equation still writes valid LaTeX. An empty fraction or a missing root is not an error to the compiler. Compare the PDF with the document, equation by equation.

**Does LaTeXFlow Export keep LaTeX I typed between dollar signs?**
Yes. Typed LaTeX between `$…$`, `$$…$$`, `\(…\)` or `\[…\]`, Docs equations and LaTeXFlow equation images all become maths in the `.tex`. In our test that was 12 of 12 and 199 of 199.

## 8. Summary

- Both routes compiled on all three measured documents.
- The usual free route: 5 of 25 Docs equations silently wrong; 0 of 12 and 0 of 199 typed or image equations became maths; 0 warnings.
- LaTeXFlow Export: 25 of 25, 12 of 12, 199 of 199, with every problem it found listed in the sidebar and the file.
- If your maths matters, export from the document itself: **Export / Import → Convert to LaTeX → Download .tex** or **Open in Overleaf**.
