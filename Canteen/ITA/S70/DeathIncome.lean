import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Income in the year of death: accruals, rights or things, and testamentary debts (70(1) to (4), (7), (8))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-70-1-4-7-8.txt`):

**70(1)** (a) Interest, rent, royalties, annuities, salary and other periodic amounts unpaid at death are deemed to
accrue in equal daily amounts over their period, and the part accrued to the day of death is income of the year of
death; (b) 12(1)(t) is read for the year of death. **(2)** The value at death of rights or things (other than capital
property and amounts under (1)) that would have been income when realized is income of the year of death, unless the
legal representative elects, by the later of one year after death and 90 days after an assessment for the year, to
report them on a separate return as if of another person with the taxpayer's deductions and personal credits.
**(3)** Rights or things distributed to beneficiaries before the election deadline are taxed to the beneficiary when
realized. **(3.1)** Life insurance policies (other than certain annuities), inventory land and resource properties are
not rights or things. **(4)** The election may be revoked within the same time.
**70(7)** If a will trust would be a spouse trust under 70(6) but for testamentary debts, (a) the return for the year of
death is due 18 months after death, and (b) the legal representative may list properties transferred to the trust, of
total value at death at least the non-qualifying debts, to which 70(6) then does not apply, the trust being treated as a
spouse trust despite the debts; if their value exceeds the debts by a *listed value excess*, a designated non-depreciable
capital property bears only the gain or loss on its value less that excess, in proportion, and its cost to the trust is
its adjusted cost base plus that gain (or less that loss). **(8)** Values are net of mortgages; *non-qualifying debts*
are testamentary debts other than estate and inheritance duties on the trust's property and debts secured on it.

Days are counted from a common origin; amounts, values and the kind of each right are facts.
-/

namespace Canteen.ITA.DeathIncome

open Canteen

/-- 70(1)(a): the part of a periodic amount accrued to the day of death. -/
def accrued (amount : Cents) (periodDays elapsedDays : Nat) : Cents :=
  if periodDays = 0 then 0 else amount * min elapsedDays periodDays / periodDays

/-- What a right is. -/
inductive Kind where
  /-- Would have been income when realized: declared dividends, unpaid vacation pay, matured coupons, and so on. -/
  | ordinary
  | capitalProperty
  | accruedUnder70_1
  | lifeInsurance
  | inventoryLand
  | resourceProperty
  deriving Repr, DecidableEq, Inhabited

/-- 70(2), (3.1): a right or thing. -/
def rightOrThing (k : Kind) : Bool := k = .ordinary

structure Right where
  value : Cents
  kind : Kind := .ordinary
  /-- Transferred or distributed to a beneficiary before the election deadline. -/
  distributed : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- Where the value is taxed. -/
inductive Where where
  | yearOfDeath | separateReturn | beneficiary | elsewhere
  deriving Repr, DecidableEq, Inhabited

/-- 70(2), (3): where a right's value is taxed, given whether the election is made (and not revoked). -/
def placement (r : Right) (elected : Bool) : Where :=
  if !rightOrThing r.kind then .elsewhere
  else if r.distributed then .beneficiary
  else if elected then .separateReturn
  else .yearOfDeath

/-- 70(2), (4): the last day to elect or revoke. -/
def electionDeadline (deathDay : Nat) (assessmentDay : Option Nat) : Nat :=
  max (deathDay + 365) ((assessmentDay.map (· + 90)).getD 0)

/-- The value reported on the separate return. -/
def separateIncome (rs : List Right) (elected : Bool) : Cents :=
  ((rs.filter fun r => placement r elected = .separateReturn).map Right.value).sum

/-- 70(7)(a): months after death to file, if the spouse trust is tainted only by testamentary debts. -/
def filingMonths : Nat := 18

/-- 70(7)(b): the listing is valid if the properties' value covers the non-qualifying debts. -/
def validListing (listedValue nonQualifyingDebts : Cents) : Bool := decide (nonQualifyingDebts ≤ listedValue)

/-- 70(7)(b)(iii): the gain or loss on the designated property, in proportion to its value less the listed value
excess. -/
def designatedAmount (gainOrLoss fmv excess : Cents) : Cents :=
  if fmv = 0 then 0 else gainOrLoss * (fmv - excess) / fmv

/-- 70(7)(b)(iv): the trust's cost of the designated property. -/
def trustCost (acb : Cents) (isGain : Bool) (gainOrLoss fmv excess : Cents) : Cents :=
  if isGain then acb + designatedAmount gainOrLoss fmv excess else acb - designatedAmount gainOrLoss fmv excess

def explain (rs : List Right) (elected : Bool) : Finding :=
  let c := formatCents
  ⟨separateIncome rs elected > 0,
    [⟨s!"Rights or things: {(rs.filter fun r => rightOrThing r.kind).length} of {rs.length}.", "ITA 70(2), (3.1)"⟩,
      ⟨s!"On a separate return: {c (separateIncome rs elected)}.", "ITA 70(2), (3), (4)"⟩],
    ["the kind of each right", "distributions before the deadline", "the election"]⟩

/-! ## Truths -/

/-- No more accrues than the amount. -/
theorem accrued_le (amount : Cents) (p e : Nat) : accrued amount p e ≤ amount := by
  unfold accrued; split
  · exact Nat.zero_le _
  · rename_i hp
    exact Nat.div_le_of_le_mul (by
      rw [Nat.mul_comm p amount]; exact Nat.mul_le_mul_left _ (Nat.min_le_right _ _))

/-- Capital property is never a right or thing. -/
theorem capital_elsewhere (r : Right) (e : Bool) (h : r.kind = .capitalProperty) : placement r e = .elsewhere := by
  simp [placement, rightOrThing, h]

/-- What is distributed in time goes to the beneficiary, election or not. -/
theorem distributed_to_beneficiary (r : Right) (e : Bool) (hk : r.kind = .ordinary) (hd : r.distributed = true) :
    placement r e = .beneficiary := by
  simp [placement, rightOrThing, hk, hd]

/-- Without the election nothing goes on a separate return. -/
theorem no_election (rs : List Right) : separateIncome rs false = 0 := by
  unfold separateIncome
  have : rs.filter (fun r => placement r false = .separateReturn) = [] := by
    rw [List.filter_eq_nil_iff]; intro r _; unfold placement; split <;> (try split) <;> simp
  rw [this]; rfl

/-- The deadline is at least a year after death. -/
theorem deadline_ge (d : Nat) (a : Option Nat) : d + 365 ≤ electionDeadline d a := Nat.le_max_left _ _

/-- The designated property never bears more than its gain or loss. -/
theorem designated_le (g fmv excess : Cents) : designatedAmount g fmv excess ≤ g := by
  unfold designatedAmount; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm]; exact Nat.mul_le_mul_right _ (Nat.sub_le _ _))

/-- With no excess, the whole gain is the taxpayer's. -/
theorem no_excess (g fmv : Cents) (h : 0 < fmv) : designatedAmount g fmv 0 = g := by
  simp [designatedAmount, Nat.pos_iff_ne_zero.mp h, Nat.mul_div_cancel _ h]

/-- `explain` concludes a separate return exactly when one has income. -/
theorem explain_sound (rs : List Right) (e : Bool) :
    (explain rs e).conclusion = decide (separateIncome rs e > 0) := rfl

end Canteen.ITA.DeathIncome
