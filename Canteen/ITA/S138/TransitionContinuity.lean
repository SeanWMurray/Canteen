import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S138.InsuranceReserves

/-!
# The IFRS 17 transition: signs, reporting, excluded policies and continuity: 138(12.1) to (12.3), (17.1), (20) to (25)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-138-12.1-12.3-17.1-20-25.txt`):

**138(12.1)** A contractual service margin, liability for incurred claims or liability for remaining coverage of a group
of insurance contracts is positive if reported as a liability and negative if an asset; for reinsurance contracts held,
positive if an asset and negative if a liability. **(12.2)** IFRS means those effective for years beginning on or after
January 1, 2023. **(12.3)** An amount "reported" is taken from: IFRS statements for CMHC or a foreign affiliate;
otherwise the non-consolidated balance sheet accepted by the relevant authority where reporting is required; otherwise,
for an insurer supervised throughout, one prepared as reporting would have required; otherwise nil.

**(17.1)** For IFRS, the 138(12) "reserve transition amount" is computed without excluded policies, its D being the
maximum 20(7)(c) reserve without them less the policy acquisition costs that 18(9.02) made non-deductible.

**(20), (21)** After an 88(1) winding-up into a parent, or an amalgamation, that carries on an insurance business, the
parent or new corporation continues the insurer's (16) to (19) amounts, the insurer counting only days before the start.
**(22), (23)** After a 138(11.5) or (11.94) transfer, or an 85(1) transfer of substantially all of an insurance
business's property and liabilities to a related corporation that carries it on, the transferee continues the amounts
attributable to the business, and the transferor's A for it becomes nil. **(24)** Otherwise, an insurer ceasing to carry
on substantially all of a business deducts the (16) inclusion not yet reversed and includes the (17) deduction not yet
reversed, in its year that includes the moment before. **(25)** An insurer ceasing to exist is treated as ceasing the
business at the earlier of that cessation and just before the end of its last year.

Reported amounts, day counts and attributions are given.
-/

namespace Canteen.ITA.TransitionContinuity

open Canteen

/-! ## Signs and sources, (12.1), (12.3) -/

/-- (12.1): the signed amount of a contractual service margin or liability, as reported. -/
def signed (reinsuranceHeld reportedAsLiability : Bool) (x : Cents) : Int :=
  if reinsuranceHeld != reportedAsLiability then (x : Int) else -(x : Int)

inductive Source where
  | ifrsStatements | acceptedBalanceSheet | consistentBalanceSheet | nil
  deriving Repr, DecidableEq, Inhabited

/-- (12.3): where a reported amount comes from. -/
def source (cmhcOrAffiliate reportingRequired supervisedThroughout : Bool) : Source :=
  if cmhcOrAffiliate then .ifrsStatements
  else if reportingRequired then .acceptedBalanceSheet
  else if supervisedThroughout then .consistentBalanceSheet
  else .nil

/-! ## Excluded policies, (17.1) -/

/-- (17.1): the reserve transition amount without excluded policies. `lifeAllowedWithout` is C read without them,
`otherMaxWithout` D.1 and `acquisitionCosts` D.2; G and H likewise without them. -/
def ifrsTransition (t : InsuranceReserves.Transition) (lifeAllowedWithout otherMaxWithout acquisitionCosts
    lifeIncludedWithout otherIncludedWithout : Int) : Int :=
  InsuranceReserves.Transition.amount
    { t with lifeAllowed := lifeAllowedWithout, otherAllowed := otherMaxWithout - acquisitionCosts,
             lifeNegativeIncluded := lifeIncludedWithout, otherNegativeIncluded := otherIncludedWithout }

/-! ## Continuity, (20) to (23) -/

/-- (20), (21): the insurer's reversals (for its years before the start day) and the successor's (for the years after,
as if it were the insurer): together, exactly the insurer's schedule. -/
def continued (amount : Int) (insurerYears successorYears : List Nat) : List Int × List Int :=
  let all := InsuranceReserves.reversals amount (insurerYears ++ successorYears)
  (all.take insurerYears.length, all.drop insurerYears.length)

theorem continued_whole (amount : Int) (a b : List Nat) :
    (continued amount a b).1 ++ (continued amount a b).2 = InsuranceReserves.reversals amount (a ++ b) :=
  List.take_append_drop _ _

/-- (22): the conditions for (23). -/
def transferApplies (under11_5or11_94 under85 substantiallyAll transfereeCarriesOn related : Bool) : Bool :=
  related && (under11_5or11_94 || (under85 && substantiallyAll && transfereeCarriesOn))

/-- (23): the reversals of the part attributable to the business, from day `start` after the transition year began,
for the transferee's years: the transferor's own A for it is nil from then on. -/
def transferred (attributable : Int) (start : Nat) (transfereeYears : List Nat) : List Int :=
  (InsuranceReserves.magnitudes attributable.natAbs start transfereeYears).map fun (x : Nat) =>
    if attributable ≥ 0 then -(x : Int) else (x : Int)

/-! ## Discontinuance, (24), (25) -/

/-- (24): the deduction (the (16) inclusion less the (18) deductions) and the inclusion (the (17) deduction less the
(19) inclusions) for the year of discontinuance. -/
def discontinue (included16 deducted18 deducted17 included19 : Cents) : Cents × Cents :=
  (included16 - deducted18, deducted17 - included19)

private theorem nat_complete (a b : Nat) (h : b ≤ a) : b + (a - b) = a := by omega

/-- (24): with discontinuance, the whole transition inclusion is reversed, no more. -/
theorem discontinue_completes (i16 d18 d17 i19 : Cents) (h : d18 ≤ i16) :
    d18 + (discontinue i16 d18 d17 i19).1 = i16 := nat_complete i16 d18 h

/-- (25): when an insurer ceasing to exist ceased the business (day numbers): the earlier of its actual cessation and
just before the end of its last year. -/
def ceasedAt (actual lastYearEnd : Nat) : Nat := min actual (lastYearEnd - 1)

def explain (i16 d18 d17 i19 : Cents) : Finding :=
  ⟨true,
    [⟨s!"On discontinuance: deduct {formatCents (discontinue i16 d18 d17 i19).1}, include {formatCents (discontinue i16 d18 d17 i19).2}.",
      "ITA 138(24)"⟩], []⟩

end Canteen.ITA.TransitionContinuity
