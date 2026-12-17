import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Paragraphs 53(1)(c), (d.3), (n) and 53(2)(a), (b), (f.1): the adjusted cost base of a share

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-53-1-c-d.3-n-2-a-b-f.1.txt`):

**53(1)(c)** A shareholder that contributes capital to a corporation after 1971 (not by a loan, a disposition of foreign
affiliate shares under 85.1(3) or 95(2)(c), or, subject to 53(1.1), a section 85 transfer) adds to the cost of a share
the part of the contribution, less any part that is a benefit conferred on a related person (other than the
corporation), that the increase in the share's value from the contribution is of the increase in the value of all its
shares of the corporation. **(d.3)** A specified shareholder adds its expenses on the corporation's land or building
that 18(2) or (3.1) made non-deductible. **(n)** Anyone adds the reasonable costs of surveying or valuing the property for
its acquisition or disposition (not deducted, nor attributable to other property).

**53(2)(a)** For a share of a corporation resident in Canada, deduct (i) dividends received after 1971 that are neither
taxable dividends nor capital dividends elected on in full under 83(2) or (2.1); (ii) amounts received on a reduction of
paid-up capital, except what 84(4) or (4.1) deems a dividend; (iii) the pre-1985 84.1 deductions; (iv) amounts that, but
for 84(8), 84(2) would deem a dividend, except proceeds of disposition; and (v) the 44.1(2)(b) deduction. **(b)** For a
share of a non-resident corporation, deduct (i) for a foreign affiliate, (A) the 80.1(4)(d) and section 92 deductions and
(B) paid-up capital returned on or before August 19, 2011, or after it if it is a qualifying return of capital (90(3));
(ii) otherwise, all paid-up capital returned. **(f.1)** For a share of a joint exploration corporation, deduct the part
of a 53(1)(c) contribution that is part of an agreed portion of its resource expenses (66(15)).

Where the deductions exceed the cost and the additions, 40(3) deems the excess a gain and 53(1)(a) adds it back, so the
cost base is nil (`ReturnOfCapital`). Values, benefits, the dividend and paid-up capital amounts, and the other
additions and deductions of 53(1) and (2) are given; dates are yyyymmdd; shares of value are rounded down.
-/

namespace Canteen.ITA.ShareCostBase

open Canteen

/-! ## Contributions of capital, 53(1)(c), 53(2)(f.1) -/

inductive ContributionKind where
  /-- Money or property, as capital. -/
  | capital
  | loan
  /-- A disposition of foreign affiliate shares to which 85.1(3) or 95(2)(c) applies. -/
  | foreignAffiliateShares
  /-- A disposition under a section 85 election (53(1.1) aside). -/
  | section85
  deriving Repr, DecidableEq, Inhabited

structure Contribution where
  amount : Cents
  kind : ContributionKind := .capital
  /-- The part reasonably regarded as a benefit conferred on a related person (other than the corporation). -/
  benefitToRelated : Cents := 0
  /-- (i) The increase in the share's value from the contribution; (ii) in all the contributor's shares of it. -/
  shareIncrease : Cents
  allSharesIncrease : Cents
  /-- 53(2)(f.1): the part that is an agreed portion of a joint exploration corporation's resource expenses. -/
  agreedPortion : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 53(1)(c): the part of the contribution added to the share's cost. -/
def Contribution.added (c : Contribution) : Cents :=
  match c.kind with
  | .capital => if c.allSharesIncrease = 0 then 0 else (c.amount - c.benefitToRelated) * c.shareIncrease / c.allSharesIncrease
  | _ => 0

/-- 53(2)(f.1): the part deducted again, for a joint exploration corporation (never more than was added). -/
def Contribution.deducted (c : Contribution) : Cents := min c.agreedPortion c.added

/-! ## Returns of paid-up capital, 53(2)(a)(ii), (b) -/

structure PucReturn where
  amount : Cents
  /-- For a resident corporation: the part 84(4) or (4.1) deems a dividend. -/
  deemedDividend : Cents := 0
  /-- When it was received (yyyymmdd). -/
  received : Nat
  /-- For a foreign affiliate: a qualifying return of capital (90(3)). -/
  qualifying : Bool := false
  deriving Repr, DecidableEq, Inhabited

inductive Issuer where
  | resident
  | foreignAffiliate
  | otherNonResident
  deriving Repr, DecidableEq, Inhabited

/-- What a return of paid-up capital takes off the cost base. -/
def PucReturn.deducted (i : Issuer) (r : PucReturn) : Cents :=
  match i with
  | .resident => r.amount - r.deemedDividend
  | .foreignAffiliate => if r.received ≤ 20110819 || r.qualifying then r.amount else 0
  | .otherNonResident => r.amount

/-! ## The share -/

structure Share where
  cost : Cents
  issuer : Issuer := .resident
  contributions : List Contribution := []
  /-- 53(1)(d.3): the contributor was at some time a specified shareholder, and its non-deductible land and building
  expenses of the corporation. -/
  specifiedShareholder : Bool := false
  landExpenses : Cents := 0
  /-- 53(1)(n): reasonable surveying and valuation costs not deducted nor attributable to other property. -/
  valuationCosts : Cents := 0
  /-- The other additions (53(1)(b), (b.1), (d), (f), (f.1), (f.2), (q), (s), ...), as computed elsewhere. -/
  otherAdditions : Cents := 0
  /-- 53(2)(a)(i): dividends that are neither taxable dividends nor capital dividends elected on in full. -/
  otherDividends : Cents := 0
  pucReturns : List PucReturn := []
  /-- 53(2)(a)(iv): amounts 84(2) would deem dividends but for 84(8), not proceeds of disposition. -/
  windingUpAmounts : Cents := 0
  /-- 53(2)(b)(i)(A): the 80.1(4)(d) and section 92 deductions, for a foreign affiliate. -/
  affiliateDeductions : Cents := 0
  /-- The other deductions (53(2)(a)(iii), (v), (g), (g.1), (k), (m), ...), as computed elsewhere. -/
  otherDeductions : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Share.additions (s : Share) : Cents :=
  (s.contributions.map (·.added)).sum + (if s.specifiedShareholder then s.landExpenses else 0) + s.valuationCosts +
    s.otherAdditions

def Share.deductions (s : Share) : Cents :=
  let returns := (s.pucReturns.map (PucReturn.deducted s.issuer)).sum
  match s.issuer with
  | .resident => s.otherDividends + returns + s.windingUpAmounts + (s.contributions.map (·.deducted)).sum + s.otherDeductions
  | .foreignAffiliate => s.affiliateDeductions + returns + s.otherDeductions
  | .otherNonResident => returns + s.otherDeductions

/-- 40(3): the gain where the deductions exceed the cost and the additions. -/
def Share.negativeGain (s : Share) : Cents := s.deductions - (s.cost + s.additions)

/-- The adjusted cost base: never below nil, the 40(3) gain being added back by 53(1)(a). -/
def Share.adjustedCostBase (s : Share) : Cents := s.cost + s.additions - s.deductions

def explain (s : Share) : Finding :=
  let c := formatCents
  ⟨s.negativeGain > 0, [
    ⟨s!"Cost {c s.cost}, plus additions of {c s.additions} (contributions of capital under 53(1)(c) and the others).", "ITA 53(1)"⟩,
    ⟨s!"Less deductions of {c s.deductions} (dividends, returns of paid-up capital and the others).", "ITA 53(2)"⟩,
    if s.negativeGain > 0 then
      ⟨s!"The deductions exceed the cost and additions: {c s.negativeGain} is a gain, added back; the cost base is nil.", "ITA 40(3); 53(1)(a)"⟩
    else ⟨s!"The adjusted cost base is {c s.adjustedCostBase}.", "ITA 54 \"adjusted cost base\""⟩], []⟩

/-! ## Truths -/

/-- 53(1)(c): a loan, a foreign affiliate share transfer or a section 85 transfer adds nothing. -/
theorem not_capital_nothing (c : Contribution) (h : c.kind ≠ .capital) : c.added = 0 := by
  unfold Contribution.added; cases hk : c.kind <;> simp_all

/-- 53(1)(c): never more than the contribution, where the share's increase is within the increase of all the shares. -/
theorem added_le (c : Contribution) (h : c.shareIncrease ≤ c.allSharesIncrease) : c.added ≤ c.amount := by
  unfold Contribution.added
  split
  · split
    · exact Nat.zero_le _
    · exact Nat.le_trans (Nat.div_le_of_le_mul (by rw [Nat.mul_comm]; exact Nat.mul_le_mul_right _ h)) (Nat.sub_le _ _)
  · exact Nat.zero_le _

/-- 53(2)(b)(i)(B): after August 19, 2011, a foreign affiliate's return of capital that is not a qualifying return
reduces nothing. -/
theorem late_unqualified (r : PucReturn) (h : 20110819 < r.received) (hq : r.qualifying = false) :
    r.deducted .foreignAffiliate = 0 := by
  simp [PucReturn.deducted, hq]; omega

/-- 40(3), 53(1)(a): the cost base and the gain together account for everything, nothing lost or counted twice. -/
theorem accounts (s : Share) : s.adjustedCostBase + s.deductions = s.cost + s.additions + s.negativeGain := by
  unfold Share.adjustedCostBase Share.negativeGain
  generalize s.cost + s.additions = a
  generalize s.deductions = d
  by_cases h : d ≤ a
  · rw [Nat.sub_eq_zero_of_le h, Nat.sub_add_cancel h]; rfl
  · have h' : a ≤ d := Nat.le_of_lt (Nat.lt_of_not_le h)
    rw [Nat.sub_eq_zero_of_le h', Nat.zero_add, Nat.add_sub_cancel' h']

/-- `explain` concludes that there is a 40(3) gain exactly when there is one. -/
theorem explain_sound (s : Share) : (explain s).conclusion = decide (s.negativeGain > 0) := rfl

end Canteen.ITA.ShareCostBase
