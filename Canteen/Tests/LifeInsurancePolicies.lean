import Canteen.ITA.S148.LifeInsurancePolicies

/-!
# Tests: 148

Constructed examples.
-/

namespace Canteen.Tests.LifeInsurancePolicies

open Canteen Canteen.ITA Canteen.ITA.LifeInsurancePolicies

-- 148(1): a corporation surrenders a policy for $180,000 with an adjusted cost basis of $60,000: $120,000; an RRSP
-- annuity: nothing.
example : income .none 180000_00 60000_00 = 120000_00 ∧ income .rrsp 180000_00 60000_00 = 0 := by decide

-- 148(9) "disposition": a collateral assignment to a bank, a lapse reinstated 45 days after the year-end, and a death
-- benefit under an exempt policy: not dispositions; reinstated after 90 days, or a non-exempt policy's death benefit:
-- dispositions; exercising a policy option other than conversion to an annuity: not.
example : Event.collateralAssignment.disposition = false ∧ (Event.lapse (some 45)).disposition = false := by decide
example : (Event.lapse (some 90)).disposition = true ∧ (Event.deathBenefit false).disposition = true := by decide
example : (Event.deathBenefit true).disposition = false ∧ (Event.exerciseProvision false).disposition = false := by decide
example : Event.policyLoan.disposition = true ∧ (Event.exerciseProvision true).disposition = true := by decide

-- 148(2)(a): a $5,000 policy dividend, $3,000 applied to premiums: $2,000 of proceeds.
example : dividendProceeds 5000_00 3000_00 = 2000_00 := by decide
-- (2)(b): the death of the life insured under a non-exempt policy: a disposition at the accumulating fund.
example : deathDisposition false = true ∧ atAccumulatingFund 75000_00 = (75000_00, 75000_00) := by decide

-- 148(9) "proceeds" (a): a $200,000 cash surrender value, $40,000 of loans repaid on surrender and $2,000 of
-- premiums due: $158,000.
def full : Surrender := { cashSurrenderValue := 200000_00, loanReduction := 40000_00, unpaidPremiums := 2000_00 }
example : full.proceeds = 158000_00 := by decide
-- A post-2016 partial surrender reducing a $40,000 loan of which $10,000 financed premiums: only $10,000 counts, and
-- (4.01) the other $30,000 is a deemed repayment.
def part : Surrender :=
  { cashSurrenderValue := 100000_00, loanReduction := 40000_00, premiumLoanReduction := 10000_00,
    partialPost2016 := true }
example : part.proceeds = 90000_00 ∧ part.deemedRepayment = 30000_00 := by decide
-- (b): a $50,000 policy loan with $80,000 of cash surrender value and $45,000 of loans outstanding: $35,000.
example : loanProceeds 50000_00 0 80000_00 45000_00 = 35000_00 := by decide

-- 148(4): a quarter of a post-2016 policy's net cash surrender value withdrawn ($25,000 of $100,000), with a $40,000
-- adjusted cost basis: $10,000 of basis for the part.
example : partBase true 120000_00 20000_00 0 = 100000_00 := by decide
example : partCostBasis 40000_00 25000_00 100000_00 = 10000_00 := by decide
-- Withdrawing more than the base takes no more than the whole basis.
example : partCostBasis 40000_00 150000_00 100000_00 = 40000_00 := by decide

-- 148(9) adjusted cost basis: $90,000 of premiums less $35,000 of net cost of pure insurance and $10,000 of earlier
-- proceeds, plus $2,000 included on that earlier disposition, plus a $12,000 loan repayment limited to $8,000: $55,000.
def basis : Basis :=
  { premiums := 90000_00, netCostOfPureInsurance := 35000_00, proceeds := 10000_00, earlierInclusions := 2000_00,
    repayments := [(12000_00, 8000_00, 0)] }
example : basis.amount = 55000_00 := by decide
-- O: half the policy's reserve on a terminated coverage with a $60,000 basis: $30,000.
example : terminatedCoverage 60000_00 50000_00 0 0 100000_00 0 = 30000_00 := by decide

-- 148(7): a shareholder transfers a policy worth $100,000 with a $150,000 basis to their corporation for $400,000 of
-- consideration in 2025: proceeds and cost of $400,000; before March 22, 2016: the $100,000 value.
example : transferProceeds ⟨2025, 6, 1⟩ 100000_00 400000_00 150000_00 = 400000_00 := by decide
example : transferProceeds ⟨2015, 6, 1⟩ 100000_00 400000_00 150000_00 = 100000_00 := by decide
-- (c): $300,000 of shares and $100,000 of cash taken; a $300,000 paid-up capital increase, all in one class:
-- (300,000 − 400,000 × 300,000/400,000) × 1 = $0; had the paid-up capital been increased by $380,000: $80,000 ground.
example : pucGrind 300000_00 400000_00 300000_00 400000_00 300000_00 = 0 := by decide
example : pucGrind 380000_00 400000_00 300000_00 400000_00 380000_00 = 80000_00 := by decide
-- (d), (e): a $250,000 contributed surplus on a policy worth $100,000: only $100,000 counts.
example : countedContribution 250000_00 100000_00 = 100000_00 := by decide

-- 148(8): a parent gives a policy on their child's life to the child: at adjusted cost basis.
example : transferAmount (.toChild true true) false ⟨2025, 6, 1⟩ 100000_00 0 30000_00 = 30000_00 := by decide
-- (8.1): to a resident spouse, elected out: 148(7) applies instead (the $100,000 value).
example : transferAmount (.toSpouse true true) false ⟨2025, 6, 1⟩ 100000_00 0 30000_00 = 100000_00 := by decide
example : (Transfer.onDeathToSpouse true false).rollover false = true := by decide
example : (Transfer.toChild true true).rollover true = false := by decide

-- 148(10)(c): in force June 1, application filed May 20: acquired June 1.
example : acquiredOn ⟨2025, 6, 1⟩ ⟨2025, 5, 20⟩ = ⟨2025, 6, 1⟩ := by decide
-- 148(11): a 2010 term policy converted to permanent in 2024: post-2016.
example : treatedPost2016 false true false = true := by decide

example : (explain .none 180000_00 60000_00).conclusion = true := by decide

end Canteen.Tests.LifeInsurancePolicies
