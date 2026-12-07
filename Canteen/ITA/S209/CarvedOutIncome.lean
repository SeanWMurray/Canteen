import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer

/-!
# Part XII.1: tax on carved-out income: 209

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-209.txt`):

**209(1) "carved-out property"** (a) A Canadian resource property whose payments are (substantially) capped at a
maximum or a stated quantity of production, or whose income interest is expected to last less than 10 years (or, from a
*head lease*, the rest of its term if shorter), or to be substantially reduced within that time, or that another may
acquire under an arrangement one of whose main reasons is to reduce or postpone this tax; or (b) an interest in a
partnership or trust holding a Canadian resource property, one of whose main reasons is the same. Not: (c) an interest
earned solely by undertaking to incur exploration or development expense (and equipment), (c.1) the interest retained
by the farmor, (d) property taken solely as consideration for selling a resource property, (e) property retained or
reserved on a disposition, (f) property acquired from a non-arm's length person who acquired it under a pre-July 20,
1985 agreement or in those circumstances, (in (d) to (f), absent a tax-avoidance main reason), (f.1) for an exempt
person, property unrelated to taxable persons' property, or (g) prescribed property. A *head lease* is a Crown grant, or
a private one for at least 10 years, of resource rights (with renewals in its term).

**"carved-out income"** The income attributable to the property (without section 20, Subdivision E and section 104
deductions), less the 66.4(2) deduction attributable to it and, for oil sands or oil shale, the 66.2(2) deduction
attributable to its cost. **(2)** The tax is 45% of the carved-out incomes. **(3), (4)** A return by the Part I due date,
and monthly instalments of a twelfth. **(6)** A partnership is a person, its fiscal period its year.

Amounts, periods and the facts are given.
-/

namespace Canteen.ITA.CarvedOutIncome

open Canteen

/-! ## Carved-out property, (1) -/

inductive Exclusion where
  /-- (c), (c.1): an earned interest, or the farmor's retained interest. -/
  | farmIn | farmorRetained
  /-- (d), (e), (f): sale consideration, a retained interest, or acquired from a non-arm's length person. -/
  | saleConsideration | retained | nonArmsLength
  /-- (f.1), (g). -/
  | exemptPerson | prescribed
  deriving Repr, DecidableEq, Inhabited

structure Property where
  /-- (a): a Canadian resource property; (b): an interest in a partnership or trust holding one. -/
  resourceProperty : Bool := true
  flowThroughInterest : Bool := false
  /-- (a)(i): payments (substantially) limited to a maximum or a stated quantity of production. -/
  capped : Bool := false
  /-- (a)(ii), (iii): the expected life of the income interest, or until its substantial reduction, in months; and
  whether it derives from a head lease, with the remaining term in months. -/
  expectedMonths : Option Nat := none
  reducedWithinMonths : Option Nat := none
  fromHeadLease : Bool := false
  headLeaseRemainingMonths : Nat := 0
  /-- (a)(iv), (b): one of the main reasons for the arrangement or interest is to reduce or postpone this tax. -/
  avoidance : Answer := .fact false
  exclusion : Option Exclusion := none
  deriving Repr, DecidableEq, Inhabited

/-- (a)(ii), (iii): the 10-year horizon (or a head lease's remaining term if shorter). -/
def Property.horizon (p : Property) : Nat := if p.fromHeadLease then min 120 p.headLeaseRemainingMonths else 120

def Property.shortLived (p : Property) : Bool :=
  (match p.expectedMonths with | some m => decide (m < p.horizon) | none => false)
    || (match p.reducedWithinMonths with | some m => decide (m < p.horizon) | none => false)

/-- (d), (e), (f): the exclusion is lost to a tax-avoidance main reason. -/
def Exclusion.survives (avoidance : Bool) : Exclusion → Bool
  | .saleConsideration | .retained | .nonArmsLength => !avoidance
  | _ => true

/-- "carved-out property". -/
def Property.carvedOut (p : Property) : Bool :=
  let within := (p.resourceProperty && (p.capped || p.shortLived || p.avoidance.value))
    || (p.flowThroughInterest && p.avoidance.value)
  let excluded := match p.exclusion with | some e => e.survives p.avoidance.value | none => false
  within && !excluded

/-- "head lease": a Crown grant, or a private one for at least 10 years (renewals counted). -/
def headLease (crown : Bool) (termMonths : Nat) : Bool := crown || decide (120 ≤ termMonths)

/-! ## Carved-out income and the tax, (1), (2) -/

structure Income where
  /-- Income attributable to the property without section 20, Subdivision E and section 104 deductions. -/
  gross : Cents
  /-- The 66.4(2) deduction attributable to it, and (oil sands, oil shale) the 66.2(2) deduction on its cost. -/
  cope : Cents := 0
  cdeOnCost : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Income.carvedOut (i : Income) : Cents := i.gross - (i.cope + i.cdeOnCost)

/-- (2): 45% of the carved-out incomes from carved-out properties. -/
def tax (ps : List (Property × Income)) : Cents :=
  45 * ((ps.filter (·.1.carvedOut)).map (·.2.carvedOut)).sum / 100

/-- (4): the monthly instalment and the balance. -/
def instalments (t : Cents) : Cents × Cents := (t / 12, t - 12 * (t / 12))

private theorem nat_pct (x : Nat) : 45 * x / 100 ≤ x := Nat.div_le_of_le_mul (by omega)

theorem tax_le (ps : List (Property × Income)) : tax ps ≤ ((ps.filter (·.1.carvedOut)).map (·.2.carvedOut)).sum :=
  nat_pct _

private theorem nat_instal (t : Nat) : 12 * (t / 12) + (t - 12 * (t / 12)) = t := by omega

theorem instalments_whole (t : Cents) : 12 * (instalments t).1 + (instalments t).2 = t := nat_instal t

def explain (ps : List (Property × Income)) : Finding :=
  ⟨decide (0 < tax ps), [⟨s!"Part XII.1 tax: {formatCents (tax ps)}.", "ITA 209(2)"⟩],
    ps.foldl (fun acc x => mergeIds acc x.1.avoidance.judgments) []⟩

end Canteen.ITA.CarvedOutIncome
