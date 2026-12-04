import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 66.7, the rest: foreign and pre-1972 successor pools, the conditions, and the original and predecessor owners

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-66.7-1-18.txt`). Subsections (3) to (5) and
(10) are in `Canteen.ITA.SuccessorPools`.

**66.7(1)** A successor may deduct, for each original owner of a Canadian resource property it acquired, the lesser of
(a) the owner's Canadian exploration and development expenses (the pre-1972 pool) not yet deducted, and (b) its income
attributable to dispositions, reserves and production from the property, less other successor deductions against that
income and 80(13) additions. **(2)** For a foreign resource property, the lesser of (a) the owner's foreign exploration
and development expenses incurred while resident, less 80(8) reductions, and (b) the income from production or
disposition of the property plus, up to 10% of (a) shared across the owner's properties, income designated from the
owner's Canadian resource properties, less other deductions and 80(13) additions. **(2.1), (2.2)** The deduction is
sourced to each country, allocated reasonably. **(2.3)** For a foreign resource property in respect of a country, the
lesser of (a) 30% of the owner's cumulative foreign resource expense for the country less receivables on relevant
properties and 80(8) reductions, and (b) income from production plus designated Canadian production income (up to 10%
of (a)), less other deductions and 80(13) additions, both nil in the year of a non-arm's length acquisition other than
by amalgamation.

**(6)** None of this applies to an 87(1.2) amalgamation or an 88(1.5) winding-up. **(7), (8)** The successor rules apply
only if the successor acquired all or substantially all the person's resource properties (or, for years starting before
1985, the business property), or elected. **(9)** A development expense that would become an exploration expense under
66.1(9) moves between the original owner's pools instead, up to the development pool. **(10.1)** On an amalgamation,
a predecessor's share of a partnership's resource properties is deemed acquired by the new corporation, and its
production income from them limited to that share. **(11)** A property acquired mainly to avoid the limits, before an
acquisition of control or a disposition of all or substantially all the properties, is deemed not acquired.

**(12), (12.1)** An original owner disposing of all or substantially all its Canadian resource properties loses its
pools (except for the year's deduction), and the part of the year's claim deemed to come from the transferred pools is
the lesser of the transferred pools and the specified amount: the transferred pools less designations, capped at the
year's claim plus the would-be income inclusion. **(13), (13.1), (13.2)** The same for foreign pools. **(14), (15),
(15.1)** A predecessor owner that disposes of properties to a successor is deemed never to have acquired them, except
for the year's deduction under (1) and (3) (and under (4), (5) and (2.3) if at arm's length or by amalgamation); for
(2), with no exception. **(16)** An acquisition outside the successor rules breaks the chain: earlier owners stop being
original or predecessor owners. **(17)** A disposition before June 6, 1987 bars the disposer's later deductions of the
expenses. **(18)** The 66(15) and 66.1 to 66.4 definitions apply.

The pools, incomes, designations, receivables and reductions are given. Percentages round down to the cent.
-/

namespace Canteen.ITA.SuccessorRules

open Canteen

/-- (1): an original owner's pre-1972 Canadian exploration and development expenses. -/
structure Cede where
  /-- (a): not yet deducted by the successor, the original owner or a predecessor. -/
  remaining : Cents
  /-- (b)(i): income attributable to dispositions, reserves and production from the property. -/
  income : Cents
  /-- (b)(ii): other successor deductions against that income. -/
  otherDeductions : Cents := 0
  /-- (b)(iii): 80(13) additions. -/
  added80_13 : Cents := 0
  deriving Repr

def Cede.paraB (c : Cede) : Cents := c.income - (c.otherDeductions + c.added80_13)
def Cede.deduction (c : Cede) : Cents := min c.remaining c.paraB

/-- (2) and (2.3) share their shape: a pool, production income, designated Canadian production income up to 10% of the
pool, and other deductions. -/
structure Foreign where
  /-- (2)(a)(i): foreign exploration and development expenses incurred while resident, not yet deducted; or (2.3)(a)(i):
  cumulative foreign resource expense for the country immediately after the disposition, not yet deducted. -/
  pool : Cents
  /-- (2.3)(a)(ii): amounts receivable on relevant resource properties. -/
  receivables : Cents := 0
  /-- 80(8) reductions. -/
  reductions80_8 : Cents := 0
  /-- (2)(b)(i), (2.3)(b)(i): income from production (and, for (2), disposition) of the property. -/
  income : Cents
  /-- (b)(ii)(A): designated income from the original owner's Canadian resource properties, already capped at the
  income from their production. -/
  designated : Cents := 0
  /-- (b)(ii)(B): what the designation room already used for the owner's other properties. -/
  otherTenPct : Cents := 0
  /-- (b)(iii): other deductions against the income. -/
  otherDeductions : Cents := 0
  /-- (b)(iv): 80(13) additions. -/
  added80_13 : Cents := 0
  /-- (2.3)(b)(i): acquired in the year from a non-arm's length original owner, other than by amalgamation, merger or
  under (10)(c). -/
  nonArmsLengthInYear : Bool := false
  deriving Repr

/-- (2)(a): the pool less 80(8) reductions. -/
def Foreign.fedeA (f : Foreign) : Cents := f.pool - f.reductions80_8

/-- (2.3)(a): 30% of the pool less receivables and 80(8) reductions. -/
def Foreign.freA (f : Foreign) : Cents := 30 * (f.pool - (f.receivables + f.reductions80_8)) / 100

/-- (b)(ii): the designated income, within 10% of (a) less what other properties used. -/
def Foreign.designatedPart (f : Foreign) (a : Cents) : Cents := min f.designated (a / 10 - f.otherTenPct)

def Foreign.fedeB (f : Foreign) : Cents :=
  (f.income + f.designatedPart f.fedeA) - (f.otherDeductions + f.added80_13)

def Foreign.freB (f : Foreign) : Cents :=
  if f.nonArmsLengthInYear then 0 else (f.income + f.designatedPart f.freA) - (f.otherDeductions + f.added80_13)

/-- (2): the foreign exploration and development expense deduction. -/
def Foreign.fede (f : Foreign) : Cents := min f.fedeA f.fedeB

/-- (2.3): the foreign resource expense deduction. -/
def Foreign.fre (f : Foreign) : Cents := min f.freA f.freB

/-- (2.1), (2.2): a deduction sourced to a country, in proportion to the specified foreign exploration and development
expenses for it (one reasonable allocation). -/
def sourced (deduction country total : Cents) : Cents := if total = 0 then 0 else deduction * country / total

/-- (6), (7), (8): when the successor rules apply to an acquisition. -/
structure Acquisition where
  /-- (6)(a): by an 87(1.2) amalgamation or an 88(1.5) winding-up. -/
  vertical : Bool := false
  /-- (7)(a), (8)(a): in a taxation year starting before 1985. -/
  before1985 : Bool := false
  /-- (7)(a), (8)(a): all or substantially all the property used in the resource businesses (in or outside Canada). -/
  allBusinessProperty : Bool := false
  /-- (7)(b), (8)(b): all or substantially all the person's Canadian (or foreign) resource properties. -/
  allResourceProperties : Bool := false
  /-- (7)(c)-(e), (8)(c)-(e): an election (amalgamation or winding-up after June 5, 1987) or joint election filed in
  time. -/
  elected : Bool := false
  deriving Repr

def Acquisition.applies (a : Acquisition) : Bool :=
  !a.vertical && (a.elected || (if a.before1985 then a.allBusinessProperty else a.allResourceProperties))

/-- (9): a development expense that 66.1(9) would make an exploration expense moves, up to the development pool, from
the original owner's development pool to its exploration pool for the successor: (development, exploration) after. -/
def reclassify (wouldBeExploration development exploration : Cents) : Cents × Cents :=
  let moved := min wouldBeExploration development
  (development - moved, exploration + moved)

/-- (10.1)(a): the predecessor's portion of a partnership property, by its wind-up share. -/
def portion (value windUpShare windUpTotal : Cents) : Cents :=
  if windUpTotal = 0 then 0 else value * windUpShare / windUpTotal

/-- (10.1)(c): the new corporation's production income from those properties is the lesser of its actual share and its
share at the wind-up percentage. -/
def amalgamatedIncome (actualShare partnershipIncome windUpShare windUpTotal : Cents) : Cents :=
  min actualShare (portion partnershipIncome windUpShare windUpTotal)

/-- (11): an acquisition mainly to avoid the limits, before an acquisition of control or a disposition of all or
substantially all the resource properties, is ignored. -/
def deemedNotAcquired (controlAcquiredOrAllDisposed mainPurposeAvoid : Bool) : Bool :=
  controlAcquiredOrAllDisposed && mainPurposeAvoid

/-- (12)(b)-(d), (13.1)(a): after disposing of all or substantially all its properties, the original owner's pool
less the pool immediately after the disposition. -/
def ownerPool (pool transferred : Cents) : Cents := pool - transferred

/-- (12.1), (13.2): the specified amount: the transferred pools less designations, capped at the year's claim plus
the would-be income inclusion. -/
def specified (transfers : List (Cents × Cents)) (claimed wouldBeInclusion : Cents) : Cents :=
  min (transfers.map (fun t => t.1 - t.2)).sum (claimed + wouldBeInclusion)

/-- (12)(b.1), (c.1), (d.1), (13.1)(b): for each disposition in the year, in order, the part of the owner's claim
deemed to come from the transferred pool: the lesser of that pool and what is left of the specified amount. -/
def deemedClaimed : Cents → List Cents → List Cents
  | _, [] => []
  | s, t :: ts => min t s :: deemedClaimed (s - min t s) ts

/-- What the successor takes over: the transferred pool less what the owner is deemed to have claimed from it. -/
def successorBase (transferred deemed : Cents) : Cents := transferred - deemed

/-- The successor deductions. -/
inductive Kind where
  /-- (1) -/
  | cede
  /-- (2) -/
  | fede
  /-- (2.3) -/
  | fre
  /-- (3) -/
  | exploration
  /-- (4) -/
  | development
  /-- (5) -/
  | oilAndGas
  deriving Repr, DecidableEq, Inhabited

/-- (14), (15), (15.1): whether a predecessor that disposed of properties keeps its successor deduction for the year
of the disposition (it never does afterwards). -/
def predecessorKeeps (k : Kind) (armsLengthOrAmalgamation : Bool) : Bool :=
  match k with
  | .cede | .exploration => true
  | .development | .oilAndGas | .fre => armsLengthOrAmalgamation
  | .fede => false

/-- (16): given the transfers of a property, oldest first (true where a successor rule applied), how many of the
latest prior owners remain original or predecessor owners for the current holder. -/
def recognized (transfers : List Bool) : Nat := (transfers.reverse.takeWhile id).length

/-- (17): a disposition before June 6, 1987 under the successor rules bars the disposer's deductions in later years. -/
def barred (disposedBeforeJune1987 laterYear : Bool) : Bool := disposedBeforeJune1987 && laterYear

/-! ## Results -/

theorem cede_le_remaining (c : Cede) : c.deduction ≤ c.remaining := Nat.min_le_left _ _
theorem cede_le_income (c : Cede) : c.deduction ≤ c.income :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _)

theorem fede_le_pool (f : Foreign) : f.fede ≤ f.pool :=
  Nat.le_trans (Nat.min_le_left _ _) (Nat.sub_le _ _)

private theorem thirty (x : Nat) : 30 * x / 100 ≤ x :=
  Nat.div_le_of_le_mul (by omega)

theorem fre_le_pool (f : Foreign) : f.fre ≤ f.pool :=
  Nat.le_trans (Nat.min_le_left _ _) (Nat.le_trans (thirty _) (Nat.sub_le _ _))

/-- Nothing in the year of a non-arm's length acquisition. -/
theorem fre_non_arms_length (f : Foreign) (h : f.nonArmsLengthInYear = true) : f.fre = 0 := by
  simp [Foreign.fre, Foreign.freB, h]

theorem designated_le (f : Foreign) (a : Cents) : f.designatedPart a ≤ a / 10 := by
  unfold Foreign.designatedPart
  exact Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _)

theorem vertical_excluded (a : Acquisition) (h : a.vertical = true) : a.applies = false := by
  simp [Acquisition.applies, h]

/-- (9) moves expenses between pools without changing their total. -/
private theorem move (w d e : Nat) : d - min w d + (e + min w d) = d + e := by
  have := Nat.min_le_right w d
  omega

theorem reclassify_total (w d e : Cents) : (reclassify w d e).1 + (reclassify w d e).2 = d + e := move w d e

theorem amalgamated_le (a i s t : Cents) : amalgamatedIncome a i s t ≤ a := Nat.min_le_left _ _

private theorem step (t s x : Nat) (h : x ≤ s - min t s) : min t s + x ≤ s := by
  have := Nat.min_le_right t s
  omega

theorem deemedClaimed_le : ∀ (s : Cents) (ts : List Cents), (deemedClaimed s ts).sum ≤ s
  | _, [] => Nat.zero_le _
  | s, t :: ts => by
    simp only [deemedClaimed, List.sum_cons]
    exact step t s _ (deemedClaimed_le (s - min t s) ts)

theorem fede_predecessor (b : Bool) : predecessorKeeps .fede b = false := rfl

theorem recognized_le (ts : List Bool) : recognized ts ≤ ts.length := by
  unfold recognized
  exact Nat.le_trans (List.takeWhile_prefix id).length_le (by simp)

theorem break_resets (ts : List Bool) : recognized (ts ++ [false]) = 0 := by simp [recognized]

def explain (f : Foreign) : Finding :=
  ⟨f.fre > 0,
    [⟨s!"Paragraph (a): 30% of the cumulative foreign resource expense left: {f.freA}.", "ITA 66.7(2.3)(a)"⟩,
     ⟨if f.nonArmsLengthInYear then "Acquired in the year from a non-arm's length owner: paragraph (b) is nil."
      else s!"Paragraph (b): income from the property and designated income less other deductions: {f.freB}.",
      "ITA 66.7(2.3)(b)"⟩], []⟩

end Canteen.ITA.SuccessorRules
