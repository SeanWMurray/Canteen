import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 249(3.1) and (4), 256(9), 125(5)(b) and Regulations 1100(3): deemed year-ends and short years

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-249-3.1-4-256-9-125-5-b.txt`):

**249(4)** When a taxpayer is subject to a loss restriction event (an acquisition of control, for a corporation), (a) its
taxation year is deemed to end immediately before, and a new one to begin then, with a new fiscal period to be chosen; but
(b) if its previous taxation year ended within the seven days before, a corporation may elect to extend that year to end
immediately before the event instead (unless another loss restriction event happened in those seven days), so that no
stub year results. **249(3.1)** The same when a corporation becomes or ceases to be a Canadian-controlled private
corporation, other than by an acquisition of control (the election needing no such event or change in the seven days).

**256(9)** Control acquired at a time on a day is deemed acquired at the beginning of the day, unless the corporation
elects otherwise (not for determining CCPC or small business corporation status).

**125(5)(b)** A CCPC's business limit for a year of less than 51 weeks is prorated by its days over 365. **ITR 1100(3)**
Capital cost allowance for a year of less than 12 months is likewise prorated (not immediate expensing and certain
classes).

Days are numbered (a day ordinal); a year runs from its first to its last day inclusive. Times within a day are
minutes after midnight.
-/

namespace Canteen.ITA.DeemedYearEnd

/-- A taxation year, from its first day to its last, inclusive. -/
structure Year where
  first : Nat
  last : Nat
  deriving Repr, DecidableEq, Inhabited

def Year.days (y : Year) : Nat := y.last + 1 - y.first

/-- Why the year ends. -/
inductive Event where
  /-- 249(4): a loss restriction event (an acquisition of control); whether another happened in the seven days before. -/
  | lossRestriction (anotherInPeriod : Bool)
  /-- 249(3.1): becoming or ceasing to be a CCPC; whether control was acquired or status changed in the seven days before. -/
  | ccpcChange (eventInPeriod : Bool)
  deriving Repr, DecidableEq, Inhabited

def Event.blocksElection : Event → Bool
  | .lossRestriction b => b
  | .ccpcChange b => b

/-- 249(4)(b), 249(3.1)(c): the previous year ended within the seven days before the event's day. -/
def withinSevenDays (previous : Year) (day : Nat) : Bool := decide (previous.last < day) && decide (day ≤ previous.last + 7)

/-- 249(4), (3.1): the years around an event on `day`: the previous year, the stub (if any), and the new year, which
ends at `newLast` (the new fiscal period chosen). With the election, the previous year absorbs the stub. -/
def years (previous : Year) (day newLast : Nat) (e : Event) (elect : Bool) : List Year :=
  if elect && withinSevenDays previous day && !e.blocksElection then
    [{ previous with last := day - 1 }, ⟨day, newLast⟩]
  else
    [previous, ⟨previous.last + 1, day - 1⟩, ⟨day, newLast⟩]

/-- 256(9): the minute of the day control is deemed acquired: the beginning of the day, unless the corporation elects. -/
def controlTime (minute : Nat) (elect : Bool) (forCcpcStatus : Bool := false) : Nat :=
  if elect || forCcpcStatus then minute else 0

/-- 125(5)(b): the business limit for a year of less than 51 weeks. -/
def businessLimit (limit : Cents) (days : Nat) : Cents := if days < 357 then limit * days / 365 else limit

/-- ITR 1100(3): the capital cost allowance otherwise allowable, for a year of less than twelve months. -/
def cca (maximum : Cents) (days : Nat) (underTwelveMonths : Bool) : Cents :=
  if underTwelveMonths then maximum * days / 365 else maximum

def explain (previous : Year) (day newLast : Nat) (e : Event) (elect : Bool) : Finding :=
  let ys := years previous day newLast e elect
  ⟨ys.length = 3, [⟨if ys.length = 3 then s!"A stub year of {(ys.getD 1 default).days} days ends before the event."
      else "The previous year is extended to the event: no stub year.", "ITA 249(3.1), (4)"⟩], []⟩

/-! ## Truths -/

/-- The new year begins on the event's day, whatever is elected. -/
theorem new_year_begins (p : Year) (d l : Nat) (e : Event) (el : Bool) : (years p d l e el).getLast? = some ⟨d, l⟩ := by
  unfold years; split <;> rfl

/-- Without the election the stub runs from the day after the previous year to the day before the event. -/
theorem stub (p : Year) (d l : Nat) (e : Event) : years p d l e false = [p, ⟨p.last + 1, d - 1⟩, ⟨d, l⟩] := by
  simp [years]

/-- A stub that the election could have absorbed is at most seven days. -/
theorem stub_short (p : Year) (d : Nat) (h : withinSevenDays p d = true) : (Year.mk (p.last + 1) (d - 1)).days ≤ 7 := by
  simp only [withinSevenDays, Bool.and_eq_true, decide_eq_true_eq] at h
  simp only [Year.days]; omega

/-- A loss restriction event within the seven days blocks the election. -/
theorem blocked (p : Year) (d l : Nat) : years p d l (.lossRestriction true) true = years p d l (.lossRestriction true) false := by
  simp [years, Event.blocksElection]

private theorem prorate (a d : Nat) (h : d ≤ 365) : a * d / 365 ≤ a :=
  Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul_left a h) (Nat.le_of_eq (Nat.mul_comm _ _)))

/-- 125(5)(b): never more than the full limit. -/
theorem business_limit_le (l : Cents) (d : Nat) : businessLimit l d ≤ l := by
  unfold businessLimit; split
  · exact prorate l d (by omega)
  · exact Nat.le_refl _

/-- 256(9): without the election, control is acquired at the start of the day. -/
theorem start_of_day (m : Nat) : controlTime m false = 0 := rfl

end Canteen.ITA.DeemedYearEnd
