import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Hybrid mismatch extensions: notional interest, substitute payments, specified entities, anti-avoidance; deductible
foreign affiliate dividends; the 1975 rules

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18.4-8-21-113-2-7.txt`):

**18.4(8)** An amount already counted as foreign or Canadian ordinary income for a payment is not counted again, for
any entity. **(9)** A notional interest deduction abroad (absent foreign expense restriction rules) is a deemed payment
of that amount to the creditor, its notional interest income for the same period arises from it, and any mismatch is
deemed to arise from a hybrid difference. **(14), (15)** A substitute payment arrangement: a financial instrument
lent or transferred, a payment by the transferee side to the transferor side reflecting the instrument's return (or
revenue, profit and the like), non-arm's length, specified entity or structured, that would give a mismatch (measured
on the reflecting part, or treating the transferee's deductions for the underlying return's pre-transfer accrual as
for the payment), where the transferee side (or transferor, hypothetically) has a non-included or hybrid underlying
return, and some party is non-resident. The substitute payment mismatch is the lesser of the mismatch and the
reflecting part. **(16)** Substituted instruments are the same instrument. **(17)** For "specified entity", rights are
deemed exercised, but not where the status only safeguards a loan and is expected to end. **(18)** Members of member
partnerships are members, with their direct and indirect rights. **(19)** A payment to several recipients is several
payments. **(20)** Transactions one of whose main purposes is avoiding 18.4(4), 12.7(3) or 113(5), where a dividend is
deductible abroad or a mismatch arises from a difference in treatment of their terms, are recharacterized to remove the
mismatch. **(21)** A form is filed when (4) denies or 12.7(3) includes an amount.

**113(5), (6), (7)** A foreign affiliate dividend is not a dividend for section 113 to the extent it is (or would be,
ignoring foreign hybrid and expense restriction rules) deductible abroad by the affiliate or an equity holder; the
corporation may deduct the lesser of that amount and its non-business-income tax on it times its relevant tax factor,
and files a form. **113(2), (4)** A dividend on a share held at the end of the 1975 year may be deducted, beyond the
91(5) and 113(1) deductions, up to the share's 1975 adjusted cost base less 113(1)(d) deductions, qualifying returns of
capital and earlier (2) deductions; dividends from 1972 to 1975 years, beyond the (1)(d) amount, are from exempt
surplus.

Amounts, purposes and conditions are given. The relevant tax factor is in tenths (4 for a corporation is 40).
-/

namespace Canteen.ITA.HybridExtensions

open Canteen

/-! ## 18.4(8), (9) -/

/-- (8): inclusions tagged by the underlying amount; each underlying amount counts once (its first inclusion). -/
def counted : List (Nat × Cents) → List Nat → Cents
  | [], _ => 0
  | (id, x) :: rest, seen => if seen.contains id then counted rest seen else x + counted rest (id :: seen)

/-- (9) with (7): the mismatch on a notional interest deduction, the creditor's notional income counting as nil if it
is 10% or less of the deduction. -/
def notionalMismatch (deductible creditorIncome : Cents) : Cents :=
  if 10 * creditorIncome ≤ deductible then deductible else deductible - creditorIncome

/-! ## 18.4(14), (15) -/

structure Substitute where
  /-- (a): an instrument lent, disposed of or transferred. -/
  transfer : Bool
  /-- (b), (c): the transferee side pays, the transferor side receives. -/
  parties : Bool
  /-- (d): the part of the payment reflecting the underlying return (or revenue, profit and the like). -/
  reflecting : Cents
  /-- (e): non-arm's length or specified entity, or a structured arrangement. -/
  related : Bool
  /-- (f): the deduction/non-inclusion mismatch on the assumption in (f)(i) or (ii). -/
  mismatch : Cents
  /-- (g): the underlying return is not fully included (or hybrid, for the transferor). -/
  underlyingHybrid : Bool
  /-- (h): some party is non-resident. -/
  nonResident : Bool
  deriving Repr

def Substitute.applies (s : Substitute) : Bool :=
  s.transfer && s.parties && s.reflecting > 0 && s.related && s.mismatch > 0 && s.underlyingHybrid && s.nonResident

/-- (15)(a): the substitute payment mismatch. -/
def Substitute.amount (s : Substitute) : Cents := if s.applies then min s.mismatch s.reflecting else 0

/-! ## 18.4(17) to (20) -/

/-- (17): a specified entity at 25% of votes or value, rights deemed exercised, unless safeguarding a loan with an
expected end. -/
def specifiedEntity (votesBp valueBp : Nat) (safeguarding : Bool) : Bool :=
  (decide (votesBp ≥ 2500) || decide (valueBp ≥ 2500)) && !safeguarding

/-- (18): rights through tiers of partnerships, in basis points at each tier. -/
def throughTiers (x : Nat) : List Nat → Nat
  | [] => x
  | b :: rest => throughTiers (x * b / 10000) rest

/-- (19): a payment to several recipients, by their shares (basis points), as separate payments. -/
def separatePayments (payment : Cents) (sharesBp : List Nat) : List Cents := sharesBp.map (payment * · / 10000)

/-- (20): the mismatch the anti-avoidance rule removes. -/
def antiAvoidance (mismatch : Cents) (mainPurpose dividendDeductible termsDifference : Bool) : Cents :=
  if mainPurpose && (dividendDeductible || termsDifference) then mismatch else 0

/-- (21), 113(7): a form is required. -/
def formRequired (denied included nonDividend : Cents) : Bool := denied > 0 || included > 0 || nonDividend > 0

/-! ## 113(5), (6) -/

/-- 113(5): the part of the dividend deductible abroad, not a dividend for section 113. -/
def nonDividend (dividend deductibleAbroad : Cents) : Cents := min dividend deductibleAbroad
def dividendPart (dividend deductibleAbroad : Cents) : Cents := dividend - nonDividend dividend deductibleAbroad

/-- 113(6): the deduction for non-business-income tax on the non-dividend amount. -/
def foreignTaxDeduction (amount nbit : Cents) (rtfTenths : Nat) : Cents := min amount (nbit * rtfTenths / 10)

/-! ## 113(2), (4) -/

/-- 113(2): the 1975 adjusted cost base deduction. -/
def deduction1975 (dividend ded91_5 ded113_1 acb1975 ded113_1d returnsOfCapital earlier : Cents) : Cents :=
  min (dividend - (ded91_5 + ded113_1)) (acb1975 - (ded113_1d + returnsOfCapital + earlier))

/-- 113(4): a 1972-1975 dividend's exempt surplus part. -/
def exemptFrom1972 (dividend ded113_1d : Cents) : Cents := dividend - ded113_1d

/-! ## Results -/

theorem counted_nil (seen : List Nat) : counted [] seen = 0 := rfl

theorem counted_le : ∀ (xs : List (Nat × Cents)) (seen : List Nat), counted xs seen ≤ (xs.map (·.2)).sum
  | [], _ => Nat.zero_le _
  | (id, x) :: rest, seen => by
    simp only [counted, List.map_cons, List.sum_cons]
    split
    · exact Nat.le_trans (counted_le rest seen) (Nat.le_add_left _ _)
    · exact Nat.add_le_add_left (counted_le rest (id :: seen)) x

theorem notional_le (d i : Cents) : notionalMismatch d i ≤ d := by
  unfold notionalMismatch
  split
  · exact Nat.le_refl _
  · exact Nat.sub_le _ _

theorem substitute_le (s : Substitute) : s.amount ≤ s.reflecting := by
  unfold Substitute.amount
  split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

theorem safeguard_not_specified (v w : Nat) : specifiedEntity v w true = false := by simp [specifiedEntity]

private theorem split_sum (d x : Nat) : min d x + (d - min d x) = d := by
  have := Nat.min_le_left d x
  omega

theorem dividend_split (d x : Cents) : nonDividend d x + dividendPart d x = d := split_sum d x

theorem foreign_tax_le (a n : Cents) (r : Nat) : foreignTaxDeduction a n r ≤ a := Nat.min_le_left _ _

theorem deduction1975_le (d a b c e f g : Cents) : deduction1975 d a b c e f g ≤ c :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _)

def explain (dividend deductibleAbroad nbit : Cents) (rtf : Nat) : Finding :=
  ⟨nonDividend dividend deductibleAbroad > 0,
    [⟨s!"Deductible abroad, so not a dividend for section 113: {nonDividend dividend deductibleAbroad}.", "ITA 113(5)"⟩,
     ⟨s!"Deduction for non-business-income tax: {foreignTaxDeduction (nonDividend dividend deductibleAbroad) nbit rtf}.",
      "ITA 113(6)"⟩], []⟩

end Canteen.ITA.HybridExtensions
