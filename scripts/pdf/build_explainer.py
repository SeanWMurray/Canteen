#!/usr/bin/env python3
"""Build a plain-language one-pager on what Canteen does, for tax professionals: DIR/explainer.html.

usage: python3 scripts/pdf/build_explainer.py DIR
then:  node scripts/pdf/render.js DIR/explainer.html docs/pdf/canteen-explained.pdf

The memo excerpt is quoted from docs/blueprint/family-trust-freeze.md (the build fails if it changes), and the
coverage counts are taken from the repository at build time.
"""
import glob, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DIR = sys.argv[1]
md = open(os.path.join(ROOT, 'docs/blueprint/family-trust-freeze.md')).read()
lean = open(os.path.join(ROOT, 'Canteen/Transactions/FamilyTrustFreeze.lean')).read()
QUOTES = [
    "The preferred shares take over John's $100 cost and $100 of paid-up capital.",
    "Each beneficiary's $616,650 is a gain on qualified small business corporation shares.",
    "**Rests on:** judgment calls J-SBC; facts F3, F1, F4, F5.",
    "**Rests on:** facts F1, F3.",
]
for q in QUOTES:
    assert q in md, q
JQ = ("Is all or substantially all of the fair market value of Opco's assets attributable to assets used principally "
      "in an active business carried on primarily in Canada, at all relevant times?")
assert JQ in lean


def count(pattern, path):
    return sum(len(re.findall(pattern, open(f).read(), re.M)) for f in glob.glob(os.path.join(ROOT, path), recursive=True))


modules = len(glob.glob(os.path.join(ROOT, 'Canteen/ITA/**/*.lean'), recursive=True))
memos = len([f for f in glob.glob(os.path.join(ROOT, 'docs/blueprint/*.md')) if not f.endswith('README.md')])
tests = count(r'^(example|#guard)\b', 'Canteen/Tests/**/*.lean')

T1, T2, GRID = '#191919', '#5f5f5f', '#e3e3e3'
BLUE, GREEN, ORANGE = '#257de0', '#2e7d32', '#e8590c'

