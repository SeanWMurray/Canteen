import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S152.Reassessment

/-!
# Annual accrual on non-exempt life insurance policies and annuities: 12.2(1), (5), (8), (10) to (13)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-12.2.txt`):

**12.2(1)** A taxpayer holding an interest, last acquired after 1989, in a life insurance policy that is not an exempt
policy, a prescribed annuity contract or an annuity received as the proceeds of a pre-December 2, 1982 policy includes,
for each anniversary day of the policy in the year, the excess of the accumulating fund over the adjusted cost basis on
that day (the inclusion then entering the basis under D of 148(9)). **(5)** For an annuity contract to which (1) applies
(or would if it had an anniversary day in the year), the excess at the year-end of the H to L amounts in the adjusted
cost basis over its A to G amounts is included. **(8)** Premiums not fixed before 1990 under a pre-1990 annuity buy a
separate contract. **(10)** A rider adding life insurance after 1989 to a pre-1990 policy is a separate policy issued
then, unless the policy is a post-1982 exempt policy or an annuity, or the rider is only an accidental death benefit.
**(11)** The *anniversary day* is the day one year after the day before issue, and each year after; *exempt policy* is
prescribed (Regulation 306). **(12), (13)** The 138(12) and 148(9) definitions and 148(10) apply.

The accumulating fund (Regulation 307) and whether a policy is exempt are given.
-/

namespace Canteen.ITA.PolicyAccrual

open Canteen

/-! ## Which interests accrue, 12.2(1) -/

structure Interest where
  lastAcquiredAfter1989 : Bool := true
  exempt : Bool := false
  prescribedAnnuity : Bool := false
  /-- An annuity received as the proceeds of a non-annuity policy last acquired before December 2, 1982. -/
  pre1983Proceeds : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Interest.accrues (i : Interest) : Bool :=
  i.lastAcquiredAfter1989 && !i.exempt && !i.prescribedAnnuity && !i.pre1983Proceeds

/-! ## Anniversary days, 12.2(11) -/

/-- (a): the day one year after the day before issue; (b) each year after. -/
def anniversary (issued : Date) (n : Nat) : Date := Reassessment.addYears (issued.subDays 1) (n + 1)

/-- The anniversary days falling in a taxation year [start, end] (searching the first `horizon` years). -/
def anniversariesIn (issued start finish : Date) (horizon : Nat := 100) : List Date :=
  ((List.range horizon).map (anniversary issued)).filter fun d => !d.before start && !finish.before d

/-! ## The accrual, 12.2(1) -/

/-- On each anniversary day: the accumulating fund over the adjusted cost basis then, the inclusion raising the basis
(148(9) D) before the next. Returns the year's inclusion and the basis after it. -/
def accrue (acb : Cents) : List Cents → Cents × Cents
  | [] => (0, acb)
  | fund :: rest =>
    let inc := fund - acb
    let r := accrue (acb + inc) rest
    (inc + r.1, r.2)

/-- The year's 12.2(1) inclusion, given the accumulating fund on each anniversary day in the year. -/
def inclusion (i : Interest) (acb : Cents) (funds : List Cents) : Cents := if i.accrues then (accrue acb funds).1 else 0

/-! ## Annuities with a negative basis, 12.2(5) -/

/-- The excess of the H to L amounts over the A to G amounts at the year-end. -/
def annuityRecapture (applies : Bool) (subtractions additions : Cents) : Cents :=
  if applies then subtractions - additions else 0

/-! ## Pre-1990 contracts, 12.2(8), (10) -/

/-- (8): the premium paid under a pre-1990 annuity that goes to the deemed separate contract (the part not fixed before
1990). -/
def separateContractPremium (premium fixedBefore1990 : Cents) : Cents := premium - fixedBefore1990

/-- (10): a post-1989 rider on a pre-1990 policy is a separate policy. -/
def riderSeparate (policyPre1990 exemptPost1982OrAnnuity onlyAccidentalDeath : Bool) : Bool :=
  policyPre1990 && !exemptPost1982OrAnnuity && !onlyAccidentalDeath

theorem exempt_nil (i : Interest) (acb : Cents) (fs : List Cents) (h : i.exempt = true) : inclusion i acb fs = 0 := by
  simp [inclusion, Interest.accrues, h]

theorem accrue_basis (acb : Cents) (fs : List Cents) : (accrue acb fs).2 = acb + (accrue acb fs).1 := by
  induction fs generalizing acb with
  | nil => simp [accrue]
  | cons f rest ih =>
    simp only [accrue]
    rw [ih]; exact Nat.add_assoc _ _ _

def explain (i : Interest) (acb : Cents) (funds : List Cents) : Finding :=
  ⟨decide (0 < inclusion i acb funds),
    [⟨s!"The policyholder includes {formatCents (inclusion i acb funds)} of accrued policy income.", "ITA 12.2(1)"⟩], []⟩

end Canteen.ITA.PolicyAccrual
