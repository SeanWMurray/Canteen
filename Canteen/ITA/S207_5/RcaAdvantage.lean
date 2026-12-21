import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Retirement compensation arrangements: prohibited investment, advantage and strip taxes (207.61 to 207.65)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-207.61-207.65.txt`):

**207.61(1), (2)** The custodian of an RCA pays a tax of 50% of the fair market value of a property the arrangement
acquires that is a prohibited investment, or subject property that becomes one after March 29, 2012. **(3)** The tax is
refunded for the year the RCA trust disposes of the property, unless the custodian or a specified beneficiary knew or
ought to have known when it was acquired that it was or would become prohibited, or the property is not disposed of by
the end of the year after the year the tax arose (or a later time the Minister considers reasonable). **(4)** A property
becoming or ceasing to be prohibited is deemed disposed of and reacquired at fair market value. **207.62** The custodian
pays a tax on an advantage extended to the RCA trust, a specified beneficiary or anyone not at arm's length with one:
the fair market value of a benefit, the amount of a loan or debt, or the amount of an RCA strip. **207.63** A specified
beneficiary is jointly liable to the extent they participated in, assented to or acquiesced in what gave rise to the
tax. **207.64** The Minister may waive or cancel the tax if just and equitable, having regard to reasonable error and
double taxation. **207.65** Tax paid out of the arrangement's property and not refunded, waived or cancelled is deemed a
distribution for the RCA refundable tax.

Whether a property is prohibited, the kind and amount of each advantage, knowledge, participation, waivers and dates
are given.
-/

namespace Canteen.ITA.RcaAdvantage

open Canteen

/-- A prohibited investment acquired by the arrangement, or subject property that became one. -/
structure Prohibited where
  fmv : Cents
  /-- The year the tax arose and the year of disposition, if any. -/
  taxYear : Nat
  disposedIn : Option Nat
  /-- The custodian or a specified beneficiary knew or ought to have known. -/
  knew : Bool
  /-- A later disposition time the Minister considers reasonable, as a year. -/
  extendedTo : Option Nat := none
  deriving Repr, DecidableEq

/-- 207.61(2): the tax, 50% of fair market value. -/
def prohibitedTax (p : Prohibited) : Cents := p.fmv / 2

/-- 207.61(3): the refund, for the year of disposition. -/
def refund (p : Prohibited) : Cents :=
  match p.disposedIn with
  | none => 0
  | some y => if p.knew || decide (max (p.taxYear + 1) (p.extendedTo.getD 0) < y) then 0 else prohibitedTax p

inductive Advantage where
  | benefit (fmv : Cents)
  | loan (amount : Cents)
  | strip (amount : Cents)
  deriving Repr, DecidableEq

/-- 207.62(2): the tax on an advantage. -/
def advantageTax : Advantage → Cents
  | .benefit v => v
  | .loan a => a
  | .strip a => a

/-- 207.63: the specified beneficiary's joint liability, given the share of the tax attributable to transactions they
    participated in, assented to or acquiesced in. -/
def jointLiability (tax participatedShare : Cents) : Cents := min tax participatedShare

/-- 207.64, 207.65: tax paid out of the arrangement's property and neither refunded nor waived is deemed distributed. -/
def deemedDistribution (paid refunded waived : Cents) : Cents := paid - refunded - waived

def explain (ps : List Prohibited) (as : List Advantage) : Finding :=
  let c := formatCents
  let tax := (ps.map prohibitedTax).sum + (as.map advantageTax).sum
  ⟨tax > 0,
    [⟨s!"Prohibited investment tax {c (ps.map prohibitedTax).sum}, refunds {c (ps.map refund).sum}.",
      "ITA 207.61(1)-(3)"⟩,
     ⟨s!"Advantage tax {c (as.map advantageTax).sum}.", "ITA 207.62"⟩],
    ["whether a property is prohibited", "the kind and amount of each advantage", "knowledge and dates"]⟩

/-! ## Truths -/

/-- The refund never exceeds the tax. -/
theorem refund_le (p : Prohibited) : refund p ≤ prohibitedTax p := by
  unfold refund
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.zero_le _
    · exact Nat.le_refl _

/-- Knowing about the prohibited investment forfeits the refund. -/
theorem knew_no_refund (p : Prohibited) (h : p.knew = true) : refund p = 0 := by
  unfold refund
  split
  · rfl
  · simp [h]

/-- The beneficiary's share never exceeds the tax. -/
theorem joint_le (t s : Cents) : jointLiability t s ≤ t := Nat.min_le_left _ _

/-- `explain` concludes there is tax exactly when there is. -/
theorem explain_sound (ps : List Prohibited) (as : List Advantage) :
    (explain ps as).conclusion = decide ((ps.map prohibitedTax).sum + (as.map advantageTax).sum > 0) := rfl

end Canteen.ITA.RcaAdvantage
