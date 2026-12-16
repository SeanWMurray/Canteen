import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S66.ResourcePools

/-!
# Accelerated and reaccelerated Canadian development and oil and gas property expenses: 66.2(5), 66.4(5)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-66.2-5-66.4-5-accelerated.txt`):

**66.2(5) "accelerated Canadian development expense"** is a cost incurred in a year that (a) is a Canadian development
expense when incurred, other than (i) one the taxpayer has as a successor (66.7(4)) or (ii) the cost of a Canadian
resource property acquired (by it or a partnership of which it is a member) from a non-arm's length person or
partnership, (b) is incurred after November 20, 2018 and before 2025, and (c) if deemed incurred by 66(12.63)(a), was
renounced under an agreement entered into after November 20, 2018. **"reaccelerated Canadian development expense"**
is the same for costs incurred after 2024 and before 2034 (other than those deemed incurred on December 31, 2033 by
66(12.66)), renounced under an agreement entered into after 2024. **66.4(5)** "accelerated" and "reaccelerated Canadian
oil and gas property expense" are the same for Canadian oil and gas property expenses (successors under 66.7(5)),
without the renunciation and 66(12.66) conditions.

`ResourcePools` takes each year's accelerated and reaccelerated expenses as pairs split at the date the bonus rate
halves (66.2(2)(d), (e), 66.4(2)(c), (d)): before 2024 and after 2023 for accelerated expenses, before 2030 and after
2029 for reaccelerated ones. This classifies each expense and builds the pairs.
-/

namespace Canteen.ITA.AcceleratedExpenses

open Canteen

inductive Pool where
  | development
  | oilAndGas
  deriving Repr, DecidableEq, Inhabited

structure Expense where
  description : String := ""
  pool : Pool
  amount : Cents
  incurred : Date
  /-- (a)(i): an expense the taxpayer has as a successor (66.7(4), (5)). -/
  successor : Bool := false
  /-- (a)(ii): the cost of a Canadian resource property acquired from a non-arm's length person or partnership. -/
  nonArmsLengthProperty : Bool := false
  /-- (c): for an expense deemed incurred by 66(12.63)(a), the date of the renunciation agreement. -/
  renunciationAgreement : Option Date := none
  /-- Deemed incurred on December 31, 2033 by 66(12.66). -/
  lookBack : Bool := false
  deriving Repr, DecidableEq, Inhabited

def before (d : Date) (y m dd : Nat) : Bool := d.toDays < (⟨y, m, dd⟩ : Date).toDays

def Expense.base (e : Expense) : Bool := !e.successor && !e.nonArmsLengthProperty

/-- (c): renounced under an agreement entered into on or after the given date (development expenses only). -/
def Expense.agreementFrom (e : Expense) (y m d : Nat) : Bool :=
  e.pool == .oilAndGas || (e.renunciationAgreement.map (fun a => !before a y m d)).getD true

def Expense.accelerated (e : Expense) : Bool :=
  e.base && !before e.incurred 2018 11 21 && before e.incurred 2025 1 1 && e.agreementFrom 2018 11 21

def Expense.reaccelerated (e : Expense) : Bool :=
  e.base && !before e.incurred 2025 1 1 && before e.incurred 2034 1 1 &&
    !(e.pool == .development && e.lookBack) && e.agreementFrom 2025 1 1

/-- The pair: expenses incurred before the cutoff year, and from it on. -/
def pair (es : List Expense) (keep : Expense → Bool) (cutoff : Nat) : Cents × Cents :=
  let k := es.filter keep
  ((k.filter (fun e => before e.incurred cutoff 1 1)).map (·.amount) |>.sum,
   (k.filter (fun e => !before e.incurred cutoff 1 1)).map (·.amount) |>.sum)

def acceleratedPair (es : List Expense) (p : Pool) : Cents × Cents :=
  pair es (fun e => e.pool == p && e.accelerated) 2024

def reacceleratedPair (es : List Expense) (p : Pool) : Cents × Cents :=
  pair es (fun e => e.pool == p && e.reaccelerated) 2030

/-- Sets the pairs in `ResourcePools` from the year's expenses. -/
def apply (es : List Expense) (f : ResourcePools.Facts) : ResourcePools.Facts :=
  { f with
    development := { f.development with accelerated := acceleratedPair es .development,
                                        reaccelerated := reacceleratedPair es .development }
    oilAndGas := { f.oilAndGas with accelerated := acceleratedPair es .oilAndGas,
                                    reaccelerated := reacceleratedPair es .oilAndGas } }

/-! ## Truths -/

theorem successor_neither (e : Expense) (h : e.successor = true) :
    e.accelerated = false ∧ e.reaccelerated = false := by
  simp [Expense.accelerated, Expense.reaccelerated, Expense.base, h]

theorem not_both (e : Expense) : !(e.accelerated && e.reaccelerated) = true := by
  cases h1 : before e.incurred 2025 1 1 <;> simp [Expense.accelerated, Expense.reaccelerated, h1]

def explain (e : Expense) : Finding :=
  let kind := if e.accelerated then "accelerated" else if e.reaccelerated then "reaccelerated" else "neither"
  ⟨e.accelerated || e.reaccelerated, [⟨s!"{formatCents e.amount} incurred {e.incurred}: {kind}.",
    "ITA 66.2(5), 66.4(5)"⟩], []⟩

end Canteen.ITA.AcceleratedExpenses
