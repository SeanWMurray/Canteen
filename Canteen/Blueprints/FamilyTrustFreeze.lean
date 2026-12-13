import Canteen.Core.Blueprint
import Canteen.Core.Graphs
import Canteen.Transactions.FamilyTrustFreeze

/-!
# Memo: John Smith's estate freeze in favour of a family trust
-/

namespace Canteen.Blueprints.FamilyTrustFreeze

open Canteen Canteen.Blueprint Canteen.ITA Canteen.Transactions.FamilyTrustFreeze

private def classes : String :=
  "  classDef person fill:#eeeeee,stroke:#616161,color:#212121\n" ++
  "  classDef corp fill:#bbdefb,stroke:#1565c0,color:#0d47a1\n" ++
  "  classDef trust fill:#c8e6c9,stroke:#2e7d32,color:#1b5e20\n" ++
  "  classDef other fill:#ffffff,stroke:#9e9e9e,color:#616161,stroke-dasharray:4 4\n"

/-- Who owns what before the freeze. -/
def before : String :=
  "flowchart TD\n" ++
  "  J[\"<b>John Smith</b><br/>100 common shares<br/>cost $100 · worth $5,000,000\"]:::person\n" ++
  "  O[\"<b>Smith Manufacturing Ltd.</b><br/>Opco · CCPC<br/>worth $5,000,000\"]:::corp\n" ++
  "  M[\"Mary<br/>spouse\"]:::other\n" ++
  "  E[\"Emma<br/>19\"]:::other\n" ++
  "  L[\"Liam<br/>15\"]:::other\n" ++
  "  J -->|\"100% of the common shares: all the value and all the growth\"| O\n" ++
  "  J ~~~ M\n  M ~~~ E\n  E ~~~ L\n" ++ classes

/-- Who owns what after it. -/
def after : String :=
  "flowchart TD\n" ++
  "  G[\"Margaret Smith<br/>settlor\"]:::other\n" ++
  "  K[\"Bank\"]:::other\n" ++
  "  J[\"<b>John Smith</b><br/>5,000,000 Class A preferred<br/>fixed at $5,000,000 · voting\"]:::person\n" ++
  "  T[\"<b>Smith Family Trust</b><br/>discretionary · trustees John, Mary<br/>and the accountant, by majority\"]:::trust\n" ++
  "  O[\"<b>Smith Manufacturing Ltd.</b><br/>Opco · CCPC<br/>worth $5,000,000\"]:::corp\n" ++
  "  M[\"Mary<br/>spouse\"]:::person\n" ++
  "  E[\"Emma<br/>19\"]:::person\n" ++
  "  L[\"Liam<br/>15\"]:::person\n" ++
  "  G -.->|\"silver coin\"| T\n" ++
  "  K -.->|\"$100 loan\"| T\n" ++
  "  J -->|\"preferred: frozen at $5,000,000, control\"| O\n" ++
  "  T -->|\"100 new common for $100: all future growth\"| O\n" ++
  "  T -.->|\"beneficiaries\"| M\n  T -.->|\"beneficiaries\"| E\n  T -.->|\"beneficiaries\"| L\n" ++ classes

/-- Where the $8,700,000 goes ten years on. -/
def sale : String :=
  "flowchart TD\n" ++
  "  B[\"Arm's-length buyer<br/>pays $8,700,000\"]:::other\n" ++
  "  J[\"<b>John Smith</b><br/>preferred: $5,000,000<br/>gain $4,999,900\"]:::person\n" ++
  "  T[\"<b>Smith Family Trust</b><br/>common: $3,700,000<br/>gain $3,699,900 · tax $0\"]:::trust\n" ++
  "  M[\"Mary<br/>$616,650 taxable gain<br/>exempt\"]:::person\n" ++
  "  E[\"Emma<br/>$616,650 taxable gain<br/>exempt\"]:::person\n" ++
  "  L[\"Liam<br/>$616,650 taxable gain<br/>exempt\"]:::person\n" ++
  "  B -->|\"$5,000,000\"| J\n  B -->|\"$3,700,000\"| T\n" ++
  "  T -->|\"104(21), (21.2)\"| M\n  T -->|\"104(21), (21.2)\"| E\n  T -->|\"104(21), (21.2)\"| L\n" ++ classes

