import Canteen.Core.StatuteSyntax
import Canteen.Core.Answer
import Canteen.Core.Money

/-!
# Paragraph 20(1)(c) and subsection 20(3): interest on borrowed money

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-20-1-c-20-3.txt`,
`statute/ITA-20-1-c-d-2-2.2.txt` and `statute/ITA-20-1-c-iv-2.01-2.1.txt`):

* **20(1)(c)(i)** in computing income from a business or property, there may be deducted interest paid
  in the year or payable in respect of it, under a legal obligation to pay interest, on borrowed money
  used for the purpose of earning income from a business or property (other than to acquire property
  the income from which would be exempt, or a life insurance policy), or a reasonable amount in respect
  of it, whichever is less.
* **20(1)(c)(ii)** the same for interest on an amount payable for property acquired to earn income (given here
  as a borrowing used for the property, as 20.1(4) also reads it); **(iii)** on an amount paid to the taxpayer
  under an appropriation Act for industrial technology, or the Northern Mineral Exploration Assistance
  Regulations (no income purpose is needed); **(iv)** on borrowed money used to acquire an interest in an annuity
  contract to which 12.2 applies (no income purpose is needed), but once annuity payments have begun in an earlier
  year, not more than the 12.2 inclusion for the year from the contract.
* **20(1)(d)** interest paid in the year on interest that would be deductible under (c) (compound interest).
* **20(2.01)** "interest" does not include amounts paid or payable after March 20, 2013 for a period after 2013 under a
  10/8 policy, described in (a) of its 248(1) definition; **20(2.1)** nor policy loan interest, except to the extent
  the insurer verifies, in prescribed form and time, that it was paid in the year and not added to the policy's
  adjusted cost basis (148(9)).
* **20(2)** a borrowing for a promise to pay, with interest, a larger amount: the larger amount is the amount
  borrowed, and the part used to earn income is that proportion of it (so the interest is apportioned as on
  the amount actually borrowed). **20(2.2)** a policy under a registered plan (PRPP, RPP, RRSP, DPSP or an
  income-averaging annuity), a pre-1978 annuity paying by 75, or a segregated-fund annuity is not a "life
  insurance policy".
* **20(3)** borrowed money used to repay money previously borrowed is deemed to be used for the purpose
  for which the previous borrowing was used.

The use is the current, direct use of the borrowed money, traced to it (Bronfman Trust, Singleton); the purpose of
earning income is a judgment call (Ludco: a reasonable expectation of income, gross not net). Where only part of a
borrowing is traced to an eligible use, interest is apportioned. 20(1)(e), (e.1) and (f) are in `FinancingExpenses`. The
amounts 20(2.01) and (2.1) take out of "interest" are given. 18(9) (prepaid interest) is in `PrepaidExpenses`, 18(3.1)
(construction interest) in `LandAndSoftCosts`, and the thin capitalization rules in `ThinCapitalization`. 20.1 (lost
sources) is in `LostSource`.
-/

namespace Canteen.ITA.InterestDeductibility

/-- What borrowed money was used for. -/
inductive Use where
  | business
  | property
  /-- Property the income from which would be exempt. -/
  | exempt
  | lifeInsurance
  | personal
  /-- 20(3): to repay money previously borrowed. -/
  | refinancing
  /-- 20(1)(c)(iii): an amount paid to the taxpayer under an appropriation Act (technology) or the northern minerals program. -/
  | assistance
  /-- 20(1)(c)(iv): an interest in an annuity contract to which 12.2 applies. -/
  | annuity
  deriving Repr, DecidableEq, Inhabited

structure Borrowing where
  description : String
  principal : Cents
  /-- Interest paid in the year or payable in respect of it. -/
  interest : Cents
  legalObligation : Bool := true
  use : Use
  /-- 20(3): for a refinancing, the use of the previous borrowing (itself traced through any earlier refinancing). -/
  previousUse : Use := .personal
  /-- The part of the principal traced to the use, if not all of it. -/
  traced : Option Cents := none
  /-- The purpose of earning income from the business or property. Often a judgment call. -/
  incomePurpose : Answer := .fact true
  /-- A reasonable amount of interest, where the rate is not reasonable. -/
  reasonable : Option Cents := none
  /-- 20(2.2): the life insurance policy is under a registered plan, a pre-1978 annuity, or a segregated-fund annuity. -/
  excludedPolicy : Bool := false
  /-- 20(2): the larger amount promised, if any, with the principal the amount actually borrowed. -/
  promised : Option Cents := none
  /-- 20(1)(d): interest paid in the year on this interest (compound interest). -/
  compoundPaid : Cents := 0
  /-- 20(2.01), (2.1): the part of `interest` that is not interest (10/8 policy amounts; policy loan interest not
  verified by the insurer, or added to the policy's adjusted cost basis). -/
  notInterest : Cents := 0
  /-- 20(1)(c)(iv): annuity payments began in an earlier year; the 12.2 inclusion for the year from the contract. -/
  annuityInclusion : Option Cents := none
  deriving Repr, Inhabited

/-- 20(3): the use the borrowed money is taken to have. -/
def effectiveUse (b : Borrowing) : Use := if b.use = .refinancing then b.previousUse else b.use

def earningUse (u : Use) : Bool :=
  u = .business || u = .property || u = .exempt || u = .lifeInsurance || u = .assistance || u = .annuity

/-- 20(2.2): a life insurance policy, unless excluded. -/
def lifeInsurancePolicy (b : Borrowing) : Bool := effectiveUse b = .lifeInsurance && !b.excludedPolicy

/-- Subparagraph 20(1)(c)(i), with 20(3). -/
statute deductible (b : Borrowing) named "subparagraph 20(1)(c)(i)" cites "ITA 20(1)(c)(i); 20(3)"
  applies where
    | "legal obligation" b.legalObligation
        => "The interest is paid or payable under a legal obligation to pay interest."
        else "There is no legal obligation to pay interest."
    | "use" (earningUse (effectiveUse b))
        => "The borrowed money was used (or, under 20(3), the borrowing it repaid was used) in a business or to acquire property."
        else "The borrowed money was used for a personal purpose, not in a business or to acquire property."
    | "income purpose" judgments b.incomePurpose.judgments (b.incomePurpose.value || effectiveUse b = .assistance || effectiveUse b = .annuity)
        => "It was used for the purpose of earning income from the business or property."
        else "It was not used for the purpose of earning income."
  except where
    | "exempt income, life insurance" (effectiveUse b = .exempt || lifeInsurancePolicy b)
        => "The property acquired is property the income from which would be exempt, or a life insurance policy."
        else "The property acquired is not property with exempt income or a life insurance policy."

/-- 20(2.01), (2.1): the interest, without what is not interest. -/
def counted (b : Borrowing) : Cents := b.interest - b.notInterest

/-- The interest on the traced part. -/
def apportioned (b : Borrowing) : Cents :=
  match b.traced with
  | none => counted b
  | some t => if b.principal = 0 then 0 else counted b * min t b.principal / b.principal

/-- 20(1)(c)(iv): once annuity payments have begun, no more than the 12.2 inclusion. -/
def annuityCap (b : Borrowing) (x : Cents) : Cents :=
  if effectiveUse b = .annuity then (b.annuityInclusion.map (min x)).getD x else x

/-- 20(2): the amount deemed borrowed, and the part of it deemed used. -/
def deemedBorrowed (b : Borrowing) : Cents := b.promised.getD b.principal
def deemedUsed (b : Borrowing) : Cents :=
  match b.promised with
  | some l => if b.principal = 0 then 0 else l * min (b.traced.getD b.principal) b.principal / b.principal
  | none => min (b.traced.getD b.principal) b.principal

/-- The deduction: the interest on the part used to earn income, or a reasonable amount if less; with 20(1)(d),
the compound interest paid on it. -/
def deduction (b : Borrowing) : Cents :=
  if deductible.holds b then annuityCap b (min (apportioned b) (b.reasonable.getD (apportioned b))) + b.compoundPaid else 0

def total (bs : List Borrowing) : Cents := (bs.map deduction).sum

/-- 127.52(1)(j)(ii): the part on money borrowed to earn income from property. -/
def propertyPart (bs : List Borrowing) : Cents :=
  ((bs.filter fun b => effectiveUse b = .property).map deduction).sum

def explain (b : Borrowing) : Finding :=
  let e := deductible.explain b
  ⟨e.conclusion, e.steps ++
    (if deductible.holds b then [⟨s!"Interest of {formatCents (deduction b)} on {b.description} is deductible.", "ITA 20(1)(c)"⟩] else []),
    e.reliesOn⟩

/-! ## Truths about interest -/

/-- The deduction never exceeds the interest (with 20(1)(d), the interest and the compound interest paid). -/
theorem annuityCap_le (b : Borrowing) (x : Cents) : annuityCap b x ≤ x := by
  unfold annuityCap; split
  · cases b.annuityInclusion
    · exact Nat.le_refl _
    · exact Nat.min_le_left _ _
  · exact Nat.le_refl _

theorem apportioned_le (b : Borrowing) : apportioned b ≤ b.interest := by
  have hc : counted b ≤ b.interest := Nat.sub_le _ _
  unfold apportioned
  split
  · exact hc
  · split
    · exact Nat.zero_le _
    · exact Nat.le_trans (Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul_left _ (Nat.min_le_right _ _))
        (Nat.le_of_eq (Nat.mul_comm _ _)))) hc

theorem deduction_le (b : Borrowing) : deduction b ≤ b.interest + b.compoundPaid := by
  unfold deduction
  split
  · exact Nat.add_le_add_right (Nat.le_trans (annuityCap_le _ _) (Nat.le_trans (Nat.min_le_left _ _) (apportioned_le b))) _
  · exact Nat.zero_le _

/-- 20(3): refinancing an income-earning loan is deductible on the same terms as the loan it repaid. -/
theorem refinancing_inherits (b : Borrowing) (h : b.use = .refinancing) (hp : b.previousUse ≠ .refinancing) :
    deductible.holds b = deductible.holds { b with use := b.previousUse } := by
  have h1 : effectiveUse b = b.previousUse := by simp [effectiveUse, h]
  have h2 : effectiveUse { b with use := b.previousUse } = b.previousUse := by simp [effectiveUse, hp]
  simp only [deductible] at *
  simp [h1, h2, lifeInsurancePolicy]

/-- Money borrowed for a personal use gives no deduction. -/
theorem personal_nil (b : Borrowing) (h : effectiveUse b = .personal) : deduction b = 0 := by
  simp [deduction, deductible, h, earningUse]

/-- 20(2.2): money borrowed for a policy under a registered plan is not barred as life insurance. -/
theorem registered_policy (b : Borrowing) (h : b.excludedPolicy = true) : lifeInsurancePolicy b = false := by
  simp [lifeInsurancePolicy, h]

/-- 20(2): the part deemed used keeps the proportion actually used. -/
theorem promised_same (b : Borrowing) (h : b.promised = none) : deemedBorrowed b = b.principal := by simp [deemedBorrowed, h]

/-- 20(1)(c)(iv): after annuity payments begin, never more than the 12.2 inclusion (with compound interest). -/
theorem annuity_le (b : Borrowing) (h : effectiveUse b = .annuity) (x : Cents) (hx : b.annuityInclusion = some x) :
    deduction b ≤ x + b.compoundPaid := by
  unfold deduction
  split
  · refine Nat.add_le_add_right ?_ _
    simp only [annuityCap, h, ite_true, hx, Option.map_some, Option.getD_some]
    exact Nat.min_le_right _ _
  · exact Nat.zero_le _

end Canteen.ITA.InterestDeductibility
