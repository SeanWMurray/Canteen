import Canteen.ITA.S80.DebtForgiveness

/-!
# Section 80.01: deemed settlements (amalgamations, winding-ups, debt parking, statute-barred debts)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-80.01.txt`):

**80.01(2)(b)** A person has a significant interest in a corporation if it owns shares with 25% or more of the votes or
of the value of all the shares (counting shares of persons not at arm's length with it). **"specified cost"**: the
adjusted cost base of an obligation that is capital property, otherwise its cost amount.

**80.01(3)** A debt between two corporations settled on their amalgamation is settled just before it, by a payment
equal to the creditor's cost amount (without 248(1) "cost amount" (e)), with unpaid interest it included in income and
did not deduct as a bad debt. **(4)** On an 88(1) winding-up, a debt between the subsidiary and the parent settled for
less than its principal and less than the holder's cost amount is, if the parent elects, settled by a payment equal to
that cost amount (with the interest); and it is settled just before the distribution. **(5)** The same, without an
election, for a distress preferred share, at its adjusted cost base. **(5.1)** The same for a SIFT wind-up.

**80.01(6), (7)** A debt is parked when it is a specified obligation (one held at some earlier time by an arm's length
person without a significant interest, acquired from an unrelated person, or reacquired under 50(1)) held by a person
not at arm's length with the debtor (or, for a corporation, with a significant interest in it). **(8)** A commercial
debt that becomes parked when the holder's specified cost is less than 80% of its principal is settled then, for the
debtor, as if paid at the specified cost. **(9)** A commercial debt owed to an unrelated person that becomes
unenforceable because of a limitation period is settled then. **(10)** A later payment on a debt settled under (8) or
(9), not part of a plan, gives the debtor a deduction of 0.5(A − B) − C: A the payment, B the principal not yet
forgiven or paid, C 61.3 deductions and certain exempt or non-resident inclusions (less amounts already set off).
**(11)** Foreign exchange gains and losses on the settlement are left to the general rules.

The facts (holdings, percentages, cost amounts, elections, the limitation period) are given; each deemed settlement
gives the payment section 80 starts from (`DebtForgiveness`). (5.1) is in `ForgivenessRemnants`.
-/

namespace Canteen.ITA.DeemedSettlements

/-- 80.01(2)(b): significant interest, from the percentages (in basis points) of votes and value owned, counting
non-arm's length persons' shares. -/
def significantInterest (votesBp valueBp : Nat) : Bool := decide (2500 ≤ votesBp) || decide (2500 ≤ valueBp)

/-- 80.01(3), (4)(c): the payment deemed made: the holder's cost amount (without (e)) with unpaid interest included in
its income and not deducted as a bad debt. -/
def deemedPayment (costAmount unpaidInterest : Cents) : Cents := costAmount + unpaidInterest

/-- 80.01(3): a debt settled on an amalgamation of debtor and creditor. -/
def onAmalgamation (base : DebtForgiveness.Facts) (creditorCost unpaidInterest : Cents) : DebtForgiveness.Facts :=
  { base with paid := deemedPayment creditorCost unpaidInterest }

/-- 80.01(4): a debt between parent and subsidiary settled on an 88(1) winding-up; the parent's election applies where
the payment is less than the holder's cost amount. -/
def onWindingUp (base : DebtForgiveness.Facts) (holderCost unpaidInterest : Cents) (elected : Bool) : DebtForgiveness.Facts :=
  if elected && base.paid < holderCost then { base with paid := deemedPayment holderCost unpaidInterest } else base

/-- 80.01(5): a distress preferred share settled on the winding-up, at its adjusted cost base where more than paid. -/
def preferredOnWindingUp (base : DebtForgiveness.Facts) (acb : Cents) : DebtForgiveness.Facts :=
  if base.paid < acb then { base with paid := acb } else base

/-- 80.01(6), (7): the holding of an obligation. -/
structure Holding where
  principal : Cents
  /-- "specified cost": the holder's adjusted cost base (or cost amount). -/
  specifiedCost : Cents
  /-- (6)(a)(i): held at some earlier time (since it last became parked) by an arm's length person without a
  significant interest; (ii) acquired from an unrelated person; (b) reacquired under 50(1). -/
  everArmsLength : Bool := false
  acquiredFromUnrelated : Bool := false
  reacquired : Bool := false
  /-- (7)(a)(ii): the holder does not deal at arm's length with the debtor, or (for a corporation, acquired after
  July 12, 1994) has a significant interest in it. -/
  holderNotArmsLength : Bool := false
  holderSignificant : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 80.01(6): a specified obligation. -/
