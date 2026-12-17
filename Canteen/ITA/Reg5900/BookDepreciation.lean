import Canteen.Core.Date
import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.Reg5900.AffiliateEarnings

/-!
# Electing book depreciation in a treaty affiliate's earnings: Regulations 5907(2.1) to (2.4) and (2.6)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5907-2.1-2.6.txt`):

**5907(2.1)** For a foreign affiliate resident in a designated treaty country, computing its earnings from an active
business carried on in Canada or a designated treaty country, where the Canadian corporation and every non-arm's length
Canadian corporation of which it is a foreign affiliate have elected for the business for the year or an earlier year:
(a) add to the earnings amount as adjusted under 5907(2) (the *adjusted earnings amount*) the excess, for each capital
or foreign resource property, of what was deducted for its cost in that amount over what was deducted for it in the
affiliate's financial statements under the law of its country of residence; (b) deduct the excess of the
financial-statement amount over the amount deducted in the adjusted earnings amount; (c) on a disposition of the
property in the year, add back the amounts deducted under (b) and (2.2)(b) for it in earlier years and deduct the
amounts added under (a) and (2.2)(a); and (d) a property passing to a new corporation on a merger is disposed of in the
affiliate's last year before the merger.

**(2.2)** If the elected year is not the affiliate's first year carrying on the business as a foreign affiliate of the
corporation (or of a non-arm's length Canadian corporation), the amounts (2.1)(a), (b) and (c) would have produced for
those earlier years, had the election been made for the first such year, are added and deducted in the elected year.

**(2.3)** If the affiliate later becomes a foreign affiliate of a non-arm's length Canadian corporation, that corporation
is deemed to have made the election for the years ending after that time; **(2.4)** a corporation formed on a section
87 merger with the electing corporation, or one that acquired the affiliate's shares from it with a section 85
election, is such a corporation. **(2.6)** The election is made by filing a description of the business and a signed
statement for each corporation by the later of June 30, 1986 and the earliest Part I filing-due date of any of the
corporations for its year following the year in which the affiliate's year ends.

Each property's deductions under the earnings computation and in the financial statements, by year, are given.
-/

namespace Canteen.ITA.BookDepreciation

open Canteen Canteen.ITA

/-- One capital or foreign resource property's deductions for a year. -/
structure Deductions where
  /-- Deducted for its cost in the adjusted earnings amount. -/
  inEarnings : Cents
  /-- Deducted for its cost in the affiliate's financial statements under its residence country's law. -/
  inStatements : Cents
  deriving Repr, DecidableEq

/-- (2.1)(a) less (2.1)(b): the year's net adjustment for the property. -/
def Deductions.net (d : Deductions) : Int := (d.inEarnings : Int) - d.inStatements

/-- A property's history, with the earlier years before the elected year. -/
structure Property where
  /-- The elected year's deductions. -/
  current : Deductions
  /-- Earlier years since the affiliate first carried on the business as a foreign affiliate of the group: the
  adjustments already made under (2.1) (if elected then), or that (2.2) catches up. -/
  earlier : List Deductions := []
  /-- (2.1)(c), (d): disposed of in the year (including passing to a new corporation on a merger). -/
  disposed : Bool := false
  deriving Repr, DecidableEq

/-- The adjustments of the earlier years. -/
def Property.earlierNet (p : Property) : Int := (p.earlier.map Deductions.net).sum

/-- (2.1)(a) to (c) and (2.2) for the year: the year's own adjustment, the late election's catch-up of the earlier
years, and on a disposition the reversal of the earlier years' adjustments. -/
def Property.adjustment (p : Property) (lateElection : Bool) : Int :=
  p.current.net + (if lateElection then p.earlierNet else 0) - (if p.disposed then p.earlierNet else 0)

/-- The elected earnings: the adjusted earnings amount (5907(1), (2)) plus the (2.1) and (2.2) adjustments. -/
def earnings (y : AffiliateEarnings.Year) (ps : List Property) (lateElection : Bool := false) : Int :=
  y.earnings + (ps.map (Property.adjustment · lateElection)).sum

/-- (2.3), (2.4): a later Canadian holder is deemed to have elected. -/
inductive Successor where
  | nonArmsLength | amalgamated | section85Transferee | armsLength
  deriving Repr, DecidableEq

def Successor.deemedElected : Successor → Bool
  | .armsLength => false
  | _ => true

/-- (2.6): the filing deadline, given the earliest Part I filing-due date for the following year. -/
def deadline (earliestFollowingDue : Date) : Date :=
  if (⟨1986, 6, 30⟩ : Date).before earliestFollowingDue then earliestFollowingDue else ⟨1986, 6, 30⟩

def explain (y : AffiliateEarnings.Year) (ps : List Property) (late : Bool) : Finding :=
  ⟨decide (earnings y ps late ≠ y.earnings), [
    ⟨s!"Book depreciation election: earnings {earnings y ps late} instead of {y.earnings}.", "ITR 5907(2.1), (2.2)"⟩],
    []⟩

/-! ## Truths -/

/-- A property whose deductions agree changes nothing. -/
theorem agree (c : Cents) : (Deductions.net ⟨c, c⟩) = 0 := by simp [Deductions.net]

/-- On a disposal the earlier years' adjustments are reversed: with a timely election, all that remains over the
property's life is the disposal year's own adjustment. -/
theorem reverses (p : Property) (h : p.disposed = true) : p.earlierNet + p.adjustment false = p.current.net := by
  simp [Property.adjustment, h]; omega

/-- A late election catches up exactly what earlier years would have produced. -/
theorem catches_up (p : Property) (h : p.disposed = false) :
    p.adjustment true = p.current.net + p.earlierNet := by
  simp [Property.adjustment, h]

/-- A late election on a property disposed of in the elected year: the catch-up and the reversal cancel. -/
theorem late_disposed (p : Property) (h : p.disposed = true) : p.adjustment true = p.current.net := by
  simp [Property.adjustment, h]

/-- With no properties, the election changes nothing. -/
theorem none_neutral (y : AffiliateEarnings.Year) (b : Bool) : earnings y [] b = y.earnings := by
  simp [earnings]

/-- An arm's length purchaser is not deemed to have elected. -/
theorem arms_length : Successor.armsLength.deemedElected = false := rfl

/-- `explain` concludes whether the election changes the earnings. -/
theorem explain_sound (y : AffiliateEarnings.Year) (ps : List Property) (b : Bool) :
    (explain y ps b).conclusion = decide (earnings y ps b ≠ y.earnings) := rfl

end Canteen.ITA.BookDepreciation
