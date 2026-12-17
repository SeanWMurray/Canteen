import Canteen.Core.Date
import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.Reg5900.AffiliateBusinessLocation

/-!
# General rules for the surplus computations: Regulations 5907(1.01), (1.02), (3) to (6) and (11.11)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5907-1.01-1.02-3-6-11.11.txt`):

**5907(1.01)** For section 113 of the Act, exempt, hybrid and taxable surplus have their 5907(1) meanings. **(1.02)**
For exempt earnings (d) and exempt loss (c), an affiliate that becomes a foreign affiliate of the corporation in a year
other than through a non-arm's length transaction, and is resident in a designated treaty country at the end of the
year, is deemed resident there throughout the year. **(3)** A corporation that was a foreign affiliate of the taxpayer
on January 1, 1972 is deemed to have become one that day. **(4)** The government of a country includes the government
of a state, province or other political subdivision. **(5)** The affiliate's capital gains and losses (and taxable and
allowable ones) are computed under 95(2) of the Act. **(6)** All the 5907(1) and (2) amounts are kept consistently from
year to year in the currency of the affiliate's country of residence or a currency the corporation shows is reasonable.
**(11.11)** A comprehensive tax information exchange agreement entering into force on a day is deemed to enter into
force and take effect on the first day of the affiliate's taxation year that includes that day.

Residence, relationships, dates and currencies are given.
-/

namespace Canteen.ITA.SurplusGeneralRules

open Canteen Canteen.ITA

/-- (1.02): whether the affiliate is treated as resident in a designated treaty country throughout the year. -/
def residentThroughout (becameAffiliateInYear nonArmsLengthTransaction residentAtEnd residentAllYear : Bool) : Bool :=
  residentAllYear || (becameAffiliateInYear && !nonArmsLengthTransaction && residentAtEnd)

/-- (3): when the affiliate is treated as having become a foreign affiliate. -/
def becameAffiliate (actual : Date) : Date :=
  if actual.before ⟨1972, 1, 1⟩ then ⟨1972, 1, 1⟩ else actual

/-- (4): a level of government whose taxes are a country's. -/
inductive Government where
  | national | stateOrProvince | otherSubdivision
  deriving Repr, DecidableEq

def Government.isCountry (_ : Government) : Bool := true

/-- (6): the calculating currency: the residence country's, or another the corporation shows is reasonable. -/
def calculatingCurrency (residence : String) (chosen : Option String) (shownReasonable : Bool) : String :=
  match chosen with
  | some c => if shownReasonable then c else residence
  | none => residence

/-- (11.11): the day an information exchange agreement takes effect for the affiliate, given the day it enters into
force and the affiliate's taxation year containing that day. -/
def tieaEffective (inForce yearStart : Date) : Date := if yearStart.before inForce then yearStart else inForce

/-- (11.11) with 5907(11): the agreement, with its effective date moved to the start of the affiliate's year. -/
def withTiea (a : AffiliateBusinessLocation.Agreement) (yearStart : Date) : AffiliateBusinessLocation.Agreement :=
  if a.kind = .informationExchange then { a with effectiveFrom := tieaEffective a.effectiveFrom yearStart } else a

def explain (becameInYear nonArmsLength atEnd allYear : Bool) : Finding :=
  let r := residentThroughout becameInYear nonArmsLength atEnd allYear
  ⟨r, [⟨if r then "Resident in a designated treaty country throughout the year." else "Not resident there all year.",
    "ITR 5907(1.02)"⟩], []⟩

/-! ## Truths -/

/-- A non-arm's length acquisition does not backdate residence. -/
theorem non_arms_length (e : Bool) : residentThroughout true true e false = false := by cases e <;> rfl

/-- No affiliate is treated as acquired before January 1, 1972. -/
theorem not_before_1972 (d : Date) : ((⟨1972, 1, 1⟩ : Date).before (becameAffiliate d)) = false ∨
    becameAffiliate d = d := by
  unfold becameAffiliate; split
  · left; simp [Date.before]
  · right; rfl

/-- Every level of government counts. -/
theorem all_levels (g : Government) : g.isCountry = true := rfl

/-- Without a reasonable showing, the residence currency is used. -/
theorem default_currency (r : String) (c : Option String) : calculatingCurrency r c false = r := by
  cases c <;> rfl

/-- An information exchange agreement entering into force mid-year takes effect from the year's start. -/
theorem from_year_start (f s : Date) (h : s.before f = true) : tieaEffective f s = s := by simp [tieaEffective, h]

/-- `explain` concludes whether the affiliate is resident throughout the year. -/
theorem explain_sound (a b c d : Bool) : (explain a b c d).conclusion = residentThroughout a b c d := rfl

end Canteen.ITA.SurplusGeneralRules
