import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 17: amounts owed to a Canadian corporation by non-residents

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-17.txt`):

**17(1)** Where this subsection applies to a debt owed to a corporation resident in Canada, it includes in income A −
B: A the interest at the prescribed rate for the period the debt was outstanding in the year; B the amounts included in
its income as interest on the debt, (b) trust amounts attributable to that interest, and (c) 91(1) foreign accrual
property income attributable to it. **(1.1)** It applies where at any time in the year (a) a non-resident owes the
amount, (b) it has been or remains outstanding for more than a year, and (c) B is less than interest at a reasonable
rate.

**17(2)** A non-resident's debt to another person or partnership (not a Canadian corporation) is deemed owed to a
Canadian corporation where it is reasonable to conclude that it arose or remained owing because the corporation made
(or was expected to make) a loan or transfer, directly or indirectly, other than an *exempt loan or transfer* (17(15):
an arm's length rate loan, a transfer for fair value, a dividend, a return of paid-up capital); **(3)** except where
(a) the debtor and creditor are controlled foreign affiliates of the corporation, or (b) they are unrelated, the terms
are arm's length, and interest on it would not be foreign accrual property income. **(4)**, **(5)**, **(6)** Debts owed
to or by a partnership or trust are spread among its members, beneficiaries or settlors by value.

**17(7)** Not where Part XIII tax was paid on it. **(8)** Not, to the extent established, on a debt of a controlled
foreign affiliate (throughout the period) that (a) was a loan it used to earn active business income (or to lend to
another controlled foreign affiliate whose interest would not be foreign accrual property income), or (b) arose in the
course of its active business; **(8.1), (8.2)** new borrowings that repay qualifying earlier borrowings or unpaid
purchase price take their use. **(9)** Not on a trade debt of an unrelated non-resident for goods or services in the
ordinary course of business, on arm's length terms.

The debt's balance over the year is given as periods (days, balance, prescribed rate); interest at a rate for a period
is balance × rate × days ÷ 365, summed and rounded down once. Whether a conclusion under (2) is reasonable, and arm's
length terms, are facts or judgment calls; the portions established under (7) and (8) are given.

A pertinent loan or indebtedness is outside this section and dealt with in `PertinentLoans` (17.1).
-/

namespace Canteen.ITA.NonResidentDebt

/-- A period in the year: its days, the balance owing, the prescribed rate and a reasonable rate, in basis points. -/
structure Period where
  days : Nat
  balance : Cents
  prescribedBp : Nat
  reasonableBp : Nat
  deriving Repr, DecidableEq, Inhabited

/-- Interest on the balances at a rate chosen from each period, exactly, then rounded down. -/
def interest (rate : Period → Nat) (ps : List Period) : Cents :=
  (ps.map fun p => p.balance * rate p * p.days).sum / 3650000

/-- 17(2), (3): an amount owed by a non-resident to someone other than the corporation. -/
structure Indirect where
  /-- (2)(b): reasonable to conclude it arose or remained owing because of the corporation's loan or transfer. -/
  becauseOfCorporation : Answer
  /-- 17(15) "exempt loan or transfer". -/
  exempt : Bool := false
  /-- (3)(a): the debtor and the creditor (or each member) are controlled foreign affiliates of the corporation. -/
  bothCfa : Bool := false
  /-- (3)(b): unrelated, arm's length terms, and interest on it would not be foreign accrual property income. -/
  unrelatedArmsLength : Bool := false
  deriving Repr, Inhabited

/-- 17(2): the amount is deemed owed to the corporation. -/
def Indirect.deemed (i : Indirect) : Bool :=
  i.becauseOfCorporation.value && !i.exempt && !i.bothCfa && !i.unrelatedArmsLength

structure Facts where
  /-- (1.1)(a): owed by a non-resident; or through another person or partnership (17(2)). -/
  indirect : Option Indirect := none
  periods : List Period
  /-- (1.1)(b): outstanding for more than a year (at any time in the year). -/
  overAYear : Bool := true
  /-- B: (a) interest included in income, (b) trust amounts, (c) 91(1) amounts attributable to it. -/
  interestIncluded : Cents := 0
  trustAmounts : Cents := 0
  fapiAmounts : Cents := 0
  /-- (7): the share (basis points) of the debt on which Part XIII tax was paid. -/
  partXIIIBp : Nat := 0
  /-- (8), (8.1), (8.2): the share (basis points) established to be a controlled foreign affiliate's debt used in, or
  arising in, its active business. -/
  activeBusinessBp : Nat := 0
  /-- (9): a trade debt of an unrelated non-resident, in the ordinary course, on arm's length terms. -/
  tradeDebt : Bool := false
  deriving Repr, Inhabited

/-- B. -/
def b (f : Facts) : Cents := f.interestIncluded + f.trustAmounts + f.fapiAmounts

/-- The debt is owed (or deemed owed) by a non-resident to the corporation. -/
def owed (f : Facts) : Bool := (f.indirect.map Indirect.deemed).getD true

/-- (1.1): the subsection applies. -/
def applies (f : Facts) : Bool :=
  owed f && f.overAYear && decide (b f < interest (·.reasonableBp) f.periods) && !f.tradeDebt

/-- A: interest at the prescribed rate. -/
def a (f : Facts) : Cents := interest (·.prescribedBp) f.periods

/-- The part of the debt not excepted by (7) and (8). -/
def coveredBp (f : Facts) : Nat := 10000 - (f.partXIIIBp + f.activeBusinessBp)

/-- 17(1): the inclusion: A − B on the part of the debt (7) and (8) do not except. -/
def inclusion (f : Facts) : Cents := if applies f then (a f - b f) * coveredBp f / 10000 else 0

/-- 17(4), (5)(a), (6), (10): a member's (or beneficiary's) share, by value. -/
def share (amount memberValue allValue : Cents) : Cents := if allValue = 0 then 0 else amount * memberValue / allValue

def judgments (f : Facts) : List String := (f.indirect.map fun i => i.becauseOfCorporation.judgments).getD []

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨inclusion f > 0, [
    if !owed f then ⟨"Not owed, nor deemed owed, to the corporation.", "ITA 17(2), (3)"⟩
    else if f.tradeDebt then ⟨"A trade debt of an unrelated non-resident on arm's length terms.", "ITA 17(9)"⟩
    else if !applies f then ⟨"Outstanding a year or less, or interest at a reasonable rate was included.", "ITA 17(1.1)"⟩
    else ⟨s!"Interest at the prescribed rate {c (a f)}, less {c (b f)} included: {c (inclusion f)} on the part not excepted.",
      "ITA 17(1), (7), (8)"⟩], judgments f⟩

/-! ## Truths -/

/-- (1.1)(c): interest at a reasonable rate already included: no inclusion. -/
theorem reasonable_none (f : Facts) (h : interest (·.reasonableBp) f.periods ≤ b f) : inclusion f = 0 := by
  have : applies f = false := by simp [applies, Nat.not_lt.mpr h]
  simp [inclusion, this]

/-- Never more than A. -/
theorem inclusion_le (f : Facts) : inclusion f ≤ a f := by
  unfold inclusion; split
  · exact Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul (Nat.sub_le _ _) (Nat.sub_le _ _)) (Nat.le_of_eq (Nat.mul_comm _ _)))
  · exact Nat.zero_le _

/-- (9): a qualifying trade debt is never caught. -/
theorem trade_debt (f : Facts) (h : f.tradeDebt = true) : inclusion f = 0 := by simp [inclusion, applies, h]

/-- (1.1)(b): a debt outstanding a year or less is not caught. -/
theorem within_a_year (f : Facts) (h : f.overAYear = false) : inclusion f = 0 := by simp [inclusion, applies, h]

/-- (8): a controlled foreign affiliate's debt wholly used in its active business is not caught. -/
theorem active_business (f : Facts) (h : f.activeBusinessBp = 10000) : inclusion f = 0 := by
  simp [inclusion, coveredBp, h]

/-- (3)(a): a debt between controlled foreign affiliates is not deemed owed to the corporation. -/
theorem between_cfas (i : Indirect) (h : i.bothCfa = true) : i.deemed = false := by simp [Indirect.deemed, h]

end Canteen.ITA.NonResidentDebt
