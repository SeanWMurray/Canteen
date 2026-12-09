import Canteen.ITA.S95.AffiliateRegulatedBusiness

/-!
# Tests: debt trading income and regulated foreign businesses deemed carried on in Canada, 95(2)(j.1) to (l)

Constructed examples.
-/

namespace Canteen.Tests.AffiliateRegulatedBusiness

open Canteen Canteen.ITA Canteen.ITA.AffiliateRegulatedBusiness

-- An affiliate with 20 employees that buys and trades third-party loans (not local, not trade receivables) earns
-- $3,000,000: an active business by the employee count, but (l) makes it income from property.
def trader : DebtBusiness := { income := 3000000_00, principalPurposeDebt := true }
example : trader.propertyIncome = 3000000_00 := by decide
-- A licensed bank regulated where it is formed and where it has its branches: not caught.
def bank : DebtBusiness := { trader with regulatedKind := true, regulatedEveryPEAndHome := true }
example : bank.propertyIncome = 0 := by decide
-- The same bank, lending principally to its own group: the exception is lost.
example : { bank with principallyNonArmsLength := true }.propertyIncome = 3000000_00 := by decide
-- Licensed only under the laws of a non-EU parent's home country: not enough.
example : { trader with regulatedKind := true }.caught = true := by decide

-- (j.1): an affiliate reinsuring Canadian risks, a non-qualifying business that a Canadian insurer would need OSFI's
-- supervision for: carried on in Canada, regulated, its life policies Canadian.
def reinsurer : Business := { insurance := true, status := .nonQualifying, wouldBeRegulated := true,
                              lifeInsurance := true }
example : reinsurer.deemed = { inCanada := true, beginsThisYear := false, regulated := true, canadianPolicies := true,
                               insurerStart := false } := by decide

-- (k): a lender that lost its employees this year and so became an investment business, having been an active
-- business last year: carried on in Canada from the start of the year, with 138(11.91) applying.
def lender : Business := { status := .investment, priorStatus := some .active }
example : lender.k = true ∧ lender.deemed.inCanada = true ∧ lender.deemed.insurerStart = true := by decide
-- Already an investment business last year: (k) does not apply (and it insures nothing, so (j.1) does not either).
example : ({ lender with priorStatus := some .investment } : Business).deemed.inCanada = false := by decide
-- A business that was always a taxable Canadian business: neither applies.
example : ({ reinsurer with neverTaxableCanadian := false } : Business).deemed.inCanada = false := by decide

example : (explain trader).conclusion = true := by decide

end Canteen.Tests.AffiliateRegulatedBusiness