css = f'''
@page {{ size: Letter; margin: 10mm 13mm; }}
* {{ box-sizing: border-box }}
body {{ font-family: "Helvetica Neue", Helvetica, Arial, sans-serif; color:{T1}; margin:0; font-size:9pt; line-height:1.4;
  -webkit-print-color-adjust:exact }}
.top {{ border-bottom:2px solid {T1}; padding-bottom:6pt; display:flex; justify-content:space-between; align-items:flex-end }}
h1 {{ font-size:23pt; margin:0; letter-spacing:-.01em }}
.tag {{ font-size:11.5pt; color:{T2}; margin-top:1pt; white-space:nowrap }}
.meta {{ font-size:7.6pt; color:{T2}; text-align:right; white-space:nowrap }}
h2 {{ font-size:10.6pt; margin:8pt 0 3pt }}
p {{ margin:2pt 0 5pt }}
.lead {{ font-size:10.2pt; line-height:1.42; margin:8pt 0 3pt }}
.flow {{ display:grid; grid-template-columns:1fr 14px 1fr 14px 1fr 14px 1fr; align-items:stretch; margin:4pt 0 2pt }}
.fs {{ border-radius:6px; padding:6pt 8pt; border-top:3px solid; font-size:8.3pt; line-height:1.35 }}
.fs b {{ display:block; font-size:9.2pt; margin-bottom:2pt }}
.fs .who {{ display:block; font-size:7.3pt; font-weight:700; letter-spacing:.05em; text-transform:uppercase; margin-bottom:2pt }}
.law {{ background:#eef4fc; border-color:{BLUE} }} .law .who {{ color:{BLUE} }}
.fact {{ background:#f3f3f3; border-color:#8a8a8a }} .fact .who {{ color:{T2} }}
.judg {{ background:#fef3ea; border-color:{ORANGE} }} .judg .who {{ color:{ORANGE} }}
.out {{ background:#eef7ef; border-color:{GREEN} }} .out .who {{ color:{GREEN} }}
.ar {{ align-self:center; text-align:center; color:#9a9a9a; font-size:12pt }}
.two {{ display:grid; grid-template-columns:1fr 1fr; gap:16pt; align-items:start }}
.memo {{ border:1px solid #d8d8d8; border-radius:6px; padding:7pt 10pt; background:#fff; font-size:8.3pt;
  box-shadow:0 1px 0 #ececec }}
.memo .mh {{ font-size:7.3pt; color:{T2}; letter-spacing:.05em; text-transform:uppercase; font-weight:700;
  border-bottom:1px solid {GRID}; padding-bottom:3pt; margin-bottom:5pt }}
.ent {{ margin:0 0 7pt }} .ent:last-child {{ margin:0 }}
.ent .h {{ display:flex; align-items:baseline; gap:6pt }}
.ent .id {{ white-space:nowrap; font-weight:700; color:#fff; background:{GREEN}; border-radius:3px; padding:0 4pt; font-size:7.8pt }}
.ent .id.j {{ background:{ORANGE} }}
.ent .c {{ margin-left:auto; color:{T2}; font-size:7.6pt; white-space:nowrap }}
.ent .ok {{ color:{GREEN}; font-weight:700; font-size:7.8pt }}
.ent .r {{ color:{T2}; font-size:7.6pt }}
.ent .risk {{ font-size:7.6pt; color:{T1} }}
.risk i {{ font-style:normal; border-radius:3px; padding:0 3pt; font-weight:600 }}
ul {{ margin:2pt 0 2pt; padding-left:12pt }} li {{ margin:2.6pt 0 }}
.check li::marker {{ color:{GREEN} }} .nocheck li::marker {{ color:{T2} }}
.box {{ background:#fafafa; border:1px solid #ececec; border-radius:6px; padding:6pt 9pt }}
.box h3 {{ font-size:8.8pt; margin:0 0 2pt }}
.ex {{ background:#eef7ef; border:1px solid #cfe8d2; border-radius:6px; padding:7pt 10pt; font-size:8.6pt }}
.ex .v {{ font-size:16pt; font-weight:700; color:{GREEN}; line-height:1.1 }}
.nums {{ display:grid; grid-template-columns:repeat(3,1fr); gap:6pt; margin:3pt 0 4pt }}
.num {{ background:#f6f6f6; border-radius:6px; padding:5pt 8pt }}
.num .v {{ font-size:14pt; font-weight:600; line-height:1.1 }} .num .l {{ font-size:7.5pt; color:{T2} }}
.small {{ font-size:8pt; color:#333 }}
.foot {{ margin-top:8pt; border-top:1px solid {GRID}; padding-top:4pt; font-size:7.4pt; color:{T2} }}
'''

