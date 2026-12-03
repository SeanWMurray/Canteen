import Canteen.ITA.S142.FinancialInstitutions

/-!
# Tests: financial institutions and mark-to-market property, 142.2

Constructed examples.
-/

namespace Canteen.Tests.FinancialInstitutions

open Canteen Canteen.ITA Canteen.ITA.FinancialInstitutions

-- A bank (0); a holding company it controls (1); an operating company the holding company controls (2); a
-- partnership 60% held by (2) and 40% by an unrelated company (4); a mortgage investment corporation the bank controls
-- (5); a company the bank took over on a borrower's default (6); a trust 50% held by the bank (7).
def group : List Entity :=
  [ { form := .corporation, category := .bank },
    { form := .corporation, controllers := [0] },
    { form := .corporation, controllers := [1] },
    { form := .partnership, holders := [(2, 6000000), (4, 4000000)] },
    { form := .corporation },
    { form := .corporation, exclusion := .mortgageInvestmentCorporation, controllers := [0] },
    { form := .corporation, controllers := [0], defaultControl := true },
    { form := .trust, holders := [(0, 5000000), (4, 5000000)] } ]

-- The chain of control reaches the operating company, and through it the partnership; not the unrelated company,
-- the mortgage investment corporation, the default takeover, or a trust held only half by financial institutions.
example : (List.range 8).map (financialInstitution group) = [true, true, true, true, false, false, false, false] := by
  decide

-- Two iterations are not enough to reach the partnership at the end of the chain.
example : status group 3 3 = false ∧ status group 4 3 = true := by decide

-- 142.2(2): 12% of the votes and 8% of the value is not a significant interest; with a related person's 3% of the
-- value it is; a share taken on a default does not count.
example : significantInterest false 100 10000000 [{ votes := 12, value := 800000 }] = false := by decide
example : significantInterest false 100 10000000
    [{ votes := 12, value := 800000 }, { votes := 0, value := 300000, related := true }] = true := by decide
example : significantInterest false 100 10000000
    [{ votes := 12, value := 800000 }, { votes := 0, value := 300000, onDefault := true }] = false := by decide
-- 142.2(4): a 25% partnership interest is 25 of 100 deemed shares.
example : deemedShares 2500000 10000000 = 25 := by decide

-- Mark-to-market property: a portfolio share; not a share of a significant-interest corporation; a bond at fair value
-- (not at amortized cost) for a bank, but any bond for a dealer; never a loan to a related company; a total-return swap
-- on a share index at fair value.
example : Property.markToMarket false { kind := .share } = true := by decide
example : Property.markToMarket false { kind := .share, significantInterest := true } = false := by decide
example : Property.markToMarket false { kind := .debt {}, fairValue := true } = true ∧
    Property.markToMarket false { kind := .debt {} } = false ∧ Property.markToMarket true { kind := .debt {} } = true := by
  decide
example : Property.markToMarket true { kind := .debt { nonArmsLength := true } } = false := by decide
example : Property.markToMarket false { kind := .tracking true, fairValue := true } = true := by decide
-- An income bond is not a specified debt obligation; a bond written down only for the debtor's default is not fair
-- value property.
example : Instrument.specified { incomeBond := true } = false ∧ fairValueProperty true true = false := by decide

end Canteen.Tests.FinancialInstitutions
