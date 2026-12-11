import Canteen.ITA.S86.ShareExchange
import Canteen.ITA.S74.CorporateAttribution
import Canteen.ITA.S75.ReversionaryTrust
import Canteen.ITA.S104.TwentyOneYear
import Canteen.ITA.S104.TrustIncome
import Canteen.ITA.S104.EligibleGains
import Canteen.ITA.S110_6.CapitalGainsDeduction
import Canteen.ITA.S120_4.SplitIncome
import Canteen.ITA.S127_5.MinimumTax
import Canteen.ITA.S70.Death
import Canteen.Core.Branch

/-!
# Layer 3: John Smith's estate freeze in favour of a family trust

A constructed transaction, federal tax only, at 2026 rates and amounts throughout.

**Before.** John Smith owns all 100 common shares of Smith Manufacturing Ltd. ("Opco"), a
Canadian-controlled private corporation running a manufacturing business in Ontario. The shares cost
him $100 (paid-up capital $100) and an independent valuation puts them at $5,000,000. John's spouse is
Mary; their children are Emma (19) and Liam (15).

**The freeze (June 2026).**
1. June 29: John's mother settles the Smith Family Trust, a discretionary trust for Mary, Emma and Liam,
   with a silver coin. John is not a beneficiary. The trustees are John, Mary and the family's
   accountant, deciding by majority.
2. June 30, section 86: in a reorganization of Opco's capital, John exchanges his 100 common shares for
   5,000,000 voting preferred shares, redeemable and retractable at $1 each, with a price adjustment
   clause. $100 is added to their stated capital.
3. June 30: the trust borrows $100 from a bank and subscribes for 100 new common shares at $1 each.

**After.** John's preferred shares are fixed at $5,000,000 and keep control. The trust's common shares
are worth almost nothing today, and every dollar of growth from now on accrues to them.

**Ten years on.** An arm's-length buyer buys Opco for $8,700,000: $5,000,000 for John's preferred
shares and $3,700,000 for the trust's common shares (which are then qualified small business
corporation shares). The trust allocates its gain equally to Mary, Emma (29) and Liam (25) and pays it
out, designating under 104(21) and (21.2). The comparison is the same sale with no freeze: John sells
all the common shares for $8,700,000. Each person has no other income; the sale year is computed at
2026 rates and limits (a capital gains exemption of $1,275,000).

