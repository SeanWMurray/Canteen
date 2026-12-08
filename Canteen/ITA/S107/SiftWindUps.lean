import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# SIFT trust wind-ups: distributions of a single class of shares, and wind-ups into a corporate beneficiary as if the
# trust were a subsidiary: 107(3), (3.1), 88.1

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-107-3-3.1-88.1.txt`):

**107(3)** 107(3.1) applies to a trust's distribution that is (a) a SIFT trust wind-up event to which 88.1 does not
apply, (b) of a share, the only shares distributed on any of its SIFT trust wind-up events being of one class of a
taxable Canadian corporation, and (c) for a SIFT wind-up entity, within 60 days after the earlier of its first such
event and the first such distribution it receives. **(3.1)** (a) The trust disposes of the property for its adjusted
cost base; (b) the beneficiary disposes of its interest for its cost amount; (c) the beneficiary acquires the property
at the trust's adjusted cost base if, at every such distribution, it is the only beneficiary and a SIFT wind-up entity
or taxable Canadian corporation, and otherwise at its interest's cost amount; (d) the property is taxable Canadian
property for 60 months if the interest was; (e) a trust liability assumed on the same terms by the corporation is the
corporation's from the start.

**88.1(1)** 88.1(2) applies to a SIFT trust wind-up event distribution by (b) a SIFT wind-up entity whose only
beneficiary is a taxable Canadian corporation, or a trust whose only beneficiary is such an entity, (c) for a SIFT
wind-up entity, within the 60 days, and (d) for shares of a taxable Canadian corporation, only if not received under
107(3.1) and the trust elects by its filing-due date. **(2)** 88(1) to (1.7) (with 87 and 256(7)(a) to (e)) then
apply as if the trust were a public subsidiary being wound up into the beneficiary, the interest were one class of
shares whose proceeds are its adjusted cost base, majority-interest trust beneficiaries were corporations, and
(other than for 88(1.1), (1.2)) control were acquired when the beneficiary last became a majority-interest
beneficiary.

Whether a distribution is a SIFT trust wind-up event, the beneficiaries and the amounts are given; the 88(1)(d) bump
is the interest's adjusted cost base over the trust's net cost amounts and money.
-/

namespace Canteen.ITA.SiftWindUps

open Canteen

structure Distribution where
  windUpEvent : Bool := true
  /-- The distributing trust is a SIFT wind-up entity (and so subject to the 60-day limit). -/
  siftEntity : Bool := true
  /-- Days after the earlier of its first wind-up event and the first such distribution it received. -/
  daysAfterFirst : Nat := 0
  /-- The property is shares of a taxable Canadian corporation, all of one class across its wind-up events. -/
  singleClassShares : Bool := true
  /-- 88.1(1)(b): the only beneficiary is a taxable Canadian corporation (or a trust whose only beneficiary is a SIFT
  wind-up entity owned by one). -/
  soleCorporateBeneficiary : Bool := false
  /-- 88.1(1)(d): the shares were received under 107(3.1), and the trust's election. -/
  receivedUnder107_3_1 : Bool := false
  elects88_1 : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Distribution.inTime (d : Distribution) : Bool := !d.siftEntity || decide (d.daysAfterFirst ≤ 60)

/-- 88.1(1). -/
def Distribution.windsUpLikeSubsidiary (d : Distribution) : Bool :=
  d.windUpEvent && d.soleCorporateBeneficiary && d.inTime &&
    (!d.singleClassShares || (!d.receivedUnder107_3_1 && d.elects88_1))

/-- 107(3). -/
def Distribution.shareRollover (d : Distribution) : Bool :=
  d.windUpEvent && !d.windsUpLikeSubsidiary && d.singleClassShares && d.inTime

/-! ## The share rollover, 107(3.1) -/

structure Amounts where
  trustAcb : Cents
  interestCostAmount : Cents
  /-- (3.1)(c)(i): at every such distribution the only beneficiary, a SIFT wind-up entity or taxable Canadian
  corporation. -/
  soleQualifyingBeneficiary : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Amounts.trustProceeds (a : Amounts) : Cents := a.trustAcb
def Amounts.interestProceeds (a : Amounts) : Cents := a.interestCostAmount
def Amounts.shareCost (a : Amounts) : Cents := if a.soleQualifyingBeneficiary then a.trustAcb else a.interestCostAmount

/-- (3.1)(d): the months the shares stay taxable Canadian property. -/
def tcpMonths (interestWasTcp : Bool) : Nat := if interestWasTcp then 60 else 0

/-! ## Winding up into a corporation, 88.1(2) -/

structure CorporateWindUp where
  interestAcb : Cents
  /-- The trust's cost amounts of its property, and its money, less its debts, for 88(1)(d). -/
  netCostAmounts : Cents
  /-- Each eligible property's fair market value less its cost amount (the 88(1)(d)(ii) cap). -/
  accruedGains : List Cents
  deriving Repr, DecidableEq, Inhabited

/-- (2)(e): the beneficiary's proceeds for its interest: its adjusted cost base, so no gain or loss. -/
def CorporateWindUp.interestProceeds (w : CorporateWindUp) : Cents := w.interestAcb

/-- 88(1)(d) through (2): the bump room, capped by the accrued gains on eligible property. -/
def CorporateWindUp.bump (w : CorporateWindUp) : Cents :=
  min (w.interestAcb - w.netCostAmounts) (w.accruedGains.foldl (· + ·) 0)

theorem not_both (d : Distribution) : !(d.shareRollover && d.windsUpLikeSubsidiary) = true := by
  cases h : d.windsUpLikeSubsidiary <;> simp [Distribution.shareRollover, h]

theorem cost_from (a : Amounts) : a.shareCost = a.trustAcb ∨ a.shareCost = a.interestCostAmount := by
  unfold Amounts.shareCost; split
  · exact Or.inl rfl
  · exact Or.inr rfl

theorem bump_le (w : CorporateWindUp) : w.bump ≤ w.interestAcb := Nat.le_trans (Nat.min_le_left _ _) (Nat.sub_le _ _)

theorem late (d : Distribution) (s : d.siftEntity = true) (h : 60 < d.daysAfterFirst) : d.shareRollover = false := by
  simp [Distribution.shareRollover, Distribution.inTime, s, Nat.not_le.mpr h]

def explain (d : Distribution) : Finding :=
  ⟨d.shareRollover || d.windsUpLikeSubsidiary,
    [⟨if d.windsUpLikeSubsidiary then "Wound up into the corporate beneficiary as a subsidiary (88.1)."
      else if d.shareRollover then "The shares roll out at cost (107(3.1))." else "Neither rollover applies.",
      "ITA 107(3), (3.1), 88.1"⟩], []⟩

end Canteen.ITA.SiftWindUps
