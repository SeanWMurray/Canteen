import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer
import Canteen.Core.Date

/-!
# Subsections 83(2.1) to (4): capital dividends on shares bought for them, and late elections

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-83-2.1-4.txt`):

**83(2.1)** A dividend that would be a capital dividend, paid on a share acquired (or substituted for one
acquired) in a transaction or series one of the main purposes of which was to receive the dividend, is
(a) for the Act (other than Part III and the corporation's capital dividend account) a taxable dividend
received and paid, and not a capital dividend; and (b) 83(2)(b) does not apply to it.

**83(2.2)** Not to a dividend paid to an individual where all or substantially all of the account consisted of
amounts other than (a) capital dividends received on shares bought for the purpose (unless distributing life
insurance proceeds), (b) amounts added on an amalgamation or winding-up that would not have been added after
September 25, 1987, (c) amounts added while non-residents controlled the corporation, and (d) gains accrued
while a non-resident-controlled corporation held the property. **(2.3)** Nor where the purpose of the dividend
was to distribute life insurance proceeds (89(1) "capital dividend account" (d)). **(2.4)** Nor to a dividend
paid to a related corporation (not only because of 251(5)(b)) where all or substantially all of the account
consisted of amounts other than (a) to (d) like those, and (e) gains accrued while a person not related to
the recipient held the property, or (b) the account of a corporation before it became related to the
recipient.

**83(3)** A late election under 83(1) or (2) is deemed made at the time the dividend became payable (or the
first day any of it was paid, if earlier) if (a) made in prescribed form, (b) with the estimated penalty paid,
and (c) authorized by the directors before it is made. **83(4)** The penalty is the lesser of (a) 1% a year of
the dividend for each month or part of a month from then to the election, and (b) $500 times that number of
months over 12.

The main purpose, "all or substantially all" (as one judgment for each of (2.2) and (2.4)) and the (2.3)
purpose are facts or judgment calls. Months or parts of months are counted from the date the dividend became
payable (or was first paid) to the date of the election; the penalty is rounded down to the cent.
-/

namespace Canteen.ITA.CapitalDividendRules

inductive Recipient where
  | individual
  /-- A corporation related to the payer (otherwise than because of 251(5)(b)). -/
  | relatedCorporation
  | other
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- (2.1): the share was acquired in a transaction or series one of the main purposes of which was to receive the dividend. -/
  mainPurpose : Answer
  recipient : Recipient := .other
  /-- (2.2) or (2.4): all or substantially all of the account consisted of amounts other than those listed. -/
  substantiallyAllClean : Answer := .fact false
  /-- (2.3): the purpose of the dividend was to distribute life insurance proceeds in the account. -/
  lifeInsuranceDistribution : Answer := .fact false
  deriving Repr, DecidableEq, Inhabited

/-- (2.2), (2.4): the exception for individuals and related corporations. -/
def excepted (f : Facts) : Bool :=
  f.lifeInsuranceDistribution.value ||
    (match f.recipient with
     | .individual => f.substantiallyAllClean.value
     | .relatedCorporation => f.substantiallyAllClean.value
     | .other => false)

/-- (2.1): the dividend is a taxable dividend. -/
def taxable (f : Facts) : Bool := f.mainPurpose.value && !excepted f

def judgments (f : Facts) : List String :=
  mergeIds f.mainPurpose.judgments (mergeIds f.substantiallyAllClean.judgments f.lifeInsuranceDistribution.judgments)

def explain (f : Facts) : Finding :=
  ⟨taxable f, [
    if !f.mainPurpose.value then ⟨"The share was not acquired with a main purpose of receiving the dividend: it is a capital dividend.", "ITA 83(2.1)"⟩
    else if excepted f then ⟨"An exception applies: the dividend remains a capital dividend.", "ITA 83(2.2), (2.3), (2.4)"⟩
    else ⟨"The share was acquired to receive the dividend: it is a taxable dividend, though still a capital dividend for Part III " ++
      "and the corporation's account, and 83(2)(b) does not shelter it.", "ITA 83(2.1)(a), (b)"⟩], judgments f⟩

/-! ## Late elections -/

/-- Months or parts of months from one date to a later one. -/
def monthsOrParts (start finish : Date) : Nat :=
  if !start.before finish then 0
  else
    let full := (finish.year * 12 + finish.month) - (start.year * 12 + start.month)
    let full := if finish.day < start.day then full - 1 else full
    if finish.day == start.day then full else full + 1

structure LateElection where
  /-- When the dividend became payable, or the first day any of it was paid, if earlier. -/
  payable : Date
  /-- When the election is made. -/
  madeOn : Date
  dividend : Cents
  /-- 83(3)(a) to (c): prescribed form, the estimated penalty paid, the directors' prior authorization. -/
  prescribedForm : Bool := true
  penaltyPaid : Bool := true
  authorized : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 83(4): the penalty. -/
def LateElection.penalty (e : LateElection) : Cents :=
  let n := monthsOrParts e.payable e.madeOn
  min (e.dividend * n / 1200) (50000 * n / 12)

/-- 83(3): the election is deemed made in time. -/
def LateElection.valid (e : LateElection) : Bool := e.prescribedForm && e.penaltyPaid && e.authorized

/-! ## Truths -/

/-- (2.1): never taxable without the main purpose. -/
theorem no_purpose (f : Facts) (h : f.mainPurpose.value = false) : taxable f = false := by simp [taxable, h]

/-- (2.3): a distribution of life insurance proceeds is never caught. -/
theorem life_insurance (f : Facts) (h : f.lifeInsuranceDistribution.value = true) : taxable f = false := by
  simp [taxable, excepted, h]

/-- (2.2), (2.4) reach only individuals and related corporations. -/
theorem other_recipient (f : Facts) (h : f.recipient = .other) (hp : f.mainPurpose.value = true)
    (hl : f.lifeInsuranceDistribution.value = false) : taxable f = true := by
  simp [taxable, excepted, h, hp, hl]

/-- 83(4): never more than $500 a year. -/
theorem penalty_le (e : LateElection) : e.penalty ≤ 50000 * monthsOrParts e.payable e.madeOn / 12 := Nat.min_le_right _ _

end Canteen.ITA.CapitalDividendRules
