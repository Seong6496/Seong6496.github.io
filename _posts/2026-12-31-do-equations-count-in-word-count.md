---
title: "Do Equations Count in Word Count? Word, Overleaf and Google Docs™"
date: 2026-12-31 09:00:00 +0900
lang: en
locale: en_US
permalink: /blog/en/posts/do-equations-count-in-word-count/
categories: [LaTeX, Tutorial]
tags: [word-count, equations, word, overleaf, texcount, google-docs, latex]
math: false
pin: false
description: "Word counts each equation as one word, however long it is. Overleaf's TeXcount leaves equations out of the word count and lists them as a number of formulas. Google Docs™ counts every letter and number inside its own equations, and nothing for equation images. Measured on one paragraph, with what to do for a word limit."
---

<!-- Sources: .tmp/r327 (2026-12-14). Word 2016 on Windows, document built by Word itself (word-count.ps1, equations as Word equations), ComputeStatistics(wdStatisticWords) = the Review > Word Count figure. texcount = TeXcount 3.1.1 (MiKTeX) on sample.tex. Google Docs™ = test account, Tools > Word count; equations typed with Insert > Equation, LaTeX pasted as text, and the same text after LaTeXFlow Scan + Convert All. Overleaf's use of TeXcount: docs.overleaf.com/writing-and-editing/using-word-count. -->

In Word, each equation counts as **one word**, whether it is a single letter or a whole sum, and in Overleaf, whose word count runs TeXcount, equations are **not counted as words** at all. In Google Docs™, an equation made with the built-in equation editor adds **every letter and number group inside it**, and an equation inserted as an image adds **nothing**.

The numbers below come from one short paragraph measured in all three tools, followed by what to do when you have a word limit.

## 1. The test paragraph

One heading and one paragraph: 34 words of ordinary text, three inline equations and one displayed equation. In LaTeX:

```latex
\section{Energy of a system}

The kinetic energy of a particle of mass $m$ moving at speed $v$ is $E_k = \frac{1}{2} m v^2$.
Summing over all particles gives the total
\begin{equation}
  E = \sum_{i=1}^{n} \frac{1}{2} m_i v_i^2 ,
\end{equation}
which stays constant when no external force acts on the system.
```

The same text was then built in Word 2016 with Word equations, in Overleaf's counter, and in Google Docs™ three ways.

## 2. Word: one word per equation

Word's **Review → Word Count** on the paragraph:

| Same paragraph in Word 2016 | Words |
|---|---|
| Equations as Word equations (Insert → Equation) | **38** |
| Equations left as LaTeX source text | 50 |
| Text only, equations removed | 34 |

38 is the 34 words of text plus 4: one for each equation. Counted on its own, the `m` is one word, and so is the full `E = ∑ ½ mᵢvᵢ²` line. The length of an equation makes no difference.

LaTeX source pasted into Word as text inflates the count: `\frac{1}{2}` and the other commands become extra words, 50 in total here.

## 3. Overleaf: equations are counted as formulas, not words

Overleaf's **File → Word Count** runs TeXcount on the project's main file. TeXcount run on the `.tex` above gives:

| TeXcount on the same .tex | Count |
|---|---|
| Words in text | 30 |
| Words in headers | 4 |
| Number of math inlines | 3 |
| Number of math displayed | 1 |

The 34 words of text appear as 30 in the body and 4 in the heading. None of the three inline formulas or the displayed one adds a word; they are reported only as how many formulas there are. Overleaf's documentation adds that headers, captions, displayed math and references are left out of the main count by default.

If your rule counts formulas, TeXcount's `-sum` option adds each formula as one word. On this file the sum is 38, the same total Word gives.

To leave a part out of the count on purpose, such as the abstract or an appendix, wrap it in `%TC:ignore` … `%TC:endignore` in the `.tex`.

## 4. Google Docs™: depends on how the equation got there

**Tools → Word count** on the same paragraph:

| Same paragraph in Google Docs™ | Words |
|---|---|
| Equations made with Insert → Equation | **54** |
| Equations as LaTeX text (`$…$`, `$$…$$`) | 54 |
| Equations as images | **34** |

The built-in equation editor makes Google Docs™ count the pieces inside each equation. `m` counts as 1, `E_k = ½mv²` as 7 and the sum line as 11, which adds 20 to the 34 words of text:

![Google Docs™ document with the test paragraph: "Energy of a system", the sentence with m, v and E_k = ½mv² made with the Docs equation editor, the line E = Σ from i=1 to n of ½ m_i v_i², and "which stays constant when no external force acts on the system." Tools > Word count gives 54 words](/assets/img/posts/2026-12-31/02-docs-native-equations.png){: width="620" }

LaTeX left as text also gives 54 here, because the commands count as words.

Equations inserted as images add nothing. The paragraph below has the same text, with the LaTeX turned into equation images by the LaTeXFlow add-on (**Scan Document**, then **Convert All**), and Google Docs™ counts only the 34 words of text:

![The same paragraph in Google Docs™ after converting the LaTeX: m, v, E_k = ½mv² and the displayed sum E = Σ_{i=1}^{n} ½ m_i v_i² are equation images. Tools > Word count gives 34 words, the text alone](/assets/img/posts/2026-12-31/01-docs-equation-images.png){: width="620" }

## 5. Which number counts for your limit

The rule of the journal, university or course decides. Check which file it counts:

- **The limit is checked in Word** (a `.docx` submission, a thesis office that opens the file in Word): convert the `.tex` with the [LaTeX to Word converter](https://mathsystem.dev/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=do-equations-count-in-word-count) and read Word's count. Every equation comes out as a Word equation, so it adds exactly one word each, as in section 2.
- **The limit is checked on the `.tex`** (an Overleaf or TeXcount figure): use TeXcount's "Words in text" plus "Words in headers" if the rule includes headings. Equations are not in that figure.
- **The limit is checked in Google Docs™**: equations as images keep the count to the words of the text; equations from the built-in editor raise it by every symbol group.

When the rule says nothing about equations, the gap is the number of equations: 38 in Word against 34 in TeXcount on this paragraph. If you are close to the limit, ask which tool the count comes from.

## 6. FAQ

### Does Overleaf count equations in the word count?

No. Its word count runs TeXcount, which counts the words of the text and headers and lists inline and displayed formulas only as a number of formulas (section 3).

### Does Word count each symbol in an equation?

No. A Word equation counts as one word, from a single letter to a full sum (section 2). LaTeX source typed as text is different: each command adds to the count.

### How do I exclude equations from the word count in Word?

Word has no setting for it. Since each equation adds exactly one word, subtract the number of equations from Word's total: 38 − 4 = 34 on the paragraph above.

### Why is the Google Docs™ word count higher than Word's?

Equations made with the Google Docs™ equation editor are counted piece by piece, so `E_k = ½mv²` adds 7 words where Word adds 1. Equations inserted as images add none (section 4).

### Do inline and displayed equations count the same?

In Word, yes: one word each. In TeXcount, neither counts as a word, but they are listed on separate lines: math inlines and math displayed.

## Summary

1. **Word:** one word per equation, any size.
2. **Overleaf / TeXcount:** equations are not words; they appear as a count of inline and displayed formulas. `%TC:ignore` leaves a part out.
3. **Google Docs™:** built-in equations count every letter and number group; equation images count zero.
4. When the limit is checked in Word, convert the `.tex` with the [LaTeX to Word converter](https://mathsystem.dev/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=do-equations-count-in-word-count) and read the figure Word gives.
