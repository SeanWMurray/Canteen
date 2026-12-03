import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Insurers' policy reserves and the IFRS 17 transition: 138(3), (4), (12), (16) to (19); 20(7)(c), (22); 12(1)(e),
# (e.1); 140(1); Regulations 1400(1) to (3) and 1404

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-138-140-20-7-22-ITR-1400-1404.txt`):

**Life insurers.** **138(3)(a)(i)** A life insurer deducts the policy reserve it claims for its groups of life insurance
contracts in Canada, up to **Reg. 1404(1)** the positive amount of **1404(3)**: the liability for remaining coverage (A)
and for incurred claims (B), less 90% of the contractual service margin (C), less reinsurance contracts held (D) net of
90% of their margin (E). **138(4)(a)** It includes the reserve deducted the year before, and **(4)(b), 1404(2)** the
absolute value of a negative amount, which **(3)(a)(ii.1)** it deducts the next year. **(3)(a)(iii)** Policy dividends
payable are deducted.

**Other insurers.** **20(7)(c), Reg. 1400(1)** An insurer deducts a policy reserve up to the positive amount of
**1400(3)**: A + B + 95% of C − 90% of D + E + F + G − (H − 90% of I − 5% of J) (remaining coverage, structured settlement
claims, other incurred claims, the margin on non-cancellable accident and sickness, mortgage and title insurance, the
lesser of reported and reasonable fidelity, surety, nuclear and mortgage-default reserves, a guarantee fund, the lesser
of reported and reasonable earthquake reserves; less reinsurance held, net of 90% of its margin and 5% of its incurred
claims part). **12(1)(e)** The reserve is included the next year; **12(1)(e.1), 1400(2)** a negative amount is included,
and **20(22)** deducted the next year. **140(1)** Policy dividends and premium refunds credited are deducted if paid,
credited or applied to premiums within 12 months after the year.

**The IFRS 17 transition.** **138(12) "reserve transition amount"** A + B − C − D − E − F + G + H: the base year's
maximum life (A) and other (B) reserves had IFRS 17 and the new regulations applied, less the reserves actually allowed
(C, D), less the negative amounts that would have been included (E, F), plus those actually included (G, H). **138(16),
(17)** A positive amount is included, a negative one deducted, in the transition year (the first beginning after 2022);
**(18), (19)** and reversed over five years: each year, the amount × the days of the year before the 1,825th day after
the transition year began / 1,825.

Amounts are signed cents; percentages of signed amounts round down (toward negative infinity).
-/

namespace Canteen.ITA.InsuranceReserves

/-! ## The reserve formulas -/

/-- Reg. 1404(3): groups of life insurance contracts in Canada. -/
structure LifeGroups where
  remainingCoverage : Int
  incurredClaims : Int
  margin : Int
  reinsuranceHeld : Int := 0
  reinsuranceMargin : Int := 0
  deriving Repr

def LifeGroups.amount (g : LifeGroups) : Int :=
  g.remainingCoverage + g.incurredClaims - 9 * g.margin / 10 - (g.reinsuranceHeld - 9 * g.reinsuranceMargin / 10)

/-- Reg. 1400(3): groups of other insurance contracts. -/
structure OtherGroups where
  remainingCoverage : Int                  -- A
  structuredClaims : Int := 0              -- B
  incurredClaims : Int := 0                -- C
  specialMargin : Int := 0                 -- D
  specialReported : Int := 0               -- E (a)
  specialReasonable : Int := 0             -- E (b)
  guaranteeFund : Int := 0                 -- F
  earthquakeReported : Int := 0            -- G (a)
  earthquakeReasonable : Int := 0          -- G (b)
  reinsuranceHeld : Int := 0               -- H
  reinsuranceMargin : Int := 0             -- I
  reinsuranceIncurred : Int := 0           -- J
  deriving Repr

def OtherGroups.amount (g : OtherGroups) : Int :=
  g.remainingCoverage + g.structuredClaims + 95 * g.incurredClaims / 100 - 9 * g.specialMargin / 10 +
    min g.specialReported g.specialReasonable + g.guaranteeFund + min g.earthquakeReported g.earthquakeReasonable -
    (g.reinsuranceHeld - 9 * g.reinsuranceMargin / 10 - 5 * g.reinsuranceIncurred / 100)

/-- 1400(1), 1404(1): the most that may be claimed: the positive amount. -/
def maximum (amount : Int) : Cents := amount.toNat

/-- 1400(2), 1404(2): the amount included: the absolute value of a negative amount. -/
def negative (amount : Int) : Cents := (-amount).toNat

/-! ## Year to year -/

structure Year where
  /-- The 1400(3) or 1404(3) amount at the end of the year. -/
  amount : Int
  /-- The reserve claimed (`none`: the maximum). -/
  claim : Option Cents := none
  deriving Repr

def Year.claimed (y : Year) : Cents := min (y.claim.getD (maximum y.amount)) (maximum y.amount)

/-- The year's net position: the reserve deducted less the negative amount included. -/
def Year.position (y : Year) : Int := (y.claimed : Int) - (negative y.amount : Int)

/-- 138(3)(a)(i), (ii.1), (4)(a), (b) (or 20(7)(c), 20(22), 12(1)(e), (e.1)): the year's net inclusion: last year's
reserve and this year's negative amount, less this year's reserve and last year's negative amount. -/
def netInclusion (prev cur : Year) : Int :=
  (prev.claimed : Int) + (negative cur.amount : Int) - (cur.claimed : Int) - (negative prev.amount : Int)

def inclusions : Year → List Year → List Int
  | _, [] => []
  | prev, y :: ys => netInclusion prev y :: inclusions y ys

def last : Year → List Year → Year
  | y, [] => y
  | _, y :: ys => last y ys

/-- 140(1): policy dividends credited in the year, deductible if paid or credited within 12 months after it. -/
def policyDividends (credited : List (Cents × Bool)) : Cents :=
  ((credited.filter (·.2)).map (·.1)).sum

/-! ## The IFRS 17 transition -/

/-- 138(12) "reserve transition amount". -/
structure Transition where
  lifeUnderNew : Int        -- A
  otherUnderNew : Int       -- B
  lifeAllowed : Int         -- C
  otherAllowed : Int        -- D
  lifeNegativeUnderNew : Int := 0   -- E
  otherNegativeUnderNew : Int := 0  -- F
  lifeNegativeIncluded : Int := 0   -- G
  otherNegativeIncluded : Int := 0  -- H
  deriving Repr

def Transition.amount (t : Transition) : Int :=
  t.lifeUnderNew + t.otherUnderNew - t.lifeAllowed - t.otherAllowed - t.lifeNegativeUnderNew - t.otherNegativeUnderNew +
    t.lifeNegativeIncluded + t.otherNegativeIncluded

/-- 138(18), (19): the days of a year (from day `start` after the transition year began, `length` days long) before
the 1,825th day. -/
def daysBefore (start length : Nat) : Nat := min (start + length) 1825 - min start 1825

/-- The size of each year's reversal, `m` × days / 1,825, given the years' lengths from day `start`. -/
def magnitudes (m : Nat) : Nat → List Nat → List Nat
  | _, [] => []
  | s, l :: ls => m * daysBefore s l / 1825 :: magnitudes m (s + l) ls

/-- The reversal for each year from the transition year on, of the opposite sign to the amount. -/
def reversals (amount : Int) (lengths : List Nat) : List Int :=
  (magnitudes amount.natAbs 0 lengths).map fun (x : Nat) => if amount ≥ 0 then -(x : Int) else (x : Int)

/-- 138(16) to (19): the transition amount in the transition year, with the reversals. -/
def transitionSchedule (amount : Int) (lengths : List Nat) : List Int :=
  match reversals amount lengths with
  | [] => []
  | r :: rs => (amount + r) :: rs

/-! ## Results -/

/-- The reserve claimed is never more than the maximum, and a reserve and a negative amount never coexist. -/
theorem claimed_le (y : Year) : y.claimed ≤ maximum y.amount ∧ (y.claimed = 0 ∨ negative y.amount = 0) := by
  refine ⟨Nat.min_le_right _ _, ?_⟩
  unfold Year.claimed maximum negative
  rcases Int.le_total y.amount 0 with h | h
  · left; have : y.amount.toNat = 0 := Int.toNat_eq_zero.mpr h
    simp [this]
  · right; exact Int.toNat_eq_zero.mpr (by omega)

theorem netInclusion_eq (p c : Year) : netInclusion p c = p.position - c.position := by
  unfold netInclusion Year.position; omega

/-- Reserves only defer: over any run of years, the net inclusions add up to the opening position less the closing
one. -/
theorem telescopes : ∀ (p : Year) (ys : List Year), (inclusions p ys).sum = p.position - (last p ys).position
  | p, [] => by simp [inclusions, last]
  | p, y :: ys => by
    simp only [inclusions, List.sum_cons, netInclusion_eq, telescopes y ys, last]; omega

private theorem magnitudes_le (m : Nat) : ∀ s ls, (magnitudes m s ls).sum * 1825 ≤ m * (min (s + ls.sum) 1825 - min s 1825)
  | _, [] => by simp [magnitudes]
  | s, l :: ls => by
    have ih := magnitudes_le m (s + l) ls
    have hd := Nat.div_mul_le_self (m * daysBefore s l) 1825
    simp only [magnitudes, List.sum_cons, Nat.add_mul, daysBefore, Nat.add_assoc] at *
    have e : m * (min (s + (l + ls.sum)) 1825 - min s 1825) =
        m * (min (s + l) 1825 - min s 1825) + m * (min (s + (l + ls.sum)) 1825 - min (s + l) 1825) := by
      rw [← Nat.mul_add]; congr 1; omega
    rw [e]; exact Nat.add_le_add hd ih

/-- The reversals never exceed the transition amount: at most 1,825 days are counted. -/
theorem reversed_le (m : Nat) (ls : List Nat) : (magnitudes m 0 ls).sum ≤ m := by
  have h := magnitudes_le m 0 ls
  have : m * (min (0 + ls.sum) 1825 - min 0 1825) ≤ m * 1825 := Nat.mul_le_mul_left _ (by omega)
  exact Nat.le_of_mul_le_mul_right (Nat.le_trans h this) (by decide)

def explain (y : Year) : Finding :=
  ⟨true, [⟨s!"Policy reserve claimed {formatCents y.claimed}; negative amount included {formatCents (negative y.amount)}.",
    "ITA 138(3)(a)(i), (4)(b); 20(7)(c); 12(1)(e.1); ITR 1400, 1404"⟩], []⟩

end Canteen.ITA.InsuranceReserves