The prescribed rate is taken to be 3%. Judgment call `J-SBC`: Opco is a small business corporation
(all or substantially all of its assets' value in its active business in Canada) throughout.
-/

namespace Canteen.Transactions.FamilyTrustFreeze

open Canteen Canteen.ITA

def calls : List JudgmentCall :=
  [{ id := "J-SBC", question := "Is all or substantially all of the fair market value of Opco's assets attributable to assets used principally in an active business carried on primarily in Canada, at all relevant times?",
     riskIfYes := .low, riskIfNo := .high }]

def position : List Judgment := [(calls.head!).assume true]
def notSbc : List Judgment := [(calls.head!).assume false]

/-! ## Step 2: the section 86 exchange -/

def prefs : TransferToCorporation.ShareClass :=
  { name := "5,000,000 Class A preferred shares", fairMarketValue := 500000000, paidUpCapitalIncrease := 10000 }

def exchange : ShareExchange.Facts :=
  { description := "John's 100 common shares of Opco", adjustedCostBase := 10000, paidUpCapital := 10000,
    fairMarketValue := 500000000, newShares := [prefs] }

/-- What if there were no price adjustment clause and the preferred shares were really worth $4,500,000? -/
def weakPrefs : TransferToCorporation.ShareClass := { prefs with fairMarketValue := 450000000 }
def weakExchange : ShareExchange.Facts := { exchange with newShares := [weakPrefs], benefit := .fact true }

/-! ## Each year after: corporate attribution, 74.4(2) -/

def attribution (branch : List Judgment) : CorporateAttribution.Facts :=
  { taxationYear := 2026, mainPurpose := .fact true, smallBusinessCorporation := Answer.ofBranch "J-SBC" branch,
    outstanding := 500000000, prescribedRate := 300 }

/-! ## Step 3: the trust's subscription, 75(2) -/

/-- Borrowed from a bank; John is not a beneficiary and cannot decide alone. -/
def reversion (gains : CapitalGains.HalfCents) : ReversionaryTrust.Facts :=
  { conditions := [(.revert, .fact false), (.contributorDetermines, .fact false), (.contributorConsent, .fact false)],
    taxableCapitalGains := gains }

/-- What if John had given the trust the $100 and were its sole trustee? -/
def johnFunded (gains : CapitalGains.HalfCents) : ReversionaryTrust.Facts :=
  { reversion gains with conditions := [(.revert, .fact false), (.contributorDetermines, .fact true), (.contributorConsent, .fact true)] }

/-! ## Twenty-one years -/

def trustKind : TwentyOneYear.Kind := .ordinary ⟨2026, 6, 29⟩

/-! ## Ten years on: the sale -/

def johnCommonSale : CapitalGains.Disposition :=
  { description := "100 common shares of Opco", proceeds := 870000000, adjustedCostBase := 10000 }
def johnPrefSale : CapitalGains.Disposition :=
  { description := "5,000,000 Class A preferred shares of Opco", proceeds := 500000000, adjustedCostBase := 10000 }
def trustSale : CapitalGains.Disposition :=
  { description := "the trust's 100 common shares of Opco", proceeds := 370000000, adjustedCostBase := 10000 }

/-- The trust's common shares at the sale: qualified small business corporation shares. Shares issued from
treasury start their 24 months at issue (110.6(14)(f)); the trust held them for ten years. -/
def trustShares (branch : List Judgment) : CapitalGainsDeduction.ShareFacts :=
  { description := "the trust's common shares of Opco", smallBusinessCorporation := Answer.ofBranch "J-SBC" branch,
    periods := [{ label := "the 24 months before the sale", qualifyingAssets := 950000000, totalAssets := 1000000000 }] }

/-- The trust's taxable capital gain: half of $3,699,900. -/
def trustGain : Cents := (CapitalGains.Year.paragraph3b ⟨[trustSale], 0, {}⟩) / 2

def beneficiaryNames : List String := ["Mary", "Emma", "Liam"]

/-- The trust pays each beneficiary a third of its gain and designates it under 104(21). -/
def trustYear : TrustIncome.Facts :=
  { taxationYear := 2026, netTaxableGains := trustGain,
    beneficiaries := beneficiaryNames.map fun n => { name := n, payable := trustGain / 3, gains := trustGain / 3 } }

/-- The same trust keeping its gain. -/
def trustKeeps : TrustIncome.Facts := { trustYear with beneficiaries := [] }

def eligible : EligibleGains.Facts :=
  { beneficiaries := beneficiaryNames.map fun n => { name := n, designated := trustGain / 3 },
    eligibleTaxableCapitalGains := trustGain, smallBusinessShares := trustGain }

def emmaB : EligibleGains.Beneficiary := { name := "Emma", designated := trustGain / 3 }

/-- A beneficiary's year: the 104(21.2)(b) deemed disposition of qualified small business corporation shares,
with a taxable capital gain equal to the designated amount. -/
def deemedShares (taxableGain : Cents) : CapitalGains.Disposition :=
  { description := "qualified small business corporation shares (104(21.2)(b))", proceeds := 2 * taxableGain, adjustedCostBase := 0 }

def beneficiaryYear : IndividualYear.Facts :=
  let d := deemedShares (EligibleGains.sharesGain eligible emmaB)
  { taxationYear := 2026, capital := ⟨[d], 0, {}⟩, claimsPersonal := true, deduction110_6 := some { qualifying := [d] } }

def sellerYear (d : CapitalGains.Disposition) : IndividualYear.Facts :=
  { taxationYear := 2026, capital := ⟨[d], 0, {}⟩, claimsPersonal := true, deduction110_6 := some { qualifying := [d] } }

/-- No freeze: John sells everything. -/
def johnAlone : IndividualYear.Facts := sellerYear johnCommonSale
/-- The freeze: John sells his preferred shares. -/
def johnFrozen : IndividualYear.Facts := sellerYear johnPrefSale

/-- Split income: Emma's and Liam's gains on a sale to an arm's-length buyer are excluded amounts. -/
def tosi (name : String) (age : Nat) (src : SplitIncome.Source) : SplitIncome.Facts :=
  { taxationYear := 2026, age := age,
    amounts := [{ description := s!"{name}'s taxable capital gain from the trust", source := src, exemptGain := true }] }

/-! ## If John died instead -/

def atDeath (description : String) (value : Cents) : Death.Query :=
  { residentBeforeDeath := true,
    property := { description := description, fairMarketValue := value, adjustedCostBase := 10000, recipient := .other "the children" } }

/-! ## Analysis: the freeze itself -/

/-- 86(1): no gain on the exchange. The preferred shares take over John's $100 cost and $100 of paid-up capital. -/
theorem freeze_no_gain :
    ShareExchange.applies.holds exchange = true ∧ (ShareExchange.disposition exchange).gain = 0 ∧
    ShareExchange.newCost exchange prefs = 10000 ∧ ShareExchange.paidUpCapital exchange prefs = 10000 := by decide

/-- 86(2): the preferred shares are worth what the common shares were, so there is no benefit. -/
theorem no_benefit : ShareExchange.excess exchange = 0 := by decide

/-- Without the price adjustment clause, preferred shares worth only $4,500,000 confer a $500,000 benefit on the
trust's beneficiaries: John has a $499,900 gain now, and the preferred shares' cost drops to nil. -/
theorem benefit_without_clause :
    ShareExchange.benefitConferred weakExchange = true ∧ ShareExchange.excess weakExchange = 50000000 ∧
    (ShareExchange.disposition weakExchange).gain = 49990000 ∧ ShareExchange.newCost weakExchange weakPrefs = 0 := by decide

/-- 74.4(2): on the position that Opco is a small business corporation, nothing is deemed each year. -/
theorem no_attribution : CorporateAttribution.deemedInterest (attribution position) = 0 := by decide

/-- If it is not, John is deemed to receive $150,000 of interest every year (3% of $5,000,000). -/
theorem attribution_if_not_sbc : CorporateAttribution.deemedInterest (attribution notSbc) = 15000000 := by decide

/-- 75(2) does not apply: the trust bought its shares with borrowed money, John cannot get them back, and he
cannot decide alone who gets them. -/
theorem no_reversion : ReversionaryTrust.applies (reversion (2 * trustGain)) = false ∧
    ReversionaryTrust.toContributor (reversion (2 * trustGain)) (2 * trustGain) = 0 := by decide

/-- Had John given the trust its $100 and acted as sole trustee, 75(2) would send the trust's whole
$1,849,950 taxable gain back to him. -/
theorem reversion_if_john_funded : ReversionaryTrust.applies (johnFunded (2 * trustGain)) = true ∧
    ReversionaryTrust.toContributor (johnFunded (2 * trustGain)) trustGain = 184995000 := by decide

/-- 104(4): the trust's first deemed disposition is June 29, 2047. -/
theorem twenty_one_years : TwentyOneYear.dayIn trustKind 2047 = some ⟨2047, 6, 29⟩ ∧
    TwentyOneYear.dayIn trustKind 2046 = none := by decide

/-! ## Analysis: ten years on -/

/-- The trust's gain is $3,699,900, a taxable capital gain of $1,849,950, on qualified small business
corporation shares. -/
theorem trust_gain : trustGain = 184995000 ∧ CapitalGainsDeduction.qualifiedShare.holds (trustShares position) = true := by
  decide

/-- 104(6)(b), (13), (21): paid out and designated, $616,650 to each beneficiary, so the trust owes nothing; had it
kept the gain it would owe $610,483.50 at the top rate. -/
theorem trust_pays_nothing :
    TrustIncome.gainsTo trustYear = [61665000, 61665000, 61665000] ∧ TrustIncome.tax trustYear = 0 ∧
    TrustIncome.tax trustKeeps = 61048350 := by decide

/-- 104(21.2): each beneficiary's $616,650 is a taxable capital gain from qualified small business corporation
shares, for 110.6. -/
theorem eligible_each : EligibleGains.sharesGain eligible emmaB = 61665000 := by decide

/-- Each beneficiary's capital gains deduction covers the whole gain: no regular tax. But the minimum tax counts
the gain in full and only 7/5 of the deduction: $37,614.72 each, recoverable over the next seven years. -/
theorem beneficiary_tax :
    IndividualYear.capitalGainsDeduction beneficiaryYear = 123330000 ∧ IndividualYear.taxableIncome beneficiaryYear = 0 ∧
    IndividualYear.federalTax beneficiaryYear = 0 ∧ MinimumTax.taxPayable beneficiaryYear = 3761472 := by decide

/-- 120.4: no tax on split income for Liam, now 25; the gain is from shares eligible for 110.6, sold at arm's length. -/
theorem no_tosi : SplitIncome.splitIncome (tosi "Liam" 25 (.otherIncluded 61665000)) = 0 := by decide

/-- Had Liam been 15 and the shares been sold to someone not at arm's length, all of it would be split income
(120.4(4)). -/
theorem tosi_if_minor_related : SplitIncome.splitIncome (tosi "Liam" 15 (.gainToRelated 61665000)) = 61665000 := by decide

/-- No freeze: John's $8,699,900 gain leaves $3,712,450 taxable after the deduction, and the minimum tax governs:
**$1,562,283.77**. -/
theorem john_alone :
    IndividualYear.taxableIncome johnAlone = 2 * 371245000 ∧ IndividualYear.federalTax johnAlone = 119700849 ∧
    MinimumTax.taxPayable johnAlone = 156228377 := by decide

/-- The freeze: John's gain is capped at $4,999,900; tax **$803,783.77**. -/
theorem john_frozen :
    IndividualYear.taxableIncome johnFrozen = 2 * 186245000 ∧ IndividualYear.federalTax johnFrozen = 58650849 ∧
    MinimumTax.taxPayable johnFrozen = 80378377 := by decide

/-- **The family saves $645,655.84 of federal tax**: $1,562,283.77 against $803,783.77 plus three times $37,614.72. -/
theorem family_saving :
    MinimumTax.taxPayable johnAlone - (MinimumTax.taxPayable johnFrozen + 3 * MinimumTax.taxPayable beneficiaryYear) =
      64565584 := by decide

/-- Even ignoring the minimum tax (much of which comes back in later years, 120.2), regular tax falls by $610,500:
33% of the $1,850,000 of taxable income that moves out of John's hands and under the beneficiaries' exemptions. -/
theorem regular_saving :
    IndividualYear.federalTax johnAlone - (IndividualYear.federalTax johnFrozen + 3 * IndividualYear.federalTax beneficiaryYear) =
      61050000 := by decide

/-- 70(5): had John died instead, his deemed gain would be $4,999,900 instead of $8,699,900. -/
theorem death_capped :
    (Death.disposition (atDeath "the common shares" 870000000)).gain = 869990000 ∧
    (Death.disposition (atDeath "the preferred shares" 500000000)).gain = 499990000 := by decide

/-- The whole analysis rests on one judgment call. -/
theorem relies_on_sbc :
    (CorporateAttribution.rule.explain (attribution position)).reliesOn = ["J-SBC"] := by decide

end Canteen.Transactions.FamilyTrustFreeze
