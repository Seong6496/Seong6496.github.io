---
title: "How to Write a Paper in Google Docs™ (and Hand In LaTeX)"
date: 2026-12-21 09:00:00 +0900
lang: en
locale: en_US
permalink: /blog/en/posts/write-paper-in-google-docs/
categories: [Google Docs, Guide]
tags: [google-docs, paper, latex, overleaf, export, equations, co-authors]
math: false
pin: false
description: "Write the paper in Google Docs™ with your co-authors and hand in LaTeX at the end: title and heading styles, equations typed as LaTeX, then one export to a .tex file you can open in Overleaf. Five steps, each shown in a real document."
---

<!-- R318 (web, 2026-12-11). Target keyword: "write paper in google docs" (Trends ~6, 10-28 keyword study); "google docs to latex" is the 10-21 page and is only linked. Pictures: live LaTeXFlow add-on, test account, 2026-12-11. Export run as the free preview (no license on the account), so the .tex picture shows the start of the file only. Title -> \title, Heading 1 -> \section seen in that preview; lists -> itemize from the 10-21 post. -->

To write a paper in Google Docs™ and hand in LaTeX, set up the draft with the **Title** and **Heading** styles, type every equation as LaTeX between `$…$` or `$$…$$`, and export the finished document to a `.tex` file with the LaTeXFlow add-on. Your co-authors edit and comment in Docs as usual, and the LaTeX file is made once, at the end.

The steps below follow one short draft from the first line to the exported file.

## 1. Set up the draft

1. **Title:** type the paper's title and give it the **Title** paragraph style (the style menu left of the font, which reads **Normal text** by default).
2. **Sections:** give each section heading the **Heading 1** style (**Ctrl+Alt+1**, or **⌘+Option+1** on a Mac). Body text stays **Normal text** (**Ctrl+Alt+0**).
3. **Equations:** type them as LaTeX. Inline maths goes between single dollar signs, `$E(t)=\frac{1}{2}\int_0^L u^2\,dx$`, and a displayed equation between double ones on its own line, `$$\partial_t u = \kappa\, \partial_{xx} u .$$`.

Type the equations rather than pasting them. Docs can turn pasted `$…$` into its own equations by itself, and those are harder to check than the LaTeX you wrote.

![A Google Docs™ draft: the title Energy Decay for the Heat Equation, the heading Introduction, three lines of body text with LaTeX between dollar signs, the heading Energy decay, and two more lines with LaTeX, one of them a display equation between double dollar signs.](/assets/img/posts/2026-12-21-write-paper-in-google-docs/01-draft-latex-text.webp){: width="615" }
_The draft with its equations still as LaTeX text._

## 2. See the equations while you write

**4. Convert the LaTeX** with the free add-on: [install LaTeXFlow](https://workspace.google.com/marketplace/app/latexflow/59137436133?flow_type=2&utm_source=blog&utm_medium=post&utm_campaign=write-paper-in-google-docs), open **Extensions → LaTexFlow → Open Equation Panel**, and on the **Scan** tab press **Scan Document**, then **Convert All**. Each `$…$` and `$$…$$` becomes a drawn equation in the text.

![The same draft after Convert All: the title and the two headings unchanged, and every formula now drawn as an equation in the text, including the integral for E(t) and the two-sided inequality in the Energy decay section.](/assets/img/posts/2026-12-21-write-paper-in-google-docs/02-draft-converted.webp){: width="625" }
_The draft after Convert All._

Each drawn equation keeps its LaTeX. To change one, select it and press **Revert to LaTeX** on the Scan tab, edit the text, and convert again. Co-authors who never write LaTeX can still read the page, comment on it and edit the prose around the equations.

## 3. Hand in LaTeX

**5. Export.** On the **Export / Import** tab, keep **Full document** selected and press **Convert to LaTeX**. The result lists how many equations it found and whether any were skipped, then shows the `.tex` with **Download .tex**, **Copy .tex** and **Open in Overleaf**.

![The export result in the sidebar: "0 native · 10 image · 0 text equations", "Report: the whole document — 10 equations." and "Nothing skipped — every equation converted", boxed in red, above a preview of the .tex that starts with the documentclass and usepackage lines, begin document, and the title Energy Decay for the Heat Equation.](/assets/img/posts/2026-12-21-write-paper-in-google-docs/03-export-report.webp){: width="300" }
_Every equation in the draft came back as LaTeX._

In the `.tex`, the Title style is `\title{…}` with `\maketitle`, each Heading 1 is a `\section{…}`, bulleted lists are `itemize`, and the converted equations are LaTeX again: inline in `$…$`, displayed in `\[ … \]`. The whole route, with the complete file, is in [Google Docs™ to LaTeX: export a document step by step](/blog/en/posts/latexflow-export-import-walkthrough/).

Without a license, the export gives the full report and the first 30% of the `.tex`, so you can check your own paper before paying. A license converts the whole document ([Export guide](/latexflow/export/)).

## 4. Habits that make the export clean

- **Use the styles, not bold text.** The export makes `\section` from the Heading styles. A line that only looks like a heading, in bold and a bigger size, stays a paragraph.
- **One display equation per line.** Keep `$$…$$` on its own line; for several aligned lines use one `$$\begin{aligned} … \end{aligned}$$` ([aligning equations in Google Docs™](/blog/en/posts/align-equations-in-google-docs/)).
- **Number equations in LaTeX.** Add `\tag{2}` inside the display equation if the number has to show in Docs; in the `.tex` you can switch to `equation` and `\label` later.
- **Leave the journal template for the end.** The exported file uses `article`. Paste its body into the venue's template in Overleaf as the last step.

## 5. FAQ

**Can you write a research paper in Google Docs?**
Yes. Docs handles the writing and the co-authoring well. What it lacks is LaTeX output and a way to draw LaTeX equations; the add-on adds both.

**How do I get a Google Doc into Overleaf?**
Export it to `.tex` and press **Open in Overleaf** in the result, or download the `.tex` and upload it to an Overleaf project.

**Do the equations have to be converted before the export?**
No. The export reads equations typed as LaTeX text, equations drawn by the add-on, and equations made with Docs' own equation box.

**Can my co-authors keep editing after I export?**
Yes. The export does not change the document. Export again when the draft changes.

## Start with your draft

Set the styles, type the equations as LaTeX, and convert them so everyone sees the maths. When the paper is done, one export gives you the `.tex`.

Get the add-on: [LaTeXFlow for Google Docs™](https://workspace.google.com/marketplace/app/latexflow/59137436133?flow_type=2&utm_source=blog&utm_medium=post&utm_campaign=write-paper-in-google-docs).
