import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Tradespeople's tools and the labour mobility deduction (8(1)(s), (t), 8(6.1), (14))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-8-1-s-t-6.1-14.txt`):

**8(1)(s)** A taxpayer employed as a tradesperson in the year deducts the lesser of $1,000 and A − $1,000, where A is
the lesser of (i) the cost of eligible tools acquired in the year and (ii) the year's income from employment as a
tradesperson plus the excess of apprenticeship grants included under 56(1)(n.1) over the 60(p) deduction. The second
$1,000 is indexed (117.1(2)(b)). **8(6.1)** An eligible tool is new, acquired after May 1, 2006 for the employment,
certified by the employer as required to be provided as a condition of it, and not an electronic communication or data
processing device unless only for measuring, locating or calculating. **8(1)(t)** An eligible tradesperson deducts
the lesser of $10,000 (indexed for years beginning after 2026, 117.1(2)(b.1)) and the total of temporary relocation
deductions for eligible temporary relocations. **8(14)** (a) An eligible tradesperson has income from employment as a
tradesperson or apprentice in construction activities (Regulation 238(1)); (b) a temporary work location is in Canada,
under a temporary contract, outside the locality where the taxpayer ordinarily works; (c) an eligible temporary
relocation is undertaken to work at temporary work locations in one locality, from an ordinary residence in Canada,
away from it for at least 36 hours, lodging temporarily in Canada, with the residence at least 120 km farther from
each work location than the lodging; (d), (e) eligible expenses are reasonable costs of one round trip and its meals,
and of the temporary lodging while the ordinary residence stays the principal residence and is not rented, incurred in
the year, the year before or January of the next year, excluding amounts deducted otherwise or for the prior year and
reimbursed amounts; and (f) the temporary relocation deduction is the lesser of those expenses and half of the
employment income at the temporary work locations.

Tool costs, the indexed amounts and whether a relocation and its expenses qualify are given.
-/

namespace Canteen.ITA.Tradespeople

open Canteen

structure ToolYear where
  /-- Employed as a tradesperson at any time in the year. -/
  tradesperson : Bool
  /-- (i): cost of eligible tools (8(6.1)) acquired in the year. -/
  toolCost : Cents
  /-- (ii)(A): income from employment as a tradesperson. -/
  tradeIncome : Cents
  /-- (ii)(B): apprenticeship grants under 56(1)(n.1) less the 60(p) deduction. -/
  netGrants : Cents := 0
  /-- The indexed $1,000 of the formula. -/
  threshold : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 8(1)(s). -/
def toolDeduction (t : ToolYear) : Cents :=
  if t.tradesperson then min 100000 (min t.toolCost (t.tradeIncome + t.netGrants) - t.threshold) else 0

structure Relocation where
  /-- 8(14)(c): an eligible temporary relocation. -/
  eligible : Bool
  /-- 8(14)(d), (e): eligible temporary relocation expenses for the year. -/
  expenses : Cents
  /-- 8(14)(f)(ii): employment income at the relocation's temporary work locations. -/
  siteIncome : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 8(14)(f): the temporary relocation deduction. -/
def relocationDeduction (r : Relocation) : Cents := if r.eligible then min r.expenses (r.siteIncome / 2) else 0

/-- 8(1)(t): the labour mobility deduction, with `limit` the $10,000 as indexed. -/
def mobilityDeduction (eligibleTradesperson : Bool) (rs : List Relocation) (limit : Cents := 1000000) : Cents :=
  if eligibleTradesperson then min limit (rs.map relocationDeduction).sum else 0

def explain (t : ToolYear) : Finding :=
  let c := formatCents
  ⟨toolDeduction t > 0,
    [⟨s!"Eligible tools {c t.toolCost}, against trade income and grants {c (t.tradeIncome + t.netGrants)}, over the threshold {c t.threshold}.",
      "ITA 8(1)(s), 8(6.1)"⟩,
     ⟨s!"Deducted {c (toolDeduction t)}, at most $1,000.", "ITA 8(1)(s)"⟩],
    ["the tools' eligibility and cost", "the indexed threshold"]⟩

/-! ## Truths -/

/-- The tool deduction is at most $1,000. -/
theorem tool_le (t : ToolYear) : toolDeduction t ≤ 100000 := by
  unfold toolDeduction; split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- Tools costing no more than the threshold give nothing. -/
theorem below_threshold (t : ToolYear) (h : t.toolCost ≤ t.threshold) : toolDeduction t = 0 := by
  have key : ∀ a b c : Nat, a ≤ c → min 100000 (min a b - c) = 0 := by intro a b c h; omega
  unfold toolDeduction; split
  · exact key _ _ _ h
  · rfl

/-- A relocation's deduction never exceeds half the income earned at its sites. -/
theorem relocation_le (r : Relocation) : relocationDeduction r ≤ r.siteIncome / 2 := by
  unfold relocationDeduction; split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

/-- The labour mobility deduction never exceeds its limit. -/
theorem mobility_le (e : Bool) (rs : List Relocation) (limit : Cents) : mobilityDeduction e rs limit ≤ limit := by
  unfold mobilityDeduction; split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- `explain` concludes a deduction exactly when there is one. -/
theorem explain_sound (t : ToolYear) : (explain t).conclusion = decide (toolDeduction t > 0) := rfl

end Canteen.ITA.Tradespeople
