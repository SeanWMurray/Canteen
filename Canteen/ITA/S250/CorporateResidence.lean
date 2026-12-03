import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 250(4), (5) and (5.1): where a corporation is resident

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-250-4-5.1.txt`):

**250(4)** A corporation is deemed resident in Canada throughout a year if (a) incorporated in Canada after April 26,
1965, or (c) incorporated in Canada before April 27, 1965 and, at any time in the year or an earlier year ending after
April 26, 1965, resident in Canada or carrying on business here ((b), for certain pre-1959 foreign business
corporations, the same from 1972). Otherwise, at common law, a corporation is resident where its central management and
control is exercised.

**250(5)** A person who would be resident in Canada but is, under a tax treaty, resident in the other country and not in
Canada is deemed not resident in Canada.

**250(5.1)** A corporation granted articles of continuance in a jurisdiction is deemed incorporated there, and not
elsewhere, from then until any later continuance: for 250(4), as incorporated there at the time of continuance.

Dates are numbers in the form yyyymmdd.
-/

namespace Canteen.ITA.CorporateResidence

structure Corporation where
  /-- The original incorporation: its date, and whether in Canada. -/
  incorporated : Nat
  inCanada : Bool
  /-- 250(5.1): continuances, in order: (date, into Canada). -/
  continuances : List (Nat × Bool) := []
  /-- 250(4)(b): a pre-1959 foreign business corporation of 250(4)(b)(i) to (iv). -/
  foreignBusiness : Bool := false
  /-- 250(4)(b), (c): resident in Canada or carrying on business here at some time in the year or an earlier year
  ending after April 26, 1965 (after 1971 for (b)). -/
  connected : Bool := false
  /-- Common law: central management and control exercised in Canada at the time. -/
  centralManagement : Bool := false
  /-- 250(5): resident in the other country and not in Canada under a tax treaty (the tie-breaker's result). -/
  treatyElsewhere : Bool := false
  deriving Repr

/-- 250(5.1): where, and since when, the corporation is deemed incorporated at a time. -/
def incorporation (c : Corporation) (time : Nat) : Nat × Bool :=
  c.continuances.foldl (fun acc (d, here) => if d ≤ time then (d, here) else acc) (c.incorporated, c.inCanada)

/-- 250(4): deemed resident throughout the year containing `time`. -/
def deemedResident (c : Corporation) (time : Nat) : Bool :=
  let (date, here) := incorporation c time
  here && (decide (date > 19650426) || (c.foreignBusiness || decide (date < 19650427)) && c.connected)

/-- Resident in Canada at a time: deemed by 250(4) or at common law, unless 250(5) deems otherwise. -/
def resident (c : Corporation) (time : Nat) : Bool :=
  (deemedResident c time || c.centralManagement) && !c.treatyElsewhere

/-- The corporation ceases to be resident between two times: 128.1(4) applies. -/
def emigrates (c : Corporation) (before after : Nat) : Bool := resident c before && !resident c after

/-! ## Results -/

/-- Incorporated in Canada after April 26, 1965 and never continued: resident wherever it is managed, unless a treaty
says otherwise. -/
theorem canadian (c : Corporation) (t : Nat) (h1 : c.inCanada = true) (h2 : c.incorporated > 19650426)
    (hc : c.continuances = []) (ht : c.treatyElsewhere = false) : resident c t = true := by
  simp [resident, deemedResident, incorporation, hc, h1, h2, ht]

/-- 250(5) overrides everything. -/
theorem treaty (c : Corporation) (t : Nat) (h : c.treatyElsewhere = true) : resident c t = false := by
  simp [resident, h]

/-- A corporation managed abroad and continued out of Canada is not resident from the continuance. -/
theorem continued_out (c : Corporation) (d t : Nat) (hcont : c.continuances = [(d, false)])
    (hd : d ≤ t) (hm : c.centralManagement = false) : resident c t = false := by
  simp [resident, deemedResident, incorporation, hcont, hd, hm]

/-- A foreign corporation continued into Canada (after 1965) is resident from the continuance, wherever managed. -/
theorem continued_in (c : Corporation) (d t : Nat) (hcont : c.continuances = [(d, true)]) (hd : d ≤ t)
    (hdate : d > 19650426) (ht : c.treatyElsewhere = false) : resident c t = true := by
  simp [resident, deemedResident, incorporation, hcont, hd, hdate, ht]

def explain (c : Corporation) (t : Nat) : Finding :=
  ⟨resident c t, [⟨if resident c t then "Resident in Canada." else "Not resident in Canada.",
    "ITA 250(4), (5), (5.1)"⟩], []⟩

end Canteen.ITA.CorporateResidence
