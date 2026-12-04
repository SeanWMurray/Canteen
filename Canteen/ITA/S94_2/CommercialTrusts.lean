import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 94.2: investments in non-resident commercial trusts

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-94.2.txt`):

**94.2(1)** Subsection (2) applies to a beneficiary under a trust (and any person of which it is a controlled foreign
affiliate) if (a) the trust is an exempt foreign trust (other than one described in (a) to (g) of that definition, the
commercial trusts remaining); (b) either (i) the fixed interests of a class held by the beneficiary, non-arm's length
persons and persons who acquired their interests for consideration the beneficiary gave are worth at least 10% of all the
fixed interests of the class, or (ii) the beneficiary (or that person) has contributed restricted property to the
trust; and (c) the beneficiary is a resident beneficiary, a mutual fund, a controlled foreign affiliate of that person,
or a partnership with such a member.

**94.2(2)** For 18.2, 91(1) to (4), 94.1(1)(a), 95, 111(8) and 233.4, the trust is deemed a non-resident corporation
(a)(i) controlled by the beneficiary (unless (b)(i) is met only for classes of tracking interests), (ii) with, for each
class of fixed interests, a class of 100 shares with the same attributes, and (b) the beneficiary is deemed to hold the
proportion of those 100 shares that its fixed interests' value is of the whole class.

**94.2(3)** In computing the trust's FAPI for 91(1), the part that would be included under 104(13) by all beneficiaries
(if Part I applied to them) is deducted.

**94.2(5)** For tracking interests meeting (1)(b)(i), the separate corporation of 95(11) applies and is controlled by the
beneficiary.

Deemed shares are counted in hundredths of a share.
-/

namespace Canteen.ITA.CommercialTrusts

structure FixedClass where
  /-- Fair market value of all the fixed interests of the class. -/
  total : Cents
  /-- Held by the beneficiary, non-arm's length persons and those who acquired them for the beneficiary's consideration. -/
  group : Cents
  /-- Held by the beneficiary itself. -/
  beneficiary : Cents
  /-- Tracking interests within 95(8). -/
  tracking : Bool := false
  deriving Repr

def FixedClass.tenPercent (c : FixedClass) : Bool := 10 * c.group ≥ c.total

structure Facts where
  /-- (1)(a): an exempt foreign trust not described in (a) to (g) of that definition. -/
  commercialTrust : Bool
  classes : List FixedClass
  /-- (1)(b)(ii). -/
  restrictedProperty : Bool := false
  /-- (1)(c): a resident beneficiary, mutual fund, controlled foreign affiliate, or such a partnership. -/
  eligibleBeneficiary : Bool := true
  deriving Repr

/-- 94.2(1). -/
def Facts.applies (f : Facts) : Bool :=
  f.commercialTrust && (f.classes.any (·.tenPercent) || f.restrictedProperty) && f.eligibleBeneficiary

/-- (2)(a)(i): controlled, unless only tracking classes meet (1)(b)(i). -/
def Facts.controlled (f : Facts) : Bool :=
  f.applies && (f.restrictedProperty || f.classes.any (fun c => c.tenPercent && !c.tracking))

/-- (2)(b): the deemed shares of each class, in hundredths of a share out of 100. -/
def FixedClass.shares (c : FixedClass) : Nat := if c.total = 0 then 0 else 10000 * c.beneficiary / c.total

structure Year where
  /-- The trust's FAPI before (3). -/
  fapi : Cents
  /-- (3)(a): the part that would be included under 104(13) by all beneficiaries. -/
  payable : Cents
  deriving Repr

/-- (3)(a): FAPI after the deduction. -/
def Year.adjusted (y : Year) : Cents := y.fapi - y.payable

/-- 91(1) for a single class: the beneficiary's participating share of the adjusted FAPI. -/
def inclusion (f : Facts) (c : FixedClass) (y : Year) : Cents :=
  if f.applies then y.adjusted * c.shares / 10000 else 0

/-! ## Results -/

/-- Under 10% and no restricted property: outside the section. -/
theorem below_ten (f : Facts) (h : ∀ c ∈ f.classes, 10 * c.group < c.total) (hr : f.restrictedProperty = false) :
    f.applies = false := by
  have : f.classes.any (·.tenPercent) = false := by
    rw [List.any_eq_false]
    intro c hc
    simp [FixedClass.tenPercent, Nat.not_le.mpr (h c hc)]
  simp [Facts.applies, this, hr]

/-- A trust described in (a) to (g) of "exempt foreign trust" (not commercial): outside the section. -/
theorem noncommercial (f : Facts) (h : f.commercialTrust = false) : f.applies = false := by
  simp [Facts.applies, h]

/-- Never more than the 100 shares. -/
theorem shares_le (c : FixedClass) (h : c.beneficiary ≤ c.total) : c.shares ≤ 10000 := by
  unfold FixedClass.shares
  split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (Nat.mul_comm 10000 c.total ▸ Nat.mul_le_mul_left 10000 h)

/-- (3)(a): no double counting: income paid or payable to beneficiaries is not also FAPI. -/
theorem adjusted_add (y : Year) (h : y.payable ≤ y.fapi) : y.adjusted + y.payable = y.fapi := Nat.sub_add_cancel h

/-- All the FAPI distributed: nothing under 91(1). -/
theorem distributed (f : Facts) (c : FixedClass) (y : Year) (h : y.fapi ≤ y.payable) : inclusion f c y = 0 := by
  unfold inclusion Year.adjusted
  rw [Nat.sub_eq_zero_of_le h]
  simp

/-- The inclusion never exceeds the beneficiary's share of the FAPI. -/
theorem inclusion_le (f : Facts) (c : FixedClass) (y : Year) (h : c.beneficiary ≤ c.total) :
    inclusion f c y ≤ y.adjusted := by
  unfold inclusion
  split
  · exact Nat.div_le_of_le_mul (Nat.mul_comm 10000 _ ▸ Nat.mul_le_mul_left _ (shares_le c h))
  · exact Nat.zero_le _

def explain (f : Facts) (c : FixedClass) (y : Year) : Finding :=
  ⟨f.applies, [⟨s!"Non-resident commercial trust deemed a controlled foreign affiliate: {formatCents (inclusion f c y)} of FAPI included.", "ITA 94.2(2), (3); 91(1)"⟩], []⟩

end Canteen.ITA.CommercialTrusts
