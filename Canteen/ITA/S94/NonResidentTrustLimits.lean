import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Non-resident trusts: where deemed residence does not reach, the year of ceasing to be deemed resident, widely held
# listed property that is not restricted, and the anti-avoidance rules: 94(4), (5.2), (14), (15)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-94-4-5.2-14-15.txt`):

**94(4)** 94(3)(a) does not make the trust resident for the arm's length transfer and exempt foreign trust
definitions; 94(8.1), (8.2), (14)(a), 70(6), 73(1), "Canadian partnership", 107.4(1)(c), "qualified disability trust",
the mutual fund trust and "investment fund" residence tests and "eligible trust"; others' 215 liability; becoming or
ceasing to be resident under 128.1; 248(1) "disposition" (f)(i); 107(5) on distributions to it; and 75(2).

**94(5.2)** For the year ending when it ceases under (5) or (5.1), its return is on time if filed within 90 days after
the end of its next year, and amounts payable after that year but before the end of the next are payable at its end.

**94(14)** Property is not restricted property if (a) it was never held to let a closely held corporation's growth
accrue to a non-resident trust, the Minister is satisfied, and it is identified in prescribed form by the filing-due
date; or (b) it is a share, fixed trust interest or limited partnership interest that at least 150 persons hold at least
$500 of, of which the holder and its non-arm's length group hold at most 10%, traded publicly and listed on a designated
stock exchange.

**94(15)** (a) Shareholdings, trust interests or holdings made mainly to meet the closely held corporation, exempt
foreign trust (h)(ii)(A) or (14)(b)(ii) conditions do not count; (b) income and taxable capital gains from restricted
property a resident contributor contributes to an exempt foreign trust under (f) of that definition are the
contributor's; (c) an (h) exempt foreign trust whose fixed interest stops being fixed while it has a resident
contributor or beneficiary is not exempt for the year just ended, includes A − B − C (its net assets then, less its net
assets when it first had a resident contributor or beneficiary as an exempt trust, less contributions since), and is
charged 161(1) interest as if it owed A/B × 42.92% for each year in the period.

Purposes, holdings and values are given.
-/

namespace Canteen.ITA.NonResidentTrustLimits

open Canteen

/-! ## Where deemed residence does not reach, 94(4) -/

inductive Purpose where
  | armsLengthTransferOrExemptForeignTrust
  | restrictedPropertyRules
  | spousalRollovers
  | entityDefinitions
  | othersWithholding
  | migration128_1
  | dispositionDefinition
  | distributionsToIt107_5
  | reversionaryTrust75_2
  /-- Computing and taxing its income, and the other 94(3)(a) purposes. -/
  | taxingIncome
  deriving Repr, DecidableEq, Inhabited

/-- Whether a 94(3) trust is treated as resident for the purpose. -/
def residentFor : Purpose → Bool
  | .taxingIncome => true
  | _ => false

/-! ## The year of ceasing, 94(5.2) -/

/-- (5.2)(a): the return is on time if filed within 90 days after the end of the next year. -/
def returnOnTime (daysAfterNextYearEnd : Nat) : Bool := decide (daysAfterNextYearEnd ≤ 90)

/-- (5.2)(b): amounts payable in the next year count in the year of ceasing. -/
def payableInCeasingYear (payableInCeasingYearItself payableInNextYear : Cents) : Cents :=
  payableInCeasingYearItself + payableInNextYear

/-! ## Property that is not restricted, 94(14) -/

structure Listed where
  /-- A share, fixed trust interest or limited partnership interest. -/
  eligibleKind : Bool := true
  /-- Holders of at least $500 of identical property. -/
  holdersOf500 : Nat
  /-- The holder's and its non-arm's length group's value, and the total. -/
  groupValue : Cents
  totalValue : Cents
  publiclyTraded : Bool := true
  listed : Bool := true
  /-- (15)(a)(iii): holdings made mainly to reach 150 holders. -/
  holdersManufactured : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (14)(b), (15)(a)(iii). -/
def Listed.notRestricted (l : Listed) : Bool :=
  l.eligibleKind && decide (150 ≤ l.holdersOf500) && !l.holdersManufactured &&
    decide (10 * l.groupValue ≤ l.totalValue) && l.publiclyTraded && l.listed

/-- (14)(a): property identified to and accepted by the Minister, never held to shift growth to the trust. -/
def ministerExcepted (noGrowthShift ministerSatisfied identifiedInTime : Bool) : Bool :=
  noGrowthShift && ministerSatisfied && identifiedInTime

/-! ## Anti-avoidance, 94(15)(b), (c) -/

/-- (15)(b): the restricted property's income and taxable gains, taxed to the resident contributor rather than the
trust. -/
def contributorInclusion (income taxableGains : Cents) : Cents := income + taxableGains

/-- (15)(c)(ii): A − B − C. -/
def lostFixedInterestInclusion (netAssetsNow netAssetsInitial contributions : Cents) : Cents :=
  netAssetsNow - netAssetsInitial - contributions

/-- (15)(c)(iii): the notional excess for 161(1) in each year of the period, A/B × 42.92%. -/
def notionalExcess (inclusion : Cents) (years : Nat) : Cents :=
  if years = 0 then 0 else inclusion * 4292 / (years * 10000)

theorem only_income : residentFor .reversionaryTrust75_2 = false := rfl

theorem small_float (l : Listed) (h : l.holdersOf500 < 150) : l.notRestricted = false := by
  simp [Listed.notRestricted, Nat.not_le.mpr h]

theorem inclusion_le (n i c : Cents) : lostFixedInterestInclusion n i c ≤ n :=
  Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

def explain (l : Listed) : Finding :=
  ⟨l.notRestricted,
    [⟨if l.notRestricted then "Widely held listed property: not restricted property." else "May be restricted property.",
      "ITA 94(14)(b), (15)(a)(iii)"⟩], []⟩

end Canteen.ITA.NonResidentTrustLimits
