#!/usr/bin/env python3
"""Build a one-pager on how Canteen works, for tax professionals without a technical background: DIR/explainer.html.

usage: python3 scripts/pdf/build_explainer.py DIR
then:  node scripts/pdf/render.js DIR/explainer.html docs/pdf/canteen-explained.pdf

It explains the mechanics through section 86: the provision as encoded (Canteen/ITA/S86/ShareExchange.lean), the
reasons it writes for a freeze (pinned word for word in Canteen/Tests/ShareExchange.lean), a judgment call, and the
deliberately broken examples the checks must refuse (tests/should-fail). The build fails if any quoted text has moved.
"""
import glob, html, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
DIR = sys.argv[1]
rd = lambda p: open(os.path.join(ROOT, p)).read()
mod = rd('Canteen/ITA/S86/ShareExchange.lean')
test = rd('Canteen/Tests/ShareExchange.lean')
ci = ''.join(open(f).read() for f in glob.glob(os.path.join(ROOT, '.github/workflows/*.yml')))

REASONS = [
    ('The shares were disposed of in the course of a reorganization of the capital of the corporation.', 'ITA 86(1)'),
    ('They were capital property, all the shares of their class the taxpayer owned.', 'ITA 86(1)'),
    ('Property receivable for them includes other shares of the corporation.', 'ITA 86(1)'),
    ('Subsection 85(1) or (2) does not apply.', 'ITA 86(3)'),
    ('Therefore subsection 86(1) applies.', 'ITA 86(1)'),
    ("The new shares cost the old shares' adjusted cost base of $100.00 less the boot of $0.00: $100.00.", 'ITA 86(1)(a), (b)'),
    ('So the proceeds for the old shares are $100.00.', 'ITA 86(1)(c)'),
]
for r, _ in REASONS:
    assert r in mod or r in test, r
for s in ['| "reorganization" f.reorganization', '| "old shares" f.allSharesOfClass', '| "new shares" (!f.newShares.isEmpty)',
          '| "86(3)"', 'except where', '(f.adjustedCostBase - deducted f) * s.fairMarketValue / newTotal f',
          'benefit := .judged "J-86-2" true', '#guard (rule.explain underpriced).reliesOn == ["J-86-2"]']:
    assert s in mod or s in test, s
STATUTE = rd('statute/ITA-86-1-3.txt')
for s in ['in the course of a reorganization of the capital of a corporation', 'Subsections 86(1) and 86(2) do not apply']:
    assert s in re.sub(r'\s+', ' ', STATUTE), s
shouldfail = sorted(os.path.basename(f) for f in glob.glob(os.path.join(ROOT, 'tests/should-fail/*.lean')))
for f in ['BrokenRule.lean', 'StatuteMismatch.lean', 'SorryGap.lean', 'HiddenAxiom.lean', 'NativeDecide.lean',
          'FalseIrrelevance.lean', 'HiddenDependency.lean', 'StaleLink.lean', 'UnprovenBlueprint.lean']:
    assert f in shouldfail, f
assert 'check-should-fail.sh' in ci and 'lake build --wfail' in ci


def count(pattern, path):
    return sum(len(re.findall(pattern, open(f).read(), re.M)) for f in glob.glob(os.path.join(ROOT, path), recursive=True))


modules = len(glob.glob(os.path.join(ROOT, 'Canteen/ITA/**/*.lean'), recursive=True))
memos = len([f for f in glob.glob(os.path.join(ROOT, 'docs/blueprint/*.md')) if not f.endswith('README.md')])
tests = count(r'^(example|#guard)\b', 'Canteen/Tests/**/*.lean')

T1, T2, GRID = '#191919', '#5f5f5f', '#e3e3e3'
BLUE, GREEN, ORANGE = '#257de0', '#2e7d32', '#e8590c'

reasons = ''.join(f'<li>{html.escape(r)} <span class="cite">[{c}]</span></li>' for r, c in REASONS)

