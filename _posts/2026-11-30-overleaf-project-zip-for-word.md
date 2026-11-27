---
title: "Download Your Overleaf Project as One .zip for Word"
date: 2026-11-30 09:00:00 +0900
lang: en
locale: en_US
permalink: /blog/en/posts/overleaf-project-zip-for-word/
categories: [LaTeXFlow, Guide]
tags: [overleaf, latex, word, docx, tex-to-docx, zip, figures, bibliography]
math: false
pin: false
description: "To turn an Overleaf paper into a Word file, upload the whole project, not only main.tex. How to download it as one .zip (with the .bbl if you want your exact reference style), what goes missing without it, and what to check in the report."
---

<!-- Sources: Overleaf help "Downloading a project" (docs.overleaf.com/managing-projects-and-files/downloading-a-project, read 2026-11-27): File > Download > Download as source (.zip), source files only (no compiled output); dashboard "Download .zip file"; Submit > "Download project ZIP with submission files (e.g. .bbl)". Screenshot = 2026-11-13 asset (our own project, same menu wording). Converter facts = R260 prelaunch engine (gdla-tex2docx feature/r260-prelaunch 634beca1, engine/docx/src/tex2docx.js report rows: input_missing, bib_missing, graphics_missing, figures_not_inserted, archive_files_skipped, main_file_guess); archives .zip / .tar.gz / .tgz / .tar; PNG / JPG figures inserted, PDF / EPS placeholders; first 3 pages + report free. No prices, no competitor names. -->

A LaTeX paper on Overleaf is rarely one file. The text sits in `main.tex` and a few chapter files, the figures in a folder, the references in a `.bib`. If you upload only `main.tex` to a converter, the Word file comes out with gaps where those other files should be.

The fix is to hand the converter the whole project as one file. Here is how to get that file from Overleaf, and what to look for once it is converted.

## 1. Download the project as a .zip

In the Overleaf editor:

1. Choose **File** in the upper left.
2. Under **Download**, choose **Download as source (.zip)**.

![The Overleaf editor with the File menu open: Download is expanded and Download as source (.zip) is highlighted](/assets/img/posts/2026-11-13/01-overleaf-download-source.png){: width="720" }

From your project list, the **Download .zip file** button next to a project does the same.

You do not need to unzip it. The converter reads the `.zip` as it is.

### If you want your exact reference style

The source `.zip` holds your source files only, so it has the `.bib` but not the `.bbl` that Overleaf builds when it compiles. With only the `.bib`, the converter formats the reference list itself in a style you pick (numeric, author–year or alpha).

To keep the exact format your bibliography style produced, download the zip that comes with the compiled `.bbl`: **Submit**, then **Submit your paper to the arXiv**, then **Download project ZIP with submission files (e.g. .bbl)**. You do not have to submit anything to arXiv to download it.

## 2. What the whole project carries

Each part of the project fills a different part of the Word file:

| File in the .zip | What it gives the Word file |
|---|---|
| `main.tex` | The preamble and the body |
| Chapter files (`\input`, `\include`, `\subfile`, `\import`) | The chapters, read in place |
| PNG and JPG figures | The figures, inserted where `\includegraphics` puts them |
| `.bbl` (or `.bib`) | Numbered citations and the reference list |

Uploaded alone, `main.tex` still converts, but:

- each missing chapter becomes a marked gap, and the report says *"This file includes chapters/method.tex — upload it with the .tex."*;
- each figure becomes a placeholder that keeps its caption and number;
- citations cannot be resolved, and the report asks you to *"Add the .bbl (or .bib) file"*.

## 3. Drop it into the converter

Open the [LaTeX to Word converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=overleaf-project-zip-for-word) and drop the `.zip`. It finds the main file, the one with `\documentclass` and `\begin{document}`, and reads the rest from the archive. We never share your files or data externally without your consent.

The full report and the first 3 pages of the Word file are free, so you can check the result on your own paper first.

## 4. What to check in the report

A few report lines are specific to project uploads:

- **Main file.** If several `.tex` files have `\begin{document}` (a main paper and a supplement, say), the report says which one was used. Pick another under **Main file** if it chose the wrong one.
- **Files that were not unpacked.** The report lists files it did not take from the archive, such as fonts and PDF or EPS figures. That is normal for files the Word file has no use for.
- **PDF and EPS figures.** These stay placeholders in this version, with their caption and number kept. If a figure matters, export it as PNG from the program that made it, add it to the project with the same name, and download again.
- **Citations shown as ?** A citation with no entry in the `.bbl` or `.bib` is shown as **?** in red. That usually means the `.bib` is missing an entry, or the `.bbl` is older than your last edit.

Everything the converter could not carry over is listed in the report and marked in the document, so you can find each spot in Word.

## 5. Not on Overleaf?

Zip the project folder yourself, the folder that holds `main.tex`, not just the file:

- **Windows:** right-click the folder, then **Compress to ZIP file** (on Windows 10, **Send to → Compressed (zipped) folder**).
- **macOS:** right-click the folder, then **Compress**.

A `.tar.gz`, `.tgz` or `.tar` works too. An arXiv source download is already a `.tar.gz` and usually includes the `.bbl`, so you can drop it as it is.

## 6. Summary

1. Overleaf: **File → Download → Download as source (.zip)**, or the arXiv submission zip if you want the `.bbl`.
2. Drop the `.zip` into the [LaTeX to Word converter](/latexflow/tex-to-docx/?utm_source=blog&utm_medium=post&utm_campaign=overleaf-project-zip-for-word).
3. In the report, check the main file, the figure placeholders and any **?** citations.

Moving a project into Google Docs™ instead of Word is a different route, covered in [Overleaf to Google Docs™: Chapters, .bib and Figures](/blog/en/posts/overleaf-to-google-docs/).
