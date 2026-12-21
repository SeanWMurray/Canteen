import Canteen.ITA.S146_3.RrifRules

/-!
# Tests: RRIFs, registration, the fund trust's tax, security, amendments and transfers

Constructed examples.
-/

namespace Canteen.Tests.RrifRules

open Canteen Canteen.ITA Canteen.ITA.RrifRules

def standard : Terms :=
  { onlyPermittedPayments := true, nonAssignable := true, noOffsetOrPledge := true, distributesOnDeath := true,
    transfersOnDirection := true, retainsMinimum := true, sources := [.ownRrsp, .fhsa], meetsRegulations := true }
example : registrable standard = true := by decide

-- A fund that accepts a cash gift from a friend cannot be registered.
def cashGift : Terms := { standard with sources := [.ownRrsp, .other] }
example : registrable cashGift = false := by decide

-- Moving the fund in March with a $12,000 minimum, $3,000 already paid: $9,000 stays behind.
example : retainOnTransfer 1200000 300000 20000000 = 900000 := by decide

-- A trust with $25,000 of income that borrowed: all of it is taxable.
def borrowed : TrustYear :=
  { taxableIncome := 2500000, borrowed := true, holdsGift := false, businessIncome := 0,
    businessFromQualified := 0, yearsAfterDeath := none, nonQualifiedIncome := 0 }
example : trustTaxable borrowed = 2500000 := by decide
-- Without the borrowing, only the $1,500 from a non-qualified investment.
def plain : TrustYear := { borrowed with borrowed := false, nonQualifiedIncome := 150000 }
example : trustTaxable plain = 150000 := by decide

-- The trust sells $40,000 of shares to the annuitant's niece for $25,000: $30,000 income (twice the $15,000).
example : offMarketInclusion 4000000 2500000 true = 3000000 := by decide

-- Pledging $60,000 of bonds; when the loan ends after a $5,000 net loss, $55,000 is deductible.
example : pledgeInclusion 6000000 = 6000000 := by decide
example : loanEndDeduction 6000000 500000 = 5500000 := by decide

def pledged : Terms := { standard with noOffsetOrPledge := false }
example : amendmentInclusion pledged 15000000 = 15000000 := by decide

example : postDeathAllowed false true false = false := by decide

-- Direct transfers: to an ALDA or a PRPP account are free; to an RPP the annuitant never belonged to is not.
example : transferIncluded .alda 5000000 = 0 := by decide
example : transferIncluded (.rppMoneyPurchase false) 5000000 = 5000000 := by decide
example : transferIncluded (.rppMoneyPurchase true) 5000000 = 0 := by decide

example : creditedReceived true true = false := by decide
example : (explain cashGift).conclusion = false := by decide