code = '''<span class="k">statute</span> applies <span class="k">named</span> <span class="s">"subsection 86(1)"</span> <span class="k">cites</span> <span class="s">"ITA 86(1)"</span>
  <span class="k">applies where</span>                                                         <span class="m">①</span>
    | <span class="s">"reorganization"</span>  f.reorganization
        => <span class="s">"The shares were disposed of in the course of a reorganization …"</span>  else <span class="s">"The shares were not …"</span>  <span class="m">②</span>
    | <span class="s">"old shares"</span>  f.allSharesOfClass  => <span class="s">"They were capital property, …"</span>  else …
    | <span class="s">"new shares"</span>  (!f.newShares.isEmpty)  => <span class="s">"Property receivable … includes …"</span>  else …
  <span class="k">except where</span>                                                          <span class="m">③</span>
    | <span class="s">"86(3)"</span>  f.section85Applies  => <span class="s">"Subsection 85(1) or (2) applies, so …"</span>
<span class="k">def</span> newCost f s := (f.adjustedCostBase - deducted f) * s.fairMarketValue / newTotal f   <span class="c">-- 86(1)(b)</span>  <span class="m">④</span>'''

css = f'''
@page {{ size: Letter; margin: 7mm 12mm; }}
* {{ box-sizing: border-box }}
body {{ font-family: "Helvetica Neue", Helvetica, Arial, sans-serif; color:{T1}; margin:0; font-size:8.2pt; line-height:1.32;
  -webkit-print-color-adjust:exact }}
.top {{ border-bottom:2px solid {T1}; padding-bottom:5pt; display:flex; justify-content:space-between; align-items:flex-end }}
h1 {{ font-size:19pt; margin:0; letter-spacing:-.01em }}
.tag {{ font-size:11pt; color:{T2}; margin-top:1pt }}
.meta {{ font-size:7.4pt; color:{T2}; text-align:right; white-space:nowrap }}
.lead {{ font-size:9.4pt; line-height:1.42; margin:6pt 0 2pt }}
h2 {{ font-size:10pt; margin:5pt 0 2pt; display:flex; align-items:center; gap:6pt }}
h2 .n {{ display:inline-block; width:16px; height:16px; border-radius:50%; background:{BLUE}; color:#fff; font-size:8.5pt;
  text-align:center; line-height:16px; flex:0 0 16px }}
p {{ margin:2pt 0 4pt }}
.sub {{ font-size:7.9pt; color:#333; margin:0 0 3pt; line-height:1.34 }}
.two {{ display:grid; grid-template-columns:1fr 1fr; gap:12pt; align-items:start }}
.law {{ background:#eef4fc; border-left:3px solid {BLUE}; padding:4pt 8pt; font-size:7.6pt; line-height:1.34; font-family:Georgia, serif;
  color:#222 }}
.law b {{ font-family:"Helvetica Neue", Arial, sans-serif; font-size:7pt; letter-spacing:.05em; color:{BLUE}; display:block;
  margin-bottom:2pt }}
.law mark {{ background:#d4e5fa; padding:0 1px; border-radius:2px }}
pre.code {{ margin:0; background:#fafafa; border:1px solid #e6e6e6; border-radius:5px; padding:5pt 7pt; font-family:Menlo, Consolas, monospace;
  font-size:7.1pt; line-height:1.36; white-space:pre; overflow:hidden; color:#333 }}
pre.code .k {{ color:#7b3fa0; font-weight:700 }} pre.code .s {{ color:#8a5a00 }} pre.code .c {{ color:{T2} }}
pre.code .m {{ font-family:"Helvetica Neue", Arial, sans-serif; color:{BLUE}; font-weight:700; font-size:8.5pt }}
.codeh {{ font-size:7pt; font-weight:700; letter-spacing:.05em; color:#7b3fa0; margin:5pt 0 2pt }}
.keys {{ display:grid; grid-template-columns:1fr; gap:1pt 10pt; font-size:7.7pt; color:#333; margin-top:3pt }}
.keys b {{ color:{BLUE} }}
.facts {{ background:#f3f3f3; border-left:3px solid #8a8a8a; padding:4pt 8pt; font-size:7.9pt; margin-bottom:4pt }}
.facts b {{ font-size:7pt; letter-spacing:.05em; color:{T2}; display:block; margin-bottom:1pt }}
ol.rb {{ margin:0; padding:3pt 8pt 3pt 22pt; background:#eef7ef; border-left:3px solid {GREEN}; font-size:7.6pt; line-height:1.32 }}
ol.rb li {{ margin:0 0 1pt }}
.cite {{ color:{GREEN}; font-size:7.2pt; white-space:nowrap }}
.alt {{ font-size:7.8pt; color:#333; margin-top:4pt }}
.alt code {{ font-family:Menlo, Consolas, monospace; font-size:7pt }}
.jq {{ background:#fef3ea; border-left:3px solid {ORANGE}; padding:4pt 8pt; font-size:7.9pt }}
.jq .id {{ background:{ORANGE}; color:#fff; border-radius:3px; padding:0 4pt; font-weight:700; font-size:7.4pt; margin-right:4pt }}
.br {{ display:grid; grid-template-columns:1fr 1fr; gap:6pt; margin-top:5pt }}
.br > div {{ border:1px solid #e3e3e3; border-top:3px solid {GREEN}; border-radius:5px; padding:3pt 7pt; font-size:7.8pt }}
.br .a {{ font-size:7pt; font-weight:700; letter-spacing:.05em; color:{T2} }}
.chain {{ display:flex; align-items:center; gap:4pt; margin:3pt 0 4pt; font-size:7.6pt }}
.chain > span {{ white-space:nowrap; border:1.3px solid; border-radius:5px; padding:2pt 5pt; line-height:1.25 }}
.chain .f {{ background:#f0f0f0; border-color:#8a8a8a }} .chain .l {{ background:#eef4fc; border-color:{BLUE} }}
.chain .p {{ background:#d9f2dc; border-color:{GREEN} }} .chain .k2 {{ background:{GREEN}; border-color:#1b5e20; color:#fff }}
.chain i {{ font-style:normal; color:#9a9a9a }}
table.ref {{ border-collapse:collapse; width:100%; font-size:7.8pt }}
table.ref td {{ white-space:nowrap; padding:1.8pt 5pt 1.8pt 0; border-bottom:1px solid {GRID}; vertical-align:top }}
table.ref td:first-child {{ width:60% }}
table.ref .x {{ color:#c62828; font-weight:700 }}
.gap {{ background:#fafafa; border:1px solid #ececec; border-radius:6px; padding:5pt 8pt; font-size:7.9pt }}
.gap h3 {{ font-size:8.4pt; margin:0 0 2pt }}
.gap ul {{ margin:1pt 0 0; padding-left:11pt }} .gap li {{ margin:1.5pt 0 }}
.foot {{ margin-top:6pt; border-top:1px solid {GRID}; padding-top:3pt; font-size:7.2pt; color:{T2}; display:flex; justify-content:space-between; gap:10pt }}
'''