page = f'''<!DOCTYPE html><html><head><meta charset="utf-8"><title>Canteen, explained</title><style>{css}</style></head><body>
<div class="top"><div><h1>Canteen</h1><div class="tag">Tax reasoning you can check, step by step, against the Act.</div></div>
<div class="meta">Income Tax Act (Canada), consolidated to 2026-10-29<br/>github.com/SeanWMurray/Canteen</div></div>

<p class="lead">Canteen takes the facts of a file and writes the memo you would: which provisions apply, the amounts to the cent,
and the reasoning step by step, each step citing the Act. Then it <b>checks every step</b>, like a reviewer ticking a working paper
who skips nothing. You read the memo, not the code.</p>

<h2>How a file goes through it</h2>
<div class="flow">
<div class="fs law"><span class="who">Done once, by us</span><b>The Act, as rules</b>Each provision, conditions and exceptions intact, beside the statute's text.</div>
<div class="ar">→</div>
<div class="fs fact"><span class="who">You supply</span><b>The facts</b>Amounts, dates, who owns what. Relationships and control are worked out, not assumed.</div>
<div class="ar">→</div>
<div class="fs judg"><span class="who">You decide</span><b>The judgment calls</b>Canteen does not guess: it asks, records your answer and its risk, and shows the result either way.</div>
<div class="ar">→</div>
<div class="fs out"><span class="who">You get</span><b>A checked memo</b>Every conclusion verified, cited, and listing the facts and calls it rests on.</div>
</div>

<div class="two">
<div>
<h2>What the memo looks like</h2>
<div class="memo">
<div class="mh">From the memo on John Smith's estate freeze</div>
<div class="ent"><div class="h"><span class="id">A1</span><b>No gain on the exchange</b><span class="c">ITA 86(1), (2.1)</span></div>
The preferred shares take over John's $100 cost and $100 of paid-up capital.<br/>
<span class="ok">✓ Verified</span> <span class="r">· Rests on: facts F1, F3.</span></div>
<div class="ent"><div class="h"><span class="id">S3</span><b>Each beneficiary keeps the exemption</b><span class="c">ITA 104(21.2)</span></div>
Each beneficiary's $616,650 is a gain on qualified small business corporation shares.<br/>
<span class="ok">✓ Verified</span> <span class="r">· Rests on: judgment call J-SBC; facts F1, F3, F4, F5.</span></div>
<div class="ent"><div class="h"><span class="id j">J-SBC</span><b>Judgment call</b><span class="c">ITA 248(1)</span></div>
<i>Is all or substantially all of the fair market value of Opco's assets attributable to assets used principally in an active
business carried on primarily in Canada, at all relevant times?</i><br/>
<span class="risk">Answered yes: risk <i style="background:#d9f2dc">low</i>. Answered no: risk <i style="background:#fde3d0">high</i>,
and the memo shows what changes.</span></div>
</div>
</div>
<div>
<h2>What "checked" means</h2>
<p class="small">A <b>proof checker</b>, an established tool from mathematics, confirms that each conclusion follows by strict
logic from the rules and the facts. It is not a second opinion: it accepts the step or refuses it.</p>
<div class="box"><h3>It catches</h3>
<ul class="check">
<li>Arithmetic and carry-forward errors, anywhere in the chain.</li>
<li>A missed condition, or a provision applied where it does not apply.</li>
<li>A conclusion resting on an assumption nobody recorded.</li>
</ul></div>
<div class="box" style="margin-top:5pt"><h3>It leaves to you</h3>
<ul class="nocheck">
<li>The facts and the judgment calls.</li>
<li>Whether a rule reads the Act as you would. Where the wording allows more than one reading, the one used is written down for
your review.</li>
</ul></div>
</div>
</div>

<div class="two">
<div>
<h2>Why it helps</h2>
<ul>
<li><b>Interactions caught.</b> In the freeze example, 104(21.2) and the minimum tax were found and computed, not left for
review to spot.</li>
<li><b>What-ifs in seconds.</b> Change a date, an amount or a trustee; the memo reruns, rechecked.</li>
<li><b>Assumptions on the record</b>, and the same rules, read the same way, on every file.</li>
</ul>
</div>
<div>
<h2>An example, in one line</h2>
<div class="ex"><div class="v">$645,655.84</div>less federal tax when Opco is sold ten years after a section 86 freeze to a
family trust, with five things that could go wrong each computed.</div>
<h2>Where it stands</h2>
<div class="nums">
<div class="num"><div class="v">{modules}</div><div class="l">parts of the Act and Regulations</div></div>
<div class="num"><div class="v">{memos}</div><div class="l">worked transactions</div></div>
<div class="num"><div class="v">{tests:,}</div><div class="l">tests with known answers</div></div>
</div>
<p class="small">Strongest on owner-managed businesses: reorganizations, trusts, the capital gains exemption, attribution,
TOSI, dividends, corporate and minimum tax.</p>
</div>
</div>

<div class="foot">Federal tax only; provincial tax is not computed. It is not filing software, and the examples are constructed,
not client files. Canteen supports professional judgment; it does not replace it, and nothing here is tax advice.</div>
<script>window.__ready = true;</script>
</body></html>'''
out = os.path.join(DIR, 'explainer.html')
open(out, 'w').write(page)
print('wrote', out, '·', modules, 'modules,', memos, 'memos,', tests, 'tests')
