import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S20.IncomeAndDeductionItems

/-!
# Accessibility renovations and devices, and refunded duties: 20(1)(qq), (rr), 12(1)(z.6) and Regulations 8800, 8801

*Income Tax Act*, as consolidated to 2026-10-29, and *Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in
`statute/ITA-20-1-qq-rr-12-1-z.6-ITR-8800-8801.txt`):

**20(1)(qq)** A taxpayer may deduct, notwithstanding 18(1)(a), (b) and (h), an amount paid in the year for prescribed
renovations or alterations to a building it uses primarily to earn income from the building or a business, made to
enable individuals with a mobility impairment to gain access to the building or be mobile within it. **(rr)** And an
amount paid in the year for a prescribed disability-specific device or equipment.

**12(1)(z.6)** Income includes a refund received in the year of an amount deducted under 20(1)(vv) (countervailing or
anti-dumping duty) for any year.

**Regulation 8800** The prescribed renovations and alterations are (a) installing an interior or exterior ramp or a
hand-activated electric door opener, and (b) modifying a bathroom, elevator or doorway for use by a person in a
wheelchair. **8801** The prescribed devices and equipment are (a) an elevator car position indicator (such as a braille
panel or audio signal) for individuals with a sight impairment, (b) a visual fire alarm indicator, a listening device
for group meetings or a telephone device for individuals with a hearing impairment, and (c) disability-specific
computer software or a hardware attachment.

The building's use, the purpose and the amounts are given. What does not qualify is left to the ordinary rules
(capitalized, with capital cost allowance).
-/

namespace Canteen.ITA.AccessibilityOutlays

open Canteen

/-- Regulation 8800. -/
inductive Renovation where
  | ramp
  | doorOpener
  /-- A bathroom, elevator or doorway modified for wheelchair use. -/
  | wheelchairModification
  | other
  deriving Repr, DecidableEq, Inhabited

/-- Regulation 8801. -/
inductive Device where
  | elevatorIndicator
  | visualFireAlarm
  | listeningDevice
  | telephoneDevice
  | software
  | hardwareAttachment
  | other
  deriving Repr, DecidableEq, Inhabited

def Renovation.prescribed : Renovation → Bool
  | .other => false
  | _ => true

def Device.prescribed : Device → Bool
  | .other => false
  | _ => true

inductive Outlay where
  /-- (qq): `incomeBuilding`: the building is used primarily to earn income from it or a business; `forMobility`: made
  so mobility-impaired individuals can enter or move within it. -/
  | renovation (kind : Renovation) (incomeBuilding forMobility : Bool)
  /-- (rr). -/
  | device (kind : Device)
  deriving Repr, DecidableEq, Inhabited

def Outlay.deductible : Outlay → Bool
  | .renovation k b m => k.prescribed && b && m
  | .device k => k.prescribed

/-- The year's 20(1)(qq) and (rr) deduction. -/
def deduction (outlays : List (Outlay × Cents)) : Cents :=
  ((outlays.filter (·.1.deductible)).map (·.2)).sum

/-- What is left to the ordinary rules. -/
def capitalized (outlays : List (Outlay × Cents)) : Cents :=
  ((outlays.filter (!·.1.deductible)).map (·.2)).sum

/-- 12(1)(z.6): a refund of a duty, included if it was deductible under 20(1)(vv). -/
def dutyRefund (onDepreciable : Bool) (refund : Cents) : Cents :=
  if (IncomeAndDeductionItems.Item.duty onDepreciable).deductible then refund else 0

def explain (outlays : List (Outlay × Cents)) : Finding :=
  let c := formatCents
  ⟨decide (0 < deduction outlays),
    [⟨s!"Deducted in full: {c (deduction outlays)}; left to capital cost allowance: {c (capitalized outlays)}.",
      "ITA 20(1)(qq), (rr); ITR 8800, 8801"⟩],
    ["the building's use", "the purpose", "the amounts"]⟩

/-! ## Truths -/

/-- Every outlay is either deducted or capitalized. -/
theorem split (os : List (Outlay × Cents)) : deduction os + capitalized os = (os.map (·.2)).sum := by
  induction os with
  | nil => rfl
  | cons o os ih =>
    unfold deduction capitalized at *
    have e : ∀ a b c d : Nat, a + b = c → (d + a) + b = d + c ∧ a + (d + b) = d + c := by omega
    cases h : o.1.deductible <;>
      simp only [List.filter_cons, h, Bool.not_true, Bool.not_false, ite_true, ite_false, Bool.false_eq_true,
        List.map_cons, List.sum_cons]
    · exact (e _ _ _ o.2 ih).2
    · exact (e _ _ _ o.2 ih).1

/-- A ramp in a residence (not an income-earning building) is not deductible. -/
theorem personal_ramp (m : Bool) : (Outlay.renovation .ramp false m).deductible = false := rfl

/-- A refund of a duty on depreciable property (never deductible under (vv)) is not included under (z.6). -/
theorem depreciable_refund (r : Cents) : dutyRefund true r = 0 := rfl

/-- `explain` concludes whether anything is deducted in full. -/
theorem explain_sound (os : List (Outlay × Cents)) : (explain os).conclusion = decide (0 < deduction os) := rfl

end Canteen.ITA.AccessibilityOutlays
