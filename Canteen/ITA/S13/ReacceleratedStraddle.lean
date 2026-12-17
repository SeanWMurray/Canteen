import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S13.ReacceleratedIncentive

/-!
# Straddle years and excluded expenditures for reaccelerated investment incentive property: Regulation 1100(2.011),
# (2.021)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-1100-2.011-2.021.txt`):

**1100(2.011)** For 1100(2), for a taxation year that (a) begins in 2029 and ends in 2030 (A.1 other than its
paragraphs (c) to (e), Classes 44, 46 and 50), (b) begins in 2026 and ends in 2027 (for paragraphs (c) to (e) only),
or (c) begins in 2031 and ends in 2032, the factor A.1 is replaced by (A × B + C × D)/(B + D): A and C the factors for
the first and second calendar years, B and D the amounts D.1 would be if the only property that became available for
use in the year were that which became available in the first, or the second, calendar year.

**1100(2.021)** For property that is reaccelerated investment incentive property solely because of 1104(4.01)(b)(i) (no
one deducted CCA on it before, but it was rolled over or previously owned by the taxpayer or a non-arm's length
person), (a) amounts incurred by anyone in respect of it are left out of D.1 (i) if incurred before 2025, unless it was
acquired after 2024 by the taxpayer or a non-arm's length person from an arm's length person who held it as inventory,
or (ii) if incurred after 2024 and deemed deducted under 20(1)(a) or 20(16) by 1104(4.11)(b); and (b) the amounts left
out go into F, unless nothing would be in F for the property if it were not such property.

The properties' availability years and the amounts incurred are given. Factors are kept as fractions; amounts are
rounded down.
-/

namespace Canteen.ITA.ReacceleratedStraddle

open Canteen Canteen.ITA Canteen.ITA.ReacceleratedIncentive

/-! ## Excluded expenditures, 1100(2.021) -/

/-- An addition to the class, with the amounts incurred in respect of it that (2.021) looks at. -/
structure Addition where
  property : Property
  /-- Amounts incurred (by anyone) before 2025, and amounts after 2024 deemed deducted under 1104(4.11)(b). -/
  incurredBefore2025 : Cents := 0
  deemedDeducted : Cents := 0
  /-- (a)(i)(A) to (C): acquired after 2024 by the taxpayer or a non-arm's length person from an arm's length person
  who held it as inventory. -/
  inventoryPurchase : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- Qualifying only through 1104(4.01)(b)(i). -/
def Addition.solelyByFirstCondition (a : Addition) : Bool := !a.property.depreciatedBefore && a.property.rolledOrRelated

/-- (2.021)(a): the amount left out of D.1 (never more than the cost). -/
def Addition.excluded (a : Addition) : Cents :=
  if a.solelyByFirstCondition then
    min a.property.cost ((if a.inventoryPurchase then 0 else a.incurredBefore2025) + a.deemedDeducted)
  else 0

/-- (2.021)(a), (b): the addition as properties for 1100(2): the part still in D.1, and the part left out, which falls
into F unless C(b) would exclude it anyway. -/
def Addition.split (a : Addition) : List Property :=
  if a.excluded = 0 then [a.property]
  else [{ a.property with cost := a.property.cost - a.excluded },
        { a.property with cost := a.excluded, depreciatedBefore := true, rolledOrRelated := true }]

/-! ## Straddle years, 1100(2.011) -/

/-- A taxation year beginning in calendar year `first` and ending in the next, with the additions that became available
for use in each. -/
structure Straddle where
  cls : String
  first : Nat
  ucc : Cents
  inFirst : List Addition := []
  inSecond : List Addition := []
  repayments : Cents := 0
  reductions : Cents := 0
  deriving Repr, Inhabited

def Straddle.facts (s : Straddle) (year : Nat) (as : List Addition) : Facts :=
  { cls := s.cls, year := year, ucc := s.ucc, properties := as.flatMap (·.split), repayments := s.repayments,
    reductions := s.reductions }

/-- The whole year, its factors read at the calendar year it ends in. -/
def Straddle.whole (s : Straddle) : Facts := s.facts (s.first + 1) (s.inFirst ++ s.inSecond)

/-- (2.011)(a) to (c): whether the year is one the rule blends. -/
def Straddle.applies (s : Straddle) : Bool :=
  let c4x := ["44", "46", "50"].contains s.cls
  (s.first == 2029 && !c4x) || (s.first == 2026 && c4x) || s.first == 2031

/-- (A × B + C × D)/(B + D), as a fraction. -/
def blend (fa : Nat × Nat) (bb : Cents) (fc : Nat × Nat) (dd : Cents) : Nat × Nat :=
  if bb + dd = 0 then (0, 1) else (fa.1 * fc.2 * bb + fc.1 * fa.2 * dd, fa.2 * fc.2 * (bb + dd))

/-- A.1 for the year. -/
def Straddle.a1Year (s : Straddle) : Nat × Nat :=
  if s.applies then
    let f1 := s.facts s.first s.inFirst
    let f2 := s.facts (s.first + 1) s.inSecond
    blend (a1 f1) (d1 f1) (a1 f2) (d1 f2)
  else a1 s.whole

/-- 1100(2): the UCC as adjusted for the straddle year. -/
def Straddle.adjusted (s : Straddle) : Cents :=
  let f := s.whole
  f.ucc + times (b f) (a f) + times (b1 f) s.a1Year - c f / 2

def explain (s : Straddle) : Finding :=
  let f := s.whole
  ⟨s.applies, [
    ⟨s!"A.1 for the year: {s.a1Year.1}/{s.a1Year.2}; B.1 {formatCents (b1 f)}; adjusted UCC {formatCents s.adjusted}.",
      "ITR 1100(2), (2.011), (2.021)"⟩], []⟩

/-! ## Truths -/

/-- Outside the three straddle years, A.1 is the ordinary factor. -/
theorem ordinary (s : Straddle) (h : s.applies = false) : s.a1Year = a1 s.whole := by
  simp [Straddle.a1Year, h]

private theorem split_arith (c e : Nat) (h : e ≤ c) : c - e + e = c := by omega

/-- Leaving amounts out of D.1 never loses cost: the two parts add back to the addition's cost. -/
theorem split_total (a : Addition) : ((a.split).map (·.cost)).sum = a.property.cost := by
  unfold Addition.split; split
  · simp
  · have h : a.excluded ≤ a.property.cost := by
      unfold Addition.excluded; split
      · exact Nat.min_le_left _ _
      · exact Nat.zero_le _
    simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, Nat.add_zero]
    exact split_arith _ _ h

/-- Property meeting 1104(4.01)(b)(ii) is never split. -/
theorem second_condition (a : Addition) (h : a.property.rolledOrRelated = false) : a.split = [a.property] := by
  simp [Addition.split, Addition.excluded, Addition.solelyByFirstCondition, h]

/-- With no additions in either calendar year the blended factor is nil. -/
theorem blend_empty (fa fc : Nat × Nat) : blend fa 0 fc 0 = (0, 1) := rfl

/-- `explain` concludes whether the year is a blended straddle year. -/
theorem explain_sound (s : Straddle) : (explain s).conclusion = s.applies := rfl

end Canteen.ITA.ReacceleratedStraddle
