import Canteen.ITA.S142.PrescribedMarkToMarket

/-!
# Tests: the prescribed persons and property of the financial institution rules, ITR 9000 to 9004, 6209

Constructed examples.
-/

namespace Canteen.Tests.PrescribedMarkToMarket

open Canteen Canteen.ITA Canteen.ITA.PrescribedMarkToMarket

/-! ## 9000 -/

example : Person.businessDevelopmentBank.prescribed ⟨2026, 6, 30⟩ = true := by decide
-- A related segregated fund trust deemed created 1 March 2025 with a $4 million seed: prescribed until 1 March 2027.
def seed : Person := .segregatedFund true ⟨2025, 3, 1⟩ 400000000
example : seed.prescribed ⟨2027, 3, 1⟩ = true ∧ seed.prescribed ⟨2027, 3, 2⟩ = false := by decide
-- A $6 million seed is too much.
example : (Person.segregatedFund true ⟨2025, 3, 1⟩ 600000000).prescribed ⟨2026, 3, 1⟩ = false := by decide
example : Person.other.prescribed ⟨2026, 6, 30⟩ = false := by decide

/-! ## 9001 -/

-- A CCPC with $30 million of group assets and 200 employees.
def startup : Corporation := ⟨true, true, false, 3000000000, 200⟩
example : startup.qualified = true := by decide
-- $50 million exactly qualifies; a cent more does not; nor do 501 employees; nor a public corporation.
example : { startup with groupAssets := 5000000000 }.qualified = true := by decide
example : { startup with groupAssets := 5000000001 }.qualified = false := by decide
example : { startup with groupEmployees := 501 }.qualified = false := by decide
example : { startup with ccpc := false }.qualified = false := by decide
-- Eligible but for 5100(1)(e): still qualified.
example : { startup with eligible := false, eligibleButForE := true }.qualified = true := by decide
-- 9001(2)(a): a credit union buys shares; the corporation outgrows the test within the year, which it could not
-- reasonably have expected: prescribed; had it expected it: not.
example : (SmallBusinessShare.acquired startup false false).prescribed = true := by decide
example : (SmallBusinessShare.acquired startup false true).prescribed = false := by decide
example : (SmallBusinessShare.acquired startup true true).prescribed = true := by decide
-- (b): shares received on a reorganization for prescribed shares.
example : (SmallBusinessShare.exchanged true).prescribed = true := by decide

/-! ## 9002(1), (2), 9003 -/

example : (BankDebt.mk true false).prescribed = true ∧ (BankDebt.mk false false).prescribed = false := by decide
-- A term preferred share: prescribed, and (9003) not counted toward a significant interest.
def termPref : Share := ⟨false, true, true⟩
example : termPref.prescribed = true ∧ termPref.significantInterestPrescribed = true := by decide
-- A share that is a lending asset is prescribed, but still counts toward a significant interest.
def lending : Share := ⟨true, false, false⟩
example : lending.prescribed = true ∧ lending.significantInterestPrescribed = false := by decide

/-! ## 9002(3) to (5) -/

-- A credit union central: credit unions hold 70% of the votes and value, a bank 30%.
def central : Shareholding :=
  ⟨false, [⟨true, true, 70, 7000000⟩, ⟨false, false, 30, 3000000⟩], [], 100, 10000000, false⟩
example : central.prescribed = true := by decide
-- Only 40% held by credit unions: not.
def minority : Shareholding :=
  ⟨false, [⟨true, true, 40, 4000000⟩, ⟨false, false, 60, 6000000⟩], [], 100, 10000000, false⟩
example : minority.prescribed = false := by decide
-- Controlled in fact by someone else: not.
example : { central with controlledByOther := true }.prescribed = false := by decide
-- (3)(b)(iii): 25 of the credit unions' votes were bought from a dealer during the period: with the bank's 30, 55
-- votes were not held by credit unions throughout: not.
def bought : Shareholding :=
  ⟨false, [⟨true, true, 45, 4500000⟩, ⟨true, false, 25, 2500000⟩, ⟨false, false, 30, 3000000⟩], [], 100, 10000000,
    false⟩
example : bought.prescribed = false := by decide
-- (4): a partnership of two credit unions (60%) and a bank (40%) holds 80% of the shares; another person 20%: the
-- credit unions are taken to hold 48%: not; at 75% credit union interests, 60%: prescribed.
def pship (cu : Nat) : Partnership := ⟨80, 8000000, [⟨true, true, cu⟩, ⟨false, false, 100 - cu⟩]⟩
def viaPartnership (cu : Nat) : Shareholding := ⟨false, [⟨false, false, 20, 2000000⟩], [pship cu], 100, 10000000, false⟩
example : (viaPartnership 60).creditUnionVotes = 48 ∧ (viaPartnership 60).prescribed = false := by decide
example : (viaPartnership 75).creditUnionVotes = 60 ∧ (viaPartnership 75).prescribed = true := by decide
-- A partnership with only 40% is not looked through: it is one holder, not a credit union.
def smallPship : Shareholding :=
  ⟨false, [⟨true, true, 60, 6000000⟩], [⟨40, 4000000, [⟨true, true, 100⟩]⟩], 100, 10000000, false⟩
example : smallPship.creditUnionVotes = 60 ∧ smallPship.prescribed = true := by decide
-- (3)(a): a share of another credit union.
example : { minority with isCreditUnion := true }.prescribed = true := by decide

/-! ## 9002.1 -/

example : paymentCard .visa false false true = true := by decide
-- Listed class, convertible into a listed share, bought from a stranger, or another issuer: not.
example : paymentCard .visa true false true = false ∧ paymentCard .interac false true true = false := by decide
example : paymentCard .masterCard false false false = false ∧ paymentCard .other false false true = false := by decide

/-! ## 9004, 6209 -/

-- A bank's lease of equipment, reported as a loan, for which the bank claims CCA: not a specified debt obligation.
example : (classifyDebt {} true true).specified = false := by decide
example : (classifyDebt {} true false).specified = true := by decide
-- 6209(a): a bank's preferred share of an arm's length borrower, reported to the Superintendent as a loan substitute.
def loanPref : PreferredShare := ⟨true, true, true, true, false, false⟩
example : lendingAsset false (some loanPref) false false false = true := by decide
-- Not reported as one: not a lending asset.
example : lendingAsset false (some { loanPref with inAnnualReport := false }) false false false = false := by decide
-- Not required to report, but in the financial statements: yes.
def unreported : PreferredShare :=
  { loanPref with inAnnualReport := false, noReportRequired := true, inStatements := true }
example : lendingAsset false (some unreported) false false false = true := by decide
-- 6209(b): a loan held as inventory, or marked to market, is not a lending asset.
example : lendingAsset true none false false false = true := by decide
example : lendingAsset true none false true false = false := by decide

/-! ## Into 142.2 -/

-- A share that 9001 prescribes, otherwise marked to market, is not.
def plainShare : FinancialInstitutions.Property := { kind := .share }
example : plainShare.markToMarket false = true := by decide
example : (classify plainShare false true).markToMarket false = false := by decide
-- A Visa share is excluded under (b).
example : (classify plainShare true false).markToMarket false = false := by decide

end Canteen.Tests.PrescribedMarkToMarket
