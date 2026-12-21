import Canteen.ITA.S212.PartXIIIExceptions

/-!
# Tests: Part XIII exceptions

Constructed examples.
-/

namespace Canteen.Tests.PartXIIIExceptions

open Canteen Canteen.ITA Canteen.ITA.PartXIIIExceptions

-- A 1947 Canadian trust whose beneficiaries all live in the United Kingdom and whose income all comes from UK
-- residents pays out $10,000: no Part XIII tax.
def oldTrust : Payment := { amount := 1000000, pre1949TrustIncome := true, oneCountry := true }
example : tax oldTrust 25 = 0 := by decide

-- If one beneficiary lives in France, 25% applies: $2,500.
def mixed : Payment := { oldTrust with oneCountry := false }
example : tax mixed 25 = 250000 := by decide

-- Interest on a loan from a Canadian resident to a non-resident spouse attributed back to the lender: exempt.
def spouseLoan : Payment := { amount := 500000, attributed := true }
example : exceptions spouseLoan = ["ITA 212(12)"] := by decide

-- A payment from an employee trust to a former employee abroad: section 212 does not apply.
def plan : Payment := { amount := 300000, benefitPlan := true }
example : exempt plan = true := by decide

example : (explain mixed 25).conclusion = false := by decide
