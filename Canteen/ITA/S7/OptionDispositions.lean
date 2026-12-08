import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Employee stock options disposed of, passed to non-arm's length persons, or held at death: 7(1)(b) to (e)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-7-1-b-e.txt`):

**7(1)(b)** An employee who disposes of option rights to an arm's length person is deemed to receive, because of
employment, in the year of the disposition, the value of the consideration less what it paid for the rights. **(c)**
Where the rights have passed, through non-arm's length transactions, to a person who acquires the securities, the
employee receives the securities' value when acquired less what that person pays for them and what the employee paid
for the rights, in the year acquired; if the employee had died by then, the acquirer receives it as employment income
of its own, from the country where the employee mainly worked. **(d)** Where the rights have so passed to a person who
disposes of them to an arm's length person, the employee receives the consideration less what it paid for the rights,
in the year of that disposition (the disposer, if the employee had died). **(e)** On the employee's death holding
rights, it receives their value immediately after death less what it paid for them, in the year of death, and (b) to
(d) do not apply.

Values, consideration, amounts paid and the relationships are given.
-/

namespace Canteen.ITA.OptionDispositions

open Canteen

inductive Recipient where
  | employee
  /-- The person who acquired the securities or disposed of the rights, the employee having died. -/
  | successor
  deriving Repr, DecidableEq, Inhabited

inductive Event where
  /-- (b): the employee disposes of the rights to an arm's length person for the consideration. -/
  | employeeDisposes (consideration : Cents)
  /-- (c): a non-arm's length transferee acquires the securities. -/
  | transfereeAcquires (value paid : Cents) (employeeDead : Bool)
  /-- (d): a non-arm's length transferee disposes of the rights to an arm's length person. -/
  | transfereeDisposes (consideration : Cents) (employeeDead : Bool)
  /-- (e): the employee dies holding the rights, worth the value immediately after. -/
  | death (value : Cents)
  deriving Repr, DecidableEq, Inhabited

/-- The deemed employment benefit, given what the employee paid for the rights. -/
def benefit (optionCost : Cents) : Event → Cents
  | .employeeDisposes c => c - optionCost
  | .transfereeAcquires v p _ => v - (p + optionCost)
  | .transfereeDisposes c _ => c - optionCost
  | .death v => v - optionCost

/-- Who is taxed on it. -/
def recipient : Event → Recipient
  | .transfereeAcquires _ _ true => .successor
  | .transfereeDisposes _ true => .successor
  | _ => .employee

theorem benefit_le_value (o v p : Cents) (d : Bool) : benefit o (.transfereeAcquires v p d) ≤ v := Nat.sub_le _ _

theorem death_employee (v : Cents) : recipient (.death v) = .employee := rfl

def explain (o : Cents) (e : Event) : Finding :=
  let who := if recipient e == .employee then "employee" else "successor"
  ⟨decide (0 < benefit o e),
    [⟨s!"Employment benefit of {formatCents (benefit o e)}, taxed to the {who}.", "ITA 7(1)(b) to (e)"⟩], []⟩

end Canteen.ITA.OptionDispositions
