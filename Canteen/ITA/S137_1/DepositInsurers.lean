import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Deposit insurance corporations and their member institutions; demutualized life insurers as public corporations:
# 137.1, 141

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-137.1-141.txt`):

**137.1(5)** A *deposit insurance corporation* is the CDIC, or a corporation incorporated under a stabilization fund
law primarily to run a stabilization, liquidity or mutual aid fund for credit unions and help pay losses of members of
credit unions in liquidation, that is Canadian and whose *investment property* (government and similar debt, deposits
with banks, trust companies and payment-system credit unions, money, and its deemed-DIC subsidiaries' debt and shares)
costs at least half of all its property (other than distressed member securities). *Member institutions* are those
whose deposits it insures or that qualify for its help. **(5.1)** A wholly-owned subsidiary holding substantially only
investment property and distressed members' shares, debt and property is one too. **(1)** Its income includes gains on
debt disposed of and discount amortized; **(2)** excludes premiums and assessments from members (and amounts from
another DIC paid out of them); **(3)** deducts losses on non-member debt, premium amortized, collection, curator,
inspection and supervision expenses, and interest on money borrowed to assist members; **(4)** but not grants to
members, the excess paid over value for property, premium refunds, amounts paid to another DIC that it excludes, or
reserves for members' debts not included in income. **(6), (7)** It is neither a private corporation nor a credit
union. **(9)** Its tax (other than the CDIC's) is (38% − the small business deduction rate) × taxable income.
**(10), (10.1)** A member institution includes assistance received and not repaid in the year, amounts paid to its
depositors or members, and obligations to the DIC (interest included) settled for less; **(11)** deducts premiums and
assessments paid and repayments of earlier assistance; **(12)** or may exclude a repaid amount from the earlier year by
an amended return filed by the current year's due date.

**141(2)** A life insurance corporation resident in Canada is a public corporation. **(3), (4)** A holding corporation
of a demutualized life insurer is one from becoming a holding corporation until it is otherwise public, while it meets
the prescribed shareholder and dispersal conditions (public trading aside). **(5)** For "taxable Canadian property", an
unlisted share of either is listed for six months after the demutualization.

Amounts, rates (in percent), cost amounts and the facts are given.
-/

namespace Canteen.ITA.DepositInsurers

open Canteen

/-! ## The deposit insurance corporation, 137.1(5), (5.1) -/

structure Corporation where
  /-- (b): incorporated by the Canada Deposit Insurance Corporation Act. -/
  cdic : Bool := false
  /-- (a): under a stabilization fund law, primarily for a credit union fund and members' losses. -/
  stabilizationFund : Bool := false
  canadian : Bool := true
  /-- (a)(ii)(B): the cost amounts of investment property and of all property other than distressed member securities. -/
  investmentCost : Cents := 0
  otherPropertyCost : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- "deposit insurance corporation". -/
def Corporation.qualifies (c : Corporation) : Bool :=
  c.cdic || (c.stabilizationFund && c.canadian && decide (c.otherPropertyCost ≤ 2 * c.investmentCost))

/-- (5.1): a wholly-owned subsidiary with substantially all its property, since incorporation, qualifying. -/
def subsidiaryDeemed (parentQualifies whollyOwned substantiallyAllQualifying : Bool) : Bool :=
  parentQualifies && whollyOwned && substantiallyAllQualifying

/-! ## Its income, 137.1(1) to (4) -/

structure Year where
  /-- (1)(b)(i), (ii): gains on debt disposed of, and discount amortized. -/
  debtGains : Cents := 0
  discountAmortized : Cents := 0
  /-- Other income under Part I rules. -/
  otherIncome : Cents := 0
  /-- (2): premiums and assessments from members, and amounts from another DIC paid out of them (excluded). -/
  premiums : Cents := 0
  /-- (3)(a), (b): losses on non-member debt, premium amortized. -/
  debtLosses : Cents := 0
  premiumAmortized : Cents := 0
  /-- (3)(d), (e): collection, curator, inspection and supervision expenses. -/
  operatingExpenses : Cents := 0
  /-- (3)(f): interest on money borrowed to assist members (not otherwise deductible). -/
  assistanceInterest : Cents := 0
  /-- (4): grants, overpayments for property, premium refunds, payments to another DIC, member debt reserves (denied). -/
  denied : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (1) to (4): the corporation's income. Premiums are excluded and the (4) amounts never deducted, so neither enters. -/
def Year.income (y : Year) : Cents :=
  (y.debtGains + y.discountAmortized + y.otherIncome) -
    (y.debtLosses + y.premiumAmortized + y.operatingExpenses + y.assistanceInterest)

/-- (9): the tax: (38% − the small business deduction rate) × taxable income; the CDIC is taxed normally (given). -/
def tax (cdic : Bool) (sbdRatePct : Nat) (taxableIncome : Cents) (normalTax : Cents) : Cents :=
  if cdic then normalTax else taxableIncome * (38 - sbdRatePct) / 100

/-- (6), (7): status. -/
def privateCorporation (otherwise : Bool) (isDic : Bool) : Bool := otherwise && !isDic

/-! ## Member institutions, 137.1(10) to (12) -/

structure Member where
  /-- (10)(a): grants, overpayments and refunds received, and the part repaid in the year. -/
  assistance : Cents := 0
  repaidInYear : Cents := 0
  /-- (10)(b): amounts paid to its depositors or members for deposits or shares, net of repayments in the year. -/
  paidToDepositors : Cents := 0
  /-- (10)(c), (10.1): obligations (interest included) settled, and the amount paid. -/
  obligationsSettled : Cents := 0
  paidOnSettlement : Cents := 0
  /-- (11)(a): premiums and assessments paid or payable. -/
  premiumsPaid : Cents := 0
  /-- (11)(b), (12): repayments of earlier years' assistance, and the part excluded from those years by amended return. -/
  priorRepayments : Cents := 0
  excludedByAmendment : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Member.inclusion (m : Member) : Cents :=
  (m.assistance - m.repaidInYear) + m.paidToDepositors + (m.obligationsSettled - m.paidOnSettlement)

def Member.deduction (m : Member) : Cents := m.premiumsPaid + (m.priorRepayments - m.excludedByAmendment)

/-! ## Demutualized life insurers, 141 -/

/-- 141(2), (3), (4): public corporation status: a resident life insurer always; a holding corporation during its
specified period while it meets the prescribed conditions (public trading aside). -/
def publicCorporation (residentLifeInsurer holdingInPeriod meetsConditions otherwisePublic : Bool) : Bool :=
  residentLifeInsurer || otherwisePublic || (holdingInPeriod && meetsConditions)

/-- 141(5): an unlisted share deemed listed for "taxable Canadian property": within six months (days given) of the
demutualization. -/
def deemedListed (qualifyingCorporation listed : Bool) (daysSinceDemutualization sixMonthsDays : Nat) : Bool :=
  qualifyingCorporation && !listed && decide (daysSinceDemutualization ≤ sixMonthsDays)

theorem tax_sbd_19 (t : Cents) (n : Cents) : tax false 19 t n = t * 19 / 100 := rfl

theorem cdic_qualifies (c : Corporation) (h : c.cdic = true) : c.qualifies = true := by
  simp [Corporation.qualifies, h]

theorem member_amended (m : Member) (h : m.excludedByAmendment = m.priorRepayments) : m.deduction = m.premiumsPaid := by
  simp [Member.deduction, h]

def explain (c : Corporation) : Finding :=
  ⟨c.qualifies,
    [⟨if c.qualifies then "The corporation is a deposit insurance corporation."
      else "The corporation is not a deposit insurance corporation.", "ITA 137.1(5)"⟩], []⟩

end Canteen.ITA.DepositInsurers
