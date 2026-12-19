import Canteen.ITA.S8.EmploymentExpenses

/-!
# Tests: employment expenses (8(1)(h), (h.1), (i), 8(2), (4), (10), (13))

Constructed examples.
-/

namespace Canteen.Tests.EmploymentExpenses

open Canteen Canteen.ITA Canteen.ITA.EmploymentExpenses

-- Dana, a field technician on salary, must pay her own travel and car costs, has her employer's form, and spent $3,000
-- on hotels, $400 on meals on overnight trips and $250 on lunches in town, and $6,000 on her car; she pays $800 of
-- professional dues and works from her basement office every day ($2,400 of utilities and rent).
def dana : Employee :=
  { income := 7000000, away := true, paysTravel := true, paysVehicle := true, certified := true,
    travel := 300000, longTripMeals := 40000, otherMeals := 25000, vehicle := 600000, dues := 80000,
    workSpace := some { principal := true, expenses := 240000 } }
example : travelDeduction dana = 340000 := by decide
example : vehicleDeduction dana = 600000 := by decide
example : total dana = 1260000 := by decide

-- Without the form, only her dues.
def danaNoForm : Employee := { dana with certified := false }
example : total danaNoForm = 80000 := by decide

-- If her employer paid a reasonable per-kilometre allowance excluded from income, no car deduction.
def danaAllowance : Employee := { dana with vehicleAllowance := true }
example : vehicleDeduction danaAllowance = 0 := by decide

-- A home office used only now and then, not the principal place of work nor for meeting clients: nothing.
def danaOccasional : Employee := { dana with workSpace := some { principal := false, expenses := 240000 } }
example : workSpaceDeduction danaOccasional = 0 := by decide

-- A part-time employee earning $2,000, with $2,400 of work space costs and $500 of supplies: $1,500 for the work space
-- this year and $900 carried forward.
def sam : Employee :=
  { income := 200000, certified := true, rentAndSupplies := 50000,
    workSpace := some { principal := true, expenses := 240000 } }
example : workSpaceDeduction sam = 150000 := by decide
example : carryForward sam = 90000 := by decide
-- Next year the $900 is added to that year's costs.
def samNext : Employee :=
  { income := 500000, certified := true, workSpace := some { principal := true, expenses := 240000, carriedForward := 90000 } }
example : workSpaceDeduction samNext = 330000 := by decide

example : (explain dana).conclusion = true := by decide
