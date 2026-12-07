import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Outlays denied: bribes and non-compliant short-term rentals: 67.5, 67.7

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-67.5-67.7.txt`):

**67.5(1)** No deduction for an outlay made to do anything that is an offence under section 3 of the *Corruption of
Foreign Public Officials Act* or under sections 119 to 121, 123 to 125, 393 or 426 of the *Criminal Code* (bribery of
officials, frauds on the government, municipal corruption, selling offices, influencing appointments, fraud in fares
and secret commissions), or a conspiracy to commit one. **(2)** Reassessments to give effect to it are allowed for
any year.

**67.7(1)** A *short-term rental* is a residential property in Canada rented or offered for less than 90 consecutive
days; it is *non-compliant* while the province or municipality does not permit it there, or requires registration, a
licence or a permit with which it does not comply. The *non-compliant amount* for a year is A × B ÷ C: the otherwise
deductible amounts for its use as a short-term rental, times the days it was non-compliant over the days it was a
short-term rental. **(2)** The non-compliant amount is not deductible.

The offence, the local rules and compliance over periods of the year, and the amounts are given.
-/

namespace Canteen.ITA.DeniedOutlays

open Canteen

/-! ## Bribes, 67.5 -/

inductive Offence where
  /-- CFPOA s. 3. -/
  | foreignBribery
  /-- Criminal Code ss. 119 to 121, 123 to 125, 393, 426. -/
  | bribingJudicialOfficer | bribingOfficer | fraudOnGovernment | municipalCorruption | sellingOffice
  | influencingAppointment | fraudInFares | secretCommission
  | otherOffence
  deriving Repr, DecidableEq, Inhabited

def Offence.listed : Offence → Bool
  | .otherOffence => false
  | _ => true

/-- 67.5(1): the deductible part of an outlay made to do something that is (or is a conspiracy to commit) the offence. -/
def bribeDeductible (o : Option Offence) (amount : Cents) : Cents :=
  match o with
  | some off => if off.listed then 0 else amount
  | none => amount

/-- 67.5(2): the normal reassessment period does not bar the reassessment. -/
def reassessable (withinNormalPeriod : Bool) (toGiveEffectTo67_5 : Bool) : Bool := withinNormalPeriod || toGiveEffectTo67_5

/-! ## Short-term rentals, 67.7 -/

/-- The local rule at a location. -/
inductive LocalRule where
  | permitted
  | prohibited
  /-- Registration, a licence or a permit is required, and whether the rental complies. -/
  | licensed (complies : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- One day of the year: whether the property was a short-term rental that day (rented or offered for less than 90
consecutive days), and the provincial and municipal rules. -/
structure Day where
  shortTerm : Bool
  province : LocalRule := .permitted
  municipality : LocalRule := .permitted
  deriving Repr, DecidableEq, Inhabited

def LocalRule.compliant : LocalRule → Bool
  | .permitted => true
  | .prohibited => false
  | .licensed c => c

/-- "non-compliant short-term rental". -/
def Day.nonCompliant (d : Day) : Bool := d.shortTerm && !(d.province.compliant && d.municipality.compliant)

/-- "short-term rental": rented or offered for rent for less than 90 consecutive days. -/
def shortTerm (rentalPeriodDays : Nat) : Bool := decide (rentalPeriodDays < 90)

/-- The year as periods: a number of days and their facts. -/
abbrev Periods := List (Nat × Day)

/-- C: the days it was a short-term rental. -/
def shortTermDays (ps : Periods) : Nat := ((ps.filter (·.2.shortTerm)).map (·.1)).sum

/-- B: the days it was a non-compliant short-term rental. -/
def nonCompliantDays (ps : Periods) : Nat := ((ps.filter (·.2.nonCompliant)).map (·.1)).sum

/-- "non-compliant amount": A × B ÷ C. -/
def nonCompliantAmount (a : Cents) (ps : Periods) : Cents :=
  let c := shortTermDays ps
  if c = 0 then 0 else a * nonCompliantDays ps / c

/-- 67.7(2): the deductible part. -/
def rentalDeductible (a : Cents) (ps : Periods) : Cents := a - nonCompliantAmount a ps

private theorem nat_frac (a b c : Nat) (h : b ≤ c) : a * b / c ≤ a :=
  Nat.div_le_of_le_mul (by rw [Nat.mul_comm c a]; exact Nat.mul_le_mul_left a h)

theorem nonCompliant_days_le (ps : Periods) : nonCompliantDays ps ≤ shortTermDays ps := by
  induction ps with
  | nil => simp [nonCompliantDays, shortTermDays]
  | cons p ps ih =>
    unfold nonCompliantDays shortTermDays at *
    cases hs : p.2.shortTerm <;> cases hn : p.2.nonCompliant <;>
      simp_all [Day.nonCompliant] <;> omega

theorem nonCompliant_le (a : Cents) (ps : Periods) : nonCompliantAmount a ps ≤ a := by
  unfold nonCompliantAmount
  simp only
  split
  · exact Nat.zero_le _
  · exact nat_frac _ _ _ (nonCompliant_days_le ps)

theorem compliant_all (a : Cents) (ps : Periods) (h : nonCompliantDays ps = 0) : rentalDeductible a ps = a := by
  simp [rentalDeductible, nonCompliantAmount, h]

def explain (a : Cents) (ps : Periods) : Finding :=
  ⟨decide (0 < nonCompliantAmount a ps),
    [⟨s!"Denied as a non-compliant amount: {formatCents (nonCompliantAmount a ps)}.", "ITA 67.7(2)"⟩], []⟩

end Canteen.ITA.DeniedOutlays
