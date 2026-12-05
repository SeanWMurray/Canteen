import Canteen.ITA.S142_7.ForeignBankBranch

/-!
# Tests: 142.7

Constructed examples.
-/

namespace Canteen.Tests.ForeignBankBranch

open Canteen Canteen.ITA Canteen.ITA.ForeignBankBranch

-- (1): a Canadian bank subsidiary affiliated since 1998: a Canadian affiliate; a leasing company not under a 521(1)
-- order is not; (2): a predecessor's affiliate after a 2005 foreign merger is.
example : ({} : Affiliate).canadianAffiliate = true := by decide
example : ({ kind := .permittedEntity false } : Affiliate).canadianAffiliate = false := by decide
example : ({ affiliatedSince1999 := false, predecessorAffiliate := true, affiliatedSinceMerger := true } : Affiliate).canadianAffiliate = true := by decide
example : entrantBank true true = true ∧ entrantBank false true = false := by decide

-- (11)(c): a 534(1) order on September 1, 2001: the window runs to September 1, 2002.
example : windowEnd ⟨2001, 9, 1⟩ = ⟨2002, 9, 1⟩ := by decide
-- An order on March 1, 2001: the later of March 1, 2002 and June 14, 2002.
example : windowEnd ⟨2001, 3, 1⟩ = ⟨2002, 6, 14⟩ := by decide
-- An order on January 10, 2004: capped at June 14, 2004.
example : windowEnd ⟨2004, 1, 10⟩ = ⟨2004, 6, 14⟩ := by decide
example : plusYears ⟨2004, 2, 29⟩ 1 = ⟨2005, 2, 28⟩ := by decide

def transferElection : Election where
  kind := .transfer3
  compliedOn := some ⟨2001, 11, 30⟩
  filedOn := ⟨2003, 3, 31⟩
  affiliateDue := ⟨2003, 4, 30⟩
  bankDue := ⟨2003, 6, 30⟩
  orderOn := ⟨2002, 1, 15⟩
  eventOn := ⟨2002, 10, 31⟩

example : transferElection.valid = true := by decide
-- Filed after the affiliate's filing-due date: invalid.
example : ({ transferElection with filedOn := ⟨2003, 5, 1⟩ } : Election).valid = false := by decide
-- The transfer after the window (January 15, 2003): invalid; but a (12) election has no window under (11)(c).
example : ({ transferElection with eventOn := ⟨2003, 1, 16⟩ } : Election).valid = false := by decide
example : ({ transferElection with kind := .dissolution12, eventOn := ⟨2003, 1, 16⟩ } : Election).valid = true := by decide
-- Complied with the guide on January 2, 2002: too late, unless (2)(b) a predecessor complied in time.
example : ({ transferElection with compliedOn := some ⟨2002, 1, 2⟩ } : Election).valid = false := by decide
example : compliedOn (some ⟨2002, 1, 2⟩) [none, some ⟨2001, 10, 1⟩] = some ⟨2001, 10, 1⟩ := by decide

-- (3): a building worth $5,000,000, cost $3,000,000, agreed at $3,000,000 with $3,000,000 of boot (the branch's
-- assumption of the mortgage): rolled at $3,000,000; without the election, $5,000,000.
def building : TransferToCorporation.Facts where
  description := "Head office building"
  fairMarketValue := 5000000_00
  costAmount := 3000000_00
  agreed := 3000000_00
  boot := [⟨"Mortgage assumed", 3000000_00⟩]

example : rolloverApplies {} true true transferElection = true := by decide
example : proceeds true building = 3000000_00 := by decide
example : proceeds false building = 5000000_00 := by decide
-- (4): no 69(1) shortfall with the election.
example : shortfall true building = 0 := by decide
-- (5): a specified debt obligation at its tax basis.
example : debtContinuity true true 1000000_00 1000000_00 = true ∧ debtContinuity true true 1000000_00 990000_00 = false := by decide

-- (6): mark-to-market shares, cost $800,000, worth $950,000 just before: the affiliate takes the $150,000 gain.
example : mtmTransfer true 800000_00 950000_00 = ⟨150000_00, 0, 950000_00, true⟩ := by decide

-- (7): $400,000 of 20(1)(l) reserves and $50,000 of unrecovered 20(1)(p) deductions ($10,000 recovered) move to the
-- bank.
def reserves : Reserves := { l := 400000_00, p := 60000_00, pRecovered := 10000_00 }
example : toBank true reserves = 450000_00 ∧ toAffiliate true reserves = 0 := by decide
example : toBank false reserves = 0 ∧ toAffiliate false reserves = 450000_00 := by decide

-- (8): US$1,000,000 borrowed in two advances at 1.50 and 1.40, assumed at 1.30, elected: the assumption amount is
-- $1,450,000, the affiliate has no gain, and the bank, settling at 1.35, gains $100,000.
def usDebt : Assumption where
  advances := [⟨500000_00, 1500000⟩, ⟨500000_00, 1400000⟩]
  rateAtAssumption := 1300000
  fairMarketValue := 1300000_00
  elect8a := true
  elect8b := true

example : assumptionValue usDebt = 1450000_00 := by decide
example : affiliateFx usDebt = (0, 0) := by decide
example : bankFx usDebt 1350000 = (100000_00, 0) := by decide
-- Without (8)(b): the affiliate gains $150,000 on the assumption and the bank loses $50,000 on settlement.
example : affiliateFx { usDebt with elect8b := false } = (150000_00, 0) := by decide
example : bankFx { usDebt with elect8b := false } 1350000 = (0, 50000_00) := by decide

-- (10): a $2,000,000 dividend paid by transferring elected property worth $2,500,000 agreed at $1,800,000: not a
-- taxable dividend; $1,300,000 added under 219(1)(g).
def dividendElection : Election := { transferElection with kind := .dividend10 }
def dividend : Dividend := { amount := 2000000_00, transferValue := 2500000_00, transferAgreed := 1800000_00, byElectedTransfer := true }
example : dividendApplies {} dividend dividendElection = true := by decide
example : taxableDividend true = false := by decide
example : branchAddition true dividend = 1300000_00 := by decide

-- (12): on dissolution, $700,000 of lending-business losses ($100,000 deducted) and $200,000 of net capital losses
-- move; a $300,000 card-business loss from before an acquisition of control is deductible only against the $120,000 of
-- card income; a net capital loss before the acquisition is lost.
def dissolution : Dissolution where
  election := { transferElection with kind := .dissolution12 }
  losses := [⟨some "lending", 700000_00, 100000_00, true, false⟩, ⟨some "cards", 300000_00, 0, true, true⟩]
  netCapitalLosses := [(200000_00, false), (50000_00, true)]
  businesses := [⟨"cards", .fact true, 120000_00⟩]

example : unrestricted dissolution = 600000_00 := by decide
example : restrictedDeductible dissolution = 120000_00 := by decide
example : netCapital dissolution = 200000_00 := by decide
-- (h): a loss deemed for the 2003 year, elected back to 2002.
example : lossYear 2003 true true = 2002 ∧ lossYear 2003 true false = 2003 := by decide

-- (13), (14).
example : (disregarded true).length = 4 ∧ disregarded false = [] := by decide
example : debtLossContinuity true true false { transferElection with kind := .debt14 } = true := by decide
example : debtLossContinuity true true true { transferElection with kind := .debt14 } = false := by decide

example : (explain true building).conclusion = true := by decide

end Canteen.Tests.ForeignBankBranch
