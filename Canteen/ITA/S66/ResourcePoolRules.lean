import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Sections 66.1 to 66.5, the rest: successful and abandoned wells, void certificates, partners' pool amounts, shares
issued for resource expenses and flow-through shares (cost and paid-up capital), and the cumulative offset account

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-66.1-66.5-rest.txt`):

**66.1(6.2)** An expense left out of 66.1(6)(f) or (g) because the taxpayer earned revenue from a mine is not an 18(1)(b)
outlay. **(7)** A member's share of the partnership's E, G or J amounts (96(1)(d) ignored) are the member's, for its year in
which the partnership's year ends. **(9)** When (a) a well discovers a reservoir no one had found to contain petroleum or
gas, (b) 24 months pass from the end of drilling without production (other than for specified purposes), or (c) a well
that never produced is abandoned, the well's (d) development expenses deemed incurred by renunciation or under
(10.2), (e) those included by 66(12.3)(b), and (f) its own earlier-year development expenses (other than those and
restricted expenses, and other than, for a discovery well, those incurred after 2020 under a commitment made before
March 22, 2017, or otherwise after 2018), less (g) assistance, are exploration expense at that time. **(10)** A
certificate for 66.1(6)(d)(iv) is void if the well produces within 24 months of the end of drilling or the application
was materially wrong or incomplete.

**66.2(6), 66.4(6)** The same attribution as 66.1(7) for the development and oil and gas property pools; **66.2(7),
66.4(7)** for a non-resident member of a partnership deemed by 115(4)(b) to dispose of resource property, to its year
deemed by 115(4)(a) to end. **66.2(8)** Oil and gas property acquired under a written arrangement made before December 12,
1979 has its cost as development expense. **66.21(5)** For an individual becoming or ceasing to be resident, 66.21(4) applies
as if the year were the period of residence, without 66(13.1).

**66.3(1)** Shares (or rights) acquired for resource expenses under 66.1(6)(i), 66.2(5)(g) or 66.4(5)(c) cost nil (and, if
acquired before November 13, 1981, are inventory, not capital property). **(3)** A flow-through share acquired by a party
to its agreement costs nil. **(2), (4)** The paid-up capital of the class is reduced by the increase from the share less the
excess of the consideration over 50% of the expenses incurred (or renounced) for it; and increased by the lesser of
the extra 84(3), (4) or (4.1) dividends that reduction caused and the total reductions.

**66.5(1)** For years ending before 1995, a corporation without a 66(14.1) or (14.2) designation for the year may deduct up
to its cumulative offset account, **(2)** the designations added less earlier deductions; **(3)** after an acquisition of
control, only up to its income from production of resource properties it owned before, less 66.7 and ITAR 29(25)
deductions.

The discoveries, production, specified purposes, assistance, commitment dates, consideration and dividends are
given. (6.1), (5.1), 66.21(2) and 66.4(5.1) apply other definitions and are recorded in the doc only.
-/

namespace Canteen.ITA.ResourcePoolRules

/-- 66.1(9): what happens to the well. -/
inductive WellEvent where
  /-- (a): a first discovery of the reservoir. -/
  | discovery
  /-- (b): 24 months from the end of drilling without production. -/
  | noProduction
  /-- (c): abandoned without ever producing. -/
  | abandoned
  deriving Repr, DecidableEq

/-- A development expense on the well, for (f). -/
structure WellExpense where
  amount : Cents
  year : Nat
  restricted : Bool := false
  /-- Incurred under a written commitment made before March 22, 2017. -/
  committedBefore2017 : Bool := false
  deriving Repr, DecidableEq

/-- (f)(iii): whether the expense is left out for a discovery well. -/
def WellExpense.late (x : WellExpense) (event : WellEvent) : Bool :=
  event == .discovery && (if x.committedBefore2017 then 2020 < x.year else 2018 < x.year)

/-- 66.1(9): the amount reclassified as exploration expense. -/
def reclassified (event : WellEvent) (renounced unitized : Cents) (own : List WellExpense) (thisYear : Nat)
    (assistance : Cents) : Cents :=
  let f := ((own.filter fun x => x.year < thisYear && !x.restricted && !x.late event).map (·.amount)).sum
  renounced + unitized + f - assistance

/-- 66.1(10): whether a well certificate stands. -/
def certificateStands (producedWithin24 misinformation : Bool) : Bool := !producedWithin24 && !misinformation

/-- 66.1(7), 66.2(6), (7), 66.4(6), (7): the year of the member in which the partnership's amounts are its own: the
member's year in which the partnership's year ends, or, for a non-resident under 115(4), the year deemed to end. -/
def attributedYear (memberYearContaining : Nat) (deemedEnd115 : Option Nat) : Nat := deemedEnd115.getD memberYearContaining

/-- A member's share of a partnership's pool amount, in parts per million. -/
def memberShare (amount : Cents) (sharePpm : Nat) : Cents := amount * sharePpm / 1000000

/-- 66.2(8): whether an oil and gas property's cost is development expense. -/
def pre1980Arrangement (writtenBeforeDec12_1979 : Bool) : Bool := writtenBeforeDec12_1979

/-- 66.3(1), (3): the treatment of a share acquired for resource expenses or under a flow-through agreement. -/
structure ShareTreatment where
  cost : Cents
  inventory : Bool
  deriving Repr, DecidableEq

def acquired (before1981Nov13 : Bool) : ShareTreatment := { cost := 0, inventory := before1981Nov13 }

/-- 66.3(2), (4)(a): the paid-up capital grind for a share. -/
def grind (pucIncrease consideration expenses : Cents) : Cents := pucIncrease - (consideration - expenses / 2)

/-- 66.3(2), (4)(b): the add-back: the lesser of the extra deemed dividends the grind caused and the total grinds. -/
def addBack (extraDividends totalGrind : Cents) : Cents := min extraDividends totalGrind

/-- 66.3(2), (4): the paid-up capital of the class after the share. -/
def pucAfter (before pucIncrease consideration expenses extraDividends priorGrinds : Cents) : Cents :=
  let g := grind pucIncrease consideration expenses
  before + pucIncrease - g + addBack extraDividends (priorGrinds + g)

/-- 66.5(2), (3): the cumulative offset account deduction for a year ending before 1995. -/
def offsetDeduction (designationThisYear : Bool) (added deductedBefore claim : Cents) (controlAcquired : Bool)
    (productionIncome otherDeductions : Cents) : Cents :=
  if designationThisYear then 0 else
  let cap := added - deductedBefore
  let cap := if controlAcquired then min cap (productionIncome - otherDeductions) else cap
  min claim cap

/-- 66.3(2), (4): the grind never exceeds the increase in paid-up capital. -/
theorem grind_le (p c e : Cents) : grind p c e ≤ p := Nat.sub_le _ _

/-- 66.3(4): a share sold for no more than half the renounced expenses loses all its paid-up capital increase. -/
theorem full_grind (p c e : Cents) (h : c ≤ e / 2) : grind p c e = p := by
  unfold grind
  have : (c : Nat) - e / 2 = 0 := Nat.sub_eq_zero_of_le h
  rw [this]; rfl

/-- 66.3(3): flow-through shares cost nil. -/
theorem nil_cost (b : Bool) : (acquired b).cost = 0 := rfl

/-- 66.1(9): restricted expenses never move. -/
theorem restricted_out (ev : WellEvent) (x : WellExpense) (y : Nat) (a : Cents) (h : x.restricted = true) :
    reclassified ev 0 0 [x] y a = reclassified ev 0 0 [] y a := by
  simp [reclassified, h]

/-- 66.5(3): never more than the claim. -/
theorem offset_le (d : Bool) (a b c : Cents) (ac : Bool) (p o : Cents) : offsetDeduction d a b c ac p o ≤ c := by
  unfold offsetDeduction; split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

def explain (pucIncrease consideration expenses : Cents) : Finding :=
  ⟨grind pucIncrease consideration expenses > 0,
    [⟨s!"Increase in paid-up capital from the share: {pucIncrease}.", "ITA 66.3(4)(a)(i)"⟩,
     ⟨s!"Consideration less 50% of the expenses renounced: {consideration - expenses / 2}.", "ITA 66.3(4)(a)(ii)"⟩,
     ⟨s!"Paid-up capital ground: {grind pucIncrease consideration expenses}.", "ITA 66.3(4)(a)"⟩], []⟩

end Canteen.ITA.ResourcePoolRules
