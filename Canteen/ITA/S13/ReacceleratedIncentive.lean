import Canteen.Core.Date
import Canteen.ITA.S13.CapitalCostAllowance

/-!
# The first-year adjustment of Regulation 1100(2) in full: A and A.1 by class and year, B.1, and the classes exempt from
# the half-year rule

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-1100-1-a-2.txt` and
`statute/ITR-1104-4-4.01.txt`):

**1100(2)** The UCC before the year's claim is adjusted by A(B) + A.1(B.1) − 0.5(C). **B** is D − E: D the additions
of the year for accelerated investment incentive property (AIIP) and for Classes 54 to 56 property acquired before 2025
that became available for use in the year, E the excess of G over F. **B.1** is D.1 − E.1: D.1 the same for
reaccelerated investment incentive property (RIIP) and Classes 54 to 56 property acquired after 2024, E.1 the same
excess. **C** is F − G: F the year's other additions and repayments of assistance, except (C(b)) property in 1100(1)(v),
Class 10(w) and the listed Class 12 paragraphs, Classes 13, 14, 15, 23, 24, 27, 29, 34, 52 and 54 to 56, specified
leasing property, property deemed acquired earlier by 16.1(1)(b), and property available for use under 13(27)(b) or
(28)(c); G the year's dispositions and assistance received.

**A** (for AIIP and the older zero-emission property) is: (a) 1/2 before 2024 and nil after 2023, for property not in
1100(1)(v) or Classes 12, 13, 14, 15, 43.1, 43.2, 53 to 56 and 59 or the Class 43 property of (d); (b) Class 43.1:
2 1/3, 1 1/2 in 2024 and 2025, 5/6 after; (c) Class 43.2: 1, 1/2, 1/10; (c.1) to (c.3) Classes 44, 46 and 50, for
property acquired and available for use after April 15, 2024 and before 2027: 3, 2 1/3 and 9/11 (nil after 2026);
(d) Class 53, and Class 43 property acquired after 2025 that would have been Class 53 in 2025: 1, 1/2, then 5/6 (Class
43) or 1/10 (Class 53); (e) Classes 54 and 56: 2 1/3, 1 1/2, 5/6; (f) Class 55: 1 1/2, 7/8, 3/8; (g) otherwise nil.

**A.1** (for RIIP and the newer zero-emission property) is: (a) 1/2 before 2030, nil after 2029, for property not in
1100(1)(v) or (ze) or Classes 12, 13, 14, 15, 43.1, 44, 46, 50, 53 to 56 and 59 or the Class 43 property of (f); (b)
Class 43.1: 2 1/3 before 2030, 1 1/2 in 2030 and 2031, 5/6 after; (c) to (e) Classes 44, 46 and 50: 3, 2 1/3 and
9/11 before 2027, nil after; (f) Class 53: 1; the Class 43 property: 2 1/3, 1 1/2, 5/6; (g) Classes 54 and 56: 2 1/3,
1 1/2, 5/6; (h) Class 55: 1 1/2, 7/8, 3/8; (i) otherwise nil.

**1104(4)** AIIP is property (not in Classes 54 to 56) acquired after November 20, 2018 and before 2025 and available
for use before 2028; **(4.01)** RIIP is property (not in Classes 54 to 56) acquired after 2024 and available for use
before 2034. Either must meet one of two conditions: (i) no one deducted CCA or terminal loss on it for a year ending
before it was acquired, or (ii) it was not acquired in a rollover that carried over CCA or a cost bump-down, and not
previously owned or acquired by the taxpayer or a non-arm's-length person.

The properties listed are the year's additions to the class that became available for use in the year (13(26) to (32),
`AvailableForUse`, decide when). Where properties of a class have different factors, A or A.1 is taken from the first
such property (the formula has one factor for the class). Classes 55 and 56 take their 40% and 30% rates here. Amounts
are rounded down. `CapitalCostAllowance` applies the same formula with A given; immediate expensing is in
`ImmediateExpensing`; straddle years, amounts left out of D and transfers that skip the half-year rule (1100(2.01)
to (2.4)) are in `HalfYearTransfers`.
-/

namespace Canteen.ITA.ReacceleratedIncentive

open Canteen Canteen.ITA

structure Property where
  cost : Cents
  acquired : Date
  /-- 1104(4)(b)(i) fails: CCA or a terminal loss was deducted on it by someone for a year before it was acquired. -/
  depreciatedBefore : Bool := false
  /-- 1104(4)(b)(ii) fails: acquired in a rollover carrying over CCA or a cost bump-down, or previously owned by the
  taxpayer or a non-arm's-length person. -/
  rolledOrRelated : Bool := false
  /-- Class 43 property acquired after 2025 that would have been Class 53 if acquired in 2025. -/
  wouldBe53 : Bool := false
  /-- Included in 1100(1)(v) (excluded from A(a), A.1(a) and C). -/
  para1v : Bool := false
  /-- Included in 1100(1)(ze) (excluded from A.1(a)). -/
  para1ze : Bool := false
  /-- C(b)(i), (iii) to (v): Class 10(w) or the listed Class 12 paragraphs, specified leasing property, 16.1(1)(b)
  property, or property available for use under 13(27)(b) or (28)(c). -/
  otherCExclusion : Bool := false
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  cls : String
  /-- The taxation year; every property listed became available for use in it. -/
  year : Nat
  /-- The UCC at the end of the year before the 1100(2) adjustment and the year's claim. -/
  ucc : Cents
  properties : List Property := []
  /-- F(a)(ii): repayments of assistance added in the year. -/
  repayments : Cents := 0
  /-- G: the year's dispositions and assistance received. -/
  reductions : Cents := 0
  deriving Repr, Inhabited

def zev (cls : String) : Bool := cls == "54" || cls == "55" || cls == "56"

/-- 1104(4)(b): either condition met. -/
def Property.conditions (p : Property) : Bool := !p.depreciatedBefore || !p.rolledOrRelated

/-- AIIP, 1104(4). -/
def aiip (cls : String) (year : Nat) (p : Property) : Bool :=
  !zev cls && (Date.before ⟨2018, 11, 20⟩ p.acquired) && p.acquired.year < 2025 && year < 2028 && p.conditions

/-- RIIP, 1104(4). -/
def riip (cls : String) (year : Nat) (p : Property) : Bool :=
  !zev cls && p.acquired.year ≥ 2025 && year < 2034 && p.conditions

/-- In D: AIIP, or Classes 54 to 56 property acquired before 2025. -/
def inD (f : Facts) (p : Property) : Bool := aiip f.cls f.year p || (zev f.cls && p.acquired.year < 2025)

/-- In D.1: RIIP, or Classes 54 to 56 property acquired after 2024. -/
def inD1 (f : Facts) (p : Property) : Bool := riip f.cls f.year p || (zev f.cls && p.acquired.year ≥ 2025)

/-- C(b)(ii): the classes exempt from the half-year rule. -/
def halfYearExemptClass (cls : String) : Bool :=
  ["13", "14", "15", "23", "24", "27", "29", "34", "52", "54", "55", "56"].contains cls

/-- In F: any other addition, unless C(b) excludes it. -/
def inF (f : Facts) (p : Property) : Bool :=
  !inD f p && !inD1 f p && !p.para1v && !p.otherCExclusion && !halfYearExemptClass f.cls

def sumIf (f : Facts) (q : Property → Bool) : Cents := ((f.properties.filter q).map (·.cost)).sum

def d (f : Facts) : Cents := sumIf f (inD f)
def d1 (f : Facts) : Cents := sumIf f (inD1 f)
def fF (f : Facts) : Cents := sumIf f (inF f) + f.repayments
/-- E and E.1: the excess of G over F. -/
def e (f : Facts) : Cents := f.reductions - fF f
def b (f : Facts) : Cents := d f - e f
def b1 (f : Facts) : Cents := d1 f - e f
def c (f : Facts) : Cents := fF f - f.reductions

/-- Three periods: before a first year, in it or the next, and after. -/
def period (y first : Nat) (x y2 z : Nat × Nat) : Nat × Nat := if y < first then x else if y < first + 2 then y2 else z

/-- A, for a property of the class. -/
def aFactor (cls : String) (year : Nat) (p : Property) : Nat × Nat :=
  let late := Date.before ⟨2024, 4, 15⟩ p.acquired && year < 2027
  let c43 := cls == "43" && p.wouldBe53 && p.acquired.year ≥ 2026
  if cls == "43.1" || cls == "54" || cls == "56" then period year 2024 (7, 3) (3, 2) (5, 6)
  else if cls == "43.2" then period year 2024 (1, 1) (1, 2) (1, 10)
  else if cls == "55" then period year 2024 (3, 2) (7, 8) (3, 8)
  else if cls == "53" then period year 2024 (1, 1) (1, 2) (1, 10)
  else if c43 then period year 2024 (1, 1) (1, 2) (5, 6)
  else if (cls == "44" || cls == "46" || cls == "50") && late then
    if cls == "44" then (3, 1) else if cls == "46" then (7, 3) else (9, 11)
  else if p.para1v || ["12", "13", "14", "15", "59"].contains cls then (0, 1)
  else if year < 2024 then (1, 2) else (0, 1)

/-- A.1, for a property of the class. -/
def a1Factor (cls : String) (year : Nat) (p : Property) : Nat × Nat :=
  let c43 := cls == "43" && p.wouldBe53 && p.acquired.year ≥ 2026
  if cls == "43.1" || cls == "54" || cls == "56" || c43 then period year 2030 (7, 3) (3, 2) (5, 6)
  else if cls == "55" then period year 2030 (3, 2) (7, 8) (3, 8)
  else if cls == "53" then (1, 1)
  else if cls == "44" then (if year < 2027 then (3, 1) else (0, 1))
  else if cls == "46" then (if year < 2027 then (7, 3) else (0, 1))
  else if cls == "50" then (if year < 2027 then (9, 11) else (0, 1))
  else if p.para1v || p.para1ze || ["12", "13", "14", "15", "59"].contains cls then (0, 1)
  else if year < 2030 then (1, 2) else (0, 1)

/-- A and A.1 for the class: the first qualifying property's. -/
def a (f : Facts) : Nat × Nat := ((f.properties.filter (inD f)).head?.map (aFactor f.cls f.year)).getD (0, 1)
def a1 (f : Facts) : Nat × Nat := ((f.properties.filter (inD1 f)).head?.map (a1Factor f.cls f.year)).getD (0, 1)

def times (x : Cents) (r : Nat × Nat) : Cents := x * r.1 / max r.2 1

/-- The UCC as adjusted: plus A(B) + A.1(B.1), less half of C. -/
def adjusted (f : Facts) : Cents := f.ucc + times (b f) (a f) + times (b1 f) (a1 f) - c f / 2

/-- The rate, in tenths of a percent. -/
def rate (cls : String) : Nat :=
  match cls with
  | "55" => 400
  | "56" => 300
  | _ => (CapitalCostAllowance.rate cls).getD 0

/-- The most that may be claimed, at most the UCC. -/
def maximum (f : Facts) : Cents := min f.ucc (adjusted f * rate f.cls / 1000)

def explain (f : Facts) : Finding :=
  let fc := formatCents
  ⟨maximum f > 0, [
    ⟨s!"Class {f.cls}, {f.year}: D {fc (d f)} (A {(a f).1}/{(a f).2}), D.1 {fc (d1 f)} (A.1 {(a1 f).1}/{(a1 f).2}), " ++
      s!"F {fc (fF f)}, G {fc f.reductions}: the UCC of {fc f.ucc} adjusts to {fc (adjusted f)}.", "ITR 1100(2)"⟩,
    ⟨s!"At {rate f.cls / 10}.{rate f.cls % 10}%, the most that may be claimed is {fc (maximum f)}.",
      "ITR 1100(1)(a)"⟩], []⟩

/-! ## Truths -/

theorem b_le (f : Facts) : b f ≤ d f := Nat.sub_le _ _
theorem b1_le (f : Facts) : b1 f ≤ d1 f := Nat.sub_le _ _

theorem maximum_le (f : Facts) : maximum f ≤ f.ucc := Nat.min_le_left _ _

/-- The general classes: A.1 is 1/2 for property available for use before 2030, and nil after. -/
theorem general_half (p : Property) (h1 : p.para1v = false) (h2 : p.para1ze = false) :
    a1Factor "8" 2029 p = (1, 2) ∧ a1Factor "8" 2030 p = (0, 1) := by
  simp [a1Factor, h1, h2]

/-- Property previously owned by a non-arm's-length person that was depreciated before is not RIIP. -/
theorem related_used_not_riip (cls : String) (year : Nat) (p : Property) (h1 : p.depreciatedBefore = true)
    (h2 : p.rolledOrRelated = true) : riip cls year p = false := by
  simp [riip, Property.conditions, h1, h2]

end Canteen.ITA.ReacceleratedIncentive
