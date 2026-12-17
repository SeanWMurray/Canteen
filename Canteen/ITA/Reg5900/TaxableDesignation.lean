import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.Reg5900.SurplusOrdering

/-!
# Designating exempt surplus dividends as taxable, individuals' dividends, and late surplus elections: Regulations
# 5900(2), (3) and 5901(2.2), (3)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5900-2-3-5901-2.2-3.txt`):

**5900(2)** When a foreign affiliate pays a corporation resident in Canada a dividend (other than on a share for which a
93(1) election is made), the corporation may designate, in its return for the year it receives it, up to the part that
would otherwise be paid out of exempt surplus; that amount is (a) paid out of taxable surplus instead, and (b) for
5900(1)(d) and underlying foreign tax, a separate whole dividend paid immediately after, out of taxable surplus. **5901(3)**
For the surplus definitions, the designation increases the part of the whole dividend paid out of taxable surplus and
decreases the part paid out of exempt surplus.

**5900(3)** For 91(5), a dividend a person other than a corporation receives from its foreign affiliate is paid out of
taxable surplus.

**5901(2.2)** If the Minister considers it just and equitable, a 5901(2.1) election filed after its filing-due date is
deemed filed on it.

The amounts and the Minister's opinion are given.
-/

namespace Canteen.ITA.TaxableDesignation

open Canteen Canteen.ITA SurplusOrdering

/-- 5900(2), 5901(3): the parts after designating `amount` (up to the exempt part) as paid out of taxable surplus. -/
def designate (p : Parts) (amount : Cents) (electedUnder93 : Bool := false) : Parts :=
  if electedUnder93 then p
  else
    let moved := min amount p.exempt
    { p with exempt := p.exempt - moved, taxable := p.taxable + moved }

/-- 5900(3): an individual's (or trust's) dividend: all taxable surplus. -/
def individual (dividend : Cents) : Parts := ⟨0, 0, dividend, 0⟩

/-- 5901(2.2): a late 5901(2.1) election counts if the Minister considers it just and equitable. -/
def lateElectionCounts (onTime justAndEquitable : Bool) : Bool := onTime || justAndEquitable

def explain (p : Parts) (amount : Cents) : Finding :=
  let q := designate p amount
  ⟨decide (q.taxable > p.taxable), [
    ⟨s!"Designated out of taxable surplus: {formatCents (q.taxable - p.taxable)}; exempt part now {formatCents q.exempt}.",
      "ITR 5900(2), 5901(3)"⟩], []⟩

/-! ## Truths -/

private theorem move (e h t a m : Nat) (hm : m ≤ e) : e - m + h + (t + m) + a = e + h + t + a := by omega

/-- A designation never changes the dividend's total. -/
theorem total_same (p : Parts) (a : Cents) (b : Bool) : (designate p a b).total = p.total := by
  unfold designate; split
  · rfl
  · simp only [Parts.total]; exact move _ _ _ _ _ (Nat.min_le_right _ _)

/-- No more than the exempt part can be designated. -/
theorem capped (p : Parts) (a : Cents) : (designate p a).taxable ≤ p.taxable + p.exempt := by
  simp only [designate, Bool.false_eq_true, ite_false]
  exact Nat.add_le_add_left (Nat.min_le_right _ _) _

/-- A share subject to a 93(1) election cannot be designated. -/
theorem elected_unchanged (p : Parts) (a : Cents) : designate p a true = p := rfl

/-- An individual's dividend is never from exempt surplus. -/
theorem individual_not_exempt (d : Cents) : (individual d).exempt = 0 := rfl

/-- `explain` concludes whether anything was moved into taxable surplus. -/
theorem explain_sound (p : Parts) (a : Cents) :
    (explain p a).conclusion = decide ((designate p a).taxable > p.taxable) := rfl

end Canteen.ITA.TaxableDesignation
