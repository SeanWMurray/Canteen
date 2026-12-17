import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S13.ReacceleratedIncentive

/-!
# Regulations 1100(2.01) to (2.4): the first-year factor in a year that straddles a change, amounts excluded from the
# accelerated additions, and transfers that skip the half-year rule

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-1100-2.01-2.4.txt`):

**1100(2.01)** For a taxation year that begins in 2023 and ends in 2024, or begins in 2025 and ends in 2026, A in
1100(2) is (A(B) + C(D))/(B + D): A and C the factors for the first and second calendar years, B and D the amounts that
would be in D of 1100(2) if only the property that became available for use in the first, or the second, calendar
year counted. **(2.011)** The same for A.1, with D.1: (a) a year from 2029 into 2030 (except for paragraphs (c) to (e)
of A.1, Classes 44, 46 and 50); (b) for those paragraphs only, a year from 2026 into 2027; (c) a year from 2031 into
2032.

**(2.02)** Where property is accelerated investment incentive property only because of 1104(4)(b)(i) (no one
deducted capital cost allowance on it before), amounts incurred on it are left out of D (a)(i) if incurred before
November 21, 2018, unless the property was acquired after November 20, 2018 by the taxpayer or a non-arm's-length
person from an arm's-length person who held it as inventory, and (ii) if incurred after November 20, 2018 and deemed
deducted under 20(1)(a) or 20(16) by 1104(4.1)(b); (b) an amount left out goes into F instead, unless the property
would have had nothing in F had it not been accelerated investment incentive property. **(2.021)** The same for
reaccelerated investment incentive property, 1104(4.01)(b)(i) and D.1, with 2025 in place of November 21, 2018 and
1104(4.11)(b).

**(2.2)** Where property is acquired (a) in a butterfly reorganization (one where 55(3)(b) would keep 55(2) from a
dividend), or (e) from a person not dealing at arm's length with the taxpayer (otherwise than because of a 251(5)(b)
right), and (f) it was depreciable property of the transferor, owned continuously from a day at least 364 days before
the end of the taxpayer's year of acquisition (or from November 12, 1981) until acquired, or (g) the transferor itself
had (2.1) or (2.2) apply to it: (h) nothing for it goes into F (the half-year rule does not apply); (i) a leasehold
interest is claimed as if Class 13 under Schedule III; (j)(iv) it becomes available for use at the earlier of when it
did for the taxpayer and when it did for the transferor (or the first transferor in a series of such transfers),
without 13(27)(c) and (28)(d); (k) 1100(1)(v)(iv) reads 33 1/3% of its capital cost. **(2.21)** A disposition and
reacquisition deemed by the Act is, for (2.2)(e) and the like, from a non-arm's-length person, and for (2.2)(f) and
(g) the taxpayer is its own transferor. **(2.3)** Where (2.2)(h) keeps the property out of the acquirer's F, the
transferor leaves the disposition out of G. **(2.4)** Class 10 property disposed of that would be in Class 16(e) had
it been acquired after November 12, 1981 is disposed of as Class 16 property.

The factors are the ones `ReacceleratedIncentive` gives for the calendar year, and the "otherwise" factor of a year that
does not straddle is the one for the year it ends in. Blended factors are kept as a fraction. 1100(2.1) (property
acquired from November 1981 to 1982 under earlier commitments) is spent, and (2.2)(j)(i) to (iii) (Class 41 designated
property under 1100(1)(ta)) are not encoded. Whether a reorganization is a butterfly is a fact (`Butterfly` decides
55(3)(b)).
-/

namespace Canteen.ITA.HalfYearTransfers

open Canteen Canteen.ITA ReacceleratedIncentive

/-! ## 1100(2.01), (2.011) -/

structure Year where
  begins : Date
  ends : Date
  deriving Repr, DecidableEq, Inhabited

/-- (A(B) + C(D))/(B + D), as a fraction. -/
def blend (x : Nat × Nat) (bAmt : Cents) (z : Nat × Nat) (dAmt : Cents) : Nat × Nat :=
  if bAmt + dAmt = 0 then z else (x.1 * z.2 * bAmt + z.1 * x.2 * dAmt, x.2 * z.2 * (bAmt + dAmt))

def spans (y : Year) (first : Nat) : Bool := y.begins.year == first && y.ends.year == first + 1

/-- (2.01): the years whose A is blended. -/
def aStraddle (y : Year) : Bool := spans y 2023 || spans y 2025

/-- Paragraphs (c) to (e) of A.1: Classes 44, 46 and 50. -/
def a1ce (cls : String) : Bool := cls == "44" || cls == "46" || cls == "50"

/-- (2.011): the years whose A.1 is blended. -/
def a1Straddle (cls : String) (y : Year) : Bool :=
  (spans y 2029 && !a1ce cls) || (spans y 2026 && a1ce cls) || spans y 2031

/-- A for the year: blended over a straddle, otherwise the factor for the year it ends in. `first` and `second` are
the D amounts for property that became available for use in the first and second calendar years. -/
def aFor (cls : String) (y : Year) (p : Property) (first second : Cents) : Nat × Nat :=
  let z := aFactor cls y.ends.year p
  if aStraddle y then blend (aFactor cls y.begins.year p) first z second else z

/-- A.1 for the year. -/
def a1For (cls : String) (y : Year) (p : Property) (first second : Cents) : Nat × Nat :=
  let z := a1Factor cls y.ends.year p
  if a1Straddle cls y then blend (a1Factor cls y.begins.year p) first z second else z

/-! ## 1100(2.02), (2.021) -/

inductive Incentive where
  | accelerated
  | reaccelerated
  deriving Repr, DecidableEq, Inhabited

/-- The last day of the earlier period: November 20, 2018, or December 31, 2024. -/
def cutoff : Incentive → Date
  | .accelerated => ⟨2018, 11, 20⟩
  | .reaccelerated => ⟨2024, 12, 31⟩

structure Incurred where
  amount : Cents
  incurred : Date
  /-- (a)(i)(A) to (C): acquired after the cutoff by the taxpayer or a non-arm's-length person, from an arm's-length
  person who held it as inventory. -/
  inventoryPurchase : Bool := false
  /-- (a)(ii): deemed deducted under 20(1)(a) or 20(16) by 1104(4.1)(b) or (4.11)(b). -/
  deemedDeducted : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- Whether an amount is left out of D (or D.1). -/
def leftOut (k : Incentive) (x : Incurred) : Bool :=
  if Date.before (cutoff k) x.incurred then x.deemedDeducted else !x.inventoryPurchase

def total : List Incurred → Cents
  | [] => 0
  | x :: xs => x.amount + total xs

def leftOutSum (k : Incentive) : List Incurred → Cents
  | [] => 0
  | x :: xs => (if leftOut k x then x.amount else 0) + leftOutSum k xs

/-- What stays in D (or D.1): all of it unless the property qualifies only by 1104(4)(b)(i) (or (4.01)(b)(i)). -/
def inD (k : Incentive) (onlyByFirstCondition : Bool) (xs : List Incurred) : Cents :=
  if onlyByFirstCondition then total xs - leftOutSum k xs else total xs

/-- (b): what goes into F instead, unless the property would have had nothing in F anyway. -/
def toF (k : Incentive) (onlyByFirstCondition nothingInFAnyway : Bool) (xs : List Incurred) : Cents :=
  if onlyByFirstCondition && !nothingInFAnyway then leftOutSum k xs else 0

/-! ## 1100(2.2) to (2.4) -/

structure Transfer where
  /-- (a): acquired in a reorganization where 55(3)(b) would keep 55(2) from a dividend. -/
  butterfly : Bool := false
  /-- (e): from a person not dealing at arm's length with the taxpayer when acquired. -/
  nonArmsLength : Bool := false
  /-- Not at arm's length only because of a 251(5)(b) right. -/
  onlyByRight : Bool := false
  /-- (f): depreciable property of the transferor. -/
  depreciable : Bool := true
  /-- (f): the day from which the transferor owned it continuously until the acquisition. -/
  ownedFrom : Date
  /-- The end of the taxpayer's taxation year in which it acquired the property. -/
  yearEnd : Date
  /-- (g): (2.1) or (2.2) applied to the transferor's own allowance for it. -/
  transferorRolled : Bool := false
  /-- When it became available for use by the taxpayer. -/
  availableOwn : Date
  /-- When it became available for use by the transferor, or by the first transferor in a series of (2.2)
  transfers, without 13(27)(c) and (28)(d). -/
  availableEarlier : Option Date := none
  deriving Repr, DecidableEq, Inhabited

/-- (f): owned from a day at least 364 days before the year end, or from November 12, 1981. -/
def Transfer.ownedLongEnough (t : Transfer) : Bool :=
  t.depreciable && (!Date.before (t.yearEnd.subDays 364) t.ownedFrom || !Date.before ⟨1981, 11, 12⟩ t.ownedFrom)

def Transfer.applies (t : Transfer) : Bool :=
  (t.butterfly || (t.nonArmsLength && !t.onlyByRight)) && (t.ownedLongEnough || t.transferorRolled)

/-- (j)(iv): the earlier of the two times. -/
def Transfer.availableForUse (t : Transfer) : Date :=
  match t.availableEarlier with
  | some e => if Date.before e t.availableOwn then e else t.availableOwn
  | none => t.availableOwn

/-- (h): the property, for 1100(2), with nothing in F when (2.2) applies. -/
def Transfer.property (t : Transfer) (p : Property) : Property :=
  if t.applies then { p with otherCExclusion := true } else p

/-- (2.21): a disposition and reacquisition deemed by the Act, the taxpayer its own transferor. -/
def deemedReacquisition (ownedFrom yearEnd available : Date) : Transfer :=
  { nonArmsLength := true, ownedFrom, yearEnd, availableOwn := available, availableEarlier := some available }

/-- (2.3): what the transferor puts in G for the disposition. -/
def Transfer.transferorG (t : Transfer) (proceeds : Cents) : Cents := if t.applies then 0 else proceeds

/-- (2.4): the class the proceeds go to. -/
def proceedsClass (cls : String) (wouldBe16e : Bool) : String := if cls == "10" && wouldBe16e then "16" else cls

def explain (t : Transfer) : Finding :=
  if t.applies then
    ⟨true, [⟨"The half-year rule does not apply: the property came from a non-arm's-length person or a butterfly, " ++
      "and the transferor owned it long enough.", "ITR 1100(2.2)(h)"⟩,
      ⟨s!"It became available for use on {t.availableForUse}.", "ITR 1100(2.2)(j)(iv)"⟩], []⟩
  else ⟨false, [⟨"The half-year rule applies as usual.", "ITR 1100(2.2)"⟩], []⟩

/-! ## Proofs -/

theorem leftOut_le (k : Incentive) (xs : List Incurred) : leftOutSum k xs ≤ total xs := by
  induction xs with
  | nil => exact Nat.le_refl _
  | cons x xs ih =>
    simp only [leftOutSum, total]
    split
    · exact Nat.add_le_add_left ih _
    · rw [Nat.zero_add]; exact Nat.le_trans ih (Nat.le_add_left _ _)

/-- What leaves D and what enters F never exceed what was incurred. -/
theorem toF_le (k : Incentive) (a b : Bool) (xs : List Incurred) : toF k a b xs ≤ total xs := by
  unfold toF; split
  · exact leftOut_le k xs
  · exact Nat.zero_le _

/-- (2.2)(h): a property (2.2) reaches is never in F. -/
theorem applies_not_in_F (t : Transfer) (f : Facts) (p : Property) (h : t.applies = true) :
    ReacceleratedIncentive.inF f (t.property p) = false := by
  simp [Transfer.property, h, ReacceleratedIncentive.inF]

/-- (2.3): the transferor's G is nil when (2.2) applies. -/
theorem transferor_nil (t : Transfer) (x : Cents) (h : t.applies = true) : t.transferorG x = 0 := by
  simp [Transfer.transferorG, h]

/-- A right under 251(5)(b) alone does not take the property outside the half-year rule. -/
theorem right_alone (t : Transfer) (h1 : t.butterfly = false) (h2 : t.onlyByRight = true) : t.applies = false := by
  simp [Transfer.applies, h1, h2]

/-- Outside the straddle years, A is the factor for the year the taxation year ends in. -/
theorem no_straddle (cls : String) (y : Year) (p : Property) (b d : Cents) (h : aStraddle y = false) :
    aFor cls y p b d = aFactor cls y.ends.year p := by
  simp [aFor, h]

end Canteen.ITA.HalfYearTransfers