def memo : Blueprint where
  title := "Memo: John Smith's estate freeze in favour of a family trust"
  summary := [
    "**Issue.** John Smith owns Smith Manufacturing Ltd. (worth $5,000,000; his shares cost $100). He exchanges his " ++
      "common shares for $5,000,000 of preferred shares under section 86, and a new family trust for his spouse and " ++
      "children subscribes $100 for new common shares. What does it cost now, each year, and when Opco is sold ten " ++
      "years on for $8,700,000?",
    "**Conclusion.** Nothing now: 86(1) carries John's $100 cost over and the price adjustment clause keeps 86(2) out " ++
      "(A1, A2). Nothing each year while Opco is a small business corporation (A3), and 75(2) does not apply because the " ++
      "trust used borrowed money (A4). On the sale, the trust's $3,699,900 gain flows out to Mary, Emma and Liam under " ++
      "104(21) and (21.2); each shelters it with the capital gains exemption and pays only $37,614.72 of minimum tax. " ++
      "**The family's federal tax falls from $1,562,283.77 to $916,627.93, a saving of $645,655.84** (K).",
    "Every number in this memo is computed and proved in Lean from the encoded Act; the one judgment call is J-SBC. " ++
      "Federal tax only, at 2026 rates and amounts. This is a constructed example, not advice on a real transaction."]
  sections := [
    { heading := "The law"
      nodes := [
        { id := "L1", kind := .law, title := "Share exchanges", citation := "ITA 86(1), (2), (2.1)"
          statement := "In a reorganization of capital, old shares exchanged for new shares go at their cost, and the new " ++
            "shares keep the old paid-up capital; a benefit to a related person is taxed."
          lean := [``ShareExchange.applies, ``ShareExchange.proceeds, ``ShareExchange.newCost, ``ShareExchange.excess] },
        { id := "L2", kind := .law, title := "Corporate attribution", citation := "ITA 74.4(2)"
          statement := "A transfer to a corporation that benefits a spouse or minor child is taxed as prescribed-rate " ++
            "interest each year, unless the corporation is a small business corporation."
          lean := [``CorporateAttribution.applies, ``CorporateAttribution.deemedInterest] },
        { id := "L3", kind := .law, title := "Reversionary trusts", citation := "ITA 75(2)"
          statement := "Income and gains on property a person contributes to a trust are taxed to that person if it can " ++
            "revert to them or they decide who gets it."
          lean := [``ReversionaryTrust.applies, ``ReversionaryTrust.toContributor] },
        { id := "L4", kind := .law, title := "The 21-year rule", citation := "ITA 104(4)"
          statement := "A trust is deemed to sell its capital property every 21 years."
          lean := [``TwentyOneYear.dayIn] },
        { id := "L5", kind := .law, title := "Trust income paid out", citation := "ITA 104(6)(b), (13), (21)"
          statement := "A trust deducts what it pays its beneficiaries, who include it, and designated gains keep their character."
          lean := [``TrustIncome.deduction, ``TrustIncome.gainsTo, ``TrustIncome.tax] },
        { id := "L6", kind := .law, title := "Gains that keep the exemption", citation := "ITA 104(21.2)"
          statement := "A designated gain on qualified small business corporation shares is the beneficiary's own, for 110.6."
          lean := [``EligibleGains.sharesGain, ``EligibleGains.shares_le] },
        { id := "L7", kind := .law, title := "The capital gains exemption", citation := "ITA 110.6(1), (2.1)"
          statement := "An individual may deduct taxable gains on qualified small business corporation shares, up to the " ++
            "lifetime limit ($1,275,000 of gains in 2026)."
          lean := [``CapitalGainsDeduction.qualifiedShare, ``CapitalGainsDeduction.deduction] },
        { id := "L8", kind := .law, title := "Tax on split income", citation := "ITA 120.4"
          statement := "Income split to family members is taxed at the top rate, except excluded amounts such as gains on " ++
            "exempt shares sold at arm's length."
          lean := [``SplitIncome.splitIncome] },
        { id := "L9", kind := .law, title := "Federal tax and the minimum tax", citation := "ITA 117(2), 118(1), 127.5 to 127.531"
          statement := "Tax is the greater of regular tax and the minimum tax, which counts gains in full and allows only 7/5 " ++
            "of the capital gains deduction."
          lean := [``IndividualYear.federalTax, ``MinimumTax.taxPayable], uses := ["L7", "L8"] },
        { id := "L10", kind := .law, title := "Death", citation := "ITA 70(5)"
          statement := "At death, capital property is deemed sold at its value."
          lean := [``Death.disposition] } ] },
    { heading := "Facts"
      nodes := [
        { id := "F1", kind := .fact, title := "Before"
          statement := "John owns all 100 common shares of Opco, a manufacturing CCPC: cost and paid-up capital $100, worth $5,000,000."
          lean := [``johnCost, ``opcoValue] },
        { id := "F2", kind := .fact, title := "Step 1: the trust"
          statement := "June 29, 2026: John's mother settles the Smith Family Trust for Mary, Emma and Liam. John is not a " ++
            "beneficiary; the trustees decide by majority."
          lean := [``trustKind] },
        { id := "F3", kind := .fact, title := "Step 2: the exchange"
          statement := "June 30: John exchanges his common shares for 5,000,000 voting preferred shares redeemable at $1, with " ++
            "a price adjustment clause; $100 of stated capital."
          lean := [``prefs, ``exchange], uses := ["F1"] },
        { id := "F4", kind := .fact, title := "Step 3: the subscription"
          statement := "June 30: the trust borrows $100 from a bank and subscribes for 100 new common shares."
          lean := [``subscription, ``reversion] },
        { id := "F5", kind := .fact, title := "Ten years on: the sale"
          statement := "A buyer pays $8,700,000: $5,000,000 to John, $3,700,000 to the trust, which pays its gain out to " ++
            "Mary, Emma and Liam equally. Compared with John selling everything himself."
          lean := [``salePrice] } ] },
    { heading := "Judgment call"
      nodes := [
        { id := "J-SBC", kind := .judgment, title := "Opco is a small business corporation"
          statement := "All or substantially all of Opco's assets' value is in its active business in Canada. Risk: low."
          lean := [``calls, ``position] } ] },
    { heading := "The freeze"
      nodes := [
        { id := "A1", kind := .step, title := "No gain on the exchange", citation := "ITA 86(1), (2.1)"
          statement := "The preferred shares take over John's $100 cost and $100 of paid-up capital."
          lean := [``freeze_no_gain], uses := ["F1", "F3", "L1"] },
        { id := "A2", kind := .step, title := "No benefit", citation := "ITA 86(2)"
          statement := "With the price adjustment clause, the preferred shares are worth what the common shares were."
          lean := [``no_benefit], uses := ["F3", "L1"] },
        { id := "A3", kind := .step, title := "No corporate attribution", citation := "ITA 74.4(2)(c)"
          statement := "Opco is a small business corporation, so 74.4(2) deems nothing each year."
          lean := [``no_attribution, ``relies_on_sbc], uses := ["F3", "F4", "J-SBC", "L2"] },
        { id := "A4", kind := .step, title := "No reversionary trust", citation := "ITA 75(2)"
          statement := "The trust's shares were bought with borrowed money; John cannot get them back or decide alone."
          lean := [``no_reversion], uses := ["F2", "F4", "L3"] },
        { id := "A5", kind := .step, title := "The trust's 21-year date", citation := "ITA 104(4)"
          statement := "June 29, 2047: the trust must distribute or sell before then."
          lean := [``twenty_one_years], uses := ["F2", "L4"] } ] },
    { heading := "Ten years on"
      nodes := [
        { id := "S1", kind := .step, title := "The trust's gain", citation := "ITA 110.6(1)"
          statement := "$3,699,900, a $1,849,950 taxable gain, on qualified small business corporation shares."
          lean := [``trust_gain], uses := ["F3", "F4", "F5", "J-SBC", "L7"] },
        { id := "S2", kind := .step, title := "Paid out, the trust owes nothing", citation := "ITA 104(6)(b), (13), (21)"
          statement := "$616,650 to each beneficiary; kept, it would cost the trust $610,483.50."
          lean := [``trust_pays_nothing], uses := ["S1", "L5"] },
        { id := "S3", kind := .step, title := "Each keeps the exemption", citation := "ITA 104(21.2)"
          statement := "Each beneficiary's $616,650 is a gain on qualified small business corporation shares."
          lean := [``eligible_each], uses := ["S1", "S2", "L6"] },
        { id := "S4", kind := .step, title := "Each beneficiary: $37,614.72", citation := "ITA 110.6(2.1); 127.5"
          statement := "The exemption covers the gain, so no regular tax; the minimum tax is $37,614.72, recoverable later."
          lean := [``beneficiary_tax], uses := ["S3", "L7", "L8", "L9"] },
        { id := "S5", kind := .step, title := "No tax on split income", citation := "ITA 120.4(1) \"excluded amount\""
          statement := "A gain on exempt shares sold at arm's length is an excluded amount."
          lean := [``no_tosi], uses := ["S3", "L8"] },
        { id := "S6", kind := .step, title := "John, with no freeze: $1,562,283.77", citation := "ITA 110.6(2.1); 127.5"
          statement := "An $8,699,900 gain, one exemption, and the minimum tax governs."
          lean := [``john_alone], uses := ["F1", "F5", "J-SBC", "L7", "L8", "L9"] },
        { id := "S7", kind := .step, title := "John, frozen: $803,783.77", citation := "ITA 110.6(2.1); 127.5"
          statement := "His gain is capped at $4,999,900."
          lean := [``john_frozen], uses := ["A1", "F5", "J-SBC", "L7", "L8", "L9"] } ] },
    { heading := "Conclusion"
      nodes := [
        { id := "K", kind := .conclusion, title := "$645,655.84 saved"
          statement := "The freeze costs nothing now or each year, and on the sale the family's federal tax falls from " ++
            "$1,562,283.77 to $916,627.93."
          lean := [``family_saving, ``regular_saving], uses := ["A1", "A2", "A3", "A4", "S4", "S5", "S6", "S7"] } ] },
    { heading := "What could go wrong"
      nodes := [
        { id := "W1", kind := .step, title := "No price adjustment clause", citation := "ITA 86(2)"
          statement := "If the preferred shares were worth only $4,500,000, John would have a $499,900 gain now and preferred " ++
            "shares costing nil."
          lean := [``benefit_without_clause], uses := ["F3", "L1"] },
        { id := "W2", kind := .step, title := "Opco is not a small business corporation", citation := "ITA 74.4(2)"
          statement := "John would be deemed to receive $150,000 of interest every year."
          lean := [``attribution_if_not_sbc], uses := ["F3", "F4", "J-SBC", "L2"] },
        { id := "W3", kind := .step, title := "John funds the trust", citation := "ITA 75(2)"
          statement := "Had John given the $100 and been sole trustee, the whole $1,849,950 taxable gain would be his."
          lean := [``reversion_if_john_funded], uses := ["F2", "F3", "F4", "F5", "L3"] },
        { id := "W4", kind := .step, title := "A sale to family while Liam is a minor", citation := "ITA 120.4(4)"
          statement := "His whole $616,650 would be split income, taxed at the top rate."
          lean := [``tosi_if_minor_related], uses := ["S3", "L8"] },
        { id := "W5", kind := .step, title := "If John died instead", citation := "ITA 70(5)"
          statement := "His deemed gain would be $4,999,900 rather than $8,699,900: the growth is the trust's."
          lean := [``death_capped], uses := ["F1", "F5", "A1", "L10"] } ] } ]
  steps := [
    ("Step 1: the trust is settled",
      "Settling the trust (F2) starts its 21-year clock under 104(4): the first deemed disposition is June 29, 2047 (A5).",
      ["A5"]),
    ("Step 2: the section 86 exchange",
      "John's $100 cost and $5,000,000 value (F1) go into the exchange (F3); 86(1) carries the cost over to the " ++
      "preferred shares (A1) and 86(2) finds no benefit (A2).",
      ["A1", "A2"]),
    ("Step 3: the trust subscribes for new common shares",
      "The trust (F2) subscribes with borrowed money (F4) after the exchange (F3): no corporate attribution while Opco " ++
      "is a small business corporation (A3), and no reversionary trust (A4).",
      ["A3", "A4"]),
    ("Ten years on: the trust's gain flows out",
      "The buyer's price (F5) less the frozen value (F3) and the subscription (F4) is the trust's gain (S1); paid out " ++
      "(S2), it keeps the exemption in each beneficiary's hands (S3), leaving only minimum tax (S4) and no split " ++
      "income (S5).",
      ["S1", "S2", "S3", "S4", "S5"]),
    ("Ten years on: John's tax, with and without the freeze",
      "Without the freeze John sells the common shares at his $100 cost (F1, S6). With it, he sells the preferred " ++
      "shares at their frozen value with the $100 cost the exchange gave them: the proof of S7 uses A1.",
      ["S6", "S7"]),
    ("The saving",
      "K is proved from the three tax computations (S4, S6, S7); the freeze's other steps (A2 to A4, S5) are why " ++
      "nothing else is payable.",
      ["K"]),
    ("What could go wrong: the exchange and the attribution rules",
      "Each what-if changes one fact and re-runs the same rules.",
      ["W1", "W2"]),
    ("What could go wrong: the trust, split income and death",
      "Each what-if changes one fact and re-runs the same rules.",
      ["W3", "W4", "W5"])]
  diagrams := [
    ("Before the freeze", before),
    ("After the freeze", after),
    ("Ten years on: the sale", sale),
    ("Flowchart: subsection 74.4(2)", Graphs.flowchart CorporateAttribution.applies.outline)]
  appendix := [
    ("Subsection 86(1)", (ShareExchange.rule.explain exchange).renderWithJudgments []),
    ("Subsection 104(21.2), for Emma", (EligibleGains.explain eligible emmaB).renderWithJudgments []),
    ("Subsection 74.4(2), if Opco is not a small business corporation",
      (CorporateAttribution.rule.explain (attribution notSbc)).renderWithJudgments notSbc)]

end Canteen.Blueprints.FamilyTrustFreeze
