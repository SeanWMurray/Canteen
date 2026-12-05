import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# 135(1.1), (4), (6) and (8): non-arm's-length customers, the patronage definitions, gross payments and marketing
boards

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-135-1.1-4-6-8.txt`):

**135(1.1)** Payments to a non-arm's-length customer are deductible only by a 136(2) cooperative or a credit union, or
if prescribed. **(4)** An *allocation in proportion to patronage* is an amount credited to a customer of the year,
entitling it to payment, at a rate tied to the quantity, quality or value of its business (with differences by class or
grade), (a) credited within the year or 12 months after at the same rate as to all other member customers (or all
customers), and (b) whose prospect was held out. *Income attributable to business done with members* is income (before
this deduction) times members' share of the value of business with all customers. A *member* has full voting rights in
the taxpayer or its parent. A *payment* includes (a) shares or certificates of indebtedness, if the taxpayer (or parent)
spent as much redeeming earlier ones in the year or 12 months after, (b) amounts applied to a member's liability (loans
to the taxpayer, shares) under by-law, statute or the member's request, and (c) 56(2) transfers. *Consumer goods or
services* are those whose cost was not deductible. **(6)** A payment is its amount before the (3) withholding. **(8)**
Goods a member sold to a marketing board that sold the same quantity and grade to the taxpayer, credited on that
quantity, are treated as sold by the member to the taxpayer.

Amounts, values, rates and the facts are given.
-/

namespace Canteen.ITA.PatronageRules

/-- (1.1): a payment to a non-arm's-length customer counts. -/
def nonArmsCounts (cooperativeOrCreditUnion prescribed : Bool) : Bool := cooperativeOrCreditUnion || prescribed

/-! ## Allocations, (4) -/

structure Credit where
  /-- The customer's business, by value (or quantity). -/
  business : Cents
  credited : Cents
  /-- Credited within the year or the 12 months after. -/
  inTime : Bool := true
  member : Bool := true
  deriving Repr, DecidableEq

/-- (4)(a)(ii): the same rate to all (members, or all customers): credited × other's business = other's credited ×
business, for every pair in the class. -/
def sameRate (cs : List Credit) : Bool :=
  cs.all fun a => cs.all fun b => a.credited * b.business == b.credited * a.business

/-- (4): each credit is an allocation in proportion to patronage. -/
def allocations (cs : List Credit) (heldOut : Bool) : Bool := heldOut && sameRate cs && cs.all (·.inTime)

/-- (4) "income of the taxpayer attributable to business done with members". -/
def memberIncome (income memberValue totalValue : Cents) : Cents :=
  if totalValue = 0 then 0 else income * min memberValue totalValue / totalValue

theorem memberIncome_le (i m t : Cents) : memberIncome i m t ≤ i := by
  unfold memberIncome; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm (t : Nat)]; exact Nat.mul_le_mul_left _ (Nat.min_le_right _ _))

/-! ## Payments, (4), (6) -/

inductive Form where
  | cash
  /-- (a): shares or certificates, with redemptions of earlier issues in the year or 12 months after. -/
  | paper (redeemed : Cents)
  /-- (b): applied to the member's liability under by-law, statute or request. -/
  | appliedToLiability (authorized : Bool)
  /-- (c): a 56(2) transfer. -/
  | transfer
  deriving Repr, DecidableEq

/-- The part of an amount that is a payment. -/
def paid (amount : Cents) : Form → Cents
  | .cash | .transfer => amount
  | .paper r => min amount r
  | .appliedToLiability a => if a then amount else 0

/-- (6): the payment is the gross amount before 15% withholding. -/
def gross (net withheld : Cents) : Cents := net + withheld

/-! ## Marketing boards, (8) -/

/-- (8): the quantity treated as the member's sale to the taxpayer. -/
def throughBoard (memberToBoard boardToTaxpayer creditedOn : Nat) : Nat := min (min memberToBoard boardToTaxpayer) creditedOn

def explain (cs : List Credit) (heldOut : Bool) : Finding :=
  ⟨allocations cs heldOut,
    [⟨s!"Held out: {heldOut}; same rate: {sameRate cs}; all in time: {cs.all (·.inTime)}.", "ITA 135(4)"⟩], []⟩

end Canteen.ITA.PatronageRules
