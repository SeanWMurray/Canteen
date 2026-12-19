import Canteen.ITA.S108.TestamentaryTrust

/-!
# Tests: testamentary and inter vivos trusts, and a trust's eligible taxable capital gains (108(1))

Constructed examples.
-/

namespace Canteen.Tests.TestamentaryTrust

open Canteen Canteen.ITA Canteen.ITA.TestamentaryTrust

-- Under Rosa's will, her estate and a trust for her grandchildren arise on her death, funded only from her property.
def rosaTrust : Trust := { onDeath := true }
example : testamentary rosaTrust = true := by decide

-- Her son later adds $50,000 of his own to the grandchildren's trust: it becomes inter vivos.
def added : Trust := { onDeath := true, otherContributions := true }
example : interVivos added = true := by decide

-- The trust borrows $100,000 from Rosa's daughter, a beneficiary, to buy a house: tainted.
def loan : Trust := { onDeath := true, debts := [⟨.other, true⟩] }
example : testamentary loan = false := by decide

-- A bank loan, guaranteed by no one: fine. A distribution payable to the daughter: fine.
def bank : Trust := { onDeath := true, debts := [⟨.other, false⟩, ⟨.entitlement, true⟩] }
example : testamentary bank = true := by decide

-- The daughter pays the estate's funeral bill in the third month and is repaid with an equal-value painting in month
-- nine: excepted, even if a stranger would not have paid. After the first year, the arm's length test applies.
def funeral : Trust := { onDeath := true, debts := [⟨.payment true false true, true⟩] }
example : testamentary funeral = true := by decide
def lateBill : Trust := { onDeath := true, debts := [⟨.payment true false false, true⟩] }
example : testamentary lateBill = false := by decide

-- An alter ego trust set up during life is inter vivos.
example : interVivos { onDeath := false } = true := by decide

-- A 1979 will trust holding $300,000 from the death and $100,000 later contributed before mid-1982 stays testamentary;
-- if the later property grew to outweigh the death property at acquisition values, it would not.
example : testamentary { onDeath := true, pre1981 := true, otherValue := 10000000, deathValue := 30000000 } = true := by decide
example : testamentary { onDeath := true, pre1981 := true, otherValue := 40000000, deathValue := 30000000 } = false := by decide

-- A trust's eligible taxable capital gains: annual gains limit $60,000; cumulative limit $90,000 less $45,000 designated
-- before: $45,000.
example : eligibleGains 6000000 9000000 4500000 = 4500000 := by decide

example : (explain rosaTrust).conclusion = true := by decide
