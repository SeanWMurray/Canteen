import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# A non-resident parent's Canadian-dollar borrowing on-lent to its Canadian lending subsidiary: 218

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-218.txt`):

**218(1)** Where a non-resident corporation owes a Canadian resident (or a non-resident insurer carrying on business in
Canada) interest payable in Canadian currency, and has lent the money (or part) to a wholly owned Canadian subsidiary
whose principal business is making loans, at the same rate, the parent is deemed to have borrowed it as the
subsidiary's agent, and the interest the subsidiary pays the parent that the parent pays on is deemed paid by the
subsidiary directly to the creditor. **(2)** A loan to a wholly owned Canadian subsidiary that is not a lender, on-lent
to its own wholly owned Canadian lending subsidiary, counts as a loan to a lending subsidiary. **(3), (4)** Only if the
parent and creditor file a joint election, which does not reach interest paid more than 12 months before it was filed.

Ownership, business and rates are given; the election's lag is given in days, 12 months taken as 365 days.
-/

namespace Canteen.ITA.ParentLendingSubsidiary

open Canteen

inductive Route where
  /-- (1)(b): straight to a wholly owned Canadian subsidiary whose principal business is lending. -/
  | direct
  /-- (2): through a wholly owned Canadian non-lending subsidiary to its wholly owned Canadian lending subsidiary. -/
  | throughHolding
  | other
  deriving Repr, DecidableEq, Inhabited

structure Arrangement where
  /-- (1)(a): owed to a Canadian resident or a non-resident insurer carrying on business in Canada, in Canadian dollars. -/
  qualifyingCreditor : Bool := true
  canadianCurrency : Bool := true
  route : Route := .direct
  sameRate : Bool := true
  /-- (3), (4): days from the interest payment to the filing of the election, if filed (negative: paid after filing). -/
  electionLag : Option Int := none
  deriving Repr, DecidableEq, Inhabited

def Arrangement.elected (a : Arrangement) : Bool :=
  match a.electionLag with
  | some d => decide (d ≤ 365)
  | none => false

def Arrangement.applies (a : Arrangement) : Bool :=
  a.qualifyingCreditor && a.canadianCurrency && a.route != .other && a.sameRate && a.elected

/-- Who is treated as paying the interest to whom: the subsidiary straight to the creditor, or as it happened. -/
def Arrangement.payer (a : Arrangement) : String := if a.applies then "subsidiary to creditor" else "subsidiary to parent"

/-- The interest the subsidiary is treated as paying a non-resident (the parent), for Part XIII. -/
def Arrangement.paidToNonResident (a : Arrangement) (passedOn : Cents) : Cents := if a.applies then 0 else passedOn

theorem needs_election (a : Arrangement) (h : a.electionLag = none) : a.applies = false := by
  simp [Arrangement.applies, Arrangement.elected, h]

theorem other_route (a : Arrangement) (h : a.route = .other) : a.applies = false := by
  simp [Arrangement.applies, h]

def explain (a : Arrangement) : Finding :=
  ⟨a.applies, [⟨s!"Interest treated as paid {a.payer}.", "ITA 218(1) to (4)"⟩], []⟩

end Canteen.ITA.ParentLendingSubsidiary
