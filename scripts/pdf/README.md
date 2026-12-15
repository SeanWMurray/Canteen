# PDFs

`docs/pdf/crystallization-memo.pdf` and `docs/pdf/canteen-one-pager.pdf` are built with these scripts,
from a working directory `DIR` holding `mermaid.min.js` (from the `mermaid` npm package) and, for the
memo, `axioms.txt` (the output of `#print axioms` for the theorems it quotes):

    python3 scripts/pdf/build_memo.py DIR        # DIR/memo.html, from docs/blueprint/crystallization.md
    (cd DIR && python3 scripts/pdf/reasoning_map.py)   # DIR/map.svg, the one-pager's reasoning map
    python3 scripts/pdf/build_onepager.py DIR    # DIR/onepager3.html
    node scripts/pdf/render.js DIR/memo.html docs/pdf/crystallization-memo.pdf

The demo deck `docs/pdf/family-trust-freeze-demo.pdf` is built from `docs/blueprint/family-trust-freeze.md`:

    python3 scripts/pdf/build_freeze_deck.py DIR     # DIR/freeze-deck.html
    node scripts/pdf/render.js DIR/freeze-deck.html docs/pdf/family-trust-freeze-demo.pdf

Its second version, `docs/pdf/family-trust-freeze-demo-proofs.pdf`, replaces the step-by-step graphs with the
step's Lean proofs (`proofcards.py`): each slide lists what the step uses, then each statement's theorem and proof,
verbatim from `Canteen/Transactions/FamilyTrustFreeze.lean`, every name coloured by the fact, provision, judgment
call or earlier step it comes from:

    python3 scripts/pdf/build_freeze_deck.py DIR --proofs     # DIR/freeze-deck-proofs.html
    node scripts/pdf/render.js DIR/freeze-deck-proofs.html docs/pdf/family-trust-freeze-demo-proofs.pdf

A one-pager on how Canteen works, for tax professionals without a technical background,
`docs/pdf/canteen-explained.pdf`: why it exists (a bounded environment for AI to work on tax reorganizations), and the
mechanics through section 86 (the encoded rule, the reasons it writes, a judgment call, the John Smith freeze's dependency
graph and the broken examples the checks must refuse), each quoted from the repository; the graph's edges are checked
against the freeze memo:

    python3 scripts/pdf/build_explainer.py DIR     # DIR/explainer.html
    node scripts/pdf/render.js DIR/explainer.html docs/pdf/canteen-explained.pdf

The one-pager told through the same example, `docs/pdf/canteen-one-pager-freeze.pdf`:

    python3 scripts/pdf/build_onepager_freeze.py DIR     # DIR/onepager-freeze.html
    node scripts/pdf/render.js DIR/onepager-freeze.html docs/pdf/canteen-one-pager-freeze.pdf

Rendering uses Playwright's Chromium. The one-pager is written for tax professionals; its reasoning map is a
simplified, hand-laid-out version of the crystallization memo's dependency graph, and its counts were taken
from the repository when it was built.
