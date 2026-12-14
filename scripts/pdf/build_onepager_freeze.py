#!/usr/bin/env python3
"""Build the Canteen one-pager told through John Smith's family-trust freeze: DIR/onepager-freeze.html.

usage: python3 scripts/pdf/build_onepager_freeze.py DIR
then:  node scripts/pdf/render.js DIR/onepager-freeze.html docs/pdf/canteen-one-pager-freeze.pdf

The org charts and the reasoning map are hand-laid simplifications of the memo docs/blueprint/family-trust-freeze.md;
every number on the page is one of its theorems. The coverage counts are taken from the repository at build time.
"""
import glob, html, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DIR = sys.argv[1]
md = open(os.path.join(ROOT, 'docs/blueprint/family-trust-freeze.md')).read()
for n in ['$645,655.84', '$1,562,283.77', '$803,783.77', '$37,614.72', '$3,699,900', '$616,650', '$610,483.50']:
    assert n in md, n  # the page quotes the memo; fail if the memo's numbers move

T1, T2, GRID = '#191919', '#5f5f5f', '#e3e3e3'
BLUE, GREEN, ORANGE, GREY = '#257de0', '#2e7d32', '#e8590c', '#8a8a8a'


def count(pattern, path):
    return sum(len(re.findall(pattern, open(f).read(), re.M)) for f in glob.glob(os.path.join(ROOT, path), recursive=True))


modules = len(glob.glob(os.path.join(ROOT, 'Canteen/ITA/**/*.lean'), recursive=True))
statute = len(os.listdir(os.path.join(ROOT, 'statute')))
memos = len([f for f in glob.glob(os.path.join(ROOT, 'docs/blueprint/*.md')) if not f.endswith('README.md')])
tests = count(r'^(example|#guard)\b', 'Canteen/Tests/**/*.lean')
theorems = count(r'^theorem ', 'Canteen/**/*.lean')


class Svg:
    K = {'fact': ('#f0f0f0', GREY, T1), 'step': ('#d9f2dc', GREEN, T1), 'judg': ('#fde3d0', ORANGE, T1),
         'concl': (GREEN, '#1b5e20', '#ffffff'), 'person': ('#f0f0f0', GREY, T1), 'corp': ('#dbe9fa', BLUE, T1),
         'trust': ('#d9f2dc', GREEN, T1), 'ghost': ('#ffffff', '#b0b0b0', T2)}

    def __init__(self, w, h, label):
        self.w, self.h, self.boxes = w, h, {}
        self.out = [f'<svg viewBox="0 0 {w} {h}" width="100%" role="img" aria-label="{label}">',
                    '<defs><marker id="ah" viewBox="0 0 8 8" refX="7.5" refY="4" markerWidth="7" markerHeight="7" '
                    'orient="auto"><path d="M0,0 L8,4 L0,8 z" fill="#7a7a7a"/></marker></defs>']

    def lane(self, y, h, label):
        self.out.append(f'<rect x="0" y="{y}" width="{self.w}" height="{h}" rx="6" fill="#fafbfc" stroke="#ececec"/>')
        self.out.append(f'<text x="8" y="{y + 13}" font-size="8.6" font-weight="700" fill="{T2}" letter-spacing=".5">{label}</text>')

    def box(self, name, x, y, w, h, kind, lines, cite=None, size=9.1, dash=False):
        f, s, t = self.K[kind]
        self.boxes[name] = (x, y, w, h)
        d = ' stroke-dasharray="4 3"' if dash else ''
        self.out.append(f'<rect x="{x}" y="{y}" width="{w}" height="{h}" rx="5" fill="{f}" stroke="{s}" stroke-width="1.4"{d}/>')
        n = len(lines) + (1 if cite else 0)
        lh = size * 1.25
        y0 = y + h / 2 - n * lh / 2 + size * 0.95
        for i, l in enumerate(lines):
            bold = l.startswith('*')
            l = l.lstrip('*')
            self.out.append(f'<text x="{x + w / 2}" y="{y0 + i * lh:.1f}" font-size="{size}" text-anchor="middle" fill="{t}" '
                            f'font-weight="{700 if bold or kind == "concl" else 500}">{html.escape(l)}</text>')
        if cite:
            self.out.append(f'<text x="{x + w / 2}" y="{y0 + len(lines) * lh:.1f}" font-size="{size - 1.2}" text-anchor="middle" '
                            f'fill="{"#1b5e20" if kind == "step" else T2}" font-style="italic">{html.escape(cite)}</text>')

    def side(self, name, which):
        x, y, w, h = self.boxes[name]
        return {'r': (x + w, y + h / 2), 'l': (x, y + h / 2), 't': (x + w / 2, y), 'b': (x + w / 2, y + h)}[which]

    def arrow(self, a, sa, b, sb, curve=0, dx1=0, dx2=0, label=None, dash=False):
        (x1, y1), (x2, y2) = self.side(a, sa), self.side(b, sb)
        x1 += dx1; x2 += dx2
        d = ' stroke-dasharray="4 3"' if dash else ''
        if curve:
            mx, my = (x1 + x2) / 2, (y1 + y2) / 2 + curve
            path = f'M{x1:.1f},{y1:.1f} Q{mx:.1f},{my:.1f} {x2:.1f},{y2:.1f}'
        else:
            path = f'M{x1:.1f},{y1:.1f} L{x2:.1f},{y2:.1f}'
        self.out.append(f'<path d="{path}" fill="none" stroke="#7a7a7a" stroke-width="1.2"{d} marker-end="url(#ah)"/>')
        if label:
            lx, ly = (x1 + x2) / 2, (y1 + y2) / 2 + (curve / 2 if curve else 0)
            self.out.append(f'<rect x="{lx - len(label) * 2.3 - 3}" y="{ly - 7}" width="{len(label) * 4.6 + 6}" height="11" '
                            f'fill="#ffffff" rx="2"/><text x="{lx}" y="{ly + 1.5}" font-size="7.6" text-anchor="middle" '
                            f'fill="{T2}">{html.escape(label)}</text>')

    def text(self, x, y, s, size=8, color=T2, anchor='start', weight=400, italic=False):
        it = ' font-style="italic"' if italic else ''
        self.out.append(f'<text x="{x}" y="{y}" font-size="{size}" fill="{color}" text-anchor="{anchor}" '
                        f'font-weight="{weight}"{it}>{html.escape(s)}</text>')

    def svg(self):
        return ''.join(self.out) + '</svg>'


