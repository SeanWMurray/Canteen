import Canteen.ITA.S125_7.WageSubsidy

/-!
# Section 125.7(2.1): the Canada emergency rent subsidy

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-125.7.txt`):

**125.7(2.1)** For the 8th to 28th qualifying periods a qualifying renter is deemed to have overpaid A + B. A is C × D:
C, its rent subsidy percentage; D, the lesser of its qualifying rent expenses for all its qualifying properties and
E × E.1, where E is 100% unless it is affiliated with other entities claiming, in which case it is the percentage
assigned to it by a filed agreement among them (totalling at most 100%), or else nil; E.1 is $300,000 for the 8th to
21st periods and $1,000,000 after. B is, for each qualifying property, F × G: F, nil unless the rent subsidy percentage
is above nil, otherwise the property's rent top-up percentage; G, its qualifying rent expense.

**125.7(1) "rent subsidy percentage"** For the 8th to 17th periods: 65% at a revenue decline of 70% or more;
40% + (A − 50%) × 1.25 from 50%; 0.8 times the decline below 50%. For the 18th to 28th, the base percentage plus the
top-up percentage of the wage subsidy. Nil after.

**"rent top-up percentage"** 25% times the days in the period the property is subject to a public health restriction
over the days in the period.

**"qualifying rent expense"** A − B: A, the lesser of $75,000 and the rent (gross, percentage, net lease base rent,
regular operating cost instalments, property taxes, and ancillary services) paid for the period to arm's length parties
under agreements made before October 9, 2020 (or, for property it owns and uses, mortgage interest on the lowest
principal, insurance and property taxes); B, the amounts it receives from arm's length parties for subletting it.

**125.7(11)** Two entities affiliated with the same entity are affiliated with each other.

**125.7(12), (13)** Rent due is treated as paid when due if the renter attests it will pay within 60 days of the refund;
not if it then fails to.
-/

namespace Canteen.ITA.RentSubsidy

open Canteen.ITA.WageSubsidy

/-- "rent subsidy percentage", in basis points. -/
def rentPct (q : Period) : Nat :=
  if 8 ≤ q.number ∧ q.number ≤ 17 then
    (if q.rrp ≥ 7000 then 6500 else if q.rrp ≥ 5000 then 4000 + (q.rrp - 5000) * 125 / 100 else 8 * q.rrp / 10)
  else if 18 ≤ q.number ∧ q.number ≤ 28 then q.base + q.topUp
  else 0

structure Property where
  /-- A of "qualifying rent expense", before the $75,000 cap. -/
  rentPaid : Cents
  /-- B: sublease receipts from arm's length parties. -/
  subletReceived : Cents := 0
  /-- Days in the period it is subject to a public health restriction. -/
  restrictedDays : Nat := 0
  deriving Repr

/-- "qualifying rent expense". -/
def Property.expense (r : Property) : Cents := min 7500000 r.rentPaid - r.subletReceived

/-- "rent top-up percentage", for a 28-day period. -/
def Property.topUpPct (r : Property) (q : Period) : Nat :=
  if 8 ≤ q.number ∧ q.number ≤ 28 then 2500 * min r.restrictedDays 28 / 28 else 0

/-- E.1. -/
def cap (p : Nat) : Cents := if p ≤ 21 then 30000000 else 100000000

structure Claim where
  period : Period
  properties : List Property
  /-- E, in basis points: 10000 unless affiliated with other claimants; then the percentage the filed agreement assigns,
  or nil. -/
  share : Nat := 10000
  claimed : Cents
  deriving Repr

def Claim.d (c : Claim) : Cents :=
  min (c.properties.map (·.expense)).sum (c.share * cap c.period.number / 10000)

def Claim.a (c : Claim) : Cents := rentPct c.period * c.d / 10000

def Claim.b (c : Claim) : Cents :=
  if rentPct c.period > 0 then (c.properties.map (fun r => r.topUpPct c.period * r.expense / 10000)).sum else 0

/-- (2.1), (5)(a): the deemed overpayment. -/
def subsidy (c : Claim) : Cents :=
  if 8 ≤ c.period.number ∧ c.period.number ≤ 28 then min c.claimed (c.a + c.b) else 0

/-! ## Results -/

private theorem pct_bound (a : Nat) : (if a ≥ 7000 then 6500 else if a ≥ 5000 then 4000 + (a - 5000) * 125 / 100
    else 8 * a / 10) ≤ 6500 := by
  repeat' split
  all_goals omega

/-- At most 110% in principle (the 75% base and 35% top-up), and 65% for the 8th to 17th periods. -/
theorem rentPct_le (q : Period) : rentPct q ≤ 11000 := by
  unfold rentPct
  split
  · exact Nat.le_trans (pct_bound _) (by decide)
  · split
    · exact Nat.add_le_add (base_le _ _ _ _) (topUp_le _ _)
    · exact Nat.zero_le _

theorem rentPct_early (q : Period) (h : 8 ≤ q.number ∧ q.number ≤ 17) : rentPct q ≤ 6500 := by
  unfold rentPct
  simp only [h, and_self, ↓reduceIte]
  exact pct_bound _

/-- At most $75,000 of rent per property and period. -/
theorem expense_le (r : Property) : r.expense ≤ 7500000 :=
  Nat.le_trans (Nat.sub_le _ _) (Nat.min_le_left _ _)

/-- The top-up is at most 25%. -/
theorem topUp_le' (r : Property) (q : Period) : r.topUpPct q ≤ 2500 := by
  unfold Property.topUpPct
  split
  · exact Nat.le_trans (Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.min_le_right _ _))) (by decide)
  · exact Nat.zero_le _

/-- D is capped at the share of E.1. -/
theorem d_le (c : Claim) : c.d ≤ c.share * cap c.period.number / 10000 := Nat.min_le_right _ _

/-- An affiliated claimant with no agreement (E nil) gets nothing under A. -/
theorem no_share (c : Claim) (h : c.share = 0) : c.a = 0 := by
  simp [Claim.a, Claim.d, h]

/-- F: no top-up without a rent subsidy percentage. -/
theorem no_topUp (c : Claim) (h : rentPct c.period = 0) : c.b = 0 := by
  simp [Claim.b, h]

theorem claimed_le (c : Claim) : subsidy c ≤ c.claimed := by
  unfold subsidy
  split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

def explain (c : Claim) : Finding :=
  ⟨subsidy c > 0, [⟨s!"Rent subsidy for qualifying period {c.period.number}: {formatCents (subsidy c)}.", "ITA 125.7(2.1)"⟩], []⟩

end Canteen.ITA.RentSubsidy
