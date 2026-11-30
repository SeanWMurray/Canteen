import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer

/-!
# Subsection 56(2) and section 246: indirect payments and conferred benefits

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-56-2-246.txt`):

**56(2)** A payment or transfer of property made at the direction of, or with the concurrence of, a taxpayer to
another person, for the taxpayer's benefit or as a benefit the taxpayer desired to confer on the other person
(other than an assignment of a CPP or provincial pension), is included in the taxpayer's income to the extent it
would be if made to the taxpayer.

**246(1)** Where a person confers a benefit, directly or indirectly, by any means whatever, on a taxpayer, the
amount, to the extent not otherwise included in the taxpayer's income (or taxable income earned in Canada) and
that would be included if it were a payment made directly to the taxpayer (and the taxpayer were resident in
Canada), is (a) included in the taxpayer's income for the year, or (b) for a non-resident, deemed for Part XIII a
payment to it (of the kind the benefit is). **(2)** No benefit is conferred by a bona fide transaction at arm's
length, not part of another transaction, and not to pay an existing or future obligation.

Whether the payment would have been income if made to the taxpayer (and how much), the direction or concurrence,
and the purpose of the benefit are facts or judgment calls (Neuman, 1998 SCC: 56(2) does not reach dividends
paid to a shareholder in their own right). The amount "otherwise included" is given.
-/

namespace Canteen.ITA.IndirectBenefits

/-! ## 56(2) -/

structure Payment where
  description : String
  amount : Cents
  /-- Made at the direction of, or with the concurrence of, the taxpayer. -/
  directed : Answer
  /-- For the taxpayer's benefit, or as a benefit the taxpayer desired to confer on the other person. -/
  benefit : Answer
  /-- An assignment of a CPP or provincial pension (65.1 CPP). -/
  pensionAssignment : Bool := false
  /-- How much of it would be included in the taxpayer's income if paid to the taxpayer. -/
  wouldBeIncome : Cents
  deriving Repr, DecidableEq, Inhabited

def Payment.applies (p : Payment) : Bool := p.directed.value && p.benefit.value && !p.pensionAssignment

/-- 56(2): the inclusion. -/
def Payment.inclusion (p : Payment) : Cents := if p.applies then min p.wouldBeIncome p.amount else 0

/-! ## 246 -/

structure Benefit where
  description : String
  amount : Cents
  /-- (2): a bona fide arm's length transaction, not part of another, and not to pay an obligation. -/
  armsLengthBonaFide : Bool := false
  /-- The part already included in the taxpayer's income (or taxable income earned in Canada). -/
  otherwiseIncluded : Cents := 0
  /-- How much would be included if it were a payment made directly (to a resident). -/
  wouldBeIncome : Cents
  /-- (b): the taxpayer is non-resident. -/
  nonResident : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 246(1): the amount included (or, for a non-resident, the Part XIII payment). -/
def Benefit.amount246 (b : Benefit) : Cents :=
  if b.armsLengthBonaFide then 0 else min b.wouldBeIncome b.amount - b.otherwiseIncluded

def Benefit.inclusion (b : Benefit) : Cents := if b.nonResident then 0 else b.amount246
def Benefit.partXIIIPayment (b : Benefit) : Cents := if b.nonResident then b.amount246 else 0

def judgments (p : Payment) : List String := mergeIds p.directed.judgments p.benefit.judgments

def explain (p : Payment) : Finding :=
  let c := formatCents
  ⟨p.inclusion > 0, [
    if p.applies then
      ⟨s!"{p.description}: paid at the taxpayer's direction, for its benefit or as one it wished to confer: {c p.inclusion} is " ++
        "included, as it would be if paid to the taxpayer.", "ITA 56(2)"⟩
    else ⟨s!"{p.description}: not paid at the taxpayer's direction for its benefit (or a pension assignment): nothing under 56(2).", "ITA 56(2)"⟩],
    judgments p⟩

/-! ## Truths -/

/-- 56(2): never more than would be income if paid to the taxpayer. -/
theorem payment_le (p : Payment) : p.inclusion ≤ p.wouldBeIncome := by
  unfold Payment.inclusion; split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

/-- 56(2): a payment that would not be income to the taxpayer is not income through another. -/
theorem not_income (p : Payment) (h : p.wouldBeIncome = 0) : p.inclusion = 0 := by
  simp [Payment.inclusion, h]

/-- 246(2): a bona fide arm's length bargain confers no benefit. -/
theorem arms_length (b : Benefit) (h : b.armsLengthBonaFide = true) : b.inclusion = 0 ∧ b.partXIIIPayment = 0 := by
  simp [Benefit.inclusion, Benefit.partXIIIPayment, Benefit.amount246, h]

/-- 246(1): no double counting: nothing more once the whole is otherwise included. -/
theorem no_double (b : Benefit) (h : min b.wouldBeIncome b.amount ≤ b.otherwiseIncluded) : b.amount246 = 0 := by
  unfold Benefit.amount246; split
  · rfl
  · exact Nat.sub_eq_zero_of_le h

end Canteen.ITA.IndirectBenefits
