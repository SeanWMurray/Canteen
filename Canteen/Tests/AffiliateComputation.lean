import Canteen.ITA.S95.AffiliateComputation

/-!
# Tests: computing a foreign affiliate's income, 95(2)(g.04), (g.1), (g.2), (j), (w), (x)

Constructed examples.
-/

namespace Canteen.Tests.AffiliateComputation

open Canteen Canteen.ITA Canteen.ITA.AffiliateComputation

/-! ## (g.04) -/

-- Canco repays a US$ loan from its wholly-owned US affiliate: a $100,000 currency gain to Canco, a $100,000 loss to
-- the affiliate. 39(2.1) reduces Canco's gain to nil; (g.04) reduces the affiliate's loss to nil.
def repay : UpstreamLoanCurrency.Repayment :=
  { amount := 10000000, mirror := 10000000,
    creditors := [{ entities := [{ relation := .borrower, participatingBp := 10000 }] }] }
example : repay.reduction = 10000000 := by decide
example : creditorSide repay (.affiliate 10000) = 0 := by decide
-- Canco owns 60% of the creditor: 39(2.1) reduces its gain by $60,000; the affiliate's loss by $60,000 / 60%, capped at
-- the whole $100,000.
def sixty : UpstreamLoanCurrency.Repayment :=
  { repay with creditors := [{ entities := [{ relation := .borrower, participatingBp := 6000 }] }] }
example : sixty.reduction = 6000000 := by decide
example : reduction 10000000 6000000 (.affiliate 6000) = 10000000 := by decide
-- The affiliate's loss is $150,000 (a different currency movement): it is reduced by $100,000 and $50,000 is left.
example : adjusted 15000000 6000000 (.affiliate 6000) = 5000000 := by decide
-- A creditor partnership, 50% of whose loss goes to the affiliate member, 60% owned: A/(B × C) = $60,000 / 30%:
-- $200,000, capped at the $150,000 loss.
example : reduction 15000000 6000000 (.partnership 5000 6000) = 15000000 := by decide
example : reduction 30000000 6000000 (.partnership 5000 6000) = 20000000 := by decide
-- No qualifying entity: no reduction either side.
example : reduction 10000000 0 (.affiliate 0) = 0 := by decide

/-! ## (g.1) -/

-- A $1 million loan to the affiliate's investment business is forgiven: the 80(13) amount is $500,000, and FAPI's A.1
-- brings in the whole $1 million.
example : forgivenessAmount 100000000 true = 50000000 ∧ fapiA1 100000000 true = 100000000 := by decide
-- A loan whose interest would not be deductible in computing FAPI is not a commercial debt obligation.
example : fapiA1 100000000 false = 0 := by decide

/-! ## (g.2) -/

-- One Canadian shareholder files with its return: deemed filed. Two must elect jointly and both file.
example : electionFiled [true] false = true := by decide
example : electionFiled [true, true] true = true ∧ electionFiled [true, false] true = false := by decide
example : electionFiled [true, true] false = false ∧ electionFiled [] true = false := by decide

/-! ## (w) -/

-- A Barbados affiliate sells into the US through a US branch, and into Canada without a permanent establishment but
-- with income taxed here: it carries on business in Barbados, the US and Canada, but not in Mexico, where it has no
-- permanent establishment.
def barbados : Country := ⟨"Barbados", false, 50000000, 0⟩
def us : Country := ⟨"US", false, 20000000, 0⟩
def mexico : Country := ⟨"Mexico", false, 0, 0⟩
def canada : Country := ⟨"Canada", true, 0, 5000000⟩
example : carriedOn [barbados, us, mexico, canada] = ["Barbados", "US", "Canada"] := by decide
-- Sales into Canada not subject to Part I tax: not carried on in Canada.
example : carriedOn [barbados, { canada with subjectToPartI := 0 }] = ["Barbados"] := by decide
-- A loss attributable to the US branch still counts.
example : ({ us with attributable := -1000000 } : Country).carriesOn = true := by decide

/-! ## (x) -/

example : loss (-2500000) = 2500000 ∧ income (-2500000) = 0 := by decide
example : loss 2500000 = 0 ∧ income 2500000 = 2500000 := by decide

end Canteen.Tests.AffiliateComputation
