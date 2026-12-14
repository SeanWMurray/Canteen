"""Proof-carrying step slides for the family-trust freeze deck (build_freeze_deck.py --proofs).

Each step of the memo's argument becomes a slide: on the left, what the step uses (facts, provisions, the judgment
call, earlier steps); on the right, a card per statement with its Lean theorem and proof, verbatim from
Canteen/Transactions/FamilyTrustFreeze.lean. Every name in the code is coloured by where it comes from, in the
colours of the left column, so a reader can see which fact, provision or earlier result each proof touches.
"""
import html, re

NS = 'Canteen.Transactions.FamilyTrustFreeze.'
KW = {'theorem', 'by', 'decide', 'rw', 'unfold', 'fun', 'some', 'none', 'true', 'false', 'rfl', 'def', 'with'}
KIND_NAME = {'fact': 'Fact', 'law': 'Statute, encoded', 'judg': 'Judgment call', 'proof': 'Proved earlier'}


def kind(nid):
    return {'L': 'law', 'F': 'fact', 'J': 'judg'}.get(nid[0], 'proof')


def nodes_of(md):
    """id -> (title, citation, statement, [Lean names]) for every node of the memo."""
    out = {}
    for sec in re.split(r'\n### ', md):
        m = re.match(r'([A-Z][A-Z0-9-]*)\. (.+)\n', sec)
        if not m or '**Lean:**' not in sec:
            continue
        cite = re.search(r'\*\*Citation:\*\* ([^·\n]+)', sec)
        paras = [p for p in sec.split('\n\n')[1:] if p.strip() and not p.startswith('**') and not p.startswith('```')]
        lean = re.findall(r'\[`([^`]+)`\]', re.search(r'\*\*Lean:\*\* (.+)', sec).group(1))
        out[m.group(1)] = (m.group(2), cite.group(1).strip() if cite else '', paras[0].strip() if paras else '', lean)
    return out


def decls_of(src):
    """name -> source text of every theorem and def in the file, docstrings dropped."""
    out = {}
    for m in re.finditer(r'^(theorem|def) (\w+)(.*?)(?=\n\n|\n/--|\n/-!|\nend |\Z)', src, re.S | re.M):
        out[m.group(2)] = (m.group(1), (m.group(1) + ' ' + m.group(2) + m.group(3)).rstrip())
    return out


def money(n):
    return f'${n // 100:,}' + (f'.{n % 100:02d}' if n % 100 else '')


class Painter:
    """Colours Lean code by the node each name comes from."""

    def __init__(self, nodes, decls):
        self.short, self.ns = {}, {}
        for nid, (_, _, _, lean) in nodes.items():
            for full in lean:
                if full.startswith(NS):
                    self.short.setdefault(full[len(NS):], nid)
                elif full.startswith('Canteen.ITA.'):
                    self.ns.setdefault(full.split('.')[2], nid)
        self.setup = {n for n in decls if n not in self.short}
        self.used = {}

    def node(self, tok):
        head = tok.split('.')[0]
        if head in self.short:
            return self.short[head]
        if head in self.ns:
            return self.ns[head]
        return None

    def paint(self, code, own=()):
        out = []
        for m in re.finditer(r'"[^"]*"|[A-Za-z_][\w\']*(?:\.[\w\']+)*|\d+|\s+|.', code):
            t = m.group(0)
            e = html.escape(t)
            if t.startswith('"'):
                out.append(f'<span class="s">{e}</span>')
            elif t[0].isdigit():
                n = int(t)
                out.append(e + (f'<span class="amt">{money(n)}</span>' if n >= 10000 else ''))
            elif t in KW:
                out.append(f'<span class="kw">{e}</span>')
            elif t[0].isalpha() or t[0] == '_':
                nid = self.node(t)
                head = t.split('.')[0]
                if nid and nid in own and kind(nid) == 'proof':
                    out.append(f'<span class="own">{e}</span>')
                elif nid:
                    self.used.setdefault(nid, [])
                    shown = t if kind(nid) == 'law' else head
                    shown = re.sub(r'(\.\d+)+$', '', shown)
                    if shown not in self.used[nid] and not shown.split('.')[-1][:1].isupper():
                        self.used[nid].append(shown)
                    tag = f'<sup>{nid}</sup>' if kind(nid) == 'proof' else ''
                    out.append(f'<span class="t-{kind(nid)}">{e}</span>{tag}')
                elif head in self.setup:
                    out.append(f'<span class="setup">{e}</span>')
                else:
                    out.append(e)
            else:
                out.append(e)
        return ''.join(out)


