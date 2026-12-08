import Canteen.ITA.S190.InsurerAndForeignBankCapital

/-!
# Tests: Part VI capital tax on life insurers and authorized foreign banks, 190.11(b), (c), 190.13(b) to (d), 190.14,
# 190.15(5), (6), Regulations 8600 and 8605

Constructed examples.
-/

namespace Canteen.Tests.InsurerAndForeignBankCapital

open Canteen Canteen.ITA Canteen.ITA.InsurerAndForeignBankCapital
open Canteen.ITA.FinancialInstitutionCapital (Insurer Branch Investment)

-- A Canadian life insurer: long-term debt of $1 billion; stock, retained earnings, other comprehensive income,
-- policyholders' liabilities and surpluses of $9 billion; service margins of $2 billion, $200 million of them on
-- reinsurance held. Capital: 1,000 + 9,000 + 1,800 − 180 = $11,620 million.
def maple : Insurer := { longTermDebt := 1000000000_00, equityAndLiabilities := 9000000000_00,
                         serviceMargins := 2000000000_00, reinsuranceMargins := 200000000_00 }
-- It holds $620 million of shares of its Canadian bank subsidiary.
def bankShares : Investment := { carryingValue := 620000000_00 }

-- A US life subsidiary worth $1.5 billion on its own books, carried by the group at $1 billion; a Bermuda life
-- subsidiary worth $300 million, carried at $400 million; and a Canadian-licensed subsidiary, which is not a foreign
-- insurance subsidiary.
def us : ForeignSubsidiary := { name := "US", balance := { equityAndLiabilities := 1500000000_00 },
                                heldByGroup := 1000000000_00, reserves := { liabilities := 3000000000_00 } }
def bermuda : ForeignSubsidiary := { name := "Bermuda", balance := { equityAndLiabilities := 300000000_00 },
                                     heldByGroup := 350000000_00, contributedByGroup := 50000000_00,
                                     reserves := { liabilities := 1000000000_00 } }
def licensed : ForeignSubsidiary := { name := "licensed", lifeInCanada := true,
                                      balance := { equityAndLiabilities := 900000000_00 } }
def subs : List ForeignSubsidiary := [us, bermuda, licensed]

example : added subs = 500000000_00 ∧ subtracted subs = 100000000_00 := by decide
example : reserveAddition subs = 4000000000_00 := by decide
example : licensed.qualifies = false := by decide

-- Its own reserve liabilities: $40 billion less $1 billion of contract assets, 0.9 of $2 billion of margins, and the
-- $380 million of reinsurance held net of 0.9 of its $200 million margin: $37 billion.
def own : ReserveLiabilities := { liabilities := 40000000000_00, contractAssets := 1000000000_00,
                                  serviceMargins := 2000000000_00, reinsuranceHeld := 380000000_00,
                                  reinsuranceMargins := 200000000_00 }
example : own.total = 37000000000_00 := by decide

-- Canadian reserve liabilities of $20.5 billion, half of 37,000 + 4,000. Employed in Canada:
-- (11,000 + 500 − 100) × 20,500 / 41,000 = $5,700 million.
def mapleFacts : Facts := { kind := .residentLife maple, investments := [bankShares], subsidiaries := subs,
                            canadianReserves := 20500000000_00, ownReserves := own }
example : mapleFacts.kind.capital = 11620000000_00 := by decide
example : mapleFacts.taxableCapital = 11000000000_00 := by decide
example : mapleFacts.employedInCanada = 5700000000_00 := by decide
-- With the group's $1 billion capital deduction allocated to it: 1.25% of $4,700 million.
example : mapleFacts.gross 1000000000_00 = 58750000_00 := by decide

-- A non-resident life insurer's branch: surplus from operations of $800 million, $300 million of it taxed under
-- Part XIV, against attributed surplus of $600 million; $50 million of other surpluses, $100 million of Canadian debt,
-- and $2 billion of reserves, which Part I.3 adds but Part VI does not.
def branch : Branch := { surplusFromOperations := 800000000_00, taxedUnderXIV := 300000000_00,
                         attributedSurplus := 600000000_00, otherSurpluses := 50000000_00,
                         longTermDebt := 100000000_00, reserves := 2000000000_00 }
example : Branch.partVICapital branch = 750000000_00 := by decide
example : branch.capital = 2750000000_00 := by decide
-- It holds $100 million of shares of a related Canadian trust company in its Canadian business and $50 million outside
-- it: only the first is deducted, and all the rest is employed in Canada.
def branchFacts : Facts := { kind := .nonResidentLife branch,
                             investments := [{ carryingValue := 100000000_00 },
                                             { carryingValue := 50000000_00, usedInCanadianBusiness := false }] }
example : branchFacts.taxableCapital = 650000000_00 ∧ branchFacts.employedInCanada = 650000000_00 := by decide
-- A resident life insurer would deduct both.
example : investment (.residentLife maple) branchFacts.investments = 150000000_00 := by decide
-- A segregated fund's shares are not eligible.
example : eligible { carryingValue := 1, nonSegregated := false } = false := by decide

-- An authorized foreign bank: risk-weighted Canadian assets and exposures of $20 billion and $30 million of capital
-- deductions; $30 million of related shares; Canadian assets are 80% of its total assets.
def bankFacts : Facts := { kind := .foreignBank 20000000000_00 30000000_00,
                           investments := [{ carryingValue := 30000000_00 }],
                           canadianAssets := 8000000000_00, totalAssets := 10000000000_00 }
example : bankFacts.kind.capital = 2030000000_00 := by decide
example : bankFacts.employedInCanada = 1600000000_00 := by decide
example : bankFacts.gross 1000000000_00 = 7500000_00 := by decide

-- 190.15(5): three years ending in 2026, related to the other corporation at the end of the first and third.
example : sameCalendarYear 400000000_00 [true, false, true] = [some 400000000_00, none, some 400000000_00] := by decide
-- 190.15(6): related only through a right acquired to avoid the limit: related.
example : (RelatedBy.right true).related = true ∧ (RelatedBy.right false).related = false := by decide

example : (explain mapleFacts 1000000000_00).conclusion = true := by decide

end Canteen.Tests.InsurerAndForeignBankCapital
