import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Social assistance, workers' compensation and other amounts included then deducted (56(1)(u), (v), 81(1)(h), 110(1)(f))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-56-1-u-v-81-1-h-110-1-f.txt`):

**56(1)(u)** A means, needs or income-tested social assistance payment is income of (i) the recipient, unless married
or in a common-law partnership, living with the partner when it was received and with lower income than the partner,
or (ii) the recipient's partner, living together, if the recipient's income is lower. **(v)** Workers' compensation for
injury, disability or death is income. **110(1)(f)** In computing taxable income, the taxpayer deducts the social
assistance so included (or included as a provincial pension-like payment under 56(1)(a)(i)(A)), and to the extent
included in income: (i) amounts exempt by a tax treaty, (ii) workers' compensation (other than to the employer), (iii)
income from a prescribed international organization, (iv) income from a prescribed international non-governmental
organization for a non-citizen who came to Canada only for it, and (v) Canadian Forces or police pay on a deployed
international operational mission up to a Lieutenant-Colonel's maximum pay. **81(1)(h)** An individual's income
excludes social assistance received for the benefit of another individual who is not their spouse or related to them
or their spouse, who lives in their principal residence (or for whom it is maintained), and for whom no family
allowance is payable for the period: kinship and foster care payments.

Incomes, the household, each amount's nature and the Lieutenant-Colonel pay are given.
-/

namespace Canteen.ITA.SocialAssistance

open Canteen

/-- 56(1)(u): who includes a payment. `true` means the recipient, `false` the cohabiting partner. -/
def recipientIncludes (cohabiting : Bool) (recipientIncome partnerIncome : Cents) : Bool :=
  !(cohabiting && decide (recipientIncome < partnerIncome))

structure Care where
  /-- The other individual is not the taxpayer's spouse or related to the taxpayer or the spouse. -/
  unrelated : Bool
  /-- They live in the taxpayer's principal residence, or it is maintained for them, throughout the period. -/
  livesThere : Bool
  /-- A family allowance is payable for them for the period. -/
  familyAllowance : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 81(1)(h): the payment for their care is exempt. -/
def careExempt (c : Care) : Bool := c.unrelated && c.livesThere && !c.familyAllowance

structure Year where
  /-- Social assistance included under 56(1)(u) (or 56(1)(a)(i)(A)). -/
  socialAssistance : Cents := 0
  /-- 56(1)(v) workers' compensation, not received as employer. -/
  workersComp : Cents := 0
  /-- (f)(i), (iii), (iv): treaty-exempt and international organization income included. -/
  otherExempt : Cents := 0
  /-- (f)(v): pay on a deployed international operational mission. -/
  missionPay : Cents := 0
  /-- (f)(v)(B): what a Lieutenant-Colonel's maximum pay would have been. -/
  ltColPay : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 110(1)(f). -/
def deduction (y : Year) : Cents :=
  y.socialAssistance + y.workersComp + y.otherExempt + min y.missionPay y.ltColPay

def explain (y : Year) : Finding :=
  let f := formatCents
  ⟨deduction y > 0,
    [⟨s!"Social assistance {f y.socialAssistance} and workers' compensation {f y.workersComp} are in income.",
      "ITA 56(1)(u), (v)"⟩,
     ⟨s!"Deducted from taxable income {f (deduction y)}.", "ITA 110(1)(f)"⟩],
    ["each amount's nature", "the Lieutenant-Colonel pay"]⟩

/-! ## Truths -/

/-- Social assistance and workers' compensation add nothing to taxable income: what is included is deducted. -/
theorem washes (y : Year) (h : y.otherExempt = 0) (hm : y.missionPay = 0) :
    deduction y = y.socialAssistance + y.workersComp := by
  simp [deduction, h, hm]

/-- Mission pay is deducted only up to a Lieutenant-Colonel's. -/
theorem mission_le (y : Year) : deduction y ≤ y.socialAssistance + y.workersComp + y.otherExempt + y.ltColPay :=
  Nat.add_le_add_left (Nat.min_le_right _ _) _

/-- A single recipient always includes the payment. -/
theorem single (r p : Cents) : recipientIncludes false r p = true := rfl

/-- A cohabiting recipient with the lower income does not include it: the partner does. -/
theorem higher_income (r p : Cents) (h : r < p) : recipientIncludes true r p = false := by
  simp [recipientIncludes, h]

/-- Care for a relative is never exempt under 81(1)(h). -/
theorem relative (c : Care) (h : c.unrelated = false) : careExempt c = false := by simp [careExempt, h]

/-- `explain` concludes a deduction exactly when there is one. -/
theorem explain_sound (y : Year) : (explain y).conclusion = decide (deduction y > 0) := rfl

end Canteen.ITA.SocialAssistance
