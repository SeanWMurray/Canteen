import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 125.7(14), (14.1): repaying the wage subsidy for executive pay and dividends

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-125.7.txt`):

**125.7(1) "executive compensation repayment amount"** Nil unless the entity's shares are listed or traded on a public
market, or it is controlled by such a corporation. Otherwise A × B: A, the percentage assigned to it by a filed agreement
among the public parent and its controlled subsidiaries that received the subsidy (totalling 100%, none allocated more
than its own subsidy), or else 100%; B, (i) for the 17th to 23rd qualifying periods, the lesser of the group's wage
subsidies for those periods (other than for employees on leave with pay) and the increase in executive remuneration
(the Named Executive Officers' compensation, prorated to calendar years) from 2019 to 2021; (ii) for the 24th and later
periods, the lesser of the group's subsidies for those periods and E + F − G: E, any excess of the 2019-to-2021
increase over the 17th-to-23rd subsidies; F − G, the increase from 2019 to 2022.

**125.7(14)** A refund of the wage subsidy for the 17th to 23rd periods is deemed an excess refund (to be repaid) to the
extent of the lesser of the refund and A − B: A, the executive compensation repayment amount; B, the excess refunds
deemed on later refunds. **(14.1)** Likewise for the 24th and later periods, with A the greater of the executive
compensation repayment amount and, for a public company or its subsidiary, the taxable dividends it paid to individual
common shareholders.
-/

namespace Canteen.ITA.ExecutiveCompensation

structure Facts where
  /-- Listed or traded on a public market, or controlled by such a corporation. -/
  listed : Bool
  /-- A: the percentage assigned by the filed agreement, in basis points (10000 without one). -/
  share : Nat := 10000
  /-- The group's wage subsidies (other than for employees on leave) for the 17th to 23rd, and 24th and later, periods. -/
  subsidies17 : Cents
  subsidies24 : Cents := 0
  /-- Executive remuneration for 2019, 2021 and 2022, prorated to the calendar year. -/
  exec2019 : Cents
  exec2021 : Cents
  exec2022 : Cents := 0
  /-- (14.1)(b): taxable dividends paid to individual common shareholders. -/
  dividends : Cents := 0
  deriving Repr

/-- B(i). -/
def Facts.b17 (f : Facts) : Cents := min f.subsidies17 (f.exec2021 - f.exec2019)

/-- B(ii): E + F − G. -/
def Facts.b24 (f : Facts) : Cents :=
  min f.subsidies24 ((f.exec2021 - f.exec2019 - f.subsidies17) + f.exec2022 - f.exec2019)

/-- The executive compensation repayment amount, for the 17th to 23rd periods and for the 24th and later. -/
def Facts.amount17 (f : Facts) : Cents := if f.listed then f.share * f.b17 / 10000 else 0
def Facts.amount24 (f : Facts) : Cents := if f.listed then f.share * f.b24 / 10000 else 0

/-- (14.1) A. -/
def Facts.limit24 (f : Facts) : Cents := max f.amount24 (if f.listed then f.dividends else 0)

/-- (14), (14.1): the excess refund deemed on each refund, in date order; the later refunds absorb the amount first. -/
def excess (a : Cents) : List Cents → List Cents
  | [] => []
  | r :: rs =>
    let later := excess a rs
    min r (a - later.sum) :: later

/-! ## Results -/

private theorem absorb (r a t : Nat) (h : min t a ≤ a) : min r (a - min t a) + min t a = min (r + t) a := by omega

/-- All told, the lesser of the refunds and the repayment amount is repaid. -/
theorem total (a : Cents) (rs : List Cents) : (excess a rs).sum = min rs.sum a := by
  induction rs with
  | nil => simp [excess]
  | cons r rs ih =>
    simp only [excess, List.sum_cons]
    rw [ih]
    exact absorb r a _ (Nat.min_le_right _ _)

/-- Not public: nothing to repay. -/
theorem not_public (f : Facts) (h : f.listed = false) : f.amount17 = 0 ∧ f.limit24 = 0 := by
  simp [Facts.amount17, Facts.limit24, Facts.amount24, h]

/-- No increase in executive pay from 2019 to 2021: nothing for the 17th to 23rd periods. -/
theorem no_increase (f : Facts) (h : f.exec2021 ≤ f.exec2019) : f.amount17 = 0 := by
  simp [Facts.amount17, Facts.b17, Nat.sub_eq_zero_of_le h]

/-- Never more than the increase in executive pay, nor the subsidies received. -/
theorem amount17_le (f : Facts) (h : f.share ≤ 10000) :
    f.amount17 ≤ f.exec2021 - f.exec2019 ∧ f.amount17 ≤ f.subsidies17 := by
  have k : ∀ x, f.share * x / 10000 ≤ x := fun x =>
    Nat.div_le_of_le_mul (Nat.mul_comm 10000 x ▸ Nat.mul_le_mul_right x h)
  unfold Facts.amount17
  split
  · exact ⟨Nat.le_trans (k _) (Nat.min_le_right _ _), Nat.le_trans (k _) (Nat.min_le_left _ _)⟩
  · exact ⟨Nat.zero_le _, Nat.zero_le _⟩

def explain (f : Facts) : Finding :=
  ⟨f.amount17 > 0, [⟨s!"Executive compensation repayment amount: {formatCents f.amount17}.", "ITA 125.7(1), (14)"⟩], []⟩

end Canteen.ITA.ExecutiveCompensation
