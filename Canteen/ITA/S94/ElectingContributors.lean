import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Non-resident trusts: reversionary property, restricted property, contributors who arrive within 60 months, trust-to-
# trust transfers, electing contributors and joint contributors: 94(8.1), (8.2), (9), (10) to (13), (16), (17)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-94-8.1-13-16-17.txt`):

**94(8.1), (8.2)** Property a non-resident trust holds on condition that it may revert to, or pass as directed by, a
resident person, or may not be disposed of in their lifetime without their consent or direction: every transfer or
loan of it (or what it substitutes for, or derives value from) by that person is a non-arm's length transfer of
restricted property. **(9)** A contribution of restricted property is the greater of its amount and the greatest fair
market value of the property (or substitutes) until the end of the third calendar year after.

**94(10)** A contributor who becomes resident within 60 months after a contribution is, for the years before, treated
as having made it at a time other than a non-resident time.

**94(11) to (13)** Where property of a trust deemed resident under 94(3) (or the old rules) passes to another trust,
one reason being to avoid liability under 94: the original trust is a resident contributor to the transferee, and its
contributors are contributors (and connected contributors, if they were) to it.

**94(16)** An electing contributor includes A/B × (C − D) of the trust's income: A its contributions (each joint one
divided by the number of joint contributors), B the same for all resident and connected contributors, C the trust's
income, D its 111 deductions; it is Canadian property income, except foreign-source amounts the trust designates
(up to its income from that source), with the trust's foreign tax passing in proportion; the trust deducts the
amount included. **(17)** Joint contributors are jointly liable for each other's tax on the contribution, each up to
the other's tax less that tax without the contribution and amounts already recovered.

Conditions, values, purposes and the amounts are given, including whether property is restricted (and so whether
the 94(14) exception or the 94(15) anti-avoidance rule applies).
-/

namespace Canteen.ITA.ElectingContributors

open Canteen

/-! ## Reversionary and restricted property, 94(8.1), (8.2), (9) -/

structure HeldProperty where
  /-- The person is resident in Canada. -/
  personResident : Bool
  /-- (8.1)(b)(i): it may revert to the person, or pass as they decide. -/
  mayRevert : Bool := false
  /-- (8.1)(b)(ii): it may not be disposed of in their lifetime without their consent or direction. -/
  lockedUp : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (8.1), (8.2): the person's transfers of the property are non-arm's length transfers of restricted property. -/
def HeldProperty.reversionary (p : HeldProperty) : Bool := p.personResident && (p.mayRevert || p.lockedUp)

/-- (9): the amount of a contribution of restricted property: the greater of its amount and the greatest value it
reaches through the end of the third calendar year after. -/
def restrictedContribution (amount : Cents) (laterValues : List Cents) : Cents := laterValues.foldl max amount

/-! ## Contributors who arrive within 60 months, 94(10) -/

/-- (10): whether the contribution counts as made at a non-resident time at a specified time before arrival: not if
the contributor arrived within 60 months (the trust's earlier years are revisited). -/
def nonResidentTimeAt (nonResidentOtherwise arrivedWithin60Months : Bool) : Bool :=
  nonResidentOtherwise && !arrivedWithin60Months

/-! ## Trust-to-trust transfers, 94(11) to (13) -/

structure Transfer where
  /-- The original trust was deemed resident (or would have been, under (11)(b)(ii) to (iv)) just before. -/
  originalDeemedResident : Bool
  avoidancePurpose : Bool
  deriving Repr, DecidableEq, Inhabited

def Transfer.applies (t : Transfer) : Bool := t.originalDeemedResident && t.avoidancePurpose

/-- (12), (13): the transferee's resident contributors and connected contributors gained. -/
def Transfer.inherited (t : Transfer) (originalConnected : Nat) : Nat × Nat :=
  if t.applies then (1, originalConnected) else (0, 0)

/-! ## Electing contributors, 94(16) -/

structure Contribution where
  amount : Cents
  /-- The number of joint contributors (1 if none). -/
  jointContributors : Nat := 1
  deriving Repr, DecidableEq, Inhabited

def Contribution.share (c : Contribution) : Cents := c.amount / max 1 c.jointContributors

/-- (16)(a): A/B × (C − D). -/
def electingIncome (mine : List Contribution) (allResidentOrConnected : List Contribution) (income lossDeductions : Cents) :
    Cents :=
  let a := (mine.map Contribution.share).foldl (· + ·) 0
  let b := (allResidentOrConnected.map Contribution.share).foldl (· + ·) 0
  if b = 0 then 0 else a * (income - lossDeductions) / b

/-- (16)(c): the foreign-source part, capped at the trust's income from that source. -/
def foreignSource (designated sourceIncome : Cents) : Cents := min designated sourceIncome

/-- (16)(d): the foreign tax passed to the contributor, A × B/C. -/
def foreignTaxPassed (trustForeignTax designated sourceIncome : Cents) : Cents :=
  if sourceIncome = 0 then 0 else trustForeignTax * min designated sourceIncome / sourceIncome

/-! ## Joint contributors, 94(17) -/

/-- (17)(b): what can be recovered from one joint contributor for another's tax: A − B − C. -/
def jointRecoverable (otherTax otherTaxWithout recovered : Cents) : Cents := otherTax - otherTaxWithout - recovered

theorem restricted_ge (a : Cents) (vs : List Cents) : a ≤ restrictedContribution a vs := by
  unfold restrictedContribution
  induction vs generalizing a with
  | nil => exact Nat.le_refl _
  | cons v vs ih => exact Nat.le_trans (Nat.le_max_left a v) (ih (max a v))

theorem foreignTax_le (t d s : Cents) : foreignTaxPassed t d s ≤ t := by
  unfold foreignTaxPassed; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm s t]; exact Nat.mul_le_mul_left t (Nat.min_le_right _ _))

theorem arrival_connects (n : Bool) : nonResidentTimeAt n true = false := by simp [nonResidentTimeAt]

theorem joint_le (o w r : Cents) : jointRecoverable o w r ≤ o := Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

def explain (mine all : List Contribution) (income d : Cents) : Finding :=
  ⟨decide (0 < electingIncome mine all income d),
    [⟨s!"The electing contributor includes {formatCents (electingIncome mine all income d)} of the trust's income.",
      "ITA 94(16)(a)"⟩], []⟩

end Canteen.ITA.ElectingContributors
