import Canteen.ITA.S20.AccessibilityOutlays

/-!
# Tests: accessibility renovations and devices, and refunded duties (20(1)(qq), (rr), 12(1)(z.6), Regulations 8800, 8801)

Constructed examples.
-/

namespace Canteen.Tests.AccessibilityOutlays

open Canteen Canteen.ITA Canteen.ITA.AccessibilityOutlays

-- A restaurant company renovates its leased premises: a $40,000 exterior ramp, $15,000 to widen the washroom for
-- wheelchairs, $8,000 of braille elevator panels, $3,000 of screen reader software, and $60,000 of new flooring.
def year : List (Outlay × Cents) :=
  [(.renovation .ramp true true, 4000000), (.renovation .wheelchairModification true true, 1500000),
   (.device .elevatorIndicator, 800000), (.device .software, 300000), (.renovation .other true true, 6000000)]
-- $66,000 deducted in full; the flooring is capital.
example : deduction year = 6600000 ∧ capitalized year = 6000000 := by decide

-- A ramp at the owner's cottage is not deductible.
example : deduction [(.renovation .ramp false true, 4000000)] = 0 := by decide
-- A ramp built for loading deliveries, not for mobility access, is not deductible.
example : deduction [(.renovation .ramp true false, 4000000)] = 0 := by decide

-- An importer deducted $250,000 of anti-dumping duty on steel inventory under 20(1)(vv); $100,000 is refunded:
-- included under 12(1)(z.6). A refund of duty on a machine (depreciable) is not.
example : dutyRefund false 10000000 = 10000000 ∧ dutyRefund true 10000000 = 0 := by decide

#guard (explain year).conclusion
