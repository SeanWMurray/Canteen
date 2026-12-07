import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# GST/HST and QST input tax credits as government assistance: 248(15) to (18.1)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-248-15-18.1.txt`):

**248(15)** GST on a change of use is incurred immediately afterwards, on acquiring the property. **248(16)** An input
tax credit or GST rebate claimed is government assistance for the property or service (so it reduces cost or the
expense), received: (a)(i) when the GST was paid or payable (the earlier), if that falls in the reporting period of the
claim, or if the registrant's threshold exceeds $500,000 and it claimed at least 120 days before its normal reassessment
period for that year ends; (ii) otherwise, for a registrant with a threshold of $500,000 or less, at the end of the
reporting period of the claim; (iii) otherwise, on the last day of the earliest later taxation year whose normal
reassessment period ends at least 120 days after the claim; (b) a rebate, when received or credited. **(17)** For a
passenger vehicle, zero-emission vehicle or aircraft (ETA 202(4), credits claimed annually), at the start of the next
year if the tax became payable in the reporting period, else at the end of the reporting period. **(17.2)** A 296(5)
deemed claim is for the reporting period of the assessment. **(18)** An amount added to net tax for a credit claimed
earlier is assistance repaid then. **(16.1), (17.1), (17.3), (18.1)** The same for Quebec input tax refunds.

The dates and threshold amounts are given.
-/

namespace Canteen.ITA.SalesTaxCredits

open Canteen

def earlier (a b : Date) : Date := if a.before b then a else b

def within (d start finish : Date) : Bool := !d.before start && !finish.before d

/-! ## When the credit is assistance, 248(16), (16.1) -/

structure Claim where
  paid : Date
  payable : Date
  /-- The reporting period of the claim. -/
  periodStart : Date
  periodEnd : Date
  claimed : Date
  /-- The registrant's ETA 249(1) threshold amount for the fiscal year. -/
  threshold : Cents
  /-- The end of the normal reassessment period for the taxation year that includes the paid/payable time. -/
  normalEnd : Date
  /-- Later taxation years in order: (last day, end of normal reassessment period). -/
  laterYears : List (Date × Date) := []
  deriving Repr, DecidableEq, Inhabited

def Claim.particular (c : Claim) : Date := earlier c.paid c.payable

/-- (a)(i) to (iii): the day the credit is received as assistance (none if no later year qualifies). -/
def Claim.receivedOn (c : Claim) : Option Date :=
  let t := c.particular
  if within t c.periodStart c.periodEnd ||
      (decide (500000_00 < c.threshold) && !c.normalEnd.before (c.claimed.addDays 120)) then some t
  else if decide (c.threshold ≤ 500000_00) then some c.periodEnd
  else (c.laterYears.find? fun (_, n) => !n.before (c.claimed.addDays 120)).map (·.1)

/-- (b): a rebate is assistance when received or credited. -/
def rebateReceivedOn (received : Date) : Date := received

/-! ## Vehicles and aircraft, 248(17), (17.1) -/

/-- (17): the day for a passenger vehicle or aircraft credit: the start of the next year if the tax became payable in
the reporting period, otherwise the end of the reporting period. -/
def vehicleReceivedOn (payableInPeriod : Bool) (nextYearStart periodEnd : Date) : Date :=
  if payableInPeriod then nextYearStart else periodEnd

/-! ## Deemed claims, recapture and change of use, 248(15), (17.2), (18), (18.1) -/

/-- (17.2): a 296(5) credit is claimed in the reporting period that includes the assessment. -/
def deemedClaimPeriod (periods : List (Date × Date)) (assessment : Date) : Option (Date × Date) :=
  periods.find? fun (s, e) => within assessment s e

/-- (16), (18): the property's cost net of assistance: the cost less credits, plus credits recaptured (repaid). -/
def netCost (cost credits recaptured : Cents) : Cents := cost - credits + recaptured

/-- (15): GST on a change of use is added to the cost of acquiring the property. -/
def costAfterChangeOfUse (cost gstOnChange : Cents) : Cents := cost + gstOnChange

theorem rebate_same (d : Date) : rebateReceivedOn d = d := rfl

theorem netCost_le (c k : Cents) : netCost c k 0 ≤ c := Nat.sub_le _ _

def explain (c : Claim) : Finding :=
  ⟨c.receivedOn.isSome,
    [⟨match c.receivedOn with
      | some d => s!"The input tax credit is assistance received on {d}."
      | none => "No later year qualifies yet.", "ITA 248(16)"⟩], []⟩

end Canteen.ITA.SalesTaxCredits