# Before and after, as org charts.
org = Svg(350, 146, 'Before and after the freeze')
org.text(62, 10, 'BEFORE', 8.4, T2, 'middle', 700)
org.box('j0', 4, 18, 116, 46, 'person', ['*John Smith', '100 common shares', 'cost $100'], size=9)
org.box('o0', 4, 100, 116, 40, 'corp', ['*Smith Manufacturing', 'worth $5,000,000'], size=9)
org.arrow('j0', 'b', 'o0', 't', label='all the growth')
org.out.append('<path d="M126,80 L146,80" stroke="#b0b0b0" stroke-width="2" marker-end="url(#ah)"/>')
org.text(136, 73, 'freeze', 7.6, T2, 'middle', 600)
org.text(250, 10, 'AFTER', 8.4, T2, 'middle', 700)
org.box('j1', 150, 18, 92, 46, 'person', ['*John Smith', 'preferred fixed', 'at $5,000,000'], size=9)
org.box('t1', 248, 18, 101, 46, 'trust', ['*Family Trust', 'new common, $100', 'Mary, Emma, Liam'], size=8.8)
org.box('o1', 190, 100, 122, 40, 'corp', ['*Smith Manufacturing', 'worth $5,000,000'], size=9)
org.arrow('j1', 'b', 'o1', 't', dx2=-26, label='value, control')
org.arrow('t1', 'b', 'o1', 't', dx2=26, label='growth')

