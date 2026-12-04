import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# EIFEL: denied capitalized interest, capacity-transfer administration, exclusions, eligible group entities, and
inter-affiliate interest

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18.2-3-5-19.txt`):

**18.2(3)** Interest capitalized into depreciation or resource deductions and denied by (2) is deemed deducted for the
pools (undepreciated capital cost, 66(4), the cumulative expense pools, 66.7 successor amounts), so it is not claimed
again. **(5)** The Minister may extend or allow amending a capacity-transfer election where reasonable efforts were made,
it is filed as soon as possible and it is just and equitable. **(6), (7)** A transferee designated received capacity
files an information return within six months after the calendar year, or a jointly designated group filer does.
**(8)** Assessments follow the elections. **(10)** An election confers no benefit. **(11)** Property given for an
election: the transferee disposes of it at fair market value (deducting nothing else), the transferor acquires it at
that value with no income inclusion. **(12)** Partnership tiers look through.

**(13)** An amount is not interest and financing revenue (or a B reduction of expenses) if it is deductible in a
non-controlled foreign affiliate's FAPI; if it comes from a non-arm's length excluded entity, individual, or (for a
non-financial taxpayer) financial institution group entity or financial holding corporation; or if one of the main
purposes of a series is to include it while the counterpart escapes or would otherwise not be included. **(14)** A
party interposed to avoid paying a non-arm's length tax-indifferent investor is one. **(15)** Two eligible group
entities of a third are eligible group entities of each other. **(16), (17)** Relationships or affiliation only through
government control, or through a charity or non-profit being a majority-interest beneficiary, do not count; trustees
are not the trust. **(18)** A form is filed.

**(19)** Interest between controlled foreign affiliates (or to a group taxpayer) is included in the payer's relevant
affiliate interest and financing expenses only to the lesser of the interest and A + B: A = (C − D) × E ÷ C, the part
of the interest matching the ownership difference (C the group's specified participating percentage in the payer
without the interest, D in the recipient), and B the lesser of the interest and (F − G) × H ÷ I, the payer's net
revenue share; the recipient includes the lesser of the interest and J × K ÷ L (B scaled by C over D).

Amounts, percentages (parts per million) and purposes are given. Divisions round down.
-/

namespace Canteen.ITA.EifelRules

open Canteen

/-- (3): a pool after the interest denied but deemed deducted. -/
def poolAfter (pool deducted deniedInterest : Cents) : Cents := pool - (deducted + deniedInterest)

/-- (5): the Minister may extend or permit amending. -/
def extensionAllowed (reasonableEfforts promptly justAndEquitable : Bool) : Bool :=
  reasonableEfforts && promptly && justAndEquitable

/-- (6), (7): the information return is filed, by the transferee or a jointly designated group filer. -/
def returnFiled (filedItself designatedFilerFiled jointlyDesignated : Bool) : Bool :=
  filedItself || (designatedFilerFiled && jointlyDesignated)

/-- (11): consideration for an election: the transferee's gain, and the transferor's cost and income. -/
def transfereeGain (fairMarketValue cost : Cents) : Cents := fairMarketValue - cost
def transferorCost (fairMarketValue : Cents) : Cents := fairMarketValue
def transferorIncome (_fairMarketValue : Cents) : Cents := 0

/-- (12): a share through tiers of partnerships, in basis points at each tier. -/
def throughTiers (x : Nat) : List Nat → Nat
  | [] => x
  | b :: rest => throughTiers (x * b / 10000) rest

/-- (13): who an amount comes from. -/
inductive Counterparty where
  | armsLength
  | nalExcludedEntity
  | nalIndividual
  /-- A non-arm's length financial institution group entity or financial holding corporation. -/
  | nalFinancial
  | nalOther
  deriving Repr, DecidableEq, Inhabited

/-- (13): an amount kept out of interest and financing revenues (or expenses' B). -/
def excludedFromRevenue (deductibleInNonControlledFapi : Bool) (c : Counterparty) (taxpayerFinancial : Bool)
    (mainPurpose counterpartEscapes : Bool) : Bool :=
  deductibleInNonControlledFapi ||
    (match c with
     | .nalExcludedEntity | .nalIndividual => true
     | .nalFinancial => !taxpayerFinancial
     | _ => false) ||
    (mainPurpose && counterpartEscapes)

/-- (14): an interposed party is treated as a non-arm's length tax-indifferent investor. -/
def taxIndifferent (actual paidInSeries mainPurposeToAvoid : Bool) : Bool := actual || (paidInSeries && mainPurposeToAvoid)

/-- (15): eligible group entities of a common third. -/
def eligibleGroup (direct aWithThird bWithThird : Bool) : Bool := direct || (aWithThird && bWithThird)

/-- (16), (17): related or affiliated only through government control (or a charity or non-profit majority-interest
beneficiary) does not count. -/
def countsForGroup (relatedOrAffiliated onlyThroughGovernmentOrCharity : Bool) : Bool :=
  relatedOrAffiliated && !onlyThroughGovernmentOrCharity

/-! ## (19) -/

structure InterAffiliate where
  /-- E: the relevant inter-affiliate interest. -/
  interest : Cents
  /-- C, D: the group's specified participating percentages in the payer (without the interest) and the recipient. -/
  payerSpp : Nat
  recipientSpp : Nat
  /-- F: the payer's relevant affiliate interest and financing revenues. -/
  payerRevenues : Cents
  /-- G: its relevant affiliate interest and financing expenses without inter-affiliate interest. -/
  payerOtherExpenses : Cents
  /-- I: all its inter-affiliate interest that would be included. -/
  allInterAffiliate : Cents
  deriving Repr

def InterAffiliate.a (x : InterAffiliate) : Cents :=
  if x.payerSpp = 0 then 0 else (x.payerSpp - x.recipientSpp) * x.interest / x.payerSpp

def InterAffiliate.b (x : InterAffiliate) : Cents :=
  min x.interest (if x.allInterAffiliate = 0 then 0
    else (x.payerRevenues - x.payerOtherExpenses) * x.interest / x.allInterAffiliate)

/-- (19)(a): included in the payer's expenses. -/
def InterAffiliate.payerExpense (x : InterAffiliate) : Cents := min x.interest (x.a + x.b)

/-- (19)(b): included in the recipient's revenues. -/
def InterAffiliate.recipientRevenue (x : InterAffiliate) : Cents :=
  min x.interest (if x.recipientSpp = 0 then 0 else x.b * x.payerSpp / x.recipientSpp)

/-! ## Results -/

theorem poolAfter_le (p d i : Cents) : poolAfter p d i ≤ p := Nat.sub_le _ _

theorem transferor_no_income (v : Cents) : transferorIncome v = 0 := rfl

theorem individual_excluded (b f m e : Bool) : excludedFromRevenue b .nalIndividual f m e = true := by
  simp [excludedFromRevenue]

theorem payer_le (x : InterAffiliate) : x.payerExpense ≤ x.interest := Nat.min_le_left _ _

theorem recipient_le (x : InterAffiliate) : x.recipientRevenue ≤ x.interest := Nat.min_le_left _ _

/-- With the same ownership of payer and recipient, A is nil. -/
theorem same_ownership (x : InterAffiliate) (h : x.payerSpp = x.recipientSpp) : x.a = 0 := by
  simp [InterAffiliate.a, h]

theorem government_only (r : Bool) : countsForGroup r true = false := by simp [countsForGroup]

def explain (x : InterAffiliate) : Finding :=
  ⟨x.payerExpense < x.interest,
    [⟨s!"A, the ownership-difference part: {x.a}.", "ITA 18.2(19)(a)(ii) A"⟩,
     ⟨s!"B, the net revenue part: {x.b}.", "ITA 18.2(19)(a)(ii) B"⟩,
     ⟨s!"Payer expense {x.payerExpense}; recipient revenue {x.recipientRevenue}.", "ITA 18.2(19)"⟩], []⟩

end Canteen.ITA.EifelRules
