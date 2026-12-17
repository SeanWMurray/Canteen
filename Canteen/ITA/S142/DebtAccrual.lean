import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 142.3, Regulations 9100 to 9102, and 142.6(1), (1.1), (1.2): accruing a financial institution's return on debt

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-142.3-142.6-ITR-9100-9102.txt`):

**142.3(1)** A financial institution holding a specified debt obligation (not mark-to-market property, nor an indexed
obligation, (3)) includes the prescribed amount each year and deducts the prescribed deduction, and nothing else for
payments under it: so discount and premium are amortized into income. **(2)** Anything required and missed is included
later. **(4)** Not while the obligation is impaired and a 20(1)(l)(ii) reserve is taken.

**Reg. 9101** The inclusion is the *accrued return* for the year plus any positive *accrual adjustment*; the deduction is
any negative adjustment. **9102(1), (2)** For a fixed payment obligation, the *total return* (**9100**: payments less
cost) is spread by the *level-yield method*: each period gets the yield times the balance (cost, plus return allocated,
less payments made). **9102(4), (5)** The accrual adjustment is the return for earlier years, redetermined on the year's
information, less what was included for them (nil in the first year).

**142.6(1)(b), (1.1), (1.2)** A taxpayer that becomes a financial institution, or a non-resident institution that starts
or stops using the property in its Canadian business, is deemed to dispose of its specified debt obligations and
mark-to-market property at fair market value, and reacquire them at that cost.

The yield per period is given as a fraction. Allocations are rounded toward zero.

Exchange rights, amended terms, the first year and foreign exchange (9103, 9104) are `DebtAccrualAdjustments`.
-/

namespace Canteen.ITA.DebtAccrual

/-- Reg. 9100 "total return": payments after acquisition less cost. -/
def totalReturn (cost : Int) (payments : List Int) : Int := payments.sum - cost

/-- Reg. 9102(2): the level-yield allocations, period by period, from a balance (starting at cost), with the yield as
a fraction, and the payment due at the end of each period. Returns each period's return. -/
def levelYield (num : Int) (den : Nat) : Int → List Int → List Int
  | _, [] => []
  | balance, p :: ps =>
    let r := balance * num / den
    r :: levelYield num den (balance + r - p) ps

/-- The balance at the end. -/
def finalBalance (num : Int) (den : Nat) : Int → List Int → Int
  | balance, [] => balance
  | balance, p :: ps => finalBalance num den (balance + balance * num / den - p) ps

/-- Group periods into taxation years (the periods in each year). -/
def byYear : List Int → List Nat → List Int
  | _, [] => []
  | rs, n :: ns => (rs.take n).sum :: byYear (rs.drop n) ns

/-- Reg. 9102(4), (5): the accrual adjustment: the earlier years' return redetermined, less what was included (nil in
the first year under 142.3(1)). -/
def accrualAdjustment (firstYear : Bool) (redetermined included : Int) : Int := if firstYear then 0 else redetermined - included

/-- Reg. 9101(1), (2); 142.3(1)(a), (b), (3), (4): the inclusion and the deduction for the year. -/
def inclusion (accrued adjustment : Int) (markToMarketOrIndexed impaired : Bool) : Int :=
  if markToMarketOrIndexed || impaired then 0 else accrued + max 0 adjustment

def deduction (adjustment : Int) (markToMarketOrIndexed impaired : Bool) : Int :=
  if markToMarketOrIndexed || impaired then 0 else max 0 (-adjustment)

/-- 142.3(2): an amount required for an earlier year but not included. -/
def catchUp (required included : Int) : Int := max 0 (required - included)

/-- 142.6(1)(b), (1.1), (1.2): the deemed disposition at fair market value: the gain (or loss) and the new cost. -/
def deemedDisposition (basis fairMarketValue : Int) : Int × Int := (fairMarketValue - basis, fairMarketValue)

def explain (cost : Int) (ps : List Int) : Finding :=
  ⟨true, [⟨s!"Total return {totalReturn cost ps} (cents), allocated by level yield.", "ITR 9100; 9102(2)"⟩], []⟩

/-! ## Truths -/

/-- Reg. 9102(2): whatever the yield, the balance at the end is the cost plus the return allocated less the payments:
so when the balance runs out (the yield is the right one), the allocations are exactly the total return. -/
theorem telescopes (num : Int) (den : Nat) : ∀ (b : Int) (ps : List Int),
    finalBalance num den b ps = b + (levelYield num den b ps).sum - ps.sum
  | b, [] => by simp [finalBalance, levelYield]
  | b, p :: ps => by
    have ih := telescopes num den (b + b * num / den - p) ps
    simp only [finalBalance, levelYield, List.sum_cons]
    rw [ih]; omega

/-- With the balance run out, the allocations add up to the total return. -/
theorem allocates_total (num : Int) (den : Nat) (cost : Int) (ps : List Int) (h : finalBalance num den cost ps = 0) :
    (levelYield num den cost ps).sum = totalReturn cost ps := by
  have := telescopes num den cost ps
  unfold totalReturn; omega

/-- Grouping by year loses nothing when the years cover every period. -/
theorem byYear_sum : ∀ (rs : List Int) (ns : List Nat), rs.length ≤ ns.sum → (byYear rs ns).sum = rs.sum
  | rs, [], h => by simp at h; subst h; rfl
  | rs, n :: ns, h => by
    simp only [byYear, List.sum_cons]
    rw [byYear_sum (rs.drop n) ns (by simp only [List.length_drop, List.sum_cons] at h ⊢; omega)]
    rw [← List.sum_append, List.take_append_drop]

/-- An adjustment is never both included and deducted. -/
theorem one_way (a : Int) (m i : Bool) : inclusion 0 a m i = 0 ∨ deduction a m i = 0 := by
  unfold inclusion deduction
  split
  · left; rfl
  · rcases Int.le_total 0 a with h | h
    · right; exact Int.max_eq_left (by omega)
    · left; rw [Int.max_eq_left h]; rfl

/-- 142.6: the deemed disposition and the new cost together leave the basis unchanged plus the gain recognized. -/
theorem deemed_consistent (b v : Int) : (deemedDisposition b v).2 = b + (deemedDisposition b v).1 := by
  simp [deemedDisposition]; omega

end Canteen.ITA.DebtAccrual
