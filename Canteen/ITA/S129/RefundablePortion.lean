import Canteen.ITA.S129.RefundableTax

/-!
# Subsection 129(4) "non-eligible refundable dividend tax on hand" (a) with foreign tax credits, and "foreign investment
# income"

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-129-4-fii-nerdtoh.txt`):

**"non-eligible refundable dividend tax on hand" (a)** For a corporation that was a Canadian-controlled private
corporation throughout the year or a substantive CCPC at any time in it, the least of (i) A − B: A 30⅔% of its aggregate
investment income, B the excess of its 126(1) (non-business) foreign tax deduction over 8% of its foreign investment
income; (ii) 30⅔% of its taxable income less (A) the small business amount (125(1)(a) to (c)), (B) 100/38⅔ of its 126(1)
deduction and (C) the relevant factor times its 126(2) (business) foreign tax deduction; and (iii) its Part I tax. (b) and
(c) (the Part IV tax and the opening balance) are as in `RefundableTax`.

**"foreign investment income"** what its aggregate investment income would be if every amount from a source in Canada
were nil, nothing were deducted under 111(1)(b), and (a) of "income or loss" (which leaves out income incidental to an
active business) were not there.

So foreign tax up to 8% of the foreign income leaves the whole 30⅔% refundable; foreign tax credited beyond it reduces
the refundable amount dollar for dollar. `RefundableTax` takes both deductions as nil; here they are given. 30⅔% is
92/300, 100/38⅔ is 300/116, and the relevant factor 1 / (38% − the general rate reduction); each product is rounded down.
-/

namespace Canteen.ITA.RefundablePortion

open Canteen RefundableTax

/-- The foreign sources making up "foreign investment income". -/
structure ForeignSources where
  /-- Taxable capital gains and allowable capital losses from foreign sources (the eligible portion). -/
  taxableGains : Cents := 0
  allowableLosses : Cents := 0
  /-- Income and losses from foreign property, including income incidental to an active business. -/
  propertyIncome : Cents := 0
  propertyLosses : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- "foreign investment income" (no 111(1)(b) deduction). -/
def ForeignSources.income (s : ForeignSources) : Cents :=
  (s.taxableGains - s.allowableLosses) + (s.propertyIncome - s.propertyLosses)

structure Credits where
  /-- The 126(1) and 126(2) deductions from Part I tax. -/
  nonBusiness : Cents := 0
  business : Cents := 0
  foreign : ForeignSources := {}
  /-- The general rate reduction percentage (123.4), in basis points, for the relevant factor. -/
  generalRateReduction : Nat := 1300
  /-- A substantive CCPC at any time in the year (when not a CCPC throughout). -/
  substantiveCcpc : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (a)(i) B: the 126(1) deduction over 8% of foreign investment income. -/
def Credits.excess (c : Credits) : Cents := c.nonBusiness - c.foreign.income * 8 / 100

/-- (a)(i): A − B. -/
def paraI (f : Facts) (c : Credits) : Cents := frac f.rates.aggregateInvestmentIncome 92 - c.excess

/-- (a)(ii). -/
def paraII (f : Facts) (c : Credits) : Cents :=
  frac (f.rates.taxableIncome - (CorporateRates.smallBusinessAmount f.rates + c.nonBusiness * 300 / 116 +
    c.business * 10000 / (3800 - c.generalRateReduction))) 92

/-- (a): the refundable portion of Part I tax. -/
def refundable (f : Facts) (c : Credits) : Cents :=
  if f.rates.ccpc || c.substantiveCcpc then min (paraI f c) (min (paraII f c) (partITax f)) else 0

/-- The non-eligible refundable dividend tax on hand, with the credits. -/
def nonEligibleAccount (f : Facts) (c : Credits) : Cents :=
  refundable f c + (partIV f - partIVEligible f) + f.openingNonEligible

def explain (f : Facts) (c : Credits) : Finding :=
  let m := formatCents
  ⟨c.excess > 0, [
    ⟨s!"Foreign investment income {m c.foreign.income}; 8% of it is {m (c.foreign.income * 8 / 100)}, against a 126(1) deduction of {m c.nonBusiness}.", "ITA 129(4) \"foreign investment income\""⟩,
    if c.excess > 0 then ⟨s!"The excess, {m c.excess}, comes off 30⅔% of aggregate investment income.", "ITA 129(4) \"non-eligible refundable dividend tax on hand\" (a)(i)"⟩
    else ⟨"The foreign tax is within 8%: the whole 30⅔% stays refundable under (a)(i).", "ITA 129(4) \"non-eligible refundable dividend tax on hand\" (a)(i)"⟩,
    ⟨s!"The refundable portion is the least of {m (paraI f c)}, {m (paraII f c)} and the Part I tax {m (partITax f)}: {m (refundable f c)}.", "ITA 129(4) \"non-eligible refundable dividend tax on hand\" (a)"⟩], []⟩

/-! ## Truths -/

/-- With no foreign tax credits, the account is the one `RefundableTax` computes. -/
theorem no_credits (f : Facts) (h : f.rates.ccpc = true) :
    nonEligibleAccount f {} = RefundableTax.nonEligibleAccount f := by
  simp [nonEligibleAccount, RefundableTax.nonEligibleAccount, refundable, paraI, paraII, Credits.excess, h,
    excessOverSmallBusiness]

/-- Foreign tax within 8% of foreign investment income takes nothing off (a)(i). -/
theorem within_eight (f : Facts) (c : Credits) (h : c.nonBusiness ≤ c.foreign.income * 8 / 100) :
    paraI f c = frac f.rates.aggregateInvestmentIncome 92 := by
  simp [paraI, Credits.excess, Nat.sub_eq_zero_of_le h]

/-- The refundable portion never exceeds the Part I tax. -/
theorem refundable_le (f : Facts) (c : Credits) : refundable f c ≤ partITax f := by
  unfold refundable; split
  · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _)
  · exact Nat.zero_le _

/-- `explain` concludes whether the foreign tax exceeds 8%. -/
theorem explain_sound (f : Facts) (c : Credits) : (explain f c).conclusion = decide (c.excess > 0) := rfl

end Canteen.ITA.RefundablePortion
