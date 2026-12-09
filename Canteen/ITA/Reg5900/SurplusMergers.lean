import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.Reg5900.SurplusAccounts
import Canteen.ITA.Reg5900.SurplusEntitlement

/-!
# Surplus on foreign mergers and Canadian amalgamations, and cost base added when an exempt deficit is pushed down:
# Regulation 5905(3), (5.1), (7.5) to (7.7)

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-5905-3-5.1-7.5-7.7.txt`):

**5905(3)** When a foreign affiliate is formed by a foreign merger, (a) its opening exempt, hybrid and taxable surplus
are the excess of the predecessors' surpluses over their deficits (or its opening deficit the reverse), and its opening
hybrid underlying tax and underlying foreign tax are the predecessors' totals, (b) each predecessor's amounts taken as
A × B / C: B the corporation's surplus entitlement percentage in the predecessor just before, C what its percentage in
the merged affiliate would be after if its net surplus were the predecessors' total (taking 5902(1)(b) and 5907(8) into
account); and (c) for any other affiliate in which a predecessor had an equity percentage, there is deemed to be an
acquisition or disposition of its shares for 5905(1).

**(5.1)** When shares of an affiliate of a predecessor become the new corporation's on an 87(1) amalgamation, the
opening accounts in respect of the new corporation of that affiliate and of each affiliate in which it has an equity
percentage are the same nets and totals of its accounts in respect of each predecessor, each taken as A × B / C: B the
predecessor's surplus entitlement percentage before, C the new corporation's after.

**(7.5), (7.6)** Where (7.2) applies, and the deficit affiliate or another affiliate in which it has an equity
percentage (the direct holder) has a direct equity percentage in an affiliate (the subject affiliate) that is the
acquired affiliate or has an equity percentage in it, then, subject to 5908(11)(c), for 92(1.1)(a) there is added on and
after the adjustment time (a) to the direct holder's cost base of each share of the subject affiliate, the (7.2)(a)
amount times the direct holder's surplus entitlement percentage in the acquired affiliate (as if resident and holding
only the share), and (b) to a subordinate affiliate's cost base of each share of the acquired affiliate, the same amount
times its percentage on the same footing. **(7.7)** For 93(3)(c), when 92(1.1) adds an adjustment amount to the cost
base of a share of an affiliate, the prescribed amount is the adjustment amount where 92(1.1)(a) applies, and the
5908(12) amount where (b) applies.

The accounts are `SurplusAccounts.Accounts` (deficits negative), rescaled by `SurplusEntitlement.reprorate`; surplus
entitlement percentages are in parts per million and are given. Proportions are rounded down.
-/

namespace Canteen.ITA.SurplusMergers

open Canteen
open Canteen.ITA.SurplusAccounts (Accounts)
open Canteen.ITA.SurplusEntitlement (reprorate)

def ppm : Nat := 1000000

/-- A predecessor's (or, for (5.1), an affiliate's in respect of a predecessor) accounts and the percentages B and C. -/
structure Part where
  accounts : Accounts
  sepBefore : Nat
  sepAfter : Nat
  deriving Repr, DecidableEq, Inhabited

/-- (3)(b), (5.1)(b): A × B / C. -/
def Part.rescaled (p : Part) : Accounts := reprorate p.accounts p.sepBefore p.sepAfter

def Accounts.add (a b : Accounts) : Accounts :=
  { exempt := a.exempt + b.exempt, taxable := a.taxable + b.taxable, hybrid := a.hybrid + b.hybrid,
    taxableUft := a.taxableUft + b.taxableUft, hybridUft := a.hybridUft + b.hybridUft }

/-- (3)(a), (5.1)(a): surpluses net of deficits, and the taxes totalled. A signed sum gives the surplus or the
deficit. -/
def opening (parts : List Part) : Accounts := parts.foldl (fun acc p => Accounts.add acc p.rescaled) {}

/-- (3)(c): the other affiliates in which a predecessor had an equity percentage have a deemed acquisition or
disposition for 5905(1). -/
def deemedTrade (predecessorHoldsEquity : Bool) : Bool := predecessorHoldsEquity

/-! ## Cost base added, (7.5) to (7.7) -/

/-- A share of the subject affiliate held by the direct holder, or of the acquired affiliate held by a subordinate
affiliate, with the holder's surplus entitlement percentage in the acquired affiliate as if resident and holding only
that share. -/
structure Share where
  holder : String := ""
  sepIfOnly : Nat
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- (7.5)(a): (7.2) applies; (b), (c): the direct holder's subject affiliate is the acquired affiliate or has an
  equity percentage in it. -/
  pushDownApplies : Bool
  subjectLinked : Bool := true
  /-- The (7.2)(a) amount. -/
  reduction : Cents
  /-- (7.6)(a) shares of the subject affiliate, and (b) shares of the acquired affiliate held by subordinates. -/
  directShares : List Share := []
  subordinateShares : List Share := []
  /-- 5908(11)(c) overrides, where an affiliate is held through a partnership. -/
  overridden : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Facts.applies (f : Facts) : Bool := f.pushDownApplies && f.subjectLinked && !f.overridden

def addition (amount : Cents) (s : Share) : Cents := amount * s.sepIfOnly / ppm

/-- (7.6)(a), (b): the additions to each share's cost base. -/
def Facts.directAdditions (f : Facts) : List Cents :=
  if f.applies then f.directShares.map (addition f.reduction) else f.directShares.map (fun _ => 0)

def Facts.subordinateAdditions (f : Facts) : List Cents :=
  if f.applies then f.subordinateShares.map (addition f.reduction) else f.subordinateShares.map (fun _ => 0)

/-- Which paragraph of 92(1.1) adds the amount. -/
inductive Paragraph where
  | a
  | b
  deriving Repr, DecidableEq, Inhabited

/-- (7.7): the 93(3)(c) prescribed amount. -/
def prescribedAmount (p : Paragraph) (adjustment s5908_12 : Cents) : Cents :=
  match p with
  | .a => adjustment
  | .b => s5908_12

/-! ## Truths -/

theorem single_same_percentage (a : Accounts) (s : Nat) (h : s ≠ 0) :
    (opening [⟨a, s, s⟩]).exempt = a.exempt := by
  simp [opening, Part.rescaled, reprorate, Canteen.ITA.SurplusEntitlement.scale, h, Accounts.add]

theorem addition_le (amount : Cents) (s : Share) (h : s.sepIfOnly ≤ ppm) : addition amount s ≤ amount := by
  unfold addition
  exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm ppm amount]; exact Nat.mul_le_mul_left _ h)

theorem not_applies_nil (f : Facts) (h : f.applies = false) : f.directAdditions.sum = 0 := by
  simp only [Facts.directAdditions, h]
  induction f.directShares <;> simp_all

theorem prescribed_a (x y : Cents) : prescribedAmount .a x y = x := rfl

def explain (parts : List Part) : Finding :=
  let o := opening parts
  ⟨decide (0 ≤ o.exempt),
    [⟨s!"Opening exempt surplus {o.exempt}, taxable surplus {o.taxable}, hybrid surplus {o.hybrid} (cents; " ++
      "negative is a deficit).", "ITR 5905(3)(a), (b); 5905(5.1)"⟩], []⟩

end Canteen.ITA.SurplusMergers