def Holding.specified (h : Holding) : Bool := h.everArmsLength || h.acquiredFromUnrelated || h.reacquired

/-- 80.01(7): a parked obligation. -/
def Holding.parked (h : Holding) : Bool := h.specified && (h.holderNotArmsLength || h.holderSignificant)

/-- 80.01(8): parked at a specified cost under 80% of principal: settled. -/
def Holding.settles (h : Holding) : Bool := h.parked && decide (5 * h.specifiedCost < 4 * h.principal)

/-- 80.01(8)(b): the debtor's settlement, as if it paid the specified cost. -/
def Holding.settlement (h : Holding) (base : DebtForgiveness.Facts) : Option DebtForgiveness.Facts :=
  if h.settles then some { base with principal := h.principal, paid := h.specifiedCost } else none

/-- 80.01(9): a commercial debt owed to an unrelated person becomes statute-barred: settled, nothing paid. -/
def statuteBarred (base : DebtForgiveness.Facts) (relatedCreditor : Bool) : Option DebtForgiveness.Facts :=
  if relatedCreditor then none else some { base with paid := 0 }

/-- 80.01(10): a later payment on a debt settled under (8) or (9). -/
structure LaterPayment where
  /-- A: the payment. -/
  payment : Cents
  /-- B: the principal, and the forgiven amounts and payments since the deemed settlement. -/
  principal : Cents
  forgivenSince : Cents
  paidSince : Cents := 0
  /-- C: 61.3 deductions and exempt or non-resident 80(13) inclusions, less 37(1)(f.1) and earlier reductions. -/
  c : Cents := 0
  /-- One of the reasons for the parking or the limitation was to have (10) apply. Often a judgment call. -/
  planned : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 80.01(10) B: the principal not yet forgiven or paid. -/
def LaterPayment.b (p : LaterPayment) : Cents := p.principal - (p.forgivenSince + p.paidSince)

/-- 80.01(10): the deduction, 0.5(A − B) − C. -/
def LaterPayment.deduction (p : LaterPayment) : Cents := if p.planned then 0 else (p.payment - p.b) / 2 - p.c

/-! ## Truths -/

/-- 80.01(8): a debt bought at 80% or more of its principal is not settled by parking. -/
theorem eighty_percent (h : Holding) (hc : 4 * h.principal ≤ 5 * h.specifiedCost) : h.settles = false := by
  simp [Holding.settles, Nat.not_lt.mpr hc]

/-- 80.01(8): a debt never held at arm's length is never parked. -/
theorem never_specified (h : Holding) (h1 : h.everArmsLength = false) (h2 : h.acquiredFromUnrelated = false)
    (h3 : h.reacquired = false) : h.parked = false := by
  simp [Holding.parked, Holding.specified, h1, h2, h3]

/-- 80.01(8): the forgiven amount on parking is the principal (or issue price) less the specified cost. -/
theorem parking_forgiven (h : Holding) (base : DebtForgiveness.Facts) (hs : h.settles = true) (hc : base.commercial = true)
    (hb : base.bankrupt = false) (ho : base.otherB = 0) :
    (h.settlement base).map DebtForgiveness.forgiven = some (min base.issuedFor h.principal - h.specifiedCost) := by
  simp [Holding.settlement, hs, DebtForgiveness.forgiven, hc, hb, ho]

/-- 80.01(10): never more than half the payment. -/
theorem later_le (p : LaterPayment) : p.deduction ≤ p.payment / 2 := by
  unfold LaterPayment.deduction; split
  · exact Nat.zero_le _
  · exact Nat.le_trans (Nat.sub_le _ _) (Nat.div_le_div_right (Nat.sub_le _ _))

end Canteen.ITA.DeemedSettlements
