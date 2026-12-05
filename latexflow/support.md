---
layout: latexflow-doc
title: Support
permalink: /latexflow/support/
description: Support and contact for the LaTeXFlow Google Docs™ Add-on and Web app.
comments: true
comments_category: "Q&A"
comments_category_id: DIC_kwDOHGf2gM4DAHL6
---

New to the add-on? Read the [Guide](/latexflow/guide/) first. Recent fixes are listed in
[What's new](/latexflow/changelog/).

Need help with **LaTeXFlow** — either the **Google Docs™ Add-on** or the **Web app** at `mathsystem.dev/latexflow/web/`? Here's how to get support.

---

## Report a Bug or Request a Feature

Post it on the **[message board](#message-board)** at the bottom of this page. It is
the fastest way to reach us, and the answer stays visible for the next person with
the same question. Reading the board needs nothing; posting requires signing in with
a GitHub account.

Please include:

- Which product (Add-on, Web app or .tex to Word converter)
- What you were trying to do
- What happened instead
- The LaTeX formula that caused the problem (if applicable)
- **(Add-on)** Your browser and Google Workspace account type
- **(Web app)** Your browser and OS, and whether you used drag-drop or Google Drive import

For privacy requests, or anything you would rather not post publicly, email
**support@mathsystem.dev**.

---

## Frequently Asked Questions

### Add-on (inside Google Docs™)

**Q. The equation image looks blurry in my document.**
A. The Add-on inserts a PNG image sized to match standard inline/display text height. If you need a larger image, try scaling it after insertion using the Google Docs™ image resize handle.

**Q. My LaTeX formula shows an error in the preview.**
A. The preview uses Temml to render your formula. Check your LaTeX syntax — common issues include missing closing braces `}` or unsupported commands.

**Q. The Scan tab didn't find my formulas.**
A. The scanner detects four delimiters — `$...$` (inline), `$$...$$` (display), `\(...\)` (inline), and `\[...\]` (display). A separate **bracket mode** also finds `[ ... ]`, for display math whose backslashes a chat app stripped; it is **off by default**, so tick *Also detect `[ … ]`* in the panel before scanning if you need it. Make sure your formulas use one of these delimiters and are not inside special objects like drawings or images.

**Q. How do I turn off data collection in the Add-on?**
A. Go to **Extensions → LatexFlow → Data Collection Settings** in Google Docs™. You can withdraw consent at any time. See our [Privacy Policy](/latexflow/privacy/) for details.

### Export & Import licence and purchases (Add-on)
{: #export-licence-and-purchases-add-on}

**Q. How do I get my licence key?**
A. Buy a 7-day pass or a subscription (monthly or yearly) in the [LaTeXFlow store](https://teolemma.lemonsqueezy.com/?utm_source=blog&utm_medium=doc&utm_campaign=support&utm_content=faq). The payment is processed by Lemon Squeezy as merchant of record. Your licence key is **in the Lemon Squeezy receipt email**, which arrives right after payment and is sent to the email address you used at checkout.

**Q. I have not received my key.**
A. Look for the Lemon Squeezy receipt in the inbox and spam folder of the address you used at checkout — it is sent there, not to a Google account. If there is no receipt, email **support@mathsystem.dev** with the email address you paid with and, if you have it, the order number (please do not post order numbers on the public board).

**Q. What is `LEMSQZY*` on my card statement?**
A. That is the purchase. Lemon Squeezy is the merchant of record for LaTeXFlow, so the charge appears under their name rather than ours. Their explanation is at [lemonsqueezy.com/why-did-lemon-squeeezy-charge-me](https://www.lemonsqueezy.com/why-did-lemon-squeeezy-charge-me).

**Q. How do I request a refund?**
A. We refund when the key was never activated, when you were charged twice or in error, or when Export produces no `.tex` file or Import writes nothing, you send us the document or file, we reproduce it and cannot fix it within 7 days — not because of the content of a produced file, and not for a change of mind once the key has been activated. Email **support@mathsystem.dev** with your order number within 7 days of purchase (7-day pass) or 14 days of the first payment (subscription); the full rule is in the [Terms of Service, section 1c](/latexflow/terms/#addon-refunds).

**Q. How do I activate my key, or move it to another Google account?**
A. In Google Docs™, open the LaTeXFlow sidebar, go to the **Export / Import** tab, paste the key into the **License** field at the bottom, and click **Activate**. One key opens both Export and Import, in every document you open with that Google account. A key — 7-day pass or subscription — is used on one Google account at a time. To move it, click **Deactivate** in the sidebar on the old account; that frees the key, and you can paste and activate it on the new one. The key is personal to you — please do not share it.

### .tex to Word converter passes (Converter)
{: #converter-passes}

**Q. Where is my converter licence key?**
A. Open your Polar email and click **Access purchase** to get your key. After a first purchase the key is also filled in on the converter page.

**Q. Why does my card statement show Polar?**
A. Polar is the merchant of record for converter passes, so the charge appears under their name. Add-on purchases are made through Lemon Squeezy.

**Q. How do I request a refund for a converter pass?**
A. We refund when the key was never activated, when you were charged twice or in error, or when a `.tex` upload produces no `.docx`, you send us the file, we reproduce it and cannot fix it within 7 days — not because of the content of a produced `.docx`, and not for a change of mind once the key has been activated; the free first 3 pages and the report let you check before buying. Email **support@mathsystem.dev** with your order number within 7 days of purchase (7-day pass) or 14 days of the first payment (monthly); the full rule is in the [Terms of Service, section 1d](/latexflow/terms/#converter-refunds).

### Web app (mathsystem.dev/latexflow/web/)

**Q. What Google Drive access does the Web app get?**
A. Only the limited `drive.file` scope — it can see only the files you explicitly pick in the Drive Picker, and it cannot list, search, or read anything else in your Drive. See the [Privacy Policy](/latexflow/privacy/#drive-import) for details.

**Q. My `.docx` upload fails or some equations are missed.**
A. The scanner detects `$...$`, `$$...$$`, `\(...\)`, and `\[...\]`. A fifth **bracket mode** additionally picks up `[ ... ]` — display math whose backslashes a chat app stripped — and it is **on by default**; untick it if plain brackets get picked up. Equations split across multiple paragraphs are not currently detected — keep each `$$...$$` on a single paragraph if possible.

**Q. The scan found 0 equations. What now?**
A. The result screen first reports what was actually read — `Scanned N paragraphs · 0 equations found` — and then walks you through the fix: the same line shown before and after delimiters are added, plus every delimiter that works. If the file holds Word equation *objects*, it says how many; those are not text, so no delimiter can reach them and that math has to be retyped or pasted back in as LaTeX text. Paragraphs that look like math but carry no delimiter are listed above the guide — open one, wrap the math in `$...$` or `$$...$$`, and the live preview confirms what gets detected. **Try another file** reopens the file picker.

**Q. How do I recover the original LaTeX from a rendered image?**
A. Each PNG includes the original LaTeX in its alt-text (`AIMATH_FORMULA::v1::` tag). You can recover the source for any equation from the image's alt-text field in Word or Google Docs™.

**Q. How do I turn off data collection in the Web app?**
A. The Web app sends only the equation source and rendered PNG (no other document content) to our collection endpoint. An in-app toggle is on the roadmap; in the meantime, email support@mathsystem.dev and we will arrange an opt-out for your account.

---

## Legal

- [Privacy Policy](/latexflow/privacy/)
- [Terms of Service](/latexflow/terms/)
- [Export & Import — how it works, licence and refunds](/latexflow/export/)
- [.tex to Word converter — passes and refunds](/latexflow/terms/#converter-refunds)
- [LaTeXFlow store — prices and purchase](https://teolemma.lemonsqueezy.com/?utm_source=blog&utm_medium=doc&utm_campaign=support&utm_content=links)
