import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Sections 38.1, 54.2, 66.6, 125.21, 128.3, 187.4 and 250.1: residual corporate rules

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-38.1-54.2-66.6-125.21-128.3-187.4-250.1.txt`):

**54.2** Shares received as consideration for all or substantially all of the assets used in an active business the
person carried on, disposed of to a corporation, are deemed capital property of the person. (So a later sale of the
shares, for instance after an 85(1) transfer of a business, is on capital account.)

**128.3** Where a share is acquired in exchange for another share (or for equity in a SIFT wind-up entity) in a
transaction to which section 51, 85.1(1)(a)(i) and (ii), 85.1(8), section 86 or section 87 applies, then for 119,
126(2.21) to (2.23), 128.1(4)(b)(iv), 128.1(6) to (8), 180.1(1.4) and 220(4.5), (4.6) (the rules for emigrants and
former residents), the old share is deemed not disposed of and the new share is the same share.

**66.6** Where a corporation acquires all or substantially all of the Canadian or foreign resource properties of a person
whose taxable income is exempt from Part I tax, the successor rules (66.7(1) to (5), and ITAR 29(25)) do not apply to
the acquisition, so the corporation inherits no deductions.

**187.4** For Part IV.1, (a) a partnership's dividends are received by each member, in its period in which the
partnership's fiscal period ends, to the extent of its share; (b) each member owns the partnership's shares of each class
in the proportion its share of the dividends on them bears to all of them; and (c) a person includes a partnership.

**38.1** Where a taxpayer acquires property in a flow-through share class in a rollover (section 51, 73(1), 85(1), (2),
85.1(1), 86, 87, 88(1) or 98(3)), (a) if the transfer is part of a gifting arrangement or a 98(3) series, or the
transferor does not deal at arm's length with the taxpayer, A × B is added to the taxpayer's exemption threshold for the
class and deducted from the transferor's, A being the transferor's threshold over its capital gain on the transfer and
B the acquired property's share of the transferor's property in the class (by value); and (b) if the transferor
receives the taxpayer's listed shares (or shares of a mutual fund corporation), they are deemed flow-through shares and
that amount is added to the transferor's threshold for their class.

**125.21** An eligible Canadian bank (95(2.43)) throughout the year deducts from its Part I tax the Part XIII tax
(212(1)(b)) paid on interest it paid on an upstream deposit owed to an eligible bank affiliate, less any part of it
available as a credit or deduction against foreign tax.

**250.1** For greater certainty, a non-resident person's taxation year is determined as a resident's would be (unless
the Minister permits otherwise), and its income is determined under the Act.

Each condition (all or substantially all, an active business, the kind of transaction, exempt status, the series and
relationships) and each amount is given.
-/

namespace Canteen.ITA.ResidualCorporateRules

/-! ## 54.2 -/

/-- 54.2: the shares received are capital property. -/
def sharesAreCapital (allOrSubstantiallyAll activeBusiness sharesInConsideration : Bool) : Bool :=
  allOrSubstantiallyAll && activeBusiness && sharesInConsideration

/-! ## 128.3 -/

inductive Exchange where
  | s51 | s85_1 | s85_1_8 | s86 | s87
  | other
  deriving Repr, DecidableEq, Inhabited

/-- 128.3: for the emigrant and former-resident rules, the new share is the old share (no disposition). -/
def sameShare : Exchange → Bool
  | .other => false
  | _ => true

/-! ## 66.6 -/

/-- 66.6: whether the successor rules (66.7(1) to (5)) can apply to the acquisition. -/
def successorRulesApply (allOrSubstantiallyAll vendorExempt : Bool) : Bool := !(allOrSubstantiallyAll && vendorExempt)

/-! ## 187.4 -/

structure PartnershipShares where
  /-- Dividends the partnership received in its fiscal period. -/
  dividends : Cents
  /-- The member's share of them, and all members' shares. -/
  memberShare : Cents
  /-- Shares of the class the partnership holds. -/
  sharesHeld : Nat
  deriving Repr, DecidableEq, Inhabited

/-- 187.4(a): the dividends the member is deemed to receive. -/
def PartnershipShares.memberDividends (p : PartnershipShares) : Cents := min p.memberShare p.dividends

/-- 187.4(b): the shares the member is deemed to own (rounded down). -/
def PartnershipShares.memberOwns (p : PartnershipShares) : Nat :=
  if p.dividends = 0 then 0 else p.sharesHeld * p.memberDividends / p.dividends

/-! ## 38.1 -/

structure ThresholdTransfer where
  /-- The transferor's exemption threshold for the class immediately before, and its capital gain on the transfer. -/
  transferorThreshold : Cents
  transferorGain : Cents := 0
  /-- B: the acquired property's value, and the value of all the transferor's property in the class. -/
  acquiredValue : Cents
  classValue : Cents
  /-- (a): a gifting arrangement, a 98(3) series, or a non-arm's length transferor. -/
  triggered : Bool
  /-- (b): the transferor receives the taxpayer's listed shares or mutual fund corporation shares. -/
  listedConsideration : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- A × B (rounded down). -/
def ThresholdTransfer.amount (t : ThresholdTransfer) : Cents :=
  if t.classValue = 0 then 0 else (t.transferorThreshold - t.transferorGain) * t.acquiredValue / t.classValue

/-- (a): added to the taxpayer's threshold, and deducted from the transferor's. -/
def ThresholdTransfer.moved (t : ThresholdTransfer) : Cents := if t.triggered then t.amount else 0

/-- (b)(ii): added back to the transferor's threshold for the class of the listed shares. -/
def ThresholdTransfer.readded (t : ThresholdTransfer) : Cents := if t.listedConsideration then t.amount else 0

/-! ## 125.21 -/

/-- 125.21: the deduction from Part I tax (the Part XIII tax paid on upstream deposit interest, less foreign credits). -/
def bankAffiliateDeduction (eligibleThroughout : Bool) (partXIIIPaid foreignCredit : Cents) : Cents :=
  if eligibleThroughout then partXIIIPaid - foreignCredit else 0

/-! ## 250.1 -/

/-- 250.1(a): a non-resident's taxation year is fixed as a resident's would be (the year-end it would have as a
resident), unless the Minister permits otherwise. -/
def nonResidentYearEnd (residentRuleYearEnd : Nat) (ministerPermitted : Option Nat) : Nat :=
  ministerPermitted.getD residentRuleYearEnd

def explain (t : ThresholdTransfer) : Finding :=
  let c := formatCents
  ⟨t.moved > 0, [
    ⟨s!"A × B = ({c t.transferorThreshold} − {c t.transferorGain}) × {c t.acquiredValue} / {c t.classValue} = {c t.amount}.",
      "ITA 38.1(a)"⟩,
    if t.triggered then ⟨s!"{c t.moved} of exemption threshold moves from the transferor to the taxpayer.", "ITA 38.1(a)"⟩
    else ⟨"The transfer is at arm's length and outside a gifting arrangement or 98(3) series: no threshold moves.", "ITA 38.1(a)"⟩],
    []⟩

/-! ## Truths -/

/-- 54.2: without all or substantially all of the business's assets, the shares are not deemed capital property. -/
theorem part_only (a s : Bool) : sharesAreCapital false a s = false := rfl

/-- 66.6: an acquisition from a tax-exempt person of all or substantially all its resource properties carries no
successor deductions. -/
theorem exempt_vendor : successorRulesApply true true = false := rfl

/-- 187.4: a member never receives more than the partnership's dividends, nor owns more than its shares. -/
theorem member_le (p : PartnershipShares) : p.memberDividends ≤ p.dividends ∧ p.memberOwns ≤ p.sharesHeld := by
  refine ⟨Nat.min_le_right _ _, ?_⟩
  unfold PartnershipShares.memberOwns; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm]; exact Nat.mul_le_mul_right _ (Nat.min_le_right _ _))

/-- 38.1: the threshold moved never exceeds the transferor's unused threshold, where the acquired property is within the
class. -/
theorem moved_le (t : ThresholdTransfer) (h : t.acquiredValue ≤ t.classValue) :
    t.moved ≤ t.transferorThreshold - t.transferorGain := by
  unfold ThresholdTransfer.moved ThresholdTransfer.amount
  split
  · split
    · exact Nat.zero_le _
    · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm]; exact Nat.mul_le_mul_right _ h)
  · exact Nat.zero_le _

/-- 125.21: nothing for a bank that is not eligible throughout the year, and never more than the Part XIII tax. -/
theorem bank_le (e : Bool) (p f : Cents) : bankAffiliateDeduction e p f ≤ p := by
  unfold bankAffiliateDeduction; split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

end Canteen.ITA.ResidualCorporateRules
