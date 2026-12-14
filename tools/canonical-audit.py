"""Canonical URL audit of a built site (R323).
usage: python tools/canonical-audit.py <_site dir> [out.json]
For every served .html page: served URL, number of <link rel="canonical">, its href, og:url, noindex, meta refresh (redirect stub),
and for every sitemap.xml <loc>: does the page exist and does its canonical equal the <loc>.
Exit code 1 if any indexable page lacks exactly one canonical equal to its served URL, or a sitemap URL mismatches.
"""
import sys, os, re, json, html

SITE = os.path.abspath(sys.argv[1])
OUT = sys.argv[2] if len(sys.argv) > 2 else None
BASE = "https://mathsystem.dev"


def served_url(rel):
    rel = rel.replace(os.sep, "/")
    if rel == "index.html":
        return "/"
    if rel.endswith("/index.html"):
        return "/" + rel[: -len("index.html")]
    return "/" + rel


def attr(tag, name):
    m = re.search(name + r'\s*=\s*"([^"]*)"', tag) or re.search(name + r"\s*=\s*'([^']*)'", tag)
    return html.unescape(m.group(1)) if m else None


pages = {}
for root, _, files in os.walk(SITE):
    for f in files:
        if not f.endswith(".html"):
            continue
        p = os.path.join(root, f)
        rel = os.path.relpath(p, SITE)
        src = open(p, encoding="utf-8", errors="replace").read()
        head = src.split("</head>", 1)[0] if "</head>" in src else src[:20000]
        links = [t for t in re.findall(r"<link\b[^>]*>", head, re.I) if re.search(r'rel\s*=\s*["\']canonical["\']', t, re.I)]
        metas = re.findall(r"<meta\b[^>]*>", head, re.I)
        og = [attr(t, "content") for t in metas if attr(t, "property") == "og:url"]
        robots = " ".join((attr(t, "content") or "") for t in metas if (attr(t, "name") or "").lower() == "robots")
        refresh = any((attr(t, "http-equiv") or "").lower() == "refresh" for t in metas)
        alts = [(attr(t, "hreflang"), attr(t, "href")) for t in re.findall(r"<link\b[^>]*>", head, re.I) if re.search(r'rel\s*=\s*["\']alternate["\']', t, re.I) and "hreflang" in t]
        url = served_url(rel)
        pages[url] = {
            "file": rel.replace(os.sep, "/"),
            "canonical": [attr(t, "href") for t in links],
            "og_url": og,
            "noindex": "noindex" in robots.lower(),
            "redirect": refresh,
            "hreflang": alts,
        }

sm = []
smp = os.path.join(SITE, "sitemap.xml")
if os.path.exists(smp):
    sm = [html.unescape(x).strip() for x in re.findall(r"<loc>([^<]+)</loc>", open(smp, encoding="utf-8").read())]

problems = []
for url, r in sorted(pages.items()):
    want = BASE + url
    r["expected"] = want
    r["in_sitemap"] = want in sm
    c = r["canonical"]
    if r["redirect"]:
        r["status"] = "redirect-stub"
    elif r["noindex"]:
        r["status"] = "noindex" + ("" if not c else (" canonical-ok" if c == [want] else " canonical-other"))
    elif not c:
        r["status"] = "MISSING"
    elif len(c) > 1:
        r["status"] = "DUPLICATE"
    elif c[0] != want:
        r["status"] = "OTHER:" + c[0]
    else:
        r["status"] = "ok"
    if r["og_url"] and r["og_url"][0] != (c[0] if c else want):
        r["status"] += " og-mismatch:" + r["og_url"][0]
    if not r["status"].startswith(("ok", "redirect-stub", "noindex")) or "og-mismatch" in r["status"]:
        problems.append((url, r["status"]))

sm_rows = []
for loc in sm:
    path = loc[len(BASE):] if loc.startswith(BASE) else None
    r = pages.get(path) if path is not None else None
    if r is None:
        st = "NO PAGE"
    elif r["redirect"]:
        st = "REDIRECT"
    elif r["noindex"]:
        st = "NOINDEX"
    elif r["canonical"] != [loc]:
        st = "CANONICAL " + (",".join(r["canonical"]) or "missing")
    else:
        st = "ok"
    sm_rows.append((loc, st))
    if st != "ok":
        problems.append(("sitemap " + loc, st))

from collections import Counter
print("pages", len(pages), Counter(r["status"].split(" ")[0].split(":")[0] for r in pages.values()))
print("sitemap", len(sm), Counter(s for _, s in sm_rows))
for u, s in problems:
    print("PROBLEM", u, s)
if OUT:
    json.dump({"pages": pages, "sitemap": sm_rows, "problems": problems}, open(OUT, "w", encoding="utf-8"), ensure_ascii=False, indent=1)
sys.exit(1 if problems else 0)
