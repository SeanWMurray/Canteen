import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S125_1.ManufacturingProcessing

/-!
# Resource activities and partnerships in manufacturing and processing profits: Regulations 5203 and 5204

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-5203-5204.txt`):

**5203(2)** A corporation has resource activities in a year if an amount is deductible under 65 to 66.2, it engages in
activities to earn resource profits, or an amount is included under section 59. **(1)** It then takes off (a) its
adjusted business income (b) the excess of its net resource income over its net resource adjustment and (c) refund
interest included in it; its cost of capital the part of the gross cost or rent reflecting use to earn Canadian
resource profits or in the exploration and development activities of 66(15)(b), (e), 66.1(6)(a) and 66.2(5)(a); and its
cost of labour the part related to earning Canadian resource profits or included in those expenses. **(3)** Net
resource income: resource profits, plus section 59 inclusions over section 64 deductions (each not already in resource
profits), less section 65 deductions and the specified percentage of resource profits over Canadian resource profits and
the earned depletion base at the start of the next year. **(3.1)** Net resource adjustment: Canadian resource profits
less what they would be with negative amounts allowed and partnership resource losses deducted. **(4)** Refund interest:
interest from a Canadian government on an overpaid non-deductible tax, received after March 6, 1996.

**5204** A corporation that is a member of a partnership at any time in the year computes its cost of capital as (a) 10%
of the gross cost of its manufacturing classes of property owned at the end of the year and used in it, (b) its rents
for such property, and (c) its share (its share of the partnership's income or loss over that income or loss) of the
partnership's (a) and (b) amounts; its cost of labour as its own salaries and wages and amounts paid others for
management, administration, SR&ED or employees' functions, plus the same share of the partnership's; each without what
reflects use outside Canada, to earn investment income, or in resource activities, and labour without amounts in the
cost of property counted in capital or related to business outside Canada. Its cost of manufacturing and processing
capital is 100/85 and labour 100/75 of the part (its own or the partnership's) directly in qualified activities, at most
the cost. **"gross cost"** of partnership property is its capital cost (without 13(7.1), (7.4), (10), 21 and 80) once
available for use, or, if acquired from a majority-interest partner, that partner's gross cost; otherwise nil.

The amounts are given net of the uses each definition leaves out; the shares are the partnership's income or loss and
the corporation's part of it. The results are what `ManufacturingProcessing` takes as given. Proportions are rounded
down.
-/

namespace Canteen.ITA.ManufacturingAdjustments

open Canteen

/-! ## Resource activities, 5203 -/

structure Resource where
  /-- (2): an amount deductible under 65 to 66.2, resource profit activities, or a section 59 inclusion. -/
  deductions65to662 : Bool := false
  resourceProfitActivities : Bool := false
  section59Inclusion : Bool := false
  /-- (3): resource profits, section 59 inclusions and section 64 deductions (each not already in resource profits),
  section 65 deductions, the specified percentage, Canadian resource profits, and next year's opening earned depletion
  base. -/
  resourceProfits : Cents := 0
  s59 : Cents := 0
  s64 : Cents := 0
  s65 : Cents := 0
  specifiedPercent : Nat := 0
  canadianResourceProfits : Int := 0
  earnedDepletionBase : Cents := 0
  /-- (3.1) B: Canadian resource profits with negatives allowed and partnership resource losses deducted. -/
  canadianResourceProfitsNegative : Int := 0
  /-- (1)(c), (4): refund interest included in adjusted business income. -/
  refundInterest : Cents := 0
  /-- (1): the parts of the cost of capital (gross cost and rents) and of labour in resource activities. -/
  resourceGrossCost : Cents := 0
  resourceRent : Cents := 0
  resourceLabour : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Resource.has (r : Resource) : Bool := r.deductions65to662 || r.resourceProfitActivities || r.section59Inclusion

/-- (3). -/
def Resource.netIncome (r : Resource) : Cents :=
  let over := r.resourceProfits - (r.canadianResourceProfits.toNat + r.earnedDepletionBase)
  r.resourceProfits + (r.s59 - r.s64) - (r.s65 + r.specifiedPercent * over / 100)

/-- (3.1): A − B. -/
def Resource.netAdjustment (r : Resource) : Cents :=
  (r.canadianResourceProfits - r.canadianResourceProfitsNegative).toNat

/-- (1) "adjusted business income". -/
def Resource.adjustedBusinessIncome (r : Resource) (abi5202 : Cents) : Cents :=
  if r.has then abi5202 - ((r.netIncome - r.netAdjustment) + r.refundInterest) else abi5202

/-! ## Partnership members, 5204 -/

structure Costs where
  /-- Gross cost of the manufacturing classes owned at the end of the year and used in it, and rents, each without
  use outside Canada, to earn investment income or in resource activities. -/
  grossCost : Cents := 0
  rent : Cents := 0
  /-- Salaries and wages, and amounts paid others for management, administration, SR&ED or employees' functions,
  without what the definition leaves out. -/
  labour : Cents := 0
  /-- The parts directly in qualified activities. -/
  qualifiedGrossCost : Cents := 0
  qualifiedRent : Cents := 0
  qualifiedLabour : Cents := 0
  deriving Repr, DecidableEq, Inhabited

structure Member where
  own : Costs
  partnership : Costs
  /-- (c)(i), (ii): the corporation's share of the partnership's income or loss, and that income or loss. -/
  shareOfIncome : Cents
  partnershipIncome : Cents
  deriving Repr, DecidableEq, Inhabited

def Member.share (m : Member) (x : Cents) : Cents :=
  if m.partnershipIncome = 0 then 0 else x * m.shareOfIncome / m.partnershipIncome

/-- Cost of capital: (a) 10% of gross cost, (b) rents, (c) the share of the partnership's. -/
def Member.costOfCapital (m : Member) : Cents :=
  m.own.grossCost / 10 + m.own.rent + m.share (m.partnership.grossCost / 10 + m.partnership.rent)

def Member.costOfLabour (m : Member) : Cents := m.own.labour + m.share m.partnership.labour

/-- The qualified part of the cost of capital and of labour, own and through the partnership. -/
def Member.qualifiedCapital (m : Member) : Cents :=
  m.own.qualifiedGrossCost / 10 + m.own.qualifiedRent +
    m.share (m.partnership.qualifiedGrossCost / 10 + m.partnership.qualifiedRent)

def Member.qualifiedLabour (m : Member) : Cents := m.own.qualifiedLabour + m.share m.partnership.qualifiedLabour

def Member.mpCapital (m : Member) : Cents := min m.costOfCapital (m.qualifiedCapital * 100 / 85)
def Member.mpLabour (m : Member) : Cents := min m.costOfLabour (m.qualifiedLabour * 100 / 75)

/-- "gross cost" of partnership property: capital cost once available for use (a majority-interest partner's gross
cost if acquired from one); otherwise nil. -/
def grossCost (availableForUse : Bool) (capitalCost : Cents) (fromMajorityPartner : Option Cents) : Cents :=
  if availableForUse then fromMajorityPartner.getD capitalCost else 0

/-! ## Into `ManufacturingProcessing` -/

/-- 5203(1) for a corporation with no partnership: the costs without the resource parts. -/
def resourceFacts (r : Resource) (f : ManufacturingProcessing.Facts) : ManufacturingProcessing.Facts :=
  if r.has then
    { f with adjustedBusinessIncome := r.adjustedBusinessIncome f.adjustedBusinessIncome,
             grossCapital := f.grossCapital - r.resourceGrossCost, rentalCost := f.rentalCost - r.resourceRent,
             labour := f.labour - r.resourceLabour }
  else f

/-- 5204: the costs of a partnership member, the qualified parts in the 100/85 and 100/75 form the module applies. -/
def memberFacts (m : Member) (f : ManufacturingProcessing.Facts) : ManufacturingProcessing.Facts :=
  { f with grossCapital := m.costOfCapital * 10, rentalCost := 0, qualifiedCapital := m.qualifiedCapital,
           labour := m.costOfLabour, qualifiedLabour := m.qualifiedLabour }

/-! ## Truths -/

theorem no_resource_same (r : Resource) (a : Cents) (h : r.has = false) : r.adjustedBusinessIncome a = a := by
  simp [Resource.adjustedBusinessIncome, h]

theorem abi_le (r : Resource) (a : Cents) : r.adjustedBusinessIncome a ≤ a := by
  unfold Resource.adjustedBusinessIncome; split
  · exact Nat.sub_le _ _
  · exact Nat.le_refl _

theorem mp_capital_le (m : Member) : m.mpCapital ≤ m.costOfCapital := Nat.min_le_left _ _

theorem member_capital_same (m : Member) (f : ManufacturingProcessing.Facts) :
    ManufacturingProcessing.costOfCapital (memberFacts m f) = m.costOfCapital := by
  simp [memberFacts, ManufacturingProcessing.costOfCapital]

def explain (m : Member) : Finding :=
  let c := formatCents
  ⟨decide (0 < m.mpCapital + m.mpLabour),
    [⟨s!"Cost of capital {c m.costOfCapital} (manufacturing {c m.mpCapital}), cost of labour {c m.costOfLabour} " ++
      s!"(manufacturing {c m.mpLabour}), with the partnership share.", "ITR 5204"⟩], []⟩

end Canteen.ITA.ManufacturingAdjustments