def how(proof_text, painter, own):
    refs = []
    for tok in re.findall(r'[A-Za-z_]\w*', proof_text):
        nid = painter.node(tok)
        if nid and kind(nid) == 'proof' and tok not in [r[1] for r in refs]:
            refs.append((nid, tok))
    if '⟨rfl, rfl⟩' in proof_text:
        return 'Proved for <b>any</b> gain the trust might have, from the definitions alone.'
    if refs:
        names = ', '.join(f'<b>{n}</b> (<code>{t}</code>)' for n, t in refs)
        if 'decide' in proof_text:
            return f'Rewrites with the proved result of {names}, then Lean computes the rest.'
        return f'Pure arithmetic on proved results: {names}. Nothing is recomputed.'
    return 'Lean runs the encoded Act on these facts and checks every equation.'


def card(nid, nodes, decls, painter, own):
    title, cite, stmt, lean = nodes[nid]
    thms = [n[len(NS):] for n in lean if n.startswith(NS) and decls.get(n[len(NS):], ('',))[0] == 'theorem']
    code, defs, notes = [], [], []
    for t in thms:
        text = decls[t][1]
        code.append(painter.paint(text, own))
        proof = text.split(':=', 1)[1] if ':= by' not in text else text.rsplit(':= by', 1)[1]
        for u in re.findall(r'unfold ([\w ]+)', proof):
            for d in u.split():
                if d in decls and d not in [x[0] for x in defs]:
                    defs.append((d, painter.paint(decls[d][1], own)))
        notes.append(how(proof, painter, own))
    body = f'<pre class="lean">{"<br/><br/>".join(code)}</pre>'
    if defs:
        body += ('<div class="dh">The definitions it opens, built from the facts</div>'
                 f'<pre class="lean defs">{"<br/>".join(d for _, d in defs)}</pre>')
    note = notes[0] if len(set(notes)) == 1 else ' '.join(dict.fromkeys(notes))
    return (f'<div class="pcard"><div class="ch"><span class="id">{nid}</span><b>{html.escape(title)}</b>'
            f'<span class="ct">{html.escape(cite)}</span></div>'
            f'<div class="st">{html.escape(stmt)}</div>{body}'
            f'<div class="how"><span class="ok">✓ Checked by Lean\'s kernel.</span> {note}</div></div>')


