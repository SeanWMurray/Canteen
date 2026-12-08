import Canteen.ITA.S80.DebtForgiveness
import Canteen.Core.Answer

/-!
# Sections 80.03 and 80.04: the deferred gain on surrender, and transferring a forgiven amount

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-80.03-80.04.txt`):

**80.03(2)** Where a person surrenders a share, a capital interest in a trust or a partnership interest that is capital
property (not a distress preferred share), it has a capital gain from disposing of another capital property (taxable
Canadian property, if the property was) equal to the excess of (a) the 53(2)(g.1) deductions from its adjusted cost
base (the forgiven amounts pushed down to it) over (b) the capital gain on the disposition (without 100(2)) and (c) any
amount designated under (7). **(3)** A surrender is: a corporation's disposition of a subsidiary's share on an 88(1)
winding-up, or its owning the share as it amalgamates with the subsidiary; a disposition of a trust interest at 107(2)(c)
proceeds; or of a partnership interest at 98(3)(a) or (5)(a) proceeds. **(7)** A person may designate an amount: it is
then treated as having issued a commercial debt settled right after, the lesser of the designation and the (2) gain
being the forgiven amount, from its business (or a deemed active business). **(8)** Where the property disposed of was
qualified farm or fishing property or a qualified small business corporation share, the other property is too, for
110.6.

**80.04(2)** An eligible transferee is a directed person, or a related taxable Canadian corporation or eligible Canadian
partnership. **(4)** Where a commercial obligation is settled, the debtor has designated under 80(5) to (10) to the
maximum, and the debtor and an eligible transferee file an agreement specifying an amount: the transferee is treated as
having issued a commercial debt settled at the same time, with the specified amount as its forgiven amount, issued when
and as the debtor's was; and for 61.3 and 61.4 its 80(13) inclusion from it is nil. The debtor takes the amount as C in
80(13). **(5), (5.1)** Property given to the transferee for the agreement is disposed of at value, and no benefit is
conferred. **(6)** The agreement must be filed by the later filing-due date (or within 90 days of an assessment), with
the directors' resolutions. **(8)** If the corporations became related mainly to file it, the amount is nil in C.
**(10), (11)** The debtor is jointly liable for the transferee's taxes for the next four calendar years, up to 30% of the
specified amount.

The facts (whether the property was surrendered, the (g.1) deductions, the gain, the designation; the agreement's
filing and the transferee's eligibility) are given. 80.01 is in `DeemedSettlements`; 80.02 is in `DistressPreferredShares`.
-/

namespace Canteen.ITA.ForgivenAmountTransfers

/-- 80.03(2), (3): a surrendered share or interest. -/
structure Surrender where
  /-- (3): surrendered (88(1)(b) proceeds or an amalgamation with the subsidiary; 107(2)(c); 98(3)(a) or (5)(a)). -/
  surrendered : Bool := true
  /-- A distress preferred share (excluded). -/
  distressPreferred : Bool := false
  /-- (a): the 53(2)(g.1) deductions from its adjusted cost base. -/
  g1 : Cents
  /-- (b): the capital gain on the disposition, without 100(2). -/
  gain : Cents := 0
  /-- (7): the amount designated (counting only for a person resident in Canada, or carrying on business through a
  fixed place in Canada, at the end of the year). -/
  designated : Cents := 0
  /-- (8): the property was qualified farm or fishing property or a qualified small business corporation share. -/
  qualified : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 80.03(2): the excess of the (g.1) deductions over the gain, before any designation. -/
def Surrender.excess (s : Surrender) : Cents := if !s.surrendered || s.distressPreferred then 0 else s.g1 - s.gain

/-- 80.03(2): the deemed capital gain. -/
def Surrender.deemedGain (s : Surrender) : Cents := s.excess - s.designated

/-- 80.03(7)(b)(ii): the forgiven amount of the deemed debt: the lesser of the designation and the gain otherwise. -/
def Surrender.forgiven (s : Surrender) : Cents := min s.designated s.excess

/-- 80.03(7): the deemed debt's settlement, run through section 80 with the person's balances. -/
def Surrender.settlement (s : Surrender) (balances : DebtForgiveness.Facts) : DebtForgiveness.Facts :=
  { balances with issuedFor := s.forgiven, principal := s.forgiven, paid := 0, otherB := 0, commercial := true, bankrupt := false }

/-- 80.03(8): the other property is qualified property for 110.6. -/
def Surrender.deemedQualified (s : Surrender) : Bool := s.qualified && s.deemedGain > 0

/-- 80.04: an agreement to transfer a forgiven amount. -/
structure Agreement where
  /-- (4)(d): the amount specified. -/
  specified : Cents
  /-- (2): the transferee is a directed person, or a related taxable Canadian corporation or eligible Canadian
  partnership. -/
  eligibleTransferee : Bool := true
  /-- (4)(b): the debtor designated under 80(5) to (10) to the maximum. -/
  debtorMaxed : Bool := true
  /-- (6): filed on time, in prescribed form, with the resolutions, and not amended. -/
  filed : Bool := true
  /-- (8): the corporations became related mainly to file it. Often a judgment call. -/
  relatedToFile : Answer := .fact false
  deriving Repr, Inhabited

/-- 80.04(4): the agreement has effect. -/
def Agreement.effective (a : Agreement) : Bool := a.eligibleTransferee && a.debtorMaxed && a.filed

/-- 80(13) C for the debtor: the specified amount (nil under (8)). -/
def Agreement.c (a : Agreement) : Cents := if a.effective && !a.relatedToFile.value then a.specified else 0

/-- 80.04(4)(e), (f): the transferee's deemed settlement, run through section 80 with its balances. -/
def Agreement.transferee (a : Agreement) (balances : DebtForgiveness.Facts) : DebtForgiveness.Facts :=
  let x := if a.effective then a.specified else 0
  { balances with issuedFor := x, principal := x, paid := 0, otherB := 0, commercial := true, bankrupt := false }

/-- 80.04(10): the debtor's joint liability for the transferee's taxes: up to 30% of the specified amount. -/
def Agreement.liabilityCap (a : Agreement) : Cents := if a.effective then a.specified * 30 / 100 else 0

/-! ## Truths -/

/-- 80.03(7): the designation and the remaining gain add up to the excess. -/
theorem designate_split (s : Surrender) : s.deemedGain + s.forgiven = s.excess := by
  unfold Surrender.deemedGain Surrender.forgiven
  rcases Nat.le_total s.designated s.excess with h | h
  · rw [Nat.min_eq_left h]; exact Nat.sub_add_cancel h
  · rw [Nat.min_eq_right h, Nat.sub_eq_zero_of_le h, Nat.zero_add]

/-- 80.03(2): no (g.1) deductions beyond the gain, no deemed gain. -/
theorem covered (s : Surrender) (h : s.g1 ≤ s.gain) : s.deemedGain = 0 := by
  unfold Surrender.deemedGain Surrender.excess; split
  · exact Nat.zero_sub _
  · rw [Nat.sub_eq_zero_of_le h]; exact Nat.zero_sub _

/-- 80.04: what the debtor takes out of its inclusion is what the transferee is treated as forgiven. -/
theorem transferred_forgiven (a : Agreement) (b : DebtForgiveness.Facts) (h : a.relatedToFile.value = false) :
    DebtForgiveness.forgiven (a.transferee b) = a.c := by
  unfold Agreement.c Agreement.transferee DebtForgiveness.forgiven
  cases a.effective <;> simp [h]

/-- 80.04(10): the liability never exceeds 30% of the specified amount. -/
theorem liability_le (a : Agreement) : a.liabilityCap ≤ a.specified * 30 / 100 := by
  unfold Agreement.liabilityCap; split
  · exact Nat.le_refl _
  · exact Nat.zero_le _

end Canteen.ITA.ForgivenAmountTransfers
