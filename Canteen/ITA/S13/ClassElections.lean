import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Elections to change a property's capital cost allowance class: Regulation 1103

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-1103.txt`):

**1103(1)** A taxpayer may elect to put in Class 1 all its properties otherwise in Classes 2 to 10, 11 and 12 acquired
to earn income from the same business. **(2a)** It may elect to put all its Class 19 (or all its Class 21) property
owned at the start of a year into Class 8, and **(2f)** all its Class 20 property into Class 1, 3 or 6. **(2h)** It may
elect that a property not be in Class 44, **(2j)** or in any of Classes 54 to 56, **(2i)** and that Class 7 property
under its paragraph (h) to which 1100(1)(z.1a) or (z.1c) would apply in Class 35 go into Class 35.

**(2d)** Where a taxpayer disposes of a property (former class) and before the end of that year acquires a property of
another class (present class) that is not a 1101 separate class (other than 1101(5d)), and each would have been in the
other's class had it been acquired when and from whom the other was, it may elect to transfer the former property to the
present class in the year of disposition, before the disposition. **(2g)** Properties in a 1101(5q) separate class are
transferred to the class they would otherwise be in at the start of the fifth taxation year beginning after the end of
the first year in which one of them became available for use. (2), (2b), (2c) and (2e), for property acquired around
1976 and before 1990, are spent.

**(3)** An election is effective for a year only if made by the last day for filing the year's return, and **(4)** it is
effective from the first day of that year and for all later years; **(2j)**'s is made in the return filed by the
filing-due date.

Classes are written as in Schedule II ("1", "8", "35", ...). The class a property would otherwise be in, and the
conditions of each election, are given.
-/

namespace Canteen.ITA.ClassElections

open Canteen

inductive Election where
  /-- (1): Classes 2 to 10, 11 and 12 into Class 1, for the business. -/
  | toClass1
  /-- (2a): Class 19 or 21 into Class 8. -/
  | toClass8
  /-- (2f): Class 20 into Class 1, 3 or 6. -/
  | class20Into (target : String)
  /-- (2h): out of Class 44, into the given class. -/
  | outOf44 (fallback : String)
  /-- (2i): Class 7 (paragraph (h)) into Class 35, where 1100(1)(z.1a) or (z.1c) would apply. -/
  | class7To35
  /-- (2j): out of Classes 54 to 56, into the given class. -/
  | outOfZeroEmission (fallback : String)
  deriving Repr, DecidableEq, Inhabited

def class1Eligible : List String := ["2", "3", "4", "5", "6", "7", "8", "9", "10", "11", "12"]

/-- The class after one election, from the class it would otherwise be in. -/
def Election.apply (otherwise : String) : Election → String
  | .toClass1 => if class1Eligible.contains otherwise then "1" else otherwise
  | .toClass8 => if otherwise == "19" || otherwise == "21" then "8" else otherwise
  | .class20Into t => if otherwise == "20" && ["1", "3", "6"].contains t then t else otherwise
  | .outOf44 f => if otherwise == "44" then f else otherwise
  | .class7To35 => if otherwise == "7" then "35" else otherwise
  | .outOfZeroEmission f => if ["54", "55", "56"].contains otherwise then f else otherwise

structure Made where
  election : Election
  /-- The year it is made for, the date filed, and the last day for filing that year's return. -/
  year : Nat
  filed : Date
  deadline : Date
  deriving Repr, DecidableEq, Inhabited

/-- (3): made in time. -/
def Made.valid (m : Made) : Bool := m.filed.toDays ≤ m.deadline.toDays

/-- (4): effective from the first day of its year and for all later years. -/
def Made.effective (m : Made) (year : Nat) : Bool := m.valid && m.year ≤ year

/-- The class in a year, applying each effective election in order. -/
def classIn (otherwise : String) (elections : List Made) (year : Nat) : String :=
  (elections.filter (·.effective year)).foldl (fun c m => m.election.apply c) otherwise

/-! ## Replacement transfers, (2d) -/

structure Replacement where
  formerClass : String
  presentClass : String
  /-- The new property was acquired before the end of the year the former property was disposed of. -/
  acquiredBeforeYearEnd : Bool
  /-- The present class is a 1101 separate class other than one under 1101(5d). -/
  presentSeparate : Bool := false
  /-- (c), (d): each would have been in the other's class had it been acquired when and from whom the other was. -/
  formerWouldBePresent : Bool
  newWouldBeFormer : Bool
  elected : Bool
  deriving Repr, DecidableEq, Inhabited

def Replacement.applies (r : Replacement) : Bool :=
  r.elected && r.acquiredBeforeYearEnd && r.presentClass != r.formerClass && !r.presentSeparate &&
    r.formerWouldBePresent && r.newWouldBeFormer

/-- The class from which the former property is disposed of. -/
def Replacement.disposedFrom (r : Replacement) : String := if r.applies then r.presentClass else r.formerClass

/-! ## Office equipment pools, (2g) -/

/-- (2g): transferred at the start of the fifth taxation year beginning after the end of the first year in which a
property of the class became available for use (years numbered in order). -/
def officePoolTransferred (firstAvailableYear year : Nat) : Bool := firstAvailableYear + 5 ≤ year

/-! ## Truths -/

theorem class1_from_8 : Election.apply "8" .toClass1 = "1" := rfl

theorem late_not_effective (m : Made) (y : Nat) (h : m.deadline.toDays < m.filed.toDays) : m.effective y = false := by
  simp [Made.effective, Made.valid, Nat.not_le.mpr h]

theorem not_elected_same (r : Replacement) (h : r.elected = false) : r.disposedFrom = r.formerClass := by
  simp [Replacement.disposedFrom, Replacement.applies, h]

def explain (r : Replacement) : Finding :=
  ⟨r.applies, [⟨s!"The former property is disposed of from Class {r.disposedFrom}.", "ITR 1103(2d)"⟩], []⟩

end Canteen.ITA.ClassElections
