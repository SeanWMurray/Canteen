import Canteen.Core.StatuteSyntax
import Canteen.Core.Answer
import Canteen.Core.Money

/-!
# Subsections 56(4.1) to (4.3): interest-free and low-interest loans

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-56-4.1-4.3.txt`):

**56(4.1)** Where (a) an individual (not a trust), or a trust in which the individual is beneficially interested, has
received a loan from or become indebted to (i) another individual, not a trust, who does not deal at arm's length with
the individual (the creditor), or (ii) a trust (the creditor trust) to which another individual, not a trust, not dealing
at arm's length with the individual and resident in Canada at some time while the loan is outstanding (the original
transferor), has transferred property; and (b) one of the main reasons for the loan can reasonably be considered to be to
reduce or avoid tax by having income from the property lent, property it enabled the individual (or trust) to acquire,
or substituted property, included in the individual's income: (c) the individual's income from that property for the
periods in the year throughout which the creditor (or creditor trust) was resident in Canada and the individual was not
at arm's length with the creditor (or original transferor) is income of the creditor (or creditor trust), and not of
the individual, except to the extent that 74.1 applies (or would but for 74.5(3)) or 75(2) applies to it (and, for a
creditor trust, (c)(i)); (d) where 75(2) and (c)(ii) both apply, 75(2) applies after (c)(ii).

**56(4.2)** (4.1) does not apply to income of a year if (a) interest was charged at no less than the lesser of the
prescribed rate when the loan was made and an arm's length rate, and (b), (c) the interest for the year and each earlier
year was paid within 30 days after the year.

**56(4.3)** Where property is used to repay a loan that enabled the individual to acquire other property, the income
from it includes the share of the income or loss from the other property after then that the amount repaid is of the
other property's cost; this does not affect (4.1) for the other property itself.

The individual's income from the property for the periods in (c), and the parts to which 74.1 or 75(2) applies, are
given; whether the creditor and the main-reason test are met are facts or judgment calls. Amounts are rounded down to
the cent.
-/

namespace Canteen.ITA.LoanAttribution

/-- 56(4.1)(a): who made the loan. -/
inductive Creditor where
  /-- (i): another individual, not a trust, not dealing at arm's length with the individual. -/
  | individual
  /-- (ii): a trust to which an individual not at arm's length with the individual, resident in Canada while the loan
  was outstanding, transferred property. -/
  | trust
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  creditor : Creditor := .individual
  /-- (a): the creditor (or the original transferor) meets (a)(i) or (ii): not at arm's length, not a trust, and (for
  (ii)) resident in Canada while the loan was outstanding. -/
  creditorMeets : Bool := true
  /-- (b): one of the main reasons was to reduce or avoid tax by having the income included in the individual's. Often
  a judgment call. -/
  mainReason : Answer
  /-- (c): the individual's income from the property for the periods in which the creditor was resident in Canada and
  the two were not at arm's length. -/
  income : Cents
  /-- (c): the part to which 74.1 applies (or would but for 74.5(3)). -/
  attributed74_1 : Cents := 0
  /-- (c): the part to which 75(2) applies (for a creditor trust, other than because of (d)). -/
  attributed75_2 : Cents := 0
  /-- 56(4.2)(a): interest charged at no less than the lesser of the prescribed rate and an arm's length rate. -/
  commercialRate : Bool := false
  /-- 56(4.2)(b), (c): the interest for the year and every earlier year paid within 30 days after the year. -/
  interestPaidOnTime : Bool := false
  deriving Repr, Inhabited

/-- Subsection 56(4.1). -/
statute applies (f : Facts) named "subsection 56(4.1)" cites "ITA 56(4.1)"
  applies where
    | (a) f.creditorMeets
        => "The loan came from an individual not at arm's length (or a trust such an individual funded)."
        else "The loan did not come from a non-arm's length individual or a trust one funded."
    | (b) judgments f.mainReason.judgments f.mainReason.value
        => "One of the main reasons for the loan was to reduce or avoid tax by shifting the income to the borrower."
        else "None of the main reasons for the loan was to shift the income to the borrower to reduce tax."
  except where
    | "56(4.2)" (f.commercialRate && f.interestPaidOnTime)
        => "Interest was charged at the prescribed or an arm's length rate and paid within 30 days after each year."
        else "Interest was not charged at a commercial rate, or not paid on time."

/-- 56(4.1)(c): the income that is the creditor's (or creditor trust's), not the individual's. -/
def attributed (f : Facts) : Cents := if applies.holds f then f.income - (f.attributed74_1 + f.attributed75_2) else 0

/-- 56(4.3): the share of the other property's income or loss that the property used to repay the loan earns. -/
def repaymentShare (otherIncome repaid otherCost : Cents) : Cents :=
  if otherCost = 0 then 0 else otherIncome * min repaid otherCost / otherCost

def explain (f : Facts) : Finding :=
  let e := applies.explain f
  let c := formatCents
  if !applies.holds f then e else
  ⟨true, e.steps ++ [⟨s!"Of {c f.income} of income from the property, {c (attributed f)} is income of the " ++
      (if f.creditor == .individual then "creditor" else "creditor trust") ++
      s!" (after {c f.attributed74_1} under 74.1 and {c f.attributed75_2} under 75(2)).", "ITA 56(4.1)(c)"⟩], e.reliesOn⟩

/-! ## Truths -/

/-- Never more than the income from the property. -/
theorem attributed_le (f : Facts) : attributed f ≤ f.income := by
  unfold attributed; split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

/-- 56(4.2): a loan at a commercial rate with the interest paid on time attributes nothing. -/
theorem commercial_loan (f : Facts) (h : f.commercialRate = true) (hp : f.interestPaidOnTime = true) : attributed f = 0 := by
  simp [attributed, applies, h, hp]

/-- 56(4.1)(c)(i)(A): income 74.1 already attributes is not attributed twice. -/
theorem no_double (f : Facts) (h : f.income ≤ f.attributed74_1) : attributed f = 0 := by
  unfold attributed; split
  · exact Nat.sub_eq_zero_of_le (Nat.le_trans h (Nat.le_add_right _ _))
  · rfl

/-- 56(4.3): never more than the other property's income. -/
theorem repaymentShare_le (i r c : Cents) : repaymentShare i r c ≤ i := by
  unfold repaymentShare; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul_left _ (Nat.min_le_right _ _)) (Nat.le_of_eq (Nat.mul_comm _ _)))

end Canteen.ITA.LoanAttribution
