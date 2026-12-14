#!/usr/bin/env python3
"""Build the family-trust freeze demo deck: DIR/freeze-deck.html, from docs/blueprint/family-trust-freeze.md.

usage: python3 scripts/pdf/build_freeze_deck.py DIR [md] [--proofs]   (DIR holds mermaid.min.js)
then:  node scripts/pdf/render.js DIR/freeze-deck.html docs/pdf/family-trust-freeze-demo.pdf

With --proofs it writes DIR/freeze-deck-proofs.html instead, whose step slides carry each step's Lean proofs,
every name in them coloured by the fact, provision, judgment call or earlier step it comes from.
"""
import html, os, re, sys

ROOT = os.path.dirname(os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
ARGS = [a for a in sys.argv[1:] if not a.startswith('--')]
PROOFS = '--proofs' in sys.argv
DIR = ARGS[0]
md = open(ARGS[1] if len(ARGS) > 1 else os.path.join(ROOT, 'docs/blueprint/family-trust-freeze.md')).read()
# The slide's graph: the memo's dependency graph simplified, with the law nodes folded into each step's
# citation and the what-ifs left out. Every node it shows must be a node of the memo.
GRAPH = """flowchart LR
  subgraph facts [The facts]
    F1["<b>F1</b> · before: cost $100<br/>worth $5,000,000"]:::fact
    F2["<b>F2</b> · trust settled<br/>June 29, 2026"]:::fact
    F3["<b>F3</b> · section 86 exchange<br/>commons → $5M preferred"]:::fact
    F4["<b>F4</b> · trust subscribes<br/>$100, borrowed"]:::fact
    F5["<b>F5</b> · Opco sold<br/>for $8,700,000"]:::fact
  end
  J["<b>J-SBC</b> · Opco is a small<br/>business corporation"]:::judg
  subgraph frz [The freeze]
    A1["<b>A1</b> · no gain<br/>86(1)"]:::step
    A2["<b>A2</b> · no benefit<br/>86(2)"]:::step
    A3["<b>A3</b> · no attribution<br/>74.4(2)"]:::step
    A4["<b>A4</b> · no reversion<br/>75(2)"]:::step
    A5["<b>A5</b> · 21-year date 2047<br/>104(4)"]:::step
  end
  subgraph sale [Ten years on]
    S1["<b>S1</b> · trust gain $3,699,900<br/>QSBC shares · 110.6(1)"]:::step
    S2["<b>S2</b> · paid out, trust tax $0<br/>104(6), (13), (21)"]:::step
    S3["<b>S3</b> · $616,650 each keeps<br/>the exemption · 104(21.2)"]:::step
    S4["<b>S4</b> · each pays $37,614.72<br/>110.6(2.1) · 127.5"]:::step
    S5["<b>S5</b> · no split income<br/>120.4"]:::step
    S6["<b>S6</b> · John, no freeze<br/>$1,562,283.77"]:::step
    S7["<b>S7</b> · John, frozen<br/>$803,783.77"]:::step
  end
  K["<b>K</b> · $645,655.84<br/>saved"]:::concl
  F1 --> F3
  F1 --> S6
  F3 --> A1
  F3 --> A2
  F3 --> A3
  F4 --> A3
  J --> A3
  F2 --> A4
  F4 --> A4
  F2 --> A5
  F3 --> S1
  F4 --> S1
  F5 --> S1
  J --> S1
  S1 --> S2
  S2 --> S3
  S3 --> S4
  S3 --> S5
  F5 --> S6
  J --> S6
  A1 --> S7
  F5 --> S7
  A1 --> K
  A2 --> K
  A3 --> K
  A4 --> K
  S4 --> K
  S5 --> K
  S6 --> K
  S7 --> K
  classDef fact fill:#f0f0f0,stroke:#8a8a8a,stroke-width:1.5px,color:#191919
  classDef judg fill:#fde3d0,stroke:#e8590c,stroke-width:1.5px,color:#191919
  classDef step fill:#d9f2dc,stroke:#2e7d32,stroke-width:1.5px,color:#191919
  classDef concl fill:#2e7d32,stroke:#1b5e20,stroke-width:1.5px,color:#ffffff
  style facts fill:#fafafa,stroke:#e3e3e3
  style frz fill:#fafafa,stroke:#e3e3e3
  style sale fill:#fafafa,stroke:#e3e3e3
"""
for nid in re.findall(r'<b>([A-Z][A-Z0-9-]*)</b>', GRAPH):
    assert f'"{nid}"' in md or f'["{nid}' in md or f'**{nid}' in md, nid
graph = GRAPH

# The step-by-step graphs, as the memo renders them from the Lean proofs.
_steps = md.split('## The argument, step by step', 1)[1]
STEPS = [st for st in re.findall(r'### (.+?)\n\n(.+?)\n\n```mermaid\n(graph LR\n.*?)```', _steps, re.S)
         if not st[0].startswith('What could go wrong')][:6]
assert len(STEPS) == 6, len(STEPS)

def layout(src):
    """Left to right for a chain; top down when many inputs feed a shallow graph (it fits a wide slide better)."""
    edges = re.findall(r'^  (n\d+) -\.?-> (n\d+)$', src, re.M)
    nodes = set(re.findall(r'^  (n\d+)\[', src, re.M))
    depth = {}
    def d(n):
        if n not in depth:
            depth[n] = 0
            depth[n] = max([d(u) + 1 for u, v in edges if v == n], default=0)
        return depth[n]
    longest = max((d(n) for n in nodes), default=0)
    targets = {v for _, v in edges}
    wide = longest <= 1 and len(targets) == 1 and len(nodes) >= 6
    return src.replace('graph LR', 'graph TB', 1) if wide else src

T1, T2, GRID = '#191919', '#5f5f5f', '#e3e3e3'
BLUE, GREEN, ORANGE, GREY = '#257de0', '#2e7d32', '#e8590c', '#8a8a8a'

ORG_CLASSES = (
    "  classDef person fill:#f0f0f0,stroke:#8a8a8a,stroke-width:1.5px,color:#191919\n"
    "  classDef corp fill:#dbe9fa,stroke:#257de0,stroke-width:2px,color:#191919\n"
    "  classDef trust fill:#d9f2dc,stroke:#2e7d32,stroke-width:2px,color:#191919\n"
    "  classDef other fill:#ffffff,stroke:#b0b0b0,stroke-width:1px,color:#5f5f5f,stroke-dasharray:4 4\n")

before = ("flowchart TB\n"
  "  J[\"<b>John Smith</b><br/>100 common shares<br/>cost $100 · worth $5,000,000\"]:::person\n"
  "  O[\"<b>Smith Manufacturing Ltd.</b><br/>Opco · CCPC · Ontario<br/>worth $5,000,000\"]:::corp\n"
  "  J -->|\"100% · all value, all growth\"| O\n" + ORG_CLASSES)

after = ("flowchart TB\n"
  "  G[\"Margaret Smith<br/>settlor · silver coin\"]:::other\n"
  "  K[\"Bank<br/>$100 loan\"]:::other\n"
  "  J[\"<b>John Smith</b><br/>5,000,000 Class A preferred<br/>fixed at $5,000,000 · voting\"]:::person\n"
  "  T[\"<b>Smith Family Trust</b><br/>discretionary<br/>trustees: John, Mary, accountant\"]:::trust\n"
  "  O[\"<b>Smith Manufacturing Ltd.</b><br/>Opco · CCPC<br/>worth $5,000,000\"]:::corp\n"
  "  M[\"Mary<br/>spouse\"]:::person\n  E[\"Emma<br/>19\"]:::person\n  L[\"Liam<br/>15\"]:::person\n"
  "  G -.-> T\n  K -.-> T\n"
  "  J -->|\"preferred: frozen value + control\"| O\n"
  "  T -->|\"100 new common for $100: all future growth\"| O\n"
  "  M -.-|beneficiary| T\n  E -.-|beneficiary| T\n  L -.-|beneficiary| T\n" + ORG_CLASSES)

sale = ("flowchart TB\n"
  "  B[\"Arm's-length buyer<br/><b>$8,700,000</b>\"]:::other\n"
  "  J[\"<b>John Smith</b><br/>preferred → $5,000,000<br/>gain $4,999,900\"]:::person\n"
  "  T[\"<b>Smith Family Trust</b><br/>common → $3,700,000<br/>gain $3,699,900 · trust tax $0\"]:::trust\n"
  "  M[\"<b>Mary</b><br/>$616,650 taxable gain<br/>exemption covers it\"]:::person\n"
  "  E[\"<b>Emma</b> · 29<br/>$616,650 taxable gain<br/>exemption covers it\"]:::person\n"
  "  L[\"<b>Liam</b> · 25<br/>$616,650 taxable gain<br/>exemption covers it\"]:::person\n"
  "  B -->|$5,000,000| J\n  B -->|$3,700,000| T\n"
  "  T -->|\"104(21), (21.2)\"| M\n  T -->|\"104(21), (21.2)\"| E\n  T -->|\"104(21), (21.2)\"| L\n" + ORG_CLASSES)

timeline = ("flowchart TB\n"
  "  A[\"<b>Before</b><br/>John owns Opco<br/>$5,000,000\"]:::person\n"
  "  B[\"<b>1 · June 29, 2026</b><br/>Smith Family Trust settled\"]:::trust\n"
  "  C[\"<b>2 · June 30</b><br/>Section 86 exchange:<br/>commons → $5M preferred\"]:::corp\n"
  "  D[\"<b>3 · June 30</b><br/>Trust subscribes $100<br/>for new commons\"]:::trust\n"
  "  E[\"<b>Ten years on</b><br/>Opco sold for $8,700,000\"]:::person\n"
  "  A --> B --> C --> D --> E\n" + ORG_CLASSES)

def mer(src, cls='mer'):
    return f'<pre class="mermaid {cls}">{html.escape(src)}</pre>'

def proof(*names):
    return '<div class="proof">' + ' '.join(f'<span>✓ <code>{n}</code></span>' for n in names) + '</div>'

def row(label, value, cite='', strong=False):
    v = f'<b>{value}</b>' if strong else value
    return f'<tr><td>{label}</td><td class="r">{v}</td><td class="c">{cite}</td></tr>'

slides = []
def slide(title, body, kicker='', num=True):
    slides.append((title, body, kicker))

# 1. Title
slides.append(('__title__', f'''
<div class="hero">
  <div class="brand">Canteen</div>
  <h1>An estate freeze, <span class="g">proved</span>.</h1>
  <p class="sub">John Smith freezes Smith Manufacturing Ltd. in favour of a family trust.<br/>
  Every number in this deck is computed from the encoded <i>Income Tax Act</i> and checked by a proof assistant.</p>
  <div class="stats">
    <div class="stat"><div class="v">$645,655.84</div><div class="l">federal tax saved on the sale, ten years on</div></div>
    <div class="stat"><div class="v">23</div><div class="l">theorems, each checked by Lean's kernel</div></div>
    <div class="stat"><div class="v">1</div><div class="l">judgment call, flagged and risk-rated</div></div>
  </div>
  <p class="fine">A constructed example, not advice. Federal tax only, at 2026 rates and amounts.</p>
</div>''', ''))

# 2. The facts
slide('The facts', f'''
<div class="cols">
  <div class="col">
    <h3>The people</h3>
    <ul class="facts">
      <li><b>John Smith</b> owns all 100 common shares of <b>Smith Manufacturing Ltd.</b> (“Opco”), an Ontario
        Canadian-controlled private corporation. Cost and paid-up capital: <b>$100</b>. Value: <b>$5,000,000</b>.</li>
      <li><b>Mary</b>, his spouse; <b>Emma</b>, 19; <b>Liam</b>, 15.</li>
      <li>Opco's business is growing. John wants the growth to go to his family, not to his estate.</li>
    </ul>
    <h3>The plan</h3>
    <ol class="facts">
      <li><b>Settle a trust.</b> John's mother settles the Smith Family Trust with a silver coin: discretionary, for Mary,
        Emma and Liam. John is <i>not</i> a beneficiary; trustees decide by majority.</li>
      <li><b>Freeze (section 86).</b> John exchanges his commons for 5,000,000 voting preferred shares, redeemable at $1,
        with a price adjustment clause.</li>
      <li><b>Resubscribe.</b> The trust borrows $100 from a bank and subscribes for 100 new common shares.</li>
    </ol>
  </div>
  <div class="col">
    <h3>What happens next</h3>
    <div class="fit" style="height:3.4in">{mer(timeline, 'mer tl')}</div>
    <div class="note">Ten years on, an arm's-length buyer pays <b>$8,700,000</b> for Opco. We compare that sale with and
    without the freeze.</div>
    <div class="note j"><b>One judgment call · J-SBC (low risk).</b> Opco is a small business corporation: all or
    substantially all of its assets' value is in its active business in Canada.</div>
  </div>
</div>''')

# 3/4. Org charts
slide('Before the freeze', f'''
<div class="org fit" style="height:4.3in;width:6in;margin:.2in auto">{mer(before, 'mer orgb')}</div>
<div class="caption">John owns everything: today's $5,000,000 and every dollar of growth, all taxed to him on a sale or at death.</div>''')

slide('After the freeze', f'''
<div class="org fit">{mer(after, 'mer orga')}</div>
<div class="caption">John's value is frozen at $5,000,000 in preferred shares, and he keeps control. The trust's new commons are worth
almost nothing today. <b>All future growth accrues to the trust</b>, for Mary, Emma and Liam.</div>''')

# 5. The exchange
slide('Step 2 · the section 86 exchange', f'''
<div class="cols">
  <div class="col">
    <table class="num">
      <tr><th></th><th class="r">Common shares (given up)</th><th class="r">Preferred shares (received)</th></tr>
      <tr><td>Adjusted cost base</td><td class="r">$100</td><td class="r"><b>$100</b></td></tr>
      <tr><td>Paid-up capital</td><td class="r">$100</td><td class="r"><b>$100</b></td></tr>
      <tr><td>Fair market value</td><td class="r">$5,000,000</td><td class="r">$5,000,000</td></tr>
    </table>
    <table class="num tight">
      {row('Proceeds of disposition (86(1)(c))', '$100')}
      {row('Capital gain on the exchange', '$0', '86(1)', True)}
      {row('Benefit to a related person (86(2))', '$0', '86(2)', True)}
    </table>
    {proof('freeze_no_gain', 'no_benefit')}
  </div>
  <div class="col">
    <div class="card">
      <h4>How Canteen gets there</h4>
      <p>86(1) applies: all the shares of a class exchanged in a reorganization of capital for other shares only. The
      new shares take the old cost ($100); 86(2.1) keeps their paid-up capital at $100.</p>
      <p>86(2) asks whether the old shares were worth more than what John got back. With a price adjustment clause the
      preferred shares are worth exactly $5,000,000, so the excess is <b>$0</b>.</p>
    </div>
    <div class="card w">
      <h4>What if there were no price adjustment clause?</h4>
      <p>If the preferred shares were really worth $4,500,000, the $500,000 shortfall benefits the trust's beneficiaries.
      86(2) gives John a <b>$499,900 gain now</b>, and his preferred shares cost <b>nil</b>.</p>
      {proof('benefit_without_clause')}
    </div>
  </div>
</div>''')

# 6. Ongoing
slide('Each year after · three traps checked', f'''
<div class="three">
  <div class="card">
    <div class="cite">ITA 74.4(2) · corporate attribution</div>
    <div class="big">$0 a year</div>
    <p>Transferring Opco's value to a corporation in which a spouse or minor child benefits would deem John to earn
    prescribed-rate interest. Opco is a small business corporation, so nothing is deemed.</p>
    {proof('no_attribution')}
    <div class="if">If Opco is not a small business corporation: <b>$150,000 a year</b> (3% × $5,000,000).
    {proof('attribution_if_not_sbc')}</div>
  </div>
  <div class="card">
    <div class="cite">ITA 75(2) · reversionary trust</div>
    <div class="big">Does not apply</div>
    <p>The trust bought its commons with money borrowed from a bank. John is not a beneficiary and cannot decide alone,
    so nothing he contributed can revert to him.</p>
    {proof('no_reversion')}
    <div class="if">If John had given the trust its $100 and been sole trustee: the trust's whole <b>$1,849,950</b>
    taxable gain on the sale would be his. {proof('reversion_if_john_funded')}</div>
  </div>
  <div class="card">
    <div class="cite">ITA 104(4) · the 21-year rule</div>
    <div class="big">June 29, 2047</div>
    <p>The trust is deemed to sell everything 21 years after it was settled. Canteen dates the deadline; distribute or
    sell before then.</p>
    {proof('twenty_one_years')}
  </div>
</div>''')

# 7. Sale
slide('Ten years on · the sale', f'''
<div class="org fit">{mer(sale, 'mer orgs')}</div>
<div class="caption">The trust pays its gain out to Mary, Emma and Liam equally and designates it under 104(21) and 104(21.2), so the
gain keeps its character as a gain on <b>qualified small business corporation shares</b>, and each beneficiary can claim
their own capital gains exemption.</div>''')

# 8. Trust numbers
slide('The trust\'s gain, followed through', f'''
<div class="cols">
  <div class="col">
    <table class="num tight">
      <tr><th colspan="3">The trust</th></tr>
      {row('Proceeds for the common shares', '$3,700,000')}
      {row('Cost', '$100')}
      {row('Capital gain', '$3,699,900')}
      {row('Taxable capital gain (½)', '$1,849,950', '38(a)')}
      {row('Qualified small business corporation shares?', 'Yes', '110.6(1)')}
      {row('Paid to each beneficiary, designated', '$616,650', '104(13), (21)')}
      {row('Tax payable by the trust', '$0', '104(6)(b)', True)}
      {row('… had it kept the gain', '$610,483.50', '122(1)')}
    </table>
    {proof('trust_gain', 'trust_pays_nothing')}
  </div>
  <div class="col">
    <table class="num tight">
      <tr><th colspan="3">Each of Mary, Emma and Liam</th></tr>
      {row('Taxable gain on QSBC shares, deemed', '$616,650', '104(21.2)')}
      {row('Capital gains deduction', '$616,650', '110.6(2.1)')}
      {row('Taxable income', '$0')}
      {row('Regular federal tax', '$0')}
      {row('Minimum tax', '$37,614.72', '127.5', True)}
      {row('Tax on split income', '$0', '120.4')}
    </table>
    {proof('eligible_each', 'beneficiary_tax', 'no_tosi')}
    <div class="note">The minimum tax counts the gain in full and only 7/5 of the deduction: 20.5% of $369,990 above
    the $181,440 exemption, less half the personal credit. It can be recovered against regular tax over the next seven years.</div>
  </div>
</div>''')

# 9. Comparison chart
W = 900  # px for the largest bar
def bars():
    total_a = 1562283.77
    rows_ = [
        ('No freeze', [('John', 1562283.77, '#257de0')], '$1,562,283.77'),
        ('With the freeze', [('John', 803783.77, '#257de0'), ('Mary, Emma, Liam', 112844.16, '#2e7d32')], '$916,627.93'),
    ]
    out = []
    for label, segs, tot in rows_:
        segs_html = ''.join(
            f'<div class="seg" style="width:{v / total_a * W:.0f}px;background:{c}" title="{n}: ${v:,.2f}"></div>'
            for n, v, c in segs)
        out.append(f'<div class="bar"><div class="bl">{label}</div><div class="bt">{segs_html}</div><div class="bv">{tot}</div></div>')
    return ''.join(out)

slide('The result · federal tax on the sale', f'''
<div class="chart">
  <div class="legend"><span><i style="background:#257de0"></i>John</span><span><i style="background:#2e7d32"></i>Mary, Emma and Liam (3 × $37,614.72)</span></div>
  {bars()}
</div>
<div class="three k">
  <div class="kpi"><div class="v g">$645,655.84</div><div class="l">saved: 41% of the tax with no freeze</div></div>
  <div class="kpi"><div class="v">$610,500.00</div><div class="l">saved in regular tax alone: 33% × the $1,850,000 of taxable income moved under three exemptions</div></div>
  <div class="kpi"><div class="v">Minimum tax</div><div class="l">governs in both cases: Canteen applies the 2024 rules automatically</div></div>
</div>
<table class="num tight wide">
  <tr><th></th><th class="r">Gain</th><th class="r">Taxable income</th><th class="r">Regular tax</th><th class="r">Minimum tax</th><th class="r">Payable</th></tr>
  <tr><td>John, no freeze</td><td class="r">$8,699,900</td><td class="r">$3,712,450</td><td class="r">$1,197,008.49</td><td class="r">$1,562,283.77</td><td class="r"><b>$1,562,283.77</b></td></tr>
  <tr><td>John, frozen</td><td class="r">$4,999,900</td><td class="r">$1,862,450</td><td class="r">$586,508.49</td><td class="r">$803,783.77</td><td class="r"><b>$803,783.77</b></td></tr>
  <tr><td>Each beneficiary</td><td class="r">$1,233,300</td><td class="r">$0</td><td class="r">$0</td><td class="r">$37,614.72</td><td class="r"><b>$37,614.72</b></td></tr>
</table>
{proof('john_alone', 'john_frozen', 'beneficiary_tax', 'family_saving', 'regular_saving')}''')

# 10. What could go wrong
slide('What could go wrong · each one computed', f'''
<div class="grid5">
  <div class="card w"><div class="cite">86(2)</div><h4>No price adjustment clause</h4>
    <p>Preferred shares worth $4,500,000: a <b>$499,900 gain now</b> and preferred shares costing nil.</p>{proof('benefit_without_clause')}</div>
  <div class="card w"><div class="cite">74.4(2)</div><h4>Opco stops being a small business corporation</h4>
    <p><b>$150,000 a year</b> of deemed interest to John, unless covered by preferred dividends.</p>{proof('attribution_if_not_sbc')}</div>
  <div class="card w"><div class="cite">75(2)</div><h4>John funds the trust</h4>
    <p>The trust's whole <b>$1,849,950</b> taxable gain is taxed to John, and the three exemptions are lost.</p>{proof('reversion_if_john_funded')}</div>
  <div class="card w"><div class="cite">120.4(4)</div><h4>A sale to family while Liam is a minor</h4>
    <p>His <b>$616,650</b> is split income, taxed at the top rate.</p>{proof('tosi_if_minor_related')}</div>
  <div class="card"><div class="cite">70(5)</div><h4>John dies instead</h4>
    <p>His deemed gain is <b>$4,999,900</b>, not $8,699,900. The growth is already the trust's.</p>{proof('death_capped')}</div>
</div>''')

# 11-15. The graph, step by step
LEGEND = ('''<div class="legend2"><span><i style="background:#c8e6c9;border-color:#2e7d32"></i>Proven in Lean</span>
<span><i style="background:#bbdefb;border-color:#1565c0"></i>Statute, encoded</span>
<span><i style="background:#eeeeee;border-color:#616161"></i>Fact</span>
<span><i style="background:#ffe0b2;border-color:#ef6c00"></i>Judgment call</span>
<span>━ the Lean proof uses it</span><span>┅ the memo's reasoning uses it</span></div>''')
if PROOFS:
    sys.dont_write_bytecode = True
    import proofcards
    for title, body in proofcards.slides(md, open(os.path.join(ROOT, 'Canteen/Transactions/FamilyTrustFreeze.lean')).read(), STEPS):
        slide(title, body)
for i, (t, cap, src) in enumerate([] if PROOFS else STEPS, 1):
    slide(f'The graph, step by step · {i} of {len(STEPS)}', f'''
<div class="steph">{html.escape(t)}</div>
<div class="stepc">{html.escape(cap)}</div>
<div class="gwrap step fit">{mer(layout(src), 'mer dep')}</div>
{LEGEND}''')

# 16. The whole graph
slide('The whole graph · every step traced', f'''
<div class="gwrap fit">{mer(graph, 'mer dep')}</div>
<div class="legend2"><span><i style="background:#d9f2dc;border-color:#2e7d32"></i>Proven in Lean, with its citation</span>
<span><i style="background:#f0f0f0;border-color:#8a8a8a"></i>Fact</span>
<span><i style="background:#fde3d0;border-color:#e8590c"></i>Judgment call</span>
<span class="t">Simplified from the memo's full graph, which also shows the 10 encoded provisions and the 5 what-ifs</span></div>''')

# 12. How
slide('Why you can trust the numbers', f'''
<div class="cols">
  <div class="col">
    <ul class="facts big">
      <li><b>The Act, encoded.</b> Sections 70, 74.4, 75, 86, 104, 110.6, 117, 120.4 and 127.5 are written as executable
      Lean, each next to its verbatim text.</li>
      <li><b>The facts, as data.</b> John's shares, the trust and the sale are inputs, not assumptions buried in a spreadsheet.</li>
      <li><b>Every number, a theorem.</b> Lean's kernel checks each one, along with general truths (e.g. a beneficiary's
      104(21.2) gain never exceeds what was designated).</li>
      <li><b>Judgment, made explicit.</b> The one call, J-SBC, is risk-rated, and Canteen shows what changes if it goes the
      other way.</li>
      <li><b>Change a fact and re-run.</b> A different value, a missing clause or a younger child, and the analysis updates.</li>
    </ul>
  </div>
  <div class="col">
<pre class="code">/-- The family saves $645,655.84 of federal tax:
  $1,562,283.77 against $803,783.77
  plus three times $37,614.72. -/
theorem family_saving :
    MinimumTax.taxPayable johnAlone
      - (MinimumTax.taxPayable johnFrozen
         + 3 * MinimumTax.taxPayable beneficiaryYear)
      = 64565584 := by decide

/-- 104(21.2): each beneficiary's $616,650 is a
  taxable capital gain from qualified small
  business corporation shares, for 110.6. -/
theorem eligible_each :
    EligibleGains.sharesGain eligible emmaB
      = 61665000 := by decide</pre>
    <div class="note">Source: <code>Canteen/Transactions/FamilyTrustFreeze.lean</code> · memo:
    <code>docs/blueprint/family-trust-freeze.md</code></div>
  </div>
</div>''')

CSS = (__import__('proofcards').CSS if PROOFS else '') + f'''
@page {{ size: 13.333in 7.5in; margin: 0 }}
* {{ box-sizing: border-box }}
body {{ margin:0; font-family:"Helvetica Neue", Helvetica, Arial, sans-serif; color:{T1}; -webkit-print-color-adjust:exact }}
.slide {{ width:13.333in; height:7.5in; padding:.55in .7in .45in; position:relative; page-break-after:always; overflow:hidden }}
.slide h2 {{ font-size:27pt; margin:0 0 .22in; letter-spacing:-.01em }}
.slide .kick {{ font-size:10pt; color:{BLUE}; font-weight:600; letter-spacing:.08em; text-transform:uppercase; margin-bottom:4pt }}
.foot {{ position:absolute; bottom:.22in; left:.7in; right:.7in; font-size:8pt; color:{T2}; display:flex; justify-content:space-between;
  border-top:1px solid {GRID}; padding-top:5pt }}
.hero {{ height:100%; display:flex; flex-direction:column; justify-content:center }}
.brand {{ font-weight:700; color:{GREEN}; font-size:15pt; letter-spacing:.04em }}
.hero h1 {{ font-size:50pt; margin:.1in 0 .12in; letter-spacing:-.02em }}
.g {{ color:{GREEN} }}
.hero .sub {{ font-size:16pt; color:{T2}; line-height:1.4; margin:0 0 .4in }}
.stats {{ display:flex; gap:.3in }}
.stat {{ background:#f6f6f6; border-radius:10px; padding:.18in .25in; flex:1 }}
.stat .v {{ font-size:30pt; font-weight:700; color:{T1} }}
.stat:first-child .v {{ color:{GREEN} }}
.stat .l {{ font-size:11pt; color:{T2} }}
.fine {{ font-size:9pt; color:{T2}; margin-top:.35in }}
.cols {{ display:flex; gap:.4in }} .col {{ flex:1; min-width:0 }}
h3 {{ font-size:13pt; margin:0 0 6pt; color:{BLUE} }}
h4 {{ font-size:12pt; margin:0 0 4pt }}
ul.facts, ol.facts {{ margin:0 0 12pt; padding-left:18pt; font-size:11.5pt; line-height:1.45 }}
ul.facts li, ol.facts li {{ margin-bottom:5pt }}
ul.facts.big {{ font-size:13pt }}
.note {{ background:#f5f8fc; border-left:3px solid {BLUE}; padding:7pt 10pt; font-size:10.5pt; margin-top:8pt; line-height:1.4 }}
.note.j {{ background:#fff4ec; border-color:{ORANGE} }}
.org {{ height:4.65in; width:100% }}
.org svg {{ max-height:5.0in; max-width:11.5in }}
.caption {{ font-size:13pt; color:{T1}; text-align:center; max-width:10.5in; margin:6pt auto 0; line-height:1.4 }}
pre.mermaid {{ margin:0; background:none; height:100%; width:100% }}
.slide:last-of-type {{ page-break-after:auto }}
.tl svg {{ max-width:100%; }}
table.num {{ border-collapse:collapse; width:100%; font-size:11.5pt; margin-bottom:8pt }}
table.num th {{ text-align:left; font-size:10pt; color:{T2}; font-weight:600; border-bottom:1.5px solid {T1}; padding:4pt 6pt }}
table.num td {{ padding:4.5pt 6pt; border-bottom:1px solid {GRID} }}
table.num.tight td {{ padding:3.5pt 6pt }}
table.num .r {{ text-align:right; font-variant-numeric:tabular-nums; white-space:nowrap }}
table.num .c {{ text-align:right; color:{T2}; font-size:9.5pt; white-space:nowrap }}
table.wide {{ margin-top:10pt; font-size:11pt }}
.proof {{ display:flex; flex-wrap:wrap; gap:5pt; margin:5pt 0 }}
.proof span {{ background:#eef7ef; border:1px solid #cfe8d2; color:{GREEN}; border-radius:4px; padding:1.5pt 6pt; font-size:8.5pt }}
.proof code {{ font-family:Menlo, Consolas, monospace; color:#1b5e20 }}
.card {{ background:#f7f7f7; border-radius:8px; padding:10pt 12pt; margin-bottom:10pt; border-top:3px solid {BLUE}; font-size:11pt; line-height:1.4 }}
.card p {{ margin:0 0 6pt }}
.card.w {{ border-top-color:{ORANGE}; background:#fffaf6 }}
.three {{ display:flex; gap:.25in }} .three > * {{ flex:1 }}
.cite {{ font-size:9pt; color:{T2}; font-weight:600; letter-spacing:.04em; text-transform:uppercase; margin-bottom:3pt }}
.big {{ font-size:24pt; font-weight:700; color:{GREEN}; margin:2pt 0 6pt }}
.if {{ border-top:1px dashed #cfcfcf; padding-top:6pt; margin-top:6pt; font-size:10pt; color:#4a4a4a }}
.chart {{ margin:.05in 0 .15in }}
.legend, .legend2 {{ display:flex; gap:16pt; font-size:10pt; color:{T2}; margin-bottom:8pt; flex-wrap:wrap; align-items:center }}
.legend i, .legend2 i {{ display:inline-block; width:11px; height:11px; border-radius:2px; margin-right:5px; vertical-align:-1px; border:1.5px solid transparent }}
.legend2 .t {{ margin-left:auto }}
.bar {{ display:flex; align-items:center; margin:8pt 0 }}
.bl {{ flex:0 0 1.75in; font-size:12pt; font-weight:600; white-space:nowrap }}
.bt {{ display:flex; gap:2px }}
.seg {{ height:34px; border-radius:0 }}
.seg:last-child {{ border-radius:0 4px 4px 0 }}
.bv {{ margin-left:10pt; font-size:13pt; font-weight:700; font-variant-numeric:tabular-nums }}
.k {{ margin-top:.1in }}
.kpi {{ background:#f6f6f6; border-radius:8px; padding:9pt 12pt }}
.kpi .v {{ font-size:21pt; font-weight:700 }} .kpi .v.g {{ color:{GREEN} }}
.kpi .l {{ font-size:10pt; color:{T2} }}
.grid5 {{ display:grid; grid-template-columns:repeat(3, 1fr); gap:.2in }}
.grid5 .card {{ margin:0 }}
.gwrap {{ height:5.3in; width:100% }}
.gwrap.step {{ height:4.35in }}
.steph {{ font-size:15pt; font-weight:600; color:#257de0; margin:-6pt 0 3pt }}
.stepc {{ font-size:11.5pt; color:#3a3a3a; margin-bottom:6pt; max-width:11.5in; line-height:1.4 }}
.gwrap svg {{ max-height:5.25in; max-width:11.9in }}
pre.code {{ background:#1e1e1e; color:#e6e6e6; border-radius:8px; padding:12pt 14pt; font-size:10.5pt; line-height:1.45;
  font-family:Menlo, Consolas, monospace; margin:0 }}
'''

parts = []
n = len(slides)
for i, (title, body, kicker) in enumerate(slides, 1):
    if title == '__title__':
        parts.append(f'<section class="slide">{body}</section>')
    else:
        parts.append(f'<section class="slide"><div class="kick">John Smith\'s family-trust freeze</div><h2>{title}</h2>{body}'
                     f'<div class="foot"><span>Canteen · the Income Tax Act as Lean code</span><span>{i} / {n}</span></div></section>')

doc = f'''<!DOCTYPE html><html><head><meta charset="utf-8"><title>Canteen demo: an estate freeze, proved</title>
<style>{CSS}</style><script src="mermaid.min.js"></script></head><body>
{''.join(parts)}
<script>
mermaid.initialize({{ startOnLoad:false, theme:'base', flowchart:{{ htmlLabels:true, curve:'basis', padding:12 }},
  themeVariables:{{ fontFamily:'Helvetica Neue, Arial', fontSize:'15px', lineColor:'#8c8c8c', edgeLabelBackground:'#ffffff' }} }});
mermaid.run({{ querySelector:'.mermaid' }}).then(() => {{
  document.querySelectorAll('.fit svg').forEach(svg => {{ svg.style.maxWidth = 'none'; svg.setAttribute('width', '100%');
    svg.setAttribute('height', '100%'); svg.setAttribute('preserveAspectRatio', 'xMidYMid meet'); }});
  // A small graph is not blown up past 1.5 times its drawn size.
  document.querySelectorAll('.step svg').forEach(svg => {{ const vb = svg.viewBox.baseVal;
    svg.setAttribute('width', Math.min(svg.parentElement.clientWidth, vb.width * 1.5));
    svg.setAttribute('height', Math.min(svg.parentElement.parentElement.clientHeight, vb.height * 1.5));
    svg.style.display = 'block'; svg.style.margin = '0 auto'; }});
  window.__ready = true; }});
</script></body></html>'''
OUT = os.path.join(DIR, 'freeze-deck-proofs.html' if PROOFS else 'freeze-deck.html')
open(OUT, 'w').write(doc)
print('wrote', OUT)