# The reasoning map: the memo's graph, simplified. Each arrow is a logical reliance.
m = Svg(725, 250, 'Reasoning map')
m.lane(0, 116, '2026 · THE FREEZE')
m.lane(122, 128, '2036 · OPCO SOLD FOR $8,700,000')
m.box('f1', 10, 20, 132, 42, 'fact', ['John: 100 commons,', 'cost $100, worth $5M'])
m.box('f2', 10, 68, 132, 42, 'fact', ['Trust subscribes $100,', 'borrowed, for commons'])
m.box('a1', 168, 20, 150, 42, 'step', ['Exchanged for preferred:', 'no gain, cost stays $100'], 'ITA 86(1)')
m.box('a2', 344, 20, 150, 42, 'step', ['Price adjustment clause:', 'no benefit to anyone'], 'ITA 86(2)')
m.box('a4', 344, 68, 150, 42, 'step', ['Not a reversionary trust:', 'John cannot get it back'], 'ITA 75(2)')
m.box('j', 520, 20, 188, 42, 'judg', ['Judgment call: Opco is a small', 'business corporation (low risk)'])
m.box('a3', 520, 68, 188, 42, 'step', ['No corporate attribution,', 'year after year'], 'ITA 74.4(2)')
m.arrow('f1', 'r', 'a1', 'l')
m.arrow('a1', 'r', 'a2', 'l')
m.arrow('f2', 'r', 'a4', 'l')
m.arrow('a4', 'r', 'a3', 'l')
m.arrow('j', 'b', 'a3', 't')
m.box('s7', 168, 140, 150, 46, 'step', ['John sells his preferred:', '$4,999,900 gain, $803,783.77'], 'ITA 110.6(2.1); 127.5')
m.box('s6', 344, 140, 150, 46, 'fact', ['Had he not frozen: an', '$8,699,900 gain, $1,562,283.77'], 'the same rules', dash=True)
m.box('k', 520, 140, 188, 46, 'concl', ['$645,655.84 of federal', 'tax saved'])
m.box('s1', 168, 196, 150, 48, 'step', ["Trust's gain $3,699,900,", 'on small business shares'], 'ITA 110.6(1)')
m.box('s2', 344, 196, 150, 48, 'step', ['Paid out to Mary, Emma', 'and Liam: trust pays $0'], 'ITA 104(6), (13), (21)')
m.box('s3', 520, 196, 188, 48, 'step', ['Each keeps the exemption on', '$616,650; pays only $37,614.72'], 'ITA 104(21.2); 110.6; 127.5')
m.arrow('a1', 'b', 's7', 't')
m.text(250, 101, 'the $100 cost', 7.8, GREEN, 'start', 600)
m.text(250, 111, 'carries over', 7.8, GREEN, 'start', 600)
m.arrow('s7', 'r', 's6', 'l')
m.arrow('s6', 'r', 'k', 'l')
m.arrow('s1', 'r', 's2', 'l')
m.arrow('s2', 'r', 's3', 'l')
m.arrow('s3', 't', 'k', 'b')
m.out.append('<path d="M708,41 L719,41 L719,163 L711,163" fill="none" stroke="#7a7a7a" stroke-width="1.2" stroke-dasharray="4 3" '
             'marker-end="url(#ah)"/>')
m.text(26, 168, 'Sale of Opco', 8.4, T1, 'start', 600)
m.text(26, 180, '$5,000,000 to John', 7.8)
m.text(26, 191, '$3,700,000 to the trust', 7.8)
m.out.append('<path d="M120,176 L166,165" fill="none" stroke="#7a7a7a" stroke-width="1.2" marker-end="url(#ah)"/>')
m.out.append('<path d="M120,188 Q150,206 166,218" fill="none" stroke="#7a7a7a" stroke-width="1.2" marker-end="url(#ah)"/>')

legend = ''.join(f'<span class="lg"><i style="{st}"></i>{n}</span>' for st, n in [
    ('background:#f0f0f0;border-color:#8a8a8a', 'Your facts'),
    ('background:#fde3d0;border-color:#e8590c', 'Judgment call'),
    ('background:#d9f2dc;border-color:#2e7d32', 'Proved step, with its citation')])

TOTAL = 1562283.77
BW = 230  # px for the largest bar


def bars():
    rows_ = [('No freeze', [('John', 1562283.77, '#9db9de')], '$1,562,283.77'),
             ('With the freeze', [('John', 803783.77, '#9db9de'), ('Mary, Emma and Liam', 112844.16, GREEN)], '$916,627.93')]
    out = []
    for label, segs, tot in rows_:
        s = ''.join(f'<div class="seg" style="width:{v / TOTAL * BW:.0f}px;background:{c}"></div>' for _, v, c in segs)
        out.append(f'<div class="bar"><div class="bl">{label}</div><div class="bt">{s}</div><div class="bv">{tot}</div></div>')
    return ''.join(out)


