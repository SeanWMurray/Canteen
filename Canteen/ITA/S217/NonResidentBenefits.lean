import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The section 217 election for non-residents receiving Canadian pensions and benefits (217)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-217.txt`):

**217(1)** A non-resident's *Canadian benefits* are the amounts subject to Part XIII tax under 212(1)(h) (pensions), (j)
to (m) (benefit plans, RRSP, RRIF and DPSP payments and the like) and (q). **(2)** No Part XIII tax is payable on them
if the person files a Part I return within six months after the year end and elects. **(3)** The person is then deemed
employed in Canada, and their taxable income earned in Canada is the greater of (i) the usual amount with the Canadian
benefits added, and (ii) their world income less deductions wholly applicable to the Canadian sources. **(4)** The
personal credits are denied unless all or substantially all of their income is in (i); **(5)** otherwise they may deduct
the lesser of the credits that would apply if resident (those wholly applicable, for medical, disability and transfer
credits) and the lowest rate times the Canadian benefits. **(6)** They deduct A × (B − C) / B: A the Part I tax
otherwise payable, B the amount in (3)(b)(ii), C that in (3)(b)(i).

World income, the amounts wholly applicable, the credits and the Part I tax before (6) are given.
-/

namespace Canteen.ITA.NonResidentBenefits

open Canteen

structure Facts where
  canadianBenefits : Cents
  /-- (3)(b)(i): taxable income earned in Canada including the Canadian benefits. -/
  canadianAmount : Cents
  /-- (3)(b)(ii): world income less deductions wholly applicable to Canadian sources. -/
  worldAmount : Cents
  /-- Months after the year end the return was filed. -/
  filedWithinMonths : Nat
  elected : Bool
  /-- The credits that would apply if resident throughout. -/
  residentCredits : Cents
  /-- The lowest personal rate, in percent. -/
  lowestRate : Nat := 15
  deriving Repr, DecidableEq

/-- (2): whether the election is valid. -/
def validElection (f : Facts) : Bool := f.elected && decide (f.filedWithinMonths ≤ 6)

/-- (3)(b): taxable income earned in Canada. -/
def taxableIncomeEarnedInCanada (f : Facts) : Cents := max f.canadianAmount f.worldAmount

/-- (4): all or substantially all (taken as 90% or more) of income is in the Canadian amount. -/
def substantiallyAll (f : Facts) : Bool := decide (f.worldAmount * 9 ≤ f.canadianAmount * 10)

/-- (4), (5): the personal credits allowed. -/
def credits (f : Facts) : Cents :=
  if substantiallyAll f then f.residentCredits
  else min f.residentCredits (f.canadianBenefits * f.lowestRate / 100)

/-- (6): the deduction from the Part I tax `A` otherwise payable. -/
def proration (f : Facts) (taxA : Cents) : Cents :=
  if f.worldAmount = 0 then 0 else taxA * (f.worldAmount - f.canadianAmount) / f.worldAmount

/-- Part I tax under the election, given the tax `A` on taxable income earned in Canada after credits. -/
def electedTax (f : Facts) (taxA : Cents) : Cents := taxA - proration f taxA

/-- Part XIII tax without the election, at the given rate (in percent). -/
def partXIII (f : Facts) (rate : Nat := 25) : Cents := if validElection f then 0 else f.canadianBenefits * rate / 100

def explain (f : Facts) (taxA : Cents) : Finding :=
  let c := formatCents
  ⟨validElection f,
    [⟨if validElection f then "A Part I return was filed within six months with the election."
        else "No valid election: Part XIII tax applies.", "ITA 217(2)"⟩,
     ⟨s!"Taxable income earned in Canada is {c (taxableIncomeEarnedInCanada f)}.", "ITA 217(3)"⟩,
     ⟨s!"Credits allowed: {c (credits f)}.", "ITA 217(4), (5)"⟩,
     ⟨s!"Part I tax after the proration deduction: {c (electedTax f taxA)}.", "ITA 217(6)"⟩],
    ["world income", "the amounts wholly applicable", "the credits", "the Part I tax before (6)"]⟩

/-! ## Truths -/

/-- A late return makes the election invalid. -/
theorem late_invalid (f : Facts) (h : 6 < f.filedWithinMonths) : validElection f = false := by
  have hn : ¬ f.filedWithinMonths ≤ 6 := Nat.not_le.mpr h
  simp [validElection, hn]

/-- Taxable income earned in Canada is at least the Canadian amount. -/
theorem tiec_ge (f : Facts) : f.canadianAmount ≤ taxableIncomeEarnedInCanada f := Nat.le_max_left _ _

/-- The credits never exceed the resident credits. -/
theorem credits_le (f : Facts) : credits f ≤ f.residentCredits := by
  unfold credits
  split
  · exact Nat.le_refl _
  · exact Nat.min_le_left _ _

/-- With no foreign income the proration deduction is nil. -/
theorem no_foreign (f : Facts) (a : Cents) (h : f.worldAmount ≤ f.canadianAmount) : proration f a = 0 := by
  unfold proration
  split
  · rfl
  · simp [Nat.sub_eq_zero_of_le h]

/-- `explain` concludes the election is valid exactly when it is. -/
theorem explain_sound (f : Facts) (a : Cents) : (explain f a).conclusion = validElection f := rfl

end Canteen.ITA.NonResidentBenefits
