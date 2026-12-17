import Canteen.ITA.S125.SpecifiedCorporateIncome

/-!
# Tests: sorting active business income for the small business deduction (125(7) "specified corporate income" (a)(i),
# "specified farming or fishing income", "income of the corporation for the year from an active business")

Constructed examples.
-/

namespace Canteen.Tests.SpecifiedCorporateIncome

open Canteen Canteen.ITA Canteen.ITA.SpecifiedCorporateIncome

-- Mgmtco earns $300,000 for management services to Dentco, a private corporation owned by Mgmtco's shareholder's
-- spouse, and $50,000 from arm's length clients: not mostly arm's length, so the $300,000 is specified corporate income.
def dentco : Sale := { income := 30000000, customer := .privateCorporation true false }
def clients : Sale := { income := 5000000, customer := .other true }
def mgmtco : Facts := { sales := [dentco, clients] }
example : mostlyArmsLength mgmtco = false := by decide
example : servicesToPrivate mgmtco = 30000000 ∧ ownActiveIncome mgmtco = 5000000 := by decide
example : (explain mgmtco).conclusion = true := by decide

-- With $3,000,000 from arm's length clients, 90.9% is arm's length: nothing is specified corporate income.
def bigger : Facts := { sales := [dentco, { clients with income := 300000000 }] }
example : mostlyArmsLength bigger = true ∧ servicesToPrivate bigger = 0 ∧ ownActiveIncome bigger = 330000000 := by decide

-- The judgment can be given the other way.
example : servicesToPrivate { bigger with substantiallyAll := some false } = 30000000 := by decide

-- An arm's length partnership in which the shareholder's brother holds an interest does not count as arm's length.
def firm : Sale := { income := 30000000, customer := .partnership true true }
example : armsLengthIncome { sales := [firm, dentco] } = 0 := by decide

-- Specified farming or fishing income: Farmco sells $400,000 of grain to Millco, a private corporation in which Farmco's
-- shareholder holds 5% and with which Farmco deals at arm's length: excluded, and it stays Farmco's own active income.
def grain : Sale := { income := 40000000, customer := .privateCorporation true true, farmingOrFishing := true }
def farmco : Facts := { sales := [grain] }
example : grain.specifiedFarming = true ∧ servicesToPrivate farmco = 0 ∧ ownActiveIncome farmco = 40000000 := by decide
-- Sold instead to a non-arm's length private corporation: caught.
example : servicesToPrivate { sales := [{ grain with customer := .privateCorporation true false }] } = 40000000 := by decide

-- "income ... from an active business": $20,000 of property income (rent) is taken out, and a $10,000 12(10.2) amount
-- added.
example : ownActiveIncome { bigger with propertyIncome := 2000000, nisaAmount := 1000000 } = 329000000 := by decide

-- Into the small business deduction: Mgmtco's $300,000 counts only within the $200,000 of business limit Dentco assigns.
def sbd : SmallBusinessDeduction.Facts :=
  { activeIncome := 0, taxableIncome := 35000000, businessLimit := 50000000, assignedFromPrivate := 20000000 }
example : SmallBusinessDeduction.paraA (sorted mgmtco sbd) = 25000000 := by decide

end Canteen.Tests.SpecifiedCorporateIncome
