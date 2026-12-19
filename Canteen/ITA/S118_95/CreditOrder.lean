import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The order of the personal credits, and credits in the year of bankruptcy (118.92, 118.95)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118.92-118.95.txt`):

**118.92** The credits are applied in this order: 118(1) and (2), 118.7, 118(3) and (10), 118.01, 118.02, 118.04,
118.041, 118.05, 118.06, 118.07, 118.3, 118.61, 118.5, 118.9, 118.8, 118.2, 118.1, 118.62 and 121. **118.95** For a
taxation year ending in the calendar year in which an individual becomes bankrupt, the individual gets only (a) the
credits under 118(3) and (10), 118.01 to 118.2, 118.5, 118.62 and 118.7 wholly applicable to that taxation year, and
(b) the part of those under 118 (other than (3) and (10)), 118.3, 118.8 and 118.9 reasonably applicable to it; and the
total for all the taxation years in that calendar year under any provision cannot exceed what it would have been
without the bankruptcy.

Credit amounts are given. Since the credits are non-refundable, the order decides which ones go unused when tax runs
out; of those, the carried forward tuition (118.61), donations (118.1) and student loan interest (118.62) carry
forward, and the rest are lost.
-/

namespace Canteen.ITA.CreditOrder

open Canteen

/-- 118.92: the order, by provision. -/
def order : List String :=
  ["118(1)", "118(2)", "118.7", "118(3)", "118(10)", "118.01", "118.02", "118.04", "118.041", "118.05", "118.06",
   "118.07", "118.3", "118.61", "118.5", "118.9", "118.8", "118.2", "118.1", "118.62", "121"]

/-- The position of a provision in the order. -/
def rank (p : String) : Nat := order.idxOf p

/-- Credits that carry forward when unused. -/
def carriesForward (p : String) : Bool := p == "118.61" || p == "118.5" || p == "118.1" || p == "118.62"

structure Credit where
  provision : String
  amount : Cents
  deriving Repr, DecidableEq, Inhabited

/-- Apply credits in the given order against `tax`: each uses what it can. Returns the amounts used. -/
def apply : Cents → List Credit → List Cents
  | _, [] => []
  | t, c :: cs => min c.amount t :: apply (t - min c.amount t) cs

/-- Insert a credit in its 118.92 place. -/
def insert (c : Credit) : List Credit → List Credit
  | [] => [c]
  | d :: ds => if rank c.provision ≤ rank d.provision then c :: d :: ds else d :: insert c ds

/-- Sort credits into the 118.92 order. -/
def sorted : List Credit → List Credit
  | [] => []
  | c :: cs => insert c (sorted cs)

/-- Tax after the credits. -/
def taxAfter (tax : Cents) (cs : List Credit) : Cents := tax - (apply tax (sorted cs)).sum

/-- Unused credits that carry forward. -/
def carried (tax : Cents) (cs : List Credit) : Cents :=
  let s := sorted cs
  ((s.zip (apply tax s)).filter (fun p => carriesForward p.1.provision)).foldl (fun acc p => acc + (p.1.amount - p.2)) 0

/-- 118.95: the credit for one taxation year in the bankruptcy calendar year, given the amount applicable to it, what
the other year already took, and the calendar-year amount without the bankruptcy. -/
def bankruptcyCredit (applicable otherYear calendarYear : Cents) : Cents := min applicable (calendarYear - otherYear)

def explain (tax : Cents) (cs : List Credit) : Finding :=
  let f := formatCents
  ⟨taxAfter tax cs > 0,
    [⟨s!"Credits of {f (cs.map Credit.amount).sum} applied in order against {f tax}.", "ITA 118.92"⟩,
     ⟨s!"Tax after credits {f (taxAfter tax cs)}; {f (carried tax cs)} carried forward.", "ITA 118.1, 118.61, 118.62"⟩],
    ["each credit's amount"]⟩

/-! ## Truths -/

/-- The credits never use more than the tax. -/
theorem apply_le : ∀ (t : Cents) (cs : List Credit), (apply t cs).sum ≤ t
  | _, [] => Nat.zero_le _
  | t, c :: cs => by
    simp only [apply, List.sum_cons]
    have ih := apply_le (t - min c.amount t) cs
    have key : ∀ a b x : Nat, x ≤ b - min a b → min a b + x ≤ b := by intro a b x h; omega
    exact key _ _ _ ih

/-- Each credit uses no more than its amount. -/
theorem used_le : ∀ (t : Cents) (cs : List Credit), ∀ p ∈ cs.zip (apply t cs), p.2 ≤ p.1.amount
  | _, [], _, h => by simp at h
  | t, c :: cs, p, h => by
    simp only [apply, List.zip_cons_cons, List.mem_cons] at h
    rcases h with h | h
    · rw [h]; exact Nat.min_le_left _ _
    · exact used_le _ cs p h

/-- Transfers from a spouse (118.8) come before medical expenses (118.2) and donations (118.1), so a spouse's credits
are never crowded out by the individual's own carryforwards. -/
theorem spouse_before : rank "118.8" < rank "118.2" ∧ rank "118.2" < rank "118.1" := by decide

/-- Across both taxation years of a bankruptcy year, never more than the calendar-year amount. -/
theorem bankruptcy_le (a b c : Cents) (h : b ≤ c) : bankruptcyCredit a b c + b ≤ c := by
  have key : ∀ a b c : Nat, b ≤ c → min a (c - b) + b ≤ c := by intro a b c h; omega
  exact key _ _ _ h

/-- `explain` concludes tax remains exactly when it does. -/
theorem explain_sound (tax : Cents) (cs : List Credit) : (explain tax cs).conclusion = decide (taxAfter tax cs > 0) :=
  rfl

end Canteen.ITA.CreditOrder
