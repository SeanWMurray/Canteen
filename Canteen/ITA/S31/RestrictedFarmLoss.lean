import Canteen.Core.StatuteSyntax
import Canteen.Core.Answer
import Canteen.Core.Money

/-!
# Section 31 and paragraph 111(1)(c): restricted farm losses

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-31-111-1-c.txt`):

**31(1)** If a taxpayer's chief source of income for the year is neither farming nor farming combined with another
source subordinate to it, its loss from all its farming businesses (for sections 3 and 111) is (a) the lesser of (i)
the net farming loss (before section 37 deductions) and (ii) $2,500 plus the lesser of half the excess over $2,500 and
$15,000; plus (b) the part of the net loss due to section 37 (scientific research). **31(1.1)** The restricted farm loss
is the net loss (a)(i) less the (a)(ii) amount and section 80 reductions. **31(2)** (1) does not apply where the chief
source is farming combined with manufacturing or processing in Canada that uses all or substantially all the farm output.

**111(1)(c)** Restricted farm losses of the 20 preceding and 3 following years are deductible only up to the year's
income from farming businesses. **111(8) "farm loss"** the lesser of the net farming and fishing loss and the
non-capital loss computed without D, less section 80 reductions (a farm loss carries like a non-capital loss).

Whether farming is the chief source (alone or with a subordinate source, Craig) is a fact or a judgment call; so is the
(2) exception. Amounts are rounded down to the cent.
-/

namespace Canteen.ITA.RestrictedFarmLoss

structure Facts where
  /-- 31(1): the chief source of income is farming, or farming combined with a subordinate source. Often a judgment call. -/
  chiefSource : Answer
  /-- 31(2): the chief source is farming with manufacturing or processing in Canada using all or substantially all of
  the farm output. -/
  farmProcessing : Bool := false
  /-- (a)(i): the farming losses less farming incomes, before section 37 deductions. -/
  netLoss : Cents
  /-- (b): the further net loss from section 37 deductions. -/
  section37 : Cents := 0
  /-- 31(1.1)(b): section 80 reductions of the restricted farm loss. -/
  section80 : Cents := 0
  deriving Repr, Inhabited

/-- 31(1) applies. -/
statute applies (f : Facts) named "subsection 31(1)" cites "ITA 31(1)"
  applies where
    | "chief source" judgments f.chiefSource.judgments (!f.chiefSource.value)
        => "The taxpayer's chief source of income is neither farming nor farming combined with a subordinate source."
        else "The taxpayer's chief source of income is farming, alone or with a subordinate source."
  except where
    | "31(2)" f.farmProcessing
        => "The chief source is farming combined with manufacturing or processing that uses the farm output."
        else "The chief source is not farming combined with manufacturing or processing of its output."

/-- (a)(ii): $2,500 plus the lesser of half the excess over $2,500 and $15,000. -/
def cap (loss : Cents) : Cents := 250000 + min ((loss - 250000) / 2) 1500000

/-- 31(1): the farming loss allowed (all of it where 31(1) does not apply). -/
def allowed (f : Facts) : Cents :=
  if applies.holds f then min f.netLoss (cap f.netLoss) + f.section37 else f.netLoss + f.section37

/-- 31(1.1): the restricted farm loss. -/
def restricted (f : Facts) : Cents := if applies.holds f then f.netLoss - (cap f.netLoss + f.section80) else 0

/-- 111(1)(c): restricted farm losses of the 20 preceding and 3 following years, up to the year's farming income. -/
def carryDeduction (available farmingIncome : Cents) : Cents := min available farmingIncome

/-- 111(1)(c): a loss year from which a restricted farm loss may be deducted in `year`. -/
def inWindow (lossYear year : Nat) : Bool := (lossYear < year && year ≤ lossYear + 20) || (year < lossYear && lossYear ≤ year + 3)

def explain (f : Facts) : Finding :=
  let c := formatCents
  let e := applies.explain f
  ⟨e.conclusion, e.steps ++ (if applies.holds f then
      [⟨s!"Of the {c f.netLoss} farming loss, {c (min f.netLoss (cap f.netLoss))} is allowed ($2,500 and half the next $30,000); " ++
        s!"{c (restricted f)} is a restricted farm loss, deductible only against farming income.", "ITA 31(1), (1.1); 111(1)(c)"⟩] else []),
    e.reliesOn⟩

/-! ## Truths -/

private theorem cap_nat (l : Nat) : 250000 + min ((l - 250000) / 2) 1500000 ≤ 1750000 := by
  have := Nat.min_le_right ((l - 250000) / 2) 1500000; omega

/-- The cap never exceeds $17,500. -/
theorem cap_le (l : Cents) : cap l ≤ 1750000 := cap_nat l

private theorem split_loss (l c s : Nat) : min l c + (l - (c + s)) + s ≥ l := by omega

/-- What is allowed, restricted, and reduced under section 80 covers the whole net loss. -/
theorem covers (f : Facts) : (allowed f - f.section37) + restricted f + f.section80 ≥ f.netLoss := by
  unfold allowed restricted; split
  · rw [Nat.add_sub_cancel]; exact split_loss _ _ _
  · simp [Nat.add_sub_cancel]

/-- A farmer whose chief source is farming deducts the whole loss. -/
theorem full_farmer (f : Facts) (h : f.chiefSource.value = true) : allowed f = f.netLoss + f.section37 ∧ restricted f = 0 := by
  simp [allowed, restricted, applies, h]

private theorem large_nat (l : Nat) (h : 3250000 ≤ l) : min l (250000 + min ((l - 250000) / 2) 1500000) = 1750000 := by
  have h1 : 1500000 ≤ (l - 250000) / 2 := by omega
  rw [Nat.min_eq_right h1]; omega

/-- A loss of $32,500 or more is allowed at $17,500. -/
theorem large_loss (l : Cents) (h : 3250000 ≤ l) : min l (cap l) = 1750000 := large_nat l h

end Canteen.ITA.RestrictedFarmLoss
