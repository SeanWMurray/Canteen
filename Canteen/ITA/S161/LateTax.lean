import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Sections 161(1), (2), (2.2), 162(1), (2), 163.1, 235 and 248(11): interest and penalties on a corporation's late tax

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-161-162-163.1-235-248-11-ITR-4301.txt`):

**161(1)** After the balance-due day, interest at the prescribed rate on tax unpaid. **161(2)** Interest on each
instalment not paid by its due day, from then to its payment or the balance-due day, whichever is earlier. **161(2.2)**
The interest for the period from the start of the year to the balance-due day cannot exceed (a) the interest that would
be payable if nothing were paid, less (b) the interest that would be paid to the taxpayer, at the same rate, on all its
payments as if they were refunded: early and excess payments offset late ones. **248(11)** Interest is compounded daily.
**Reg. 4301(a)** The rate on amounts owed is the basic rate plus 4 points.

**163.1** Late or deficient instalments: a penalty of 50% of the instalment interest over the greater of $1,000 and 25% of
the interest had no instalment been paid.

**162(1)** Late filing: 5% of the tax unpaid at the filing-due date, plus 1% of it for each complete month late, up to
12. **162(2)** A repeat failure, after a demand, with a penalty in any of the 3 preceding years: 10%, plus 2% a month, up
to 20. **235** A large corporation's late return: for each complete month late, up to 40, 0.0005% of its taxable capital
employed in Canada and 0.25% of its Part VI tax.

Days are counted from a fixed origin. Each day's interest is rounded down to the cent. Payments are applied to the
earliest instalment first.
-/

namespace Canteen.ITA.LateTax

/-- Reg. 4301(a): the rate on amounts owed, in percent a year. -/
def owedRate (basic : Nat) : Nat := basic + 4

/-- 248(11): `x` compounded daily at `rate`% a year for `days` days. -/
def grow (rate : Nat) : Nat → Nat → Nat
  | x, 0 => x
  | x, n + 1 => grow rate (x + x * rate / 36500) n

/-- The interest on `x` for `days` days. -/
def interestOn (rate x days : Nat) : Nat := grow rate x days - x

/-! ## Instalment interest, 161(2), (2.2) -/

/-- Payments (day, amount) applied to one instalment due on day `d` of `a`: its parts with the day each was paid
(`none`: not paid), and the payments left. -/
def cover (d a : Nat) : List (Nat × Cents) → List (Nat × Option Nat × Cents) × List (Nat × Cents)
  | [] => ([(d, none, a)], [])
  | (p, x) :: ps =>
    if x = 0 then cover d a ps
    else if a ≤ x then ([(d, some p, a)], (p, x - a) :: ps)
    else let r := cover d (a - x) ps; ((d, some p, x) :: r.1, r.2)

/-- Payments applied to instalments (due day, amount), earliest first. -/
def allocate : List (Nat × Cents) → List (Nat × Cents) → List (Nat × Option Nat × Cents)
  | [], _ => []
  | (d, a) :: is, ps => let r := cover d a ps; r.1 ++ allocate is r.2

/-- 161(2): interest on each part paid late, to its payment or the balance-due day. -/
def partInterest (rate balanceDue : Nat) : Nat × Option Nat × Cents → Nat
  | (d, paid, m) =>
    let stop := match paid with
      | some p => min p balanceDue
      | none => balanceDue
    interestOn rate m (stop - d)

def instalmentInterest (rate balanceDue : Nat) (instalments payments : List (Nat × Cents)) : Nat :=
  ((allocate instalments payments).map (partInterest rate balanceDue)).sum

/-- 161(2.2)(a): the interest if nothing were paid. -/
def ifNothingPaid (rate balanceDue : Nat) (instalments : List (Nat × Cents)) : Nat :=
  (instalments.map fun (d, a) => interestOn rate a (balanceDue - d)).sum

/-- 161(2.2)(b): the interest on the payments, to the balance-due day, at the same rate. -/
def offset (rate balanceDue : Nat) (payments : List (Nat × Cents)) : Nat :=
  (payments.map fun (p, x) => interestOn rate x (balanceDue - p)).sum

/-- 161(2.2): the interest for the period, limited. -/
def limited (rate balanceDue : Nat) (instalments payments : List (Nat × Cents)) : Nat :=
  min (instalmentInterest rate balanceDue instalments payments)
    (ifNothingPaid rate balanceDue instalments - offset rate balanceDue payments)

/-! ## Arrears interest, 161(1) -/

/-- 161(1): interest on `owing` from `day`, with later payments (day, amount) in order, to `until`. -/
def arrears (rate : Nat) : Nat → Nat → List (Nat × Cents) → Nat → Nat
  | owing, day, [], stop => interestOn rate owing (stop - day)
  | owing, day, (p, x) :: ps, stop =>
    let g := grow rate owing (p - day)
    (g - owing) + arrears rate (g - x) p ps stop

/-! ## Penalties -/

/-- 163.1: half the instalment interest over the greater of $1,000 and 25% of the interest had nothing been paid. -/
def instalmentPenalty (interest interestIfNone : Nat) : Cents := (interest - max 100000 (interestIfNone / 4)) / 2

/-- 162(1): 5% of the tax unpaid at the filing-due date, and 1% a complete month late, up to 12. -/
def lateFiling (unpaid : Cents) (months : Nat) : Cents := 5 * unpaid / 100 + unpaid * min months 12 / 100

/-- 162(2): 10%, and 2% a month, up to 20. -/
def repeatLateFiling (unpaid : Cents) (months : Nat) : Cents := 10 * unpaid / 100 + 2 * unpaid * min months 20 / 100

/-- 162(1) or, after a demand and a penalty in the 3 preceding years, 162(2). -/
def filingPenalty (unpaid : Cents) (months : Nat) (demand priorPenalty : Bool) : Cents :=
  if demand && priorPenalty then repeatLateFiling unpaid months else lateFiling unpaid months

/-- 235: a large corporation, for each complete month up to 40: 0.0005% of taxable capital employed in Canada and
0.25% of the Part VI tax. -/
def largeCorporation (capital partVI : Cents) (months : Nat) : Cents :=
  (5 * capital / 1000000 + 25 * partVI / 10000) * min months 40

/-! ## Results -/

theorem grow_ge (rate : Nat) : ∀ x n, x ≤ grow rate x n
  | _, 0 => Nat.le_refl _
  | x, n + 1 => Nat.le_trans (Nat.le_add_right x _) (grow_ge rate _ n)

/-- At a nil rate nothing accrues. -/
theorem grow_zero (x n : Nat) : grow 0 x n = x := by
  induction n generalizing x with
  | zero => rfl
  | succ n ih => simp [grow, ih]

/-- Compounding: a larger amount grows to at least as much. -/
theorem grow_mono (rate : Nat) : ∀ n x y, x ≤ y → grow rate x n ≤ grow rate y n
  | 0, _, _, h => h
  | n + 1, _, _, h => grow_mono rate n _ _
      (Nat.add_le_add h (Nat.div_le_div_right (Nat.mul_le_mul_right _ h)))

private def amounts : List (Nat × Option Nat × Cents) → Nat
  | [] => 0
  | (_, _, m) :: rest => m + amounts rest

private def total : List (Nat × Cents) → Nat
  | [] => 0
  | (_, a) :: rest => a + total rest

private theorem amounts_append : ∀ xs ys, amounts (xs ++ ys) = amounts xs + amounts ys
  | [], ys => by simp [amounts]
  | (_, _, m) :: xs, ys => by simp only [List.cons_append, amounts, amounts_append xs ys, Nat.add_assoc]

private theorem split_add (x a : Nat) (h : ¬ a ≤ x) : x + (a - x) = a := by omega

/-- Each instalment is accounted for in full. -/
theorem cover_total (d : Nat) : ∀ (a : Nat) ps, amounts (cover d a ps).1 = a
  | a, [] => by simp [cover, amounts]
  | a, (p, x) :: ps => by
    unfold cover
    split
    · exact cover_total d a ps
    split
    · simp [amounts]
    · rename_i h
      simp only [amounts, cover_total d (a - x) ps]
      exact split_add x a h

/-- Every instalment is accounted for, in parts, exactly once. -/
theorem allocate_total : ∀ is ps, amounts (allocate is ps) = total is
  | [], _ => by simp [allocate, amounts, total]
  | (d, a) :: is, ps => by
    simp only [allocate, total, amounts_append, cover_total, allocate_total is]

/-- 161(2.2): the interest for the period never exceeds the interest if nothing were paid less the offset. -/
theorem limited_le (rate d : Nat) (is ps : List (Nat × Cents)) :
    limited rate d is ps ≤ ifNothingPaid rate d is - offset rate d ps ∧ limited rate d is ps ≤ instalmentInterest rate d is ps :=
  ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩

private theorem small (i n : Nat) (h : i ≤ 100000) : (i - max 100000 n) / 2 = 0 := by
  have : i - max 100000 n = 0 := by omega
  rw [this]

/-- 163.1: instalment interest of $1,000 or less carries no penalty. -/
theorem penalty_threshold (i n : Nat) (h : i ≤ 100000) : instalmentPenalty i n = 0 := by
  unfold instalmentPenalty; exact small i (n / 4) h

/-- 163.1: the penalty is at most half the instalment interest. -/
theorem penalty_half (i n : Nat) : instalmentPenalty i n ≤ i / 2 :=
  Nat.div_le_div_right (Nat.sub_le _ _)

private theorem seventeen (u k : Nat) (hk : u * k / 100 ≤ 12 * u / 100) : 5 * u / 100 + u * k / 100 ≤ 17 * u / 100 := by
  omega

/-- 162(1): at most 17% of the unpaid tax. -/
theorem late_filing_le (u : Cents) (m : Nat) : lateFiling u m ≤ 17 * u / 100 := by
  unfold lateFiling
  apply seventeen
  rw [Nat.mul_comm 12 u]
  exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.min_le_right _ _))

private theorem fifty (u k : Nat) (hk : 2 * u * k / 100 ≤ 2 * u * 20 / 100) :
    10 * u / 100 + 2 * u * k / 100 ≤ 50 * u / 100 := by omega

/-- 162(2): at most 50%. -/
theorem repeat_le (u : Cents) (m : Nat) : repeatLateFiling u m ≤ 50 * u / 100 := by
  unfold repeatLateFiling
  exact fifty _ _ (Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.min_le_right _ _)))

/-- Tax paid by the filing-due date: no late-filing penalty, however late. -/
theorem paid_no_penalty (m : Nat) (d p : Bool) : filingPenalty 0 m d p = 0 := by
  unfold filingPenalty lateFiling repeatLateFiling; split <;> simp

/-- 235: no more than 40 months. -/
theorem large_cap (c v : Cents) (m : Nat) : largeCorporation c v m ≤ largeCorporation c v 40 := by
  unfold largeCorporation
  exact Nat.mul_le_mul_left _ (Nat.le_trans (Nat.min_le_right _ _) (by decide))

def explain (rate balanceDue : Nat) (is ps : List (Nat × Cents)) : Finding :=
  let i := limited rate balanceDue is ps
  let n := ifNothingPaid rate balanceDue is
  ⟨i > 0, [⟨s!"Instalment interest {formatCents i}; 163.1 penalty {formatCents (instalmentPenalty i n)}.",
    "ITA 161(2), (2.2); 163.1; 248(11)"⟩], []⟩

end Canteen.ITA.LateTax
