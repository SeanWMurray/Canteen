import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Foreign affiliate shares held through partnerships: Regulation 5908

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-5908.txt`):

**5908(1)** For (2) to (7), 5902(2)(b) and 5905, each member of a partnership that owns (or is deemed to own) shares of
a class of an affiliate is deemed to own A × B / C of them: A the partnership's shares, B the fair market value of the
member's interest, C that of all members' interests. **(9)** A member of a partnership that is a member of another is
deemed a member of the other. **(2)** For (4) and 5905(1), (5) and (7.1), a change in the number of shares deemed owned
is a deemed disposition (fewer) or acquisition (more) of the difference; **(3)** a member of a partnership that owns
none is deemed to own none through it, and one that disposes of or acquires its entire interest owns none just after or
just before. **(4)** For 5905(5), where a Canadian corporation's disposition and a non-arm's length taxable Canadian
corporation's acquisition come from the same transaction or event, the corporation disposes to it of A × B shares: A the
shares disposed of, B the taxable Canadian corporation's share of the (2)(b) acquisitions, or one. **(5)** On an 87(1)
amalgamation the shares a predecessor is deemed to own through a partnership interest that passes to the new corporation
pass to it too.

**(6)** For 5905(5.2), the corporation's cost amount of each share the partnership owns is P × Q / R (the partnership's
cost amount, the shares deemed owned by the corporation, all the partnership's shares), and (b) the 92(5) gains it would
share are counted. **(7)** For 5905(5.4)(b), A × B: the tax-free surplus balance and the subsidiary's percentage as if
it owned only the shares deemed owned through the partnership.

**(8)** Where a partnership disposes of affiliate shares, (a) Part LIX's references to 93(1) include 93(1.2), (b) the
election is filed by the corporation's filing-due date for the year including the end of the partnership's fiscal period
(or the affiliate's year including it), and (c) the 93(1.2)(a)(ii) prescribed amount is the lesser of the affiliate's
taxable capital gain and A × B × C / D: A the 38(a) fraction, B the class's entitlement to the net surplus, C the
93(1.3) shares, D the issued shares of the class.

**(10)** For 95(2)(j), an affiliate's cost base of a partnership interest is its cost, (a) plus its earnings, FAPI,
exempt, taxable and hybrid earnings relating to the partnership's profits and gains, capital contributed (other than
gifts to related members), foreign tax refunded to the partnership and the (11)(b) amount, (b) less its losses relating
to the partnership's losses, distributions received and foreign tax paid by the partnership; (c) a reacquired interest
starts afresh. **(11)** Where a partnership owns an affiliate share and a member is a 5905(7.6) direct holder or
subordinate affiliate, (a) the partnership adds to the share's cost base the (7.2)(a) amount times its percentage as if
a Canadian corporation owning only the share, (b) each such member's interest takes its fair market value share of those
amounts, and (c) 5905(7.6) adds nothing to the member's own cost base. **(12)** For 5905(7.7)(b), A × B / C: the
adjustment amount times the affiliate's share of the partnership by fair market value. **(13), (14)** For 5907(2.9), the
(A) amount times the affiliate's share of the partnership's income or loss for the preceding year (if both are nil, as
if the income were $1,000,000).

Share counts, fair market values, surplus entitlement percentages (parts per million) and the amounts added and deducted
are given; the (8)(b) filing date is the corporation's filing-due date for the year identified. Proportions are rounded
down.
-/

namespace Canteen.ITA.AffiliatesThroughPartnerships

open Canteen

def ppm : Nat := 1000000

def share (a b c : Nat) : Nat := if c = 0 then 0 else a * b / c

/-! ## Deemed ownership, (1) to (5), (9) -/

/-- One partnership tier: the member's interest and all members' interests, at fair market value. -/
structure Tier where
  memberFmv : Cents
  allFmv : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (1), (9): the shares deemed owned through a chain of partnerships, from the one owning the shares up. -/
def deemedShares (shares : Nat) : List Tier → Nat
  | [] => shares
  | t :: ts => deemedShares (share shares t.memberFmv t.allFmv) ts

/-- (2), (3): the change in deemed ownership: shares deemed disposed of and deemed acquired. With no shares owned
through the partnership, or no interest held, the count is nil. -/
structure Change where
  before : Nat
  after : Nat
  deriving Repr, DecidableEq, Inhabited

def Change.disposed (c : Change) : Nat := c.before - c.after
def Change.acquired (c : Change) : Nat := c.after - c.before

/-- (4): the shares deemed disposed of to a non-arm's length taxable Canadian corporation. -/
def disposedToRelated (disposed : Nat) (tccAcquired : Option (Nat × Nat)) : Nat :=
  match tccAcquired with
  | some (c, d) => share disposed c d
  | none => disposed

/-! ## Cost amounts and the tax-free surplus balance, (6), (7) -/

/-- (6)(a): P × Q / R. -/
def costAmount (partnershipCost : Cents) (deemedOwned total : Nat) : Cents := share partnershipCost deemedOwned total

/-- (7): A × B. -/
def tfsbPart (tfsb : Cents) (sepIfOnly : Nat) : Cents := tfsb * sepIfOnly / ppm

/-! ## Dispositions by a partnership, (8) -/

structure Disposition where
  /-- (c)(i): the affiliate's taxable capital gain. -/
  taxableGain : Cents
  /-- A: the 38(a) fraction, as numerator and denominator. -/
  inclusionNum : Nat := 1
  inclusionDen : Nat := 2
  /-- B: what all the class's shares would receive on a payout of the net surplus. -/
  classEntitlement : Cents
  /-- C, D: the 93(1.3) shares and the issued shares of the class. -/
  electedShares : Nat
  issuedShares : Nat
  deriving Repr, DecidableEq, Inhabited

/-- (8)(c): the prescribed amount. -/
def Disposition.prescribed (d : Disposition) : Cents :=
  min d.taxableGain (share (share d.classEntitlement d.inclusionNum d.inclusionDen) d.electedShares d.issuedShares)

/-! ## Cost base of a partnership interest, (10), (11) -/

structure Interest where
  cost : Cents
  /-- (10)(a)(i) to (v): earnings, FAPI, exempt, taxable and hybrid earnings, contributions and refunds. -/
  additions : List Cents := []
  /-- (10)(b): losses, distributions and foreign tax paid by the partnership. -/
  deductions : List Cents := []
  /-- (10)(c): adjustments made before a reacquisition are dropped. -/
  reacquired : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (10): the prescribed adjusted cost base, with the (11)(b) amount added. -/
def Interest.acb (i : Interest) (fromEleven : Cents) : Cents :=
  if i.reacquired then i.cost + fromEleven
  else i.cost + i.additions.sum + fromEleven - i.deductions.sum

structure PushDown where
  /-- (11): the (7.2)(a) amount for each acquired affiliate, and the partnership's percentage in it as if a Canadian
  corporation owning only the share. -/
  amounts : List (Cents × Nat)
  /-- (11)(b): the member's interest and all interests at fair market value. -/
  memberFmv : Cents
  allFmv : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (11)(a): the addition to the partnership's cost base of the share. -/
def PushDown.partnershipAddition (p : PushDown) : Cents := (p.amounts.map (fun x => x.1 * x.2 / ppm)).sum

/-- (11)(b): the member's (10)(a)(vi) amount. -/
def PushDown.memberAmount (p : PushDown) : Cents := share p.partnershipAddition p.memberFmv p.allFmv

/-- (11)(c): what 5905(7.6) adds to the member's own cost base of the share. -/
def PushDown.directAddition (_ : PushDown) : Cents := 0

/-! ## Prescribed amounts by partnership share, (12) to (14) -/

/-- (12): A × B / C. -/
def adjustmentShare (adjustment memberFmv allFmv : Cents) : Cents := share adjustment memberFmv allFmv

/-- (13), (14): A × B / C, by the affiliate's share of the partnership's income or loss for the preceding year; where
both are nil, C is $1,000,000 and B the affiliate's share of that figure. -/
def incomeShare (amount : Cents) (affiliateShare partnershipIncome : Int) : Int :=
  if partnershipIncome = 0 then (amount : Int) * affiliateShare / (1000000_00 : Int)
  else (amount : Int) * affiliateShare / partnershipIncome

/-! ## Truths -/

theorem share_le (a b c : Nat) (h : b ≤ c) : share a b c ≤ a := by
  unfold share; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm c a]; exact Nat.mul_le_mul_left _ h)

theorem prescribed_le_gain (d : Disposition) : d.prescribed ≤ d.taxableGain := Nat.min_le_left _ _

theorem no_change (n : Nat) : (Change.mk n n).disposed = 0 ∧ (Change.mk n n).acquired = 0 := by
  simp [Change.disposed, Change.acquired]

theorem whole_partnership (n : Nat) (v : Cents) (h : v ≠ 0) : deemedShares n [⟨v, v⟩] = n := by
  simp [deemedShares, share, h]
  exact Nat.mul_div_cancel n (Nat.pos_of_ne_zero h)

def explain (shares : Nat) (tiers : List Tier) : Finding :=
  ⟨decide (0 < deemedShares shares tiers),
    [⟨s!"The partnership owns {shares} shares; the member is deemed to own {deemedShares shares tiers}.",
      "ITR 5908(1), (9)"⟩], []⟩

end Canteen.ITA.AffiliatesThroughPartnerships
