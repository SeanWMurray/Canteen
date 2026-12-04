import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 160 and 160.01: transferee liability for a transferor's tax

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-160-160.01.txt`):

**160(1)** If a person transfers property, directly or indirectly, to a spouse or common-law partner, a minor, or a
person with whom it does not deal at arm's length, (d) both are liable for the tax resulting from attribution under
74.1 to 75.1, and (e) both are liable for the lesser of (i) the excess of the property's fair market value over the fair
market value of the consideration given, and (ii) all amounts the transferor is liable to pay under the Act for the
year of the transfer or any earlier year.

**160(3)** A payment by the transferee discharges its own liability; a payment by the transferor discharges the
transferee's only to the extent it brings the transferor's liability below the amount for which the transferee is
liable.

**160(4)** A transfer to a separated spouse under a court order or written separation agreement: the spouse is not
liable for attributed tax, and the property's value for (1)(e) is nil.

**160(5)** In a transaction or series: (a) if the parties do not deal at arm's length at any time from just before to
just after it and one purpose is to avoid joint liability, they are deemed not at arm's length throughout; (b) an
amount the transferor will become liable to pay is deemed payable in the year of transfer if one purpose of the
transfer is to avoid it; (c) the excess in (1)(e)(i) is at least the property's value less the lowest value of the
consideration held by the transferor during the series (nil if it is cancelled without a substitute).

**160.01(2)** A person who engages in, participates in, assents to or acquiesces in planning they know (or but for
gross negligence would know) is section 160 avoidance planning is liable to a penalty of the lesser of 50% of the amount
whose joint liability was sought to be avoided and $100,000 plus their gross entitlements from the planning. **(3)**
Not for clerical or secretarial services alone.
-/

namespace Canteen.ITA.TransfereeLiability

structure Transfer where
  /-- (1)(a) to (c): to a spouse or common-law partner, a minor, or a non-arm's length person. -/
  related : Bool
  /-- (5)(a): not at arm's length at some time in the series, with a purpose of avoiding joint liability. -/
  avoidance : Bool := false
  /-- (4): to a separated spouse under a court order or written agreement. -/
  separation : Bool := false
  propertyValue : Cents
  considerationValue : Cents
  /-- (5)(c): the lowest value of the consideration held by the transferor during the series (nil if cancelled
  without a substitute); `none` outside a series. -/
  lowestConsideration : Option Cents := none
  /-- (1)(e)(ii): the transferor's liabilities for the year of transfer and earlier. -/
  transferorDebts : Cents
  /-- (5)(b): later liabilities deemed payable in the year of transfer, if a purpose was to avoid them. -/
  futureDebts : Cents := 0
  futureAvoidance : Bool := false
  /-- (1)(d): the tax resulting from attribution of income from the property. -/
  attributedTax : Cents := 0
  deriving Repr

def Transfer.covered (t : Transfer) : Bool := t.related || t.avoidance

/-- (1)(e)(i), with (4) and (5)(c). -/
def Transfer.excess (t : Transfer) : Cents :=
  if t.separation then 0
  else
    let base := t.propertyValue - t.considerationValue
    match t.lowestConsideration with
    | some low => max base (t.propertyValue - low)
    | none => base

/-- (1)(e)(ii), with (5)(b). -/
def Transfer.debts (t : Transfer) : Cents := t.transferorDebts + (if t.futureAvoidance then t.futureDebts else 0)

/-- (1)(e). -/
def Transfer.liability (t : Transfer) : Cents := if t.covered then min t.excess t.debts else 0

/-- (1)(d), with (4)(a)(i). -/
def Transfer.attributed (t : Transfer) : Cents := if t.covered && !t.separation then t.attributedTax else 0

/-- (3): what the transferee still owes after its own payments and the transferor's. -/
def remaining (t : Transfer) (paidByTransferee paidByTransferor : Cents) : Cents :=
  min (t.liability - paidByTransferee) (t.debts - paidByTransferor - paidByTransferee)

/-- 160.01(2): the planner penalty. -/
def penalty (soughtToAvoid entitlements : Cents) (knew clericalOnly : Bool) : Cents :=
  if knew && !clericalOnly then min (soughtToAvoid / 2) (10000000 + entitlements) else 0

/-! ## Results -/

theorem liability_le_debts (t : Transfer) : t.liability ≤ t.debts := by
  unfold Transfer.liability
  split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

theorem liability_le_excess (t : Transfer) : t.liability ≤ t.excess := by
  unfold Transfer.liability
  split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- An arm's length transfer with no avoidance purpose: no liability. -/
theorem arms_length (t : Transfer) (h1 : t.related = false) (h2 : t.avoidance = false) : t.liability = 0 := by
  simp [Transfer.liability, Transfer.covered, h1, h2]

/-- Fair value given for the property (outside a series): no liability. -/
theorem fair_value (t : Transfer) (h : t.propertyValue ≤ t.considerationValue) (hs : t.lowestConsideration = none) :
    t.liability = 0 := by
  have : t.excess = 0 := by
    unfold Transfer.excess
    split
    · rfl
    · simp [hs, Nat.sub_eq_zero_of_le h]
  unfold Transfer.liability
  split
  · rw [this]; exact Nat.zero_min _
  · rfl

/-- (4): a transfer on marriage breakdown: no liability under (1)(e). -/
theorem separation (t : Transfer) (h : t.separation = true) : t.liability = 0 := by
  simp [Transfer.liability, Transfer.excess, h]

/-- (5)(c) only increases the excess. -/
theorem series_ge (t : Transfer) (low : Cents) (h : t.separation = false) :
    t.propertyValue - t.considerationValue ≤ ({ t with lowestConsideration := some low } : Transfer).excess := by
  simp only [Transfer.excess, h, Bool.false_eq_true, ↓reduceIte]
  exact Nat.le_max_left _ _

/-- (3)(b): payments by the transferor alone do not reduce what the transferee owes while the transferor's remaining
debt is at least the transferee's liability. -/
theorem transferor_payment (t : Transfer) (p : Cents) (h : t.liability ≤ t.debts - p) : remaining t 0 p = t.liability := by
  unfold remaining
  simp only [Nat.sub_zero]
  exact Nat.min_eq_left h

/-- 160.01(2): at most $100,000 plus the planner's entitlements, and at most half the liability sought to be avoided. -/
theorem penalty_le (s e : Cents) (k c : Bool) : penalty s e k c ≤ 10000000 + e ∧ penalty s e k c ≤ s / 2 := by
  unfold penalty
  split
  · exact ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩
  · exact ⟨Nat.zero_le _, Nat.zero_le _⟩

def explain (t : Transfer) : Finding :=
  ⟨t.liability > 0, [⟨s!"The transferee is jointly liable for {formatCents t.liability} of the transferor's tax.", "ITA 160(1)(e)"⟩], []⟩

end Canteen.ITA.TransfereeLiability
