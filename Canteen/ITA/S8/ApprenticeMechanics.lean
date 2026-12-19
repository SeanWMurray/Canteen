import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Apprentice mechanics' tools (8(1)(r), 8(6), (7))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-8-1-r-6-7.txt`):

**8(1)(r)** A taxpayer who was an eligible apprentice mechanic at any time after 2001 deducts the amount claimed, up
to the lesser of (i) income computed without this paragraph and (ii) (A − B) + C, where A is the cost of eligible tools
acquired in the year (and, in the first year of such employment, in the last three months of the year before); B is
the lesser of A and the greater of (I) the first dollar amount in 8(1)(s) ($1,000) plus the Canada employment amount
(118(10) B) and (II) 5% of the year's apprentice mechanic employment income plus apprenticeship grants net of the 60(p)
repayment; and C is the previous year's (ii) amount not deducted, carried forward. **8(6)** An eligible apprentice
mechanic is registered in a program leading to a licence to repair self-propelled motor vehicles and employed as an
apprentice mechanic; an eligible tool is new, acquired for that employment, certified by the employer as required, and
not an electronic communication or data processing device unless only for measuring, locating or calculating; and (c)
a taxpayer who is no longer one may still claim the carried-forward amount. **8(7)** For other purposes (capital cost
allowance and disposition), a tool's cost is K − K × L / M, K its cost, L the year's (r) amount (with C nil) and any (s)
deduction, M the year's A (or the greater A where both paragraphs apply).

Eligibility, tool costs, incomes and the Canada employment amount are given.
-/

namespace Canteen.ITA.ApprenticeMechanics

open Canteen

structure Year where
  /-- A: cost of eligible tools acquired (0 if not an eligible apprentice mechanic this year). -/
  toolCost : Cents
  /-- B(I): the Canada employment amount (118(10) B) for the year. -/
  employmentAmount : Cents
  /-- B(II)1: income from employment as an eligible apprentice mechanic. -/
  apprenticeIncome : Cents
  /-- B(II)2: apprenticeship grants less the 60(p) repayment. -/
  netGrants : Cents := 0
  /-- C: carried forward from the previous year. -/
  carried : Cents := 0
  /-- (i): income computed without this paragraph. -/
  income : Cents
  /-- The amount the taxpayer chooses to claim. -/
  claim : Cents
  deriving Repr, DecidableEq, Inhabited

/-- B. -/
def threshold (y : Year) : Cents :=
  min y.toolCost (max (100000 + y.employmentAmount) ((y.apprenticeIncome + y.netGrants) * 5 / 100))

/-- (ii): (A − B) + C. -/
def available (y : Year) : Cents := y.toolCost - threshold y + y.carried

/-- 8(1)(r): the deduction. -/
def deduction (y : Year) : Cents := min y.claim (min y.income (available y))

/-- C for the next year. -/
def carryForward (y : Year) : Cents := available y - deduction y

/-- 8(7): the tool's cost for other purposes, with `l` the L amount and `m` the M amount. -/
def adjustedCost (k l m : Cents) : Cents := if m = 0 then k else k - k * l / m

def explain (y : Year) : Finding :=
  let f := formatCents
  ⟨deduction y > 0,
    [⟨s!"Tools {f y.toolCost} over the threshold {f (threshold y)}, plus {f y.carried} carried forward: {f (available y)}.",
      "ITA 8(1)(r)(ii)"⟩,
     ⟨s!"Deducted {f (deduction y)}; {f (carryForward y)} carried forward.", "ITA 8(1)(r)"⟩],
    ["eligibility and the tools' cost", "the Canada employment amount", "the amount claimed"]⟩

/-! ## Truths -/

/-- The deduction plus what is carried equals what was available. -/
theorem carried_exact (y : Year) : deduction y + carryForward y = available y := by
  have key : ∀ c i a : Nat, min c (min i a) + (a - min c (min i a)) = a := by intro c i a; omega
  exact key _ _ _

/-- The deduction never creates a loss. -/
theorem le_income (y : Year) : deduction y ≤ y.income :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)

/-- Tools that cost no more than the threshold, with nothing carried, give nothing. -/
theorem small_tools (y : Year) (h : y.toolCost ≤ 100000 + y.employmentAmount) (hc : y.carried = 0) :
    deduction y = 0 := by
  have key : ∀ a b c cl i : Nat, a ≤ b → min cl (min i (a - min a (max b c) + 0)) = 0 := by
    intro a b c cl i h; omega
  simp only [deduction, available, threshold, hc]; exact key _ _ _ _ _ h

/-- The adjusted cost never exceeds the cost. -/
theorem adjusted_le (k l m : Cents) : adjustedCost k l m ≤ k := by
  unfold adjustedCost; split
  · exact Nat.le_refl _
  · exact Nat.sub_le _ _

/-- `explain` concludes a deduction exactly when there is one. -/
theorem explain_sound (y : Year) : (explain y).conclusion = decide (deduction y > 0) := rfl

end Canteen.ITA.ApprenticeMechanics