css = f'''
@page {{ size: Letter; margin: 9mm 12mm; }}
* {{ box-sizing: border-box }}
body {{ font-family: "Helvetica Neue", Helvetica, Arial, sans-serif; color:{T1}; margin:0; font-size:8.5pt; line-height:1.35;
  -webkit-print-color-adjust:exact }}
.top {{ border-bottom:2px solid {T1}; padding-bottom:5pt; display:flex; justify-content:space-between; align-items:flex-end }}
h1 {{ font-size:21pt; margin:0; letter-spacing:-.01em }}
.tag {{ font-size:10.5pt; color:{T2}; margin-top:2pt; white-space:nowrap }}
.meta {{ font-size:7.5pt; color:{T2}; text-align:right; white-space:nowrap }}
h2 {{ font-size:10.2pt; margin:7pt 0 2pt }}
p {{ margin:2pt 0 5pt }}
.lead {{ font-size:9.1pt; margin:6pt 0 2pt }}
.steps {{ display:grid; grid-template-columns:repeat(4,1fr); gap:7pt; margin:3pt 0 2pt }}
.step {{ background:#f5f8fc; border-radius:6px; padding:5pt 8pt; border-top:3px solid {BLUE} }}
.step b {{ display:block; font-size:8.5pt; margin-bottom:1pt; white-space:nowrap }}
.step span {{ font-size:7.9pt; color:#333 }}
.n {{ display:inline-block; width:15px; height:15px; border-radius:50%; background:{BLUE}; color:#fff; font-size:8pt; text-align:center;
     line-height:15px; margin-right:4px; font-weight:600 }}
.sub {{ font-size:7.9pt; color:{T2}; margin:0 0 3pt }}
.ex {{ display:grid; grid-template-columns:1fr 1fr; gap:14pt; align-items:center }}
.wg {{ border-collapse:collapse; width:100%; font-size:7.7pt; margin:2pt 0 3pt }}
.wg td {{ padding:2pt 4pt 2pt 0; border-bottom:1px solid {GRID}; vertical-align:top }}
.wg td:first-child {{ font-weight:600; white-space:nowrap }} .wg td:nth-child(2) {{ color:{T2}; white-space:nowrap }}
.facts {{ font-size:8pt; margin:3pt 0 0; padding-left:13pt }} .facts li {{ margin:1.5pt 0 }}
.res {{ background:#eef7ef; border:1px solid #cfe8d2; border-radius:6px; padding:6pt 9pt }}
.res .big {{ font-size:19pt; font-weight:700; color:{GREEN}; line-height:1.1 }}
.res .bl2 {{ font-size:7.9pt; color:{T2}; margin-bottom:4pt }}
.bar {{ display:flex; align-items:center; margin:4pt 0 }}
.bl {{ flex:0 0 0.95in; font-size:8.2pt; font-weight:600; white-space:nowrap }}
.bt {{ display:flex; gap:2px }}
.seg {{ height:15px }} .seg:last-child {{ border-radius:0 4px 4px 0 }}
.bv {{ margin-left:6pt; font-size:8.6pt; font-weight:700; font-variant-numeric:tabular-nums }}
.lgs {{ font-size:7.6pt; margin:2pt 0 3pt; color:{T2} }}
.lg {{ display:inline-block; margin-right:9pt; white-space:nowrap }}
.lg i {{ display:inline-block; width:9px; height:9px; border:1.5px solid; border-radius:2px; margin-right:3px; vertical-align:-1px }}
.seg-l {{ display:inline-block; width:9px; height:9px; border-radius:2px; margin-right:3px; vertical-align:-1px }}
.note {{ font-size:7.7pt; color:#333; margin-top:4pt }}
#map {{ margin:0 0 2pt }}
.cols {{ display:grid; grid-template-columns: 1.7fr 1fr; gap:14pt; align-items:start }}
ul {{ margin:2pt 0 3pt; padding-left:12pt }} li {{ margin:2.2pt 0 }}
.cov {{ font-size:7.6pt; margin:2pt 0 3pt; line-height:1.33 }}
.nums {{ display:grid; grid-template-columns:repeat(3,1fr); gap:5pt; margin:3pt 0 4pt }}
.num {{ background:#f6f6f6; border-radius:6px; padding:4pt 7pt }}
.num .v {{ font-size:13pt; font-weight:600; line-height:1.1 }} .num .l {{ font-size:7.3pt; color:{T2} }}
code {{ font-family:Menlo, Consolas, monospace; font-size:7.4pt; background:#eef7ef; color:#1b5e20; border-radius:3px; padding:0 2px }}
.foot {{ margin-top:5pt; border-top:1px solid {GRID}; padding-top:4pt; font-size:7.3pt; color:{T2} }}
'''

