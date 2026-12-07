import Canteen.ITA.S210_2.DesignatedBeneficiaries

/-!
# Tests: 210, 210.2, 210.3

Constructed examples.
-/

namespace Canteen.Tests.DesignatedBeneficiaries

open Canteen Canteen.ITA Canteen.ITA.DesignatedBeneficiaries

-- 210(1): a non-resident is designated; a pension fund that bought its interest from another beneficiary is, unless
-- always held by exempt persons; an RRSP that got it from its annuitant is not; a family trust with a US beneficiary is.
example : (Beneficiary.nonResident false).designated = true ∧ (Beneficiary.exemptAcquirer false false).designated = true := by decide
example : (Beneficiary.exemptAcquirer true false).designated = false ∧ (Beneficiary.exemptAcquirer false true).designated = false := by decide
example : (Beneficiary.trust false true).designated = true ∧ (Beneficiary.trust true true).designated = false := by decide

-- Designated income: $300,000 of Canadian rent and $50,000 of business income, $20,000 of business loss, and
-- $100,000 of portfolio dividends (not counted): $330,000.
def items : List (Source × Cents × Cents) :=
  [(.canadianRealProperty, 300000_00, 0), (.canadianBusiness, 50000_00, 20000_00), (.other, 100000_00, 0)]
example : designatedIncome items = 330000_00 := by decide

-- 210.2(1): a family trust with a US beneficiary, $430,000 of income, deducting $430,000: 40% of $330,000.
def family : List Beneficiary := [.resident, .nonResident false]
example : partXII2Tax .other family 330000_00 430000_00 430000_00 = 132000_00 := by decide
-- Deducting only $120,000: 40% of $200,000.
example : partXII2Tax .other family 330000_00 430000_00 120000_00 = 80000_00 := by decide
-- All residents, or a mutual fund trust: none; 210.3(2): a non-resident taxed on the rent under Part I: none.
example : partXII2Tax .other [.resident] 330000_00 430000_00 430000_00 = 0 := by decide
example : partXII2Tax .other [.resident, .nonResident true] 330000_00 430000_00 430000_00 = 0 := by decide

-- 210.2(2): an amateur athlete trust's $30,000 143.1(2) amount for a non-resident athlete: $20,000.
example : amateurTrustTax true 30000_00 = 20000_00 := by decide

-- (3): the resident beneficiary with $215,000 of the $430,000 allocated: half the $132,000 as a credit; the US
-- beneficiary: none.
example : credit .resident 132000_00 215000_00 430000_00 = 66000_00 ∧ credit (.nonResident false) 132000_00 215000_00 430000_00 = 0 := by decide
-- (4): a partnership allocated $66,000; a member with $50,000 of the $215,000 received: $15,348.83.
example : memberCredit 66000_00 50000_00 215000_00 = 15348_83 := by decide
-- (5): due 90 days after the year.
example : returnDue 365 = 455 := by decide

example : (explain .other family 330000_00 430000_00 430000_00).conclusion = true := by decide

end Canteen.Tests.DesignatedBeneficiaries
