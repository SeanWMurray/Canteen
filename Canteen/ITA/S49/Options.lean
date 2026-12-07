import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Options: granting, expiry, exercise of calls and puts, amended returns and extensions: 49(1) to (5)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-49.txt`):

**49(1)** Granting an option is a disposition of property with a nil adjusted cost base, except an option on a
principal residence, a corporation's option on its own shares or debt to be issued, or a trust's on its units to be
issued. **(2)** When a corporation's treasury option expires it disposes of capital property for the premium at a nil
cost, unless the option is held by, and was granted to, persons at arm's length with it, or was granted for flow-through
expenses under 66(15), 66.1(6), 66.2(5) or 66.4(5) agreements. **(2.1)** A trust's treasury option expiring, held by or
granted to a person not at arm's length: the same. **(3)** On the exercise of an option to acquire (a call), neither the
grant nor the exercise is a disposition; the vendor adds the premium to its proceeds, and the purchaser adds the option's
adjusted cost base to its cost (or, under 53(1)(j), that of the non-arm's length employee whose section 7 benefit it
was). **(3.01)** On exercising an option to acquire specified property, the 53(2)(g.1) reductions of the option's cost
base are deducted from, and that amount added back to, the property's adjusted cost base. **(3.1)** On the exercise of an
option to dispose (a put), the vendor deducts the option's adjusted cost base from its proceeds, and the purchaser (its
grantor) deducts the premium from its cost. **(3.2)** (An election for options granted before February 23, 1994, not
encoded.) **(4)** A grantor whose option is exercised in a later year may, by an amended return filed by that later
year's filing-due date, exclude the premium from the initial year. **(5)** Each extension or renewal is a new grant for
(1) to (2.1), but the same option for (2) to (4), and each of its years is an initial year for (4).

Premiums, prices, cost bases and arm's length status are given.
-/

namespace Canteen.ITA.Options

open Canteen

/-! ## Granting and expiry, 49(1), (2), (2.1) -/

inductive Kind where
  | ordinary
  /-- (1)(a). -/
  | principalResidence
  /-- (1)(b): a corporation's option on its own shares or debt to be issued. -/
  | corporateTreasury
  /-- (1)(c): a trust's option on its units to be issued. -/
  | trustTreasury
  deriving Repr, DecidableEq, Inhabited

/-- (1): the grantor's gain on granting (or extending, (5)(a)) an option: the premium, at a nil cost. -/
def grantGain (k : Kind) (premium : Cents) : Cents :=
  match k with
  | .ordinary => premium
  | _ => 0

structure Holder where
  /-- Whether the holder at expiry, and the person granted it, dealt at arm's length with the grantor. -/
  holderArmsLength : Bool := true
  granteeArmsLength : Bool := true
  /-- (2)(b): granted for flow-through expenses. -/
  flowThrough : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (2), (2.1): the grantor's gain when a treasury option expires (the premiums, (5)(b), of the original and its
extensions). -/
def expiryGain (k : Kind) (h : Holder) (premiums : Cents) : Cents :=
  match k with
  | .corporateTreasury => if (h.holderArmsLength && h.granteeArmsLength) || h.flowThrough then 0 else premiums
  | .trustTreasury => if !h.holderArmsLength || !h.granteeArmsLength then premiums else 0
  | _ => 0

/-! ## Exercise, 49(3), (3.01), (3.1) -/

/-- (3)(a): the vendor's proceeds on a call: the price and the premiums. -/
def callProceeds (price premiums : Cents) : Cents := price + premiums

/-- (3)(b): the purchaser's cost on a call: the price and the option's cost base (under (i), that of the non-arm's
length person whose section 7 benefit triggered 53(1)(j)). -/
def callCost (price optionAcb : Cents) (employeeAcb : Option Cents) : Cents := price + employeeAcb.getD optionAcb

/-- (3.01): the 53(2)(g.1) reductions deducted from, and then added back to, the specified property's cost base. -/
def specifiedAdjustments (reductions : Cents) : Cents × Cents := (reductions, reductions)

def adjustedBase (cost reductions : Cents) : Cents :=
  let (d, a) := specifiedAdjustments reductions
  cost - d + a

/-- (3.1)(a): the put holder's proceeds on exercise: the price less the option's cost base. -/
def putProceeds (price optionAcb : Cents) : Cents := price - optionAcb

/-- (3.1)(b): the put grantor's cost: the price less the premium it received. -/
def putCost (price premiums : Cents) : Cents := price - premiums

/-! ## The grantor's years, 49(4), (5) -/

/-- (4), (5)(c): the income of an initial year (the original grant or an extension) reassessed to exclude the premiums,
if the option was exercised later and the amended return was filed by the later year's filing-due date. -/
def initialYearIncome (income premiumsThatYear : Cents) (exercisedLater amendedOnTime : Bool) : Cents :=
  if exercisedLater && amendedOnTime then income - premiumsThatYear else income

/-- The grantor's results across an ordinary call it wrote and extended: the gains reported in each grant year, and, on
exercise, the proceeds of the property. -/
structure Written where
  /-- (5)(a): the premiums for the original grant and each extension, by year. -/
  premiums : List (Nat × Cents)
  /-- The strike price, if exercised. -/
  exercisedAt : Option Cents := none
  deriving Repr, DecidableEq, Inhabited

def Written.total (w : Written) : Cents := (w.premiums.map (·.2)).sum

/-- The vendor's proceeds of the underlying property on exercise ((5)(b): all the premiums together). -/
def Written.proceeds (w : Written) : Cents :=
  match w.exercisedAt with
  | some p => callProceeds p w.total
  | none => 0

theorem treasury_no_grant (p : Cents) : grantGain .corporateTreasury p = 0 ∧ grantGain .trustTreasury p = 0 :=
  ⟨rfl, rfl⟩

theorem armsLength_expiry (p : Cents) : expiryGain .corporateTreasury {} p = 0 := by
  simp [expiryGain]

theorem call_ge (price prem : Cents) : price ≤ callProceeds price prem := Nat.le_add_right _ _

theorem put_le (price prem : Cents) : putCost price prem ≤ price := Nat.sub_le _ _

theorem initial_le (i p : Cents) (a b : Bool) : initialYearIncome i p a b ≤ i := by
  unfold initialYearIncome; split
  · exact Nat.sub_le _ _
  · exact Nat.le_refl _

theorem adjusted_same (c r : Cents) (h : r ≤ c) : adjustedBase c r = c := by
  simp only [adjustedBase, specifiedAdjustments]
  exact Nat.sub_add_cancel h

def explain (w : Written) : Finding :=
  ⟨w.exercisedAt.isSome,
    [⟨match w.exercisedAt with
      | some _ => s!"The option was exercised: the premiums are added to the proceeds, {formatCents w.proceeds}."
      | none => s!"The premiums of {formatCents w.total} are gains in the years granted.", "ITA 49(1), (3), (5)"⟩], []⟩

end Canteen.ITA.Options
