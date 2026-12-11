---
title: "LaTeX Font in Google Docs™: Equations and Text That Look Like LaTeX"
date: 2026-12-23 09:00:00 +0900
lang: en
locale: en_US
permalink: /blog/en/posts/google-docs-latex-font/
categories: [Google Docs, Guide]
tags: [google-docs, latex, font, computer-modern, equations, stix, add-on]
math: false
pin: false
description: "Google Docs™ has no Computer Modern, the LaTeX font, in its font list. Equations converted from LaTeX by the free LaTeXFlow add-on are drawn in LaTeX's own maths font, and two serif fonts in Docs' list come close for the text around them."
---

<!-- R318 (web, 2026-12-11). Target keyword: "google docs latex font" [autocomplete][PAA], SC "latex font in google docs" 4 / pos 9.5 (10-28 keyword study). No existing page owned it, so this post replaces fix C4 (cheat sheet section). Checked 2026-12-11 on the test account: Docs > Font > More fonts, searches "Computer Modern", "Latin Modern", "CMU" = no result; "STIX" = STIX Two Text, STIX Two Math; "Libertin" = Libertinus Serif, Math, Sans, Mono, Keyboard, Serif Display. Add-on images: MathJax SVG with its TeX fonts (src/Sidebar.html). Pictures: live add-on, Docs zoom 200%. -->

Google Docs™ does not have the LaTeX font: Computer Modern is not in its font list, not even under **More fonts**. To get the LaTeX look, write your equations in LaTeX and convert them with the free LaTeXFlow add-on, which draws them in LaTeX's own maths font, and set the text around them to **STIX Two Text** or **Libertinus Serif**, two serif fonts that Docs does have.

The picture shows the difference on one sentence.

![Two lines of the same sentence in Google Docs™ at 200% zoom. Top: "The energy of the system is" in Arial, followed by E(t) = ½κx² + βy made with Docs' own equation box. Bottom, boxed in red: the same sentence in STIX Two Text, followed by the same formula converted from LaTeX by the add-on, in the LaTeX maths font.](/assets/img/posts/2026-12-23-google-docs-latex-font/01-font-before-after.webp){: width="650" }
_Top: Arial and Docs' equation box. Bottom: STIX Two Text and an equation converted from LaTeX._

## 1. What Docs has, and what it does not

We searched Docs' **More fonts** list (in the font menu) for the LaTeX fonts and their close relatives:

| Search | Result in Docs |
|---|---|
| Computer Modern, Latin Modern, CMU | nothing |
| STIX | STIX Two Text, STIX Two Math |
| Libertin | Libertinus Serif, Libertinus Math, and the Sans and Mono versions |

Computer Modern and its modern versions are what a LaTeX document uses unless the template picks something else. Docs cannot use them for text. STIX Two Text and Libertinus Serif are the fonts LaTeX users switch to for a Times-like or a book-like look (the `stix2` and `libertinus` packages), so text set in them sits well next to LaTeX equations.

## 2. Equations in the LaTeX font, step by step

1. **Install the add-on** once: [LaTeXFlow on the Google Workspace Marketplace](https://workspace.google.com/marketplace/app/latexflow/59137436133?flow_type=2&utm_source=blog&utm_medium=post&utm_campaign=google-docs-latex-font).
2. **Type the equations as LaTeX** in the document: `$…$` inside a sentence, `$$…$$` on a line of its own. For example `$E(t)=\frac{1}{2}\kappa x^2+\beta y$`.
3. **Open the sidebar** (**Extensions → LaTexFlow → Open Equation Panel**), go to the **Scan** tab and press **Scan Document**. Each equation is listed with its preview.
4. **Press Convert All.** Each LaTeX span is replaced by the drawn equation.

![The Scan tab after Scan Document: "Found 1 equation(s) — display: 0, inline: 1", 0 / 1 converted, and a card boxed in red with the preview of E(t) = ½κx² + βy, its LaTeX source and the Insert into Docs button.](/assets/img/posts/2026-12-23-google-docs-latex-font/02-scan-found.webp){: width="300" }
_Scan lists each equation in the LaTeX font before anything changes in the document._

The equations are images drawn from the LaTeX, so they look the same whatever font the text around them uses, and the same on every computer that opens the document.

## 3. Text in a LaTeX-like font

1. **Select the text.** Ctrl+A selects the whole document. The equations are images, so a font change does not touch them.
2. **Font menu → More fonts**, search for **STIX Two Text** or **Libertinus Serif**, tick it and press **OK**. It is now in your font menu and applied to the selection.

STIX Two Text is the closer match to journal papers set in Times-like fonts; Libertinus Serif is lighter and closer to a book. Both have italics and bold.

## 4. FAQ

**What font does LaTeX use?**
Computer Modern, unless the document's template sets another one. Its maths letters are the italic shapes you see in most papers.

**Can I use the LaTeX font in Google Docs?**
Not for text: Computer Modern is not in Docs' font list. Equations converted from LaTeX by an add-on are drawn in LaTeX's maths font, and STIX Two Text or Libertinus Serif from Docs' list come close for the text.

**Does Docs' equation box use the LaTeX font?**
No. Equations made with **Insert → Equation** are drawn in Docs' own maths font, the top line in the picture above.

**Will the equations change if a co-author opens the document on another computer?**
No. They are images, so they look the same everywhere, and each one keeps its LaTeX for editing (**Revert to LaTeX** on the Scan tab).

## Try it on one paragraph

Type one equation as LaTeX, convert it, and set the paragraph to STIX Two Text. If the page looks the way your papers do, do the same for the rest.

Get the add-on: [LaTeXFlow for Google Docs™](https://workspace.google.com/marketplace/app/latexflow/59137436133?flow_type=2&utm_source=blog&utm_medium=post&utm_campaign=google-docs-latex-font).
