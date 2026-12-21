import Canteen.ITA.S127_4.LabourSponsoredCredit

/-!
# Tests: the labour-sponsored funds tax credit

Constructed examples.
-/

namespace Canteen.Tests.LabourSponsoredCredit

open Canteen Canteen.ITA Canteen.ITA.LabourSponsoredCredit

-- Sylvie buys $5,000 of a Quebec labour fund's shares for an RRSP in February 2027, claimed for 2026: 15% is $750.
def quebec : Acquisition := { netCost := 500000, provincial := true, claimYear := 2026 }
example : credit quebec = 75000 := by decide
example : limit [quebec] 0 = 75000 := by decide

-- $10,000 gives $1,500 of credit, but the limit is $750.
def bigger : Acquisition := { quebec with netCost := 1000000 }
example : limit [bigger] 0 = 75000 := by decide

-- $3,000 bought in January 2027 and claimed for 2026 cannot be claimed again for 2027.
def january : Acquisition := { quebec with netCost := 300000 }
example : limit [january] 45000 = 0 := by decide

-- A federally registered fund's shares give 5% for 2016 and nothing after.
def federal16 : Acquisition := { netCost := 500000, provincial := false, claimYear := 2016 }
example : credit federal16 = 25000 := by decide
def federal17 : Acquisition := { federal16 with claimYear := 2017 }
example : credit federal17 = 0 := by decide

-- A share issued in exchange for another gives nothing.
def swapped : Acquisition := { quebec with exchanged := true }
example : credit swapped = 0 := by decide

example : (explain [quebec] 0).conclusion = true := by decide