def lines(nid, nodes, decls):
    """Rough height of a card, in wrapped code lines, for splitting a step across slides."""
    _, _, stmt, lean = nodes[nid]
    wrap = lambda text: sum(-(-max(len(l), 1) // 108) for l in text.split('\n'))
    n = 3.5 + len(stmt) // 120
    for full in lean:
        t = full[len(NS):]
        if full.startswith(NS) and decls.get(t, ('',))[0] == 'theorem':
            text = decls[t][1]
            n += wrap(text) + 0.6
            for u in re.findall(r'unfold ([\w ]+)', text):
                n += 1.5 + 0.93 * sum(wrap(decls[d][1]) for d in u.split() if d in decls)
    return n


def chip(nid, nodes, painter, solid):
    title, cite, _, _ = nodes[nid]
    k = kind(nid)
    names = painter.used.get(nid, [])
    sub = (' · '.join(f'<code>{html.escape(n)}</code>' for n in names) if names else
           '<i>through the definitions built from it</i>' if solid else '<i>the memo\'s reasoning</i>')
    c = f'<div class="cc">{html.escape(cite)}</div>' if cite and k != 'proof' else ''
    return (f'<div class="chip k-{k}{"" if solid else " dot"}">'
            f'<b>{nid}</b> · {html.escape(title)}{c}<div class="cn">{sub}</div></div>')


LEGEND = ('<div class="plg"><span>In the code:</span><span><i class="t-fact">prefs</i>a fact</span><span><i class="t-law">'
          'ShareExchange.newCost</i>the encoded Act</span><span><i class="t-judg">position</i>the judgment call</span><span>'
          '<i class="t-proof">freeze_no_gain</i><sup>A1</sup> proved earlier</span><span><i class="setup">johnPrefSale</i>'
          'built from the facts</span><span><i>10000</i><i class="amt" style="margin:0">$100</i>Lean counts in cents</span></div>')

BUDGET = 25


def split(hs):
    """Cut a run of card heights into the fewest slides under BUDGET, as evenly as possible: [(start, end)]."""
    best = {0: (0, 0, [])}
    for j in range(1, len(hs) + 1):
        opts = [(best[i][0] + 1, max(best[i][1], sum(hs[i:j])), best[i][2] + [(i, j)])
                for i in range(j) if sum(hs[i:j]) <= BUDGET or j - i == 1]
        best[j] = min(opts, key=lambda o: (o[0], o[1]))
    return best[len(hs)][2]


def slides(md, src, steps):
    nodes, decls = nodes_of(md), decls_of(src)
    out = []
    pages = []
    for title, cap, gsrc in steps:
        ids = dict(re.findall(r'^  (n\d+)\["<b>([A-Z][A-Z0-9-]*)</b>', gsrc, re.M))
        edges = [(ids[a], ids[b], arrow == '-->') for a, arrow, b in re.findall(r'^  (n\d+) (-->|-\.->) (n\d+)$', gsrc, re.M)]
        own = list(dict.fromkeys(b for _, b, _ in edges))
        own.sort(key=lambda n: list(ids.values()).index(n))
        groups = split([lines(nid, nodes, decls) for nid in own])
        groups = [own[a:b] for a, b in groups]
        for gi, g in enumerate(groups):
            pages.append((title + (f' ({gi + 1} of {len(groups)})' if len(groups) > 1 else ''), cap, g, edges, own))
    for i, (title, cap, g, edges, own) in enumerate(pages, 1):
        painter = Painter(nodes, decls)
        cards = ''.join(card(nid, nodes, decls, painter, set(g)) for nid in g)
        ins = []
        for a, b, solid in edges:
            if b in g and a not in g:
                ins.append((a, solid))
        merged = {}
        for a, solid in ins:
            merged[a] = merged.get(a, False) or solid
        order = {'fact': 0, 'judg': 1, 'law': 2, 'proof': 3}
        chips = ''.join(chip(a, nodes, painter, s) for a, s in sorted(merged.items(), key=lambda x: (order[kind(x[0])], x[0])))
        body = (f'<div class="steph">{html.escape(title)}</div><div class="stepc">{html.escape(cap)}</div>'
                f'<div class="pc"><div class="ins"><div class="insh">What this step uses</div>{chips}'
                f'<div class="insf">Solid: the Lean proof uses it.<br/>Dotted: only the memo\'s reasoning does.</div></div>'
                f'<div class="arr">→</div><div class="cards">{cards}</div></div>{LEGEND}')
        out.append((f'The proofs, step by step · {i} of {len(pages)}', body))
    return out


CSS = '''
.pc { display:flex; gap:.12in; align-items:stretch; height:4.5in }
.ins { flex:0 0 2.85in; display:flex; flex-direction:column; gap:5pt; overflow:hidden }
.insh, .dh { font-size:8.5pt; font-weight:700; color:#5f5f5f; letter-spacing:.06em; text-transform:uppercase }
.insf { font-size:8pt; color:#5f5f5f; margin-top:auto; line-height:1.35 }
.arr { flex:0 0 auto; align-self:center; font-size:22pt; color:#b0b0b0 }
.chip { border:1.5px solid; border-left-width:5px; border-radius:6px; padding:4pt 7pt; font-size:9.5pt; line-height:1.3 }
.chip.dot { border-style:dashed; border-left-style:solid }
.chip .cl { font-size:7pt; font-weight:700; letter-spacing:.06em; text-transform:uppercase; opacity:.75 }
.chip .cc { font-size:8pt; color:#5f5f5f }
.chip .cn { font-size:8pt; margin-top:1pt }
.chip code { font-family:Menlo, Consolas, monospace; font-size:7.6pt }
.k-fact { background:#f0f0f0; border-color:#8a8a8a } .k-law { background:#eaf2fd; border-color:#257de0 }
.k-judg { background:#fdeadd; border-color:#e8590c } .k-proof { background:#e5f5e7; border-color:#2e7d32 }
.cards { flex:1; min-width:0; display:flex; flex-direction:column; gap:7pt; overflow:hidden }
.pcard { border:1px solid #d6e9d8; border-top:3px solid #2e7d32; border-radius:7px; padding:5pt 10pt 5pt; background:#fff }
.ch { display:flex; align-items:baseline; gap:7pt; font-size:11.5pt }
.ch .id { background:#2e7d32; color:#fff; border-radius:4px; padding:0 5pt; font-size:9.5pt; font-weight:700 }
.ch .ct { margin-left:auto; font-size:8.5pt; color:#5f5f5f; font-weight:600 }
.st { font-size:9.5pt; color:#3a3a3a; margin:2pt 0 4pt }
pre.lean { font-family:Menlo, Consolas, monospace; font-size:8.1pt; line-height:1.4; background:#fafafa; border:1px solid #ececec;
  border-radius:5px; padding:4pt 7pt; margin:0; white-space:pre-wrap; color:#3a3a3a }
pre.lean.defs { background:#fcfcfc; color:#6a6a6a; font-size:7.6pt }
.dh { font-size:7pt; margin:4pt 0 2pt }
.how { font-size:8.8pt; color:#3a3a3a; margin-top:4pt }
.how .ok { color:#2e7d32; font-weight:700 }
.how code { font-family:Menlo, Consolas, monospace; font-size:8pt }
.kw { color:#7b3fa0; font-weight:700 } .s { color:#8a6d00 }
.own { font-weight:700; color:#1b5e20 }
.t-fact, .t-law, .t-judg, .t-proof { border-radius:3px; padding:0 2px; color:#191919 }
.t-fact { background:#e6e6e6; box-shadow:inset 0 -1.5px 0 #8a8a8a }
.t-law { background:#dbe9fa; box-shadow:inset 0 -1.5px 0 #257de0 }
.t-judg { background:#fde3d0; box-shadow:inset 0 -1.5px 0 #e8590c }
.t-proof { background:#d9f2dc; box-shadow:inset 0 -1.5px 0 #2e7d32; font-weight:700 }
pre.lean sup, .plg sup { font-family:"Helvetica Neue", Arial, sans-serif; font-size:6.5pt; font-weight:700; color:#2e7d32; margin-left:1px }
.setup { box-shadow:inset 0 -1px 0 #b0b0b0 }
.amt { font-family:"Helvetica Neue", Arial, sans-serif; font-size:6.8pt; color:#2e7d32; background:#f0f7f1; border-radius:3px;
  padding:0 3px; margin-left:3px; font-weight:600 }
.plg { display:flex; gap:12pt; font-size:8.5pt; color:#5f5f5f; margin-top:7pt; white-space:nowrap; align-items:center }
.plg i { font-style:normal; font-family:Menlo, Consolas, monospace; font-size:8pt; margin-right:4px }
'''
