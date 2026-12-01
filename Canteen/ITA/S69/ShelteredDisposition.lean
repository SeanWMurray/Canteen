import Canteen.Core.Money
import Canteen.Core.Answer
import Canteen.Core.Finding

/-!
# Subsections 69(11) to (13): dispositions below value to use another's deductions or exemption

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-69-11-13.txt`):

**69(11)** Where, as part of a series, a taxpayer disposes of property for less than its fair market value, and one of
the main purposes of the series can reasonably be considered to be to obtain the benefit of (a) a deduction (other than
the capital gains exemption on shares acquired under 85(3) or 98(3)) or an undeducted balance available to a person not
affiliated with the taxpayer before the series began (reading 251.1 without "controlled"), or (b) an exemption from tax
of any person, on a later disposition of the property (or substituted property), and the later disposition occurs, or
arrangements for it are made, within three years, the taxpayer is deemed to have disposed of the property for its fair
market value. **(12)** Assessments may be made at any time to give effect to it. **(13)** On an amalgamation, each
property becoming the new corporation's is deemed disposed of, for this purpose, at its cost amount (nil for resource
property).

The main-purpose test is a fact or a judgment call; the dates are given in days.
-/

namespace Canteen.ITA.ShelteredDisposition

structure Facts where
  /-- The proceeds, and the property's fair market value. -/
  proceeds : Cents
  fairMarketValue : Cents
  /-- (a), (b): one of the main purposes of the series is to obtain another's deduction, balance or exemption on a later
  disposition (the other not affiliated with the taxpayer before the series began). Often a judgment call. -/
  mainPurpose : Answer
  /-- The days from the disposition to the later disposition (or the arrangements for it), if any. -/
  daysToLater : Option Nat
  deriving Repr, Inhabited

/-- 69(11): within three years (taken as 1,095 days, or 1,096 over a February 29). -/
def withinThreeYears (days : Nat) (leap : Bool := false) : Bool := decide (days < if leap then 1096 else 1095)

def applies (f : Facts) : Bool :=
  decide (f.proceeds < f.fairMarketValue) && f.mainPurpose.value && (f.daysToLater.map (withinThreeYears ·)).getD false

/-- 69(11): the proceeds. -/
def deemedProceeds (f : Facts) : Cents := if applies f then f.fairMarketValue else f.proceeds

/-- 69(13): on an amalgamation, the deemed proceeds for testing 69(11): the cost amount (nil for resource property). -/
def amalgamationProceeds (costAmount : Cents) (resource : Bool) : Cents := if resource then 0 else costAmount

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨applies f, [⟨if applies f then s!"Disposed of for {c f.proceeds} in a series to use another's deductions within three years: deemed {c f.fairMarketValue}."
      else s!"Proceeds of {c f.proceeds} stand.", "ITA 69(11)"⟩], f.mainPurpose.judgments⟩

/-! ## Truths -/

/-- 69(11) only ever raises the proceeds to value. -/
theorem deemed_ge (f : Facts) : f.proceeds ≤ deemedProceeds f := by
  unfold deemedProceeds applies; split
  · rename_i h
    simp only [Bool.and_eq_true, decide_eq_true_eq] at h
    exact Nat.le_of_lt h.1.1
  · exact Nat.le_refl _

/-- No later disposition within three years: the proceeds stand. -/
theorem late (f : Facts) (h : f.daysToLater = none) : deemedProceeds f = f.proceeds := by
  simp [deemedProceeds, applies, h]

end Canteen.ITA.ShelteredDisposition
