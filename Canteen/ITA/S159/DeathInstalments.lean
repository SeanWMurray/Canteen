import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Paying tax from death and trust deemed dispositions in instalments (159(5) to (7))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-159-5-7.txt`):

**159(5)** Where 70(2) (rights or things), 70(5) (deemed disposition on death) or 70(5.2) (resource properties and land
inventory) applies, the legal representative may elect, and give the Minister acceptable security, to pay the part of
the deceased's tax for the year of death attributable to those subsections in up to 10 equal consecutive annual
instalments, the first due when the tax would otherwise be due and the rest on each anniversary. **(5.1)** Amounts under
23(3)(c) of the Income Tax Application Rules are treated alike. **(6)** The tax for the year of death includes tax on a
separate 70(2) return. **(6.1)** A trust may elect likewise for the tax attributable to a deemed disposition under
104(4) (the 21-year rule and the spousal, alter ego and joint partner trust dispositions). **(7)** The election is in
prescribed form, with interest on each deferred amount at the prescribed rate in effect when the election was made,
from the original due date to payment.

The tax with and without the deemed dispositions, the security, the due date and the prescribed rate are given; the
interest itself, compounded daily under 248(11), is not computed.
-/

namespace Canteen.ITA.DeathInstalments

open Canteen

/-- The part of the tax that may be deferred: the tax less the tax without the deemed dispositions. -/
def deferrable (taxWith taxWithout : Cents) : Cents := taxWith - taxWithout

/-- Whether an election for `n` instalments with security is valid. -/
def validElection (n : Nat) (security : Bool) : Bool := security && decide (1 ≤ n) && decide (n ≤ 10)

/-- The instalments: `n` equal payments, any rounding remainder in the first, due in the original year and each
    anniversary. -/
def schedule (amount : Cents) (n dueYear : Nat) : List (Nat × Cents) :=
  if n = 0 then [] else
  (List.range n).map (fun i => (dueYear + i, amount / n + (if i = 0 then amount % n else 0)))

/-- The balance payable on the original due date: the tax other than the deferred part, plus the first instalment. -/
def dueNow (taxWith taxWithout : Cents) (n : Nat) (security : Bool) : Cents :=
  if validElection n security then
    taxWithout + deferrable taxWith taxWithout / n + deferrable taxWith taxWithout % n
  else taxWith

def explain (taxWith taxWithout : Cents) (n : Nat) (security : Bool) : Finding :=
  let c := formatCents
  ⟨validElection n security,
    [⟨s!"The tax attributable to the deemed dispositions is {c (deferrable taxWith taxWithout)}.", "ITA 159(5), (6.1)"⟩,
     ⟨if validElection n security then
        s!"It is paid in {n} annual instalments; {c (dueNow taxWith taxWithout n security)} is due now."
      else "No valid election: everything is due now.", "ITA 159(5), (7)"⟩],
    ["the tax with and without the deemed dispositions", "the security", "the due date"]⟩

/-! ## Truths -/

theorem schedule_sum_aux (q r k : Nat) :
    ((List.range k).map (fun i => q + (if i = 0 then r else 0))).sum = q * k + (if k = 0 then 0 else r) := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [List.range_succ, List.map_append, List.sum_append, ih]
    cases k with
    | zero => simp
    | succ k => simp [Nat.mul_succ]; omega

/-- The instalments add up to the deferred amount. -/
theorem schedule_sum (a n y : Nat) (h : 0 < n) : ((schedule a n y).map Prod.snd).sum = a := by
  have hn : n ≠ 0 := Nat.pos_iff_ne_zero.mp h
  simp only [schedule, hn, ite_false, List.map_map]
  have e : (Prod.snd ∘ fun i => (y + i, a / n + if i = 0 then a % n else 0)) =
      (fun i => a / n + if i = 0 then a % n else 0) := rfl
  rw [e, schedule_sum_aux]
  simp [hn, Nat.div_add_mod']

/-- At most ten instalments. -/
theorem at_most_ten (n : Nat) (s : Bool) (h : validElection n s = true) : n ≤ 10 := by
  simp only [validElection, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h.2

/-- Without security there is no deferral. -/
theorem no_security (w o : Cents) (n : Nat) : dueNow w o n false = w := by
  simp [dueNow, validElection]

/-- `explain` concludes the election is valid exactly when it is. -/
theorem explain_sound (w o : Cents) (n : Nat) (s : Bool) : (explain w o n s).conclusion = validElection n s := rfl

end Canteen.ITA.DeathInstalments
