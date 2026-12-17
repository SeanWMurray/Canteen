import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Regulations 1100(8), (9), (9.1), (17) to (20.2): what leasing property is, computer tax shelter property and its
# limit, patents paid for by use, and railway sidings

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-1100-8-9.1-17-20.2.txt`):

**1100(17)** *Leasing property* is depreciable property, other than (a) rental property, (b) computer tax shelter
property and (c) Class 10(w) or Class 12(n) property, that the owner used in the year principally to earn gross revenue
that is rent, royalty or leasing revenue; not property leased in the ordinary course of selling goods or services to a
lessee who undertakes to use it to sell or promote them. **(17.1)** Property acquired and not used in the year, first
used principally for such revenue, is deemed so used in the year of acquisition. **(17.2)** Revenue from the right of
another person to use or occupy the property, and from services ancillary to that use, is rent; **(17.3)** except for
property used in a business carried on in the year by (a) a corporation, (b) an individual personally active in it on
a continuous basis, or (c) a partnership at least 2/3 of whose income or loss goes to such individuals and
corporations. **(18)** Property acquired or committed to before May 26, 1976 (or by the end of 1976 under arrangements
substantially advanced before then) is not leasing property; **(19)** nor is property acquired in a butterfly or from a
non-arm's-length person (otherwise than by a 251(5)(b) right) that was not leasing property of that person because of
(18) to (20); **(20)** nor a replacement property (13(4)) for property that was not, for those reasons.

**(20.1)** Capital cost allowance on computer tax shelter property may not exceed the income from the businesses in
which it is used (before that allowance), with the taxpayer's share of partnerships', less the losses from them.
**(20.2)** *Computer tax shelter property* is depreciable computer software, or Class 50 or 52 property, where the
owner's interest in it, or an interest in the owner, is a tax shelter investment (143.2(1)).

**(9)** For a patent whose cost depends in part on its use, the Class 14 deduction may be, instead of 1100(1)(c), up to
the lesser of (a) the cost determined by use in the year plus the 1100(1)(c)(i) amount on the cost without the
use-based amounts of the year and earlier years, and (b) the undepreciated capital cost of the class at the year end.
**(9.1)** The same for a Class 44 patent or right to use patented information, with the 1100(1)(a) amount (25%) on the
class without the use-based costs. **(8)** A taxpayer (not a railway operator) that paid for a railway siding that does
not become its property, built to serve its place of business or income-earning property, may deduct up to 4% of what
is left of the expenditure after earlier deductions.

1100(1)(c)(i) apportions a cost over the life remaining when it was incurred, by days. The undepreciated capital cost
without the use-based costs (for (9.1)) and the revenues are given; "principally" is more than half.
-/

namespace Canteen.ITA.LeasingPropertyRules

open Canteen

/-! ## Rent, 1100(17.2), (17.3) -/

inductive Holder where
  /-- (17.3)(a): a corporation, and whether the property is used in a business it carries on in the year. -/
  | corporation (usedInBusiness : Bool)
  /-- (17.3)(b): an individual, and whether it is used in a business in which the individual is personally active on
  a continuous basis. -/
  | individual (usedInActiveBusiness : Bool)
  /-- (17.3)(c): a partnership, whether it is used in its business, and the share (basis points) of its income or loss
  going to personally active individuals and corporations. -/
  | partnership (usedInBusiness : Bool) (activeShareBp : Nat)
  deriving Repr, DecidableEq, Inhabited

/-- (17.3): (17.2) does not apply. -/
def Holder.exempt : Holder → Bool
  | .corporation u => u
  | .individual u => u
  | .partnership u bp => u && decide (20000 ≤ bp * 3)

structure Revenue where
  /-- Rent, royalty or leasing revenue in the ordinary sense. -/
  rent : Cents := 0
  /-- (17.2): revenue from the right to use or occupy the property, and ancillary services. -/
  occupancy : Cents := 0
  other : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- The year's rent, royalty or leasing revenue from the property. -/
def rentRevenue (h : Holder) (r : Revenue) : Cents := if h.exempt then r.rent else r.rent + r.occupancy

/-- Used principally to earn that revenue: more than half of the property's gross revenue. -/
def principallyRent (h : Holder) (r : Revenue) : Bool :=
  decide (r.rent + r.occupancy + r.other < 2 * rentRevenue h r)

/-! ## Leasing property, 1100(17) to (20) -/

structure Asset where
  /-- (17)(a): rental property (1100(14)). -/
  rental : Bool := false
  /-- (17)(b): computer tax shelter property (see `computerShelter`). -/
  computerShelter : Bool := false
  /-- (17)(c): Class 10(w) or Class 12(n) property. -/
  class10wOr12n : Bool := false
  /-- Used in the year, or (17.1) first used after acquisition in an unused year, principally for rent. -/
  rentUse : Bool
  /-- Leased in the ordinary course of selling goods or services to a lessee who undertakes to sell or promote them. -/
  dealerLease : Bool := false
  /-- (18): acquired or committed to before May 26, 1976, or by the end of 1976 under advanced arrangements. -/
  grandfathered : Bool := false
  /-- (19): from a butterfly or a non-arm's-length person, and not leasing property of that person because of (18) to
  (20). -/
  fromExcludedTransferor : Bool := false
  /-- (20): a replacement for property that was not leasing property because of (18) to (20). -/
  replacesExcluded : Bool := false
  deriving Repr, DecidableEq, Inhabited

def leasing (a : Asset) : Bool :=
  !a.rental && !a.computerShelter && !a.class10wOr12n && a.rentUse && !a.dealerLease && !a.grandfathered &&
    !a.fromExcludedTransferor && !a.replacesExcluded

/-! ## Computer tax shelter property, 1100(20.1), (20.2) -/

/-- (20.2): software, or Class 50 or 52 property, held as or by a tax shelter investment. -/
def computerShelter (software : Bool) (cls : String) (shelterInterest ownerIsShelter : Bool) : Bool :=
  (software || cls == "50" || cls == "52") && (shelterInterest || ownerIsShelter)

def sum : List Cents → Cents
  | [] => 0
  | x :: xs => x + sum xs

/-- (20.1): the allowance on computer tax shelter property, capped at the incomes (own and partnership shares) less
the losses of the businesses that use it, before that allowance. -/
def shelterAllowed (otherwise : Cents) (incomes losses : List Cents) : Cents :=
  min otherwise (sum incomes - sum losses)

/-! ## Patents paid for by use, 1100(9), (9.1) -/

/-- 1100(1)(c)(i): a cost apportioned over the life remaining when it was incurred, for the days of the year. -/
def straightLine (cost : Cents) (daysInYear lifeDays : Nat) : Cents := cost * daysInYear / max lifeDays 1

/-- (9): a Class 14 patent. `useCost` is the cost determined by use in the year; `otherCost` the capital cost
without the use-based amounts of the year and earlier years. -/
def class14Patent (useCost otherCost : Cents) (daysInYear lifeDays : Nat) (ucc : Cents) : Cents :=
  min (useCost + straightLine otherCost daysInYear lifeDays) ucc

/-- (9.1): a Class 44 patent: 25% of the class's undepreciated capital cost without the use-based costs. -/
def class44Patent (useCost uccWithoutUse ucc : Cents) : Cents := min (useCost + uccWithoutUse / 4) ucc

/-! ## Railway sidings, 1100(8) -/

/-- (8): up to 4% of what is left of the expenditure; nothing for a railway operator. -/
def siding (railwayOperator : Bool) (expenditure deductedBefore : Cents) : Cents :=
  if railwayOperator then 0 else (expenditure - deductedBefore) * 4 / 100

def explain (a : Asset) : Finding :=
  if leasing a then
    ⟨true, [⟨"The property is leasing property: it earns principally rent, royalty or leasing revenue, and no " ++
      "exclusion applies.", "ITR 1100(17)"⟩], []⟩
  else ⟨false, [⟨"The property is not leasing property.", "ITR 1100(17) to (20)"⟩], []⟩

/-! ## Proofs -/

theorem rental_not_leasing (a : Asset) (h : a.rental = true) : leasing a = false := by simp [leasing, h]

theorem shelter_not_leasing (a : Asset) (h : a.computerShelter = true) : leasing a = false := by simp [leasing, h]

theorem shelterAllowed_le (x : Cents) (i l : List Cents) : shelterAllowed x i l ≤ x := Nat.min_le_left _ _

theorem class14_le (u o : Cents) (d n : Nat) (ucc : Cents) : class14Patent u o d n ucc ≤ ucc := Nat.min_le_right _ _

theorem class44_le (u w ucc : Cents) : class44Patent u w ucc ≤ ucc := Nat.min_le_right _ _

/-- A corporation's occupancy revenue from property used in its own business is not rent. -/
theorem corporation_business (r : Revenue) : rentRevenue (.corporation true) r = r.rent := by
  simp [rentRevenue, Holder.exempt]

/-- The siding deduction never exceeds what is left of the expenditure. -/
theorem siding_le (op : Bool) (e d : Cents) : siding op e d ≤ e - d := by
  unfold siding; split
  · exact Nat.zero_le _
  · apply Nat.div_le_of_le_mul; rw [Nat.mul_comm 100]; exact Nat.mul_le_mul_left _ (by decide)

end Canteen.ITA.LeasingPropertyRules
