import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Non-resident surplus stripping through trusts and partnerships, the later paid-up capital add-back, deemed
# ownership for group control, and hybrid interest as a dividend: 212.1(2), (3)(b) to (d), (5) to (7), 214(18)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-212.1-2-3bcd-5-7-214-18.txt`):

**212.1(2)** A class's paid-up capital is restored by the lesser of (a) the extra 84(3), (4), (4.1) dividends paid on it
to non-residents because of the 212.1(1.1)(b) grind and (b) the total ground. **(3)(b)** For a non-resident's control
as one of a group of fewer than six, shares of its minor children and spouse, trusts they benefit from, corporations
they control and partnerships in which they are majority-interest partners are its; **(c)** a trust and its
beneficiaries (and their relatives) are not at arm's length; **(d)** a group is two or more shareholders, and a
corporation may be controlled by more than one group.

**212.1(5)** A beneficiary or member of a trust or partnership that holds an interest in another is a beneficiary or
member of that one, holding the A/B part of it (its interest's value from it, over all direct interests). **(6)** (a) A
holder selling its interest in a trust or partnership sells its share of the conduit's Canadian shares, A/B (the
interest's value from them, over their value), for that share of its non-share consideration; (b) a conduit selling
Canadian shares, each holder sells its A/B part (its interest over all) for its share of the consideration; (c) the
same for buying; (d) each holder owns A × B/C of each class the conduit holds, for connection. **(7)** A discretionary
trust interest, where the discretion is partly to avoid 212.1(1.1), counts as the whole.

**214(18)** Interest a Canadian corporation pays a non-resident that 18.4(4) makes non-deductible is a dividend for
Part XIII.

Values, holdings, relationships and purposes are given; proportions are rounded down.
-/

namespace Canteen.ITA.StrippingConduits

open Canteen

/-! ## The paid-up capital add-back, 212.1(2) -/

/-- (2): the lesser of the extra deemed dividends to non-residents caused by the grind, and the grind. -/
def pucAddBack (dividendsWithGrind dividendsWithoutGrind totalGrind : Cents) : Cents :=
  min (dividendsWithGrind - dividendsWithoutGrind) totalGrind

/-! ## Deemed ownership for group control, 212.1(3)(b), (c) -/

inductive Holder where
  | self
  | minorChildOrSpouse
  /-- A trust of which the person (or those above) is a beneficiary. -/
  | familyTrust
  /-- A corporation they control. -/
  | controlledCorporation
  /-- A partnership in which they are majority-interest partners. -/
  | majorityPartnership
  | other
  deriving Repr, DecidableEq, Inhabited

/-- (3)(b): the shares counted as the non-resident's. -/
def attributedShares (holdings : List (Holder × Nat)) : Nat :=
  (holdings.filter (fun h => h.1 != .other)).foldl (fun a h => a + h.2) 0

/-- (3)(a), (d): control as one of a group of fewer than six shareholders holding a majority. -/
def groupControl (groupSize sharesHeld totalShares : Nat) : Bool :=
  decide (2 ≤ groupSize) && decide (groupSize < 6) && decide (totalShares < 2 * sharesHeld)

/-! ## Conduits, 212.1(5) to (7) -/

/-- A holder's share of a conduit: its interest's value over all direct interests, or the whole under (7). -/
structure Interest where
  value : Cents
  allInterests : Cents
  /-- (7): a discretionary trust interest whose discretion is partly to avoid 212.1(1.1). -/
  discretionaryAvoidance : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Interest.portion (i : Interest) (x : Cents) : Cents :=
  if i.discretionaryAvoidance then x else if i.allInterests = 0 then 0 else x * i.value / i.allInterests

/-- (6)(b), (c): the holder's share of the shares a conduit sells or buys, and of the non-share consideration. -/
def Interest.sharesTraded (i : Interest) (sharesValue consideration : Cents) : Cents × Cents :=
  (i.portion sharesValue, i.portion consideration)

/-- (6)(d): the shares of a class the holder is deemed to own. -/
def Interest.sharesOwned (i : Interest) (classShares : Nat) : Nat :=
  if i.discretionaryAvoidance then classShares else if i.allInterests = 0 then 0 else classShares * i.value / i.allInterests

/-- (6)(a): a holder selling its interest (worth `interestValue`, `fromShares` of it from the conduit's Canadian
shares): the value of the shares it is treated as selling, and the non-share consideration for them. -/
def saleThroughInterest (interestValue fromShares consideration : Cents) : Cents × Cents :=
  (fromShares, if interestValue = 0 then 0 else consideration * fromShares / interestValue)

/-! ## Hybrid interest, 214(18) -/

/-- Interest paid to a non-resident: the part 18.4(4) denies is a dividend for Part XIII; the rest stays interest. -/
def hybridSplit (interest denied : Cents) : Cents × Cents := (min denied interest, interest - denied)

theorem addBack_le (w o g : Cents) : pucAddBack w o g ≤ g := Nat.min_le_right _ _

theorem portion_le (i : Interest) (x : Cents) (h : i.value ≤ i.allInterests) : i.portion x ≤ x := by
  unfold Interest.portion
  split
  · exact Nat.le_refl _
  · split
    · exact Nat.zero_le _
    · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm i.allInterests x]; exact Nat.mul_le_mul_left x h)

theorem discretionary_whole (v a x : Cents) : ({ value := v, allInterests := a, discretionaryAvoidance := true } : Interest).portion x = x := rfl

theorem hybrid_adds (i d : Cents) : (hybridSplit i d).1 + (hybridSplit i d).2 = i := by
  simp only [hybridSplit]
  by_cases h : d ≤ i
  · rw [Nat.min_eq_left h, Nat.add_sub_cancel' h]
  · have h' := Nat.le_of_lt (Nat.not_le.mp h)
    rw [Nat.min_eq_right h', Nat.sub_eq_zero_of_le h', Nat.add_zero]

def explain (i : Interest) (sharesValue consideration : Cents) : Finding :=
  ⟨decide (0 < (i.sharesTraded sharesValue consideration).2),
    [⟨s!"The holder's share: {formatCents (i.sharesTraded sharesValue consideration).1} of shares, {formatCents (i.sharesTraded sharesValue consideration).2} of non-share consideration.",
      "ITA 212.1(6)"⟩], []⟩

end Canteen.ITA.StrippingConduits