page = f'''<!DOCTYPE html><html><head><meta charset="utf-8"><title>How Canteen works</title><style>{css}</style></head><body>
<div class="top"><div><h1>How Canteen works</h1><div class="tag">The mechanics, using section 86 as the example.</div></div>
<div class="meta">Income Tax Act (Canada), consolidated to 2026-10-29 · {modules} parts encoded<br/>Federal tax only · not tax
advice · github.com/SeanWMurray/Canteen</div></div>

<p class="lead">Canteen holds the <i>Income Tax Act</i> as rules. Applied to a file's facts, each rule gives a result and its
reasons, citing the Act; a proof checker then confirms every result follows from the rules and the facts.</p>

<h2><span class="n">1</span>A provision becomes a rule, written once</h2>
<div class="law"><b>ITA 86(1), (3) · VERBATIM, ABRIDGED</b>(1) Where … <mark>in the course of a reorganization of the capital of a
corporation</mark>, a taxpayer has disposed of <mark>capital property that was all the shares of any particular class</mark> … owned by
the taxpayer …, and property is receivable from the corporation therefor that <mark>includes other shares</mark> of the capital stock of
the corporation …, (b) <mark>the cost … of any new shares</mark> … shall be deemed to be [their share, by value, of the old shares'
adjusted cost base less any other consideration] …
(3) Subsections 86(1) and 86(2) <mark>do not apply in any case where subsection 85(1) or 85(2) applies</mark>.</div>
<div class="codeh">THE RULE, AS ENCODED · THE ACTUAL SOURCE, ABRIDGED</div>
<pre class="code">{code}</pre>
<div class="keys"><span><b>①</b> each condition, named as in the Act · <b>②</b> the reason, met or not ·
<b>③</b> the exception, kept as an exception · <b>④</b> the amount, by the Act's formula</span></div>

<div class="two" style="grid-template-columns:1.15fr .85fr">
<div>
<h2><span class="n">2</span>Facts in, reasons out</h2>
<div class="facts"><b>THE FACTS</b>Old commons: cost and paid-up capital $100, worth $1,000,000. Exchanged, in a reorganization of
capital, for preferred shares worth $1,000,000. No section 85 election.</div>
<ol class="rb">{reasons}</ol>
<p class="alt">Change a fact and the reasons follow. With a section 85 election: <i>"1. Subsection 85(1) or (2) applies, so
subsections 86(1) and (2) do not. 2. Therefore subsection 86(1) does not apply."</i></p>
</div>
<div>
<h2><span class="n">3</span>Judgment calls are switches, not guesses</h2>
<p class="sub">Where the Act turns on judgment ("reasonable to regard", "substantially all"), a condition takes a named judgment
call instead of a fact: the question, the answer assumed and a risk rating. Canteen never decides it.</p>
<div class="jq"><span class="id">J-86-2</span>The preferred shares are worth only $600,000. Is it reasonable to regard part of the
$400,000 excess as a benefit the taxpayer desired to confer on a related person?</div>
<div class="br">
<div><span class="a">IF YES · 86(2)</span><br/>Proceeds $400,000, a $399,900 gain; the preferred shares cost nil.</div>
<div><span class="a">IF NO · 86(1)</span><br/>No gain; the preferred shares cost $100.</div>
</div>
<p class="alt">Both answers are computed. Every result carries the list of judgment calls it rests on, here
<code>J-86-2</code>, and its risk is the highest of theirs.</p>
</div>
</div>

<h2><span class="n">4</span>Results chain into a memo, and the checker confirms every link</h2>
<div>
<div>
<div class="chain" style="float:right;margin:0 0 2pt 10pt"><span class="f">Facts</span><i>→</i><span class="l">86(1)</span><i>→</i><span class="p">Preferred cost $100</span><i>→</i>
<span class="p">Gain on their sale</span><i>→</i><span class="k2">Conclusion</span></div>
<p class="sub">A transaction is a series of numbered statements, each a precise claim with a citation that lists what it uses:
facts, provisions, judgment calls, earlier statements. The memo is generated from them, so text and numbers cannot drift apart.</p>

</div>
<div>
<p class="sub">The checker is Lean, a proof assistant from mathematics. For
each statement it recomputes the amount from the rules and facts, or confirms it follows from earlier statements. It does not sample
or estimate: it accepts or refuses, and no memo is produced until every
statement is accepted. Each rule's reasons are also proved to agree with the rule for <i>every</i> possible set of facts.</p>
</div>
</div>

<div class="two">
<div>
<h2><span class="n">5</span>Built to refuse mistakes, rechecked on every change</h2>
<table class="ref">
<tr><td>Reasons that skip an exception</td><td><span class="x">✕</span> cannot agree with the rule</td></tr>
<tr><td>A clause dropped from a rule written two ways</td><td><span class="x">✕</span> the two must agree</td></tr>
<tr><td>A proof with a gap or an unstated assumption</td><td><span class="x">✕</span> fails the audit</td></tr>
<tr><td>Saying a judgment call doesn't matter when it does</td><td><span class="x">✕</span> cannot be proved</td></tr>
<tr><td>A memo step hiding what it rests on, or unproved</td><td><span class="x">✕</span> memo refused</td></tr>
</table>

</div>
<div>
<h2><span class="n">6</span>What still needs a tax professional</h2>
<div class="gap">The checker proves the reasoning faithful to
the <b>rules</b>; whether a rule reads the <b>Act</b> as you would, and the facts and judgment calls, are for people. To help: the Act's text verbatim beside every rule, with the
reading taken noted; read-backs pinning each rule's reasons word for word; and {tests:,} tests with expected answers.</div>
</div>
</div>


<script>window.__ready = true;</script>
</body></html>'''
out = os.path.join(DIR, 'explainer.html')
open(out, 'w').write(page)
print('wrote', out, '·', modules, 'modules,', memos, 'memos,', tests, 'tests')
