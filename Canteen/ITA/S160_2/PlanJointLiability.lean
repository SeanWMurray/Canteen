import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Joint liability for tax on registered plan amounts (160.1(2), 160.2, 160.21, 160.3)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-160.2-160.21-160.3.txt`):

**160.2(1)** A person other than the annuitant who receives an amount out of an RRSP that would be a benefit to them but
for being a refund of premiums of the deceased is jointly liable with the deceased annuitant for the part of the
deceased's tax for the year of death attributable to the 146(8.8) inclusion, in the proportion that the amounts they
received bear to that inclusion. **(2)** Likewise for a RRIF and the 146.3(6) inclusion. **(2.1)** Where section 75.2
deems a taxpayer to receive an amount out of a qualifying trust annuity, the annuitant and the policyholder are jointly
liable for the extra tax it causes. **160.21(1)** The holders of an RDSP are jointly liable for the tax caused by a
disability assistance payment deemed by 146.4(10) to have been paid. **160.3(1)** A non-arm's-length person who
receives an RCA amount that the taxpayer must include under 56(1)(x) is jointly liable for the extra tax it causes.
**160.2(4), (5), 160.21(3), 160.3(3)** A payment by the person made jointly liable discharges their own liability; a
payment by the primary taxpayer discharges it only to the extent it brings the primary liability below the joint amount.
**160.2(2.2), 160.21(2), 160.3(1)** None of this limits the primary taxpayer's liability or the other person's
liability for interest; **160.2(3), 160.21(4), 160.3(2)** the Minister may assess at any time. **160.1(2)** The refund
rules in 160.1(1.1) and (1.2) do not limit liability under other provisions.

The tax with and without each inclusion, the amounts received and the payments made are given.
-/

namespace Canteen.ITA.PlanJointLiability

open Canteen

/-- The extra tax caused by an inclusion: tax with it less tax without it. -/
def extraTax (taxWith taxWithout : Cents) : Cents := taxWith - taxWithout

/-- 160.2(1), (2): a recipient's share of the extra tax, in proportion to what they received of the deemed inclusion. -/
def recipientShare (taxWith taxWithout received included : Cents) : Cents :=
  if included = 0 then 0 else extraTax taxWith taxWithout * min received included / included

/-- 160.2(2.1), 160.21(1), 160.3(1): the joint amount is the whole extra tax. -/
def wholeShare (taxWith taxWithout : Cents) : Cents := extraTax taxWith taxWithout

/-- The discharge rules: with the primary taxpayer's total liability `L`, the joint amount `J`, payments `p` by the
    primary taxpayer and `s` by the other person, the other person still owes the lesser of what remains of the joint
    amount and what remains of the primary liability. -/
def otherRemaining (L J p s : Cents) : Cents := min (J - s) (L - p - s)

def explain (taxWith taxWithout received included : Cents) : Finding :=
  let c := formatCents
  ⟨recipientShare taxWith taxWithout received included > 0,
    [⟨s!"The inclusion raised the deceased's tax by {c (extraTax taxWith taxWithout)}.", "ITA 160.2(1), (2)"⟩,
     ⟨s!"The recipient received {c received} of the {c included} included, and is jointly liable for " ++
        s!"{c (recipientShare taxWith taxWithout received included)}.", "ITA 160.2(1), (2)"⟩],
    ["the tax with and without the inclusion", "the amounts received"]⟩

/-! ## Truths -/

/-- A recipient's share never exceeds the extra tax. -/
theorem share_le (a b r i : Cents) : recipientShare a b r i ≤ extraTax a b := by
  unfold recipientShare
  split
  · exact Nat.zero_le _
  · rename_i h
    have hi : 0 < i := Nat.pos_of_ne_zero h
    calc extraTax a b * min r i / i ≤ extraTax a b * i / i :=
          Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.min_le_right _ _))
      _ = extraTax a b := Nat.mul_div_cancel _ hi

/-- The other person's remaining liability never exceeds the joint amount. -/
theorem remaining_le (L J p s : Cents) : otherRemaining L J p s ≤ J :=
  Nat.le_trans (Nat.min_le_left _ _) (Nat.sub_le _ _)

/-- A payment by the primary taxpayer that leaves at least the joint amount owing does not reduce the other person's
    liability. -/
theorem primary_payment_no_relief (L J p : Cents) (h : J + p ≤ L) : otherRemaining L J p 0 = J := by
  have key : ∀ L J p : Nat, J + p ≤ L → min (J - 0) (L - p - 0) = J := by
    intro L J p h; omega
  exact key L J p h

/-- `explain` concludes joint liability exactly when there is a share. -/
theorem explain_sound (a b r i : Cents) :
    (explain a b r i).conclusion = decide (recipientShare a b r i > 0) := rfl

end Canteen.ITA.PlanJointLiability