page = f'''<!DOCTYPE html><html><head><meta charset="utf-8"><title>Canteen: an estate freeze, proved</title><style>{css}</style></head><body>
<div class="top"><div><h1>Canteen</h1><div class="tag">Tax analysis as a logical argument you can check, step by step, against the Act.</div></div>
<div class="meta">Income Tax Act (Canada), consolidated to 2026-10-29<br/>github.com/SeanWMurray/Canteen</div></div>

<p class="lead">Canteen is the <i>Income Tax Act</i> written as precise rules a computer can apply. Give it the facts of a file
and it finds the provisions that apply, computes the amounts to the cent and writes its reasoning out like a working paper, each step
citing the Act. Then a mathematical checker <b>proves</b> that every conclusion follows from the provisions and your facts.</p>

<h2>How it works</h2>
<div class="steps">
<div class="step"><b><span class="n">1</span>The law, written once</b><span>From the consolidated Act, conditions and exceptions
intact.</span></div>
<div class="step"><b><span class="n">2</span>Your facts</b><span>Dates, amounts, ownership; relationships worked out, not
assumed.</span></div>
<div class="step"><b><span class="n">3</span>Judgment calls, flagged</b><span>Named and risk-rated, with the result either
way.</span></div>
<div class="step"><b><span class="n">4</span>A checked conclusion</b><span>Every amount and step verified end to end, not
spot-checked.</span></div>
</div>

<h2>An example: John Smith freezes his company in favour of a family trust</h2>
<p class="sub" style="color:#333">The Smith Family Trust is settled on June 29, 2026 for Mary, Emma (19) and Liam (15). John exchanges
his 100 commons of Smith Manufacturing for $5,000,000 of preferred shares under section 86, with a price adjustment clause, and the
trust subscribes $100, borrowed from a bank, for 100 new commons. Ten years on, Opco is sold for $8,700,000.</p>
<div class="ex">
<div>{org.svg()}</div>
<div class="res">
<div class="big">$645,655.84</div>
<div class="bl2">less federal tax on the sale, ten years on</div>
{bars()}
<div class="lgs" style="margin:4pt 0 0"><span class="lg"><span class="seg-l" style="background:#9db9de"></span>John</span>
<span class="lg"><span class="seg-l" style="background:{GREEN}"></span>Mary, Emma and Liam, $37,614.72 each</span></div>
<div class="note">Each beneficiary's third of the trust's gain keeps its character under 104(21.2), so three more exemptions shelter
it; the minimum tax is all they pay.</div>
</div>
</div>

<h2>The reasoning map, simplified from the memo Canteen writes</h2>
<p class="sub">Each arrow is a logical reliance; each green step is a theorem Lean's kernel has checked. John's tax ten years on is proved
from the section 86 exchange, not from a number typed in again. Change a fact or the judgment call and everything downstream is rechecked.</p>
<div class="lgs">{legend}<span class="lg"><i style="border-color:#8a8a8a;border-style:dashed"></i>The comparison: no freeze</span></div>
<div id="map">{m.svg()}</div>

<div class="cols">
<div>
<h2>What could go wrong, each one computed and proved</h2>
<table class="wg">
<tr><td>No price adjustment clause</td><td>86(2)</td><td>a $500,000 benefit, and a $499,900 gain now</td></tr>
<tr><td>Opco not a small business corp.</td><td>74.4(2)</td><td>$150,000 of deemed interest to John every year</td></tr>
<tr><td>John funds and runs the trust</td><td>75(2)</td><td>the trust's $1,849,950 taxable gain is taxed to John</td></tr>
<tr><td>Sale to family, Liam a minor</td><td>120.4</td><td>his $616,650 is split income, at the top rate</td></tr>
<tr><td>John dies instead</td><td>70(5)</td><td>a $4,999,900 deemed gain, not $8,699,900</td></tr>
</table>
<p class="cov">The analysis rests on one judgment call, and Lean checks it is the only one (<code>relies_on_sbc</code>). Change a
date, an amount or a trustee and it reruns, verified.</p>
</div>
<div>
<h2>What's covered so far</h2>
<div class="nums">
<div class="num"><div class="v">{modules}</div><div class="l">modules of the Act and Regulations</div></div>
<div class="num"><div class="v">{memos}</div><div class="l">transactions, each a memo</div></div>
<div class="num"><div class="v">{tests:,}</div><div class="l">tests with known answers</div></div>
</div>
<p class="cov">Reorganizations (85, 86, 87, 88, 84.1, 55), trusts, the capital gains exemption, attribution, TOSI, the minimum
tax, refundable taxes, and the related and control rules.</p>
</div></div>

<div class="foot">Federal tax only, at 2026 rates and amounts; provincial tax is not computed. The example is constructed, not a
client file. Canteen supports professional judgment; it does not replace it, and nothing here is tax advice.</div>
<script>window.__ready = true;</script>
</body></html>'''
out = os.path.join(DIR, 'onepager-freeze.html')
open(out, 'w').write(page)
print('wrote', out, '·', modules, 'modules,', memos, 'memos,', tests, 'tests,', theorems, 'theorems,', statute, 'statute files')
