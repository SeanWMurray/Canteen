import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Part XIII exceptions: old foreign trusts, attributed income and employee benefit plans (212(10), (12), (17), (17.1))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-212-10-12-17.txt`):

**212(10)** No Part XIII tax applies under 212(1)(c) to trust income paid to a beneficiary of a trust established before
1949 if all its beneficiaries live in one foreign country and all its income came from residents of that country.
**(12)** No tax applies to an amount paid to a non-resident that is included in a Canadian taxpayer's income under
56(4) or (4.1) or the attribution rules (74.1 to 75). **(17)** Section 212 does not apply to payments from an employee
benefit plan or employee trust. **(17.1)** The exemption for the International Olympic and Paralympic Committees
covered amounts paid from 2006 to 2010 for the 2010 Games, and is spent.

The trust's history, the beneficiaries' residence, the sources of income and the attribution are given.
-/

namespace Canteen.ITA.PartXIIIExceptions

open Canteen

/-- The facts about an amount paid or credited to a non-resident. -/
structure Payment where
  amount : Cents
  /-- Trust income under 212(1)(c) from a trust established before 1949. -/
  pre1949TrustIncome : Bool := false
  /-- All the trust's beneficiaries reside in one foreign country, and all its income came from residents of it. -/
  oneCountry : Bool := false
  /-- Included in a Canadian taxpayer's income under 56(4), (4.1) or 74.1 to 75. -/
  attributed : Bool := false
  /-- Paid from an employee benefit plan or employee trust. -/
  benefitPlan : Bool := false
  deriving Repr, DecidableEq

/-- The exceptions that apply, by citation. -/
def exceptions (p : Payment) : List String :=
  (if p.pre1949TrustIncome && p.oneCountry then ["ITA 212(10)"] else []) ++
  (if p.attributed then ["ITA 212(12)"] else []) ++
  (if p.benefitPlan then ["ITA 212(17)"] else [])

def exempt (p : Payment) : Bool := !(exceptions p).isEmpty

/-- Part XIII tax at the given rate (in percent), unless an exception applies. -/
def tax (p : Payment) (rate : Nat) : Cents := if exempt p then 0 else p.amount * rate / 100

def explain (p : Payment) (rate : Nat) : Finding :=
  let c := formatCents
  ⟨exempt p,
    [⟨if exempt p then s!"Exempt under {String.intercalate ", " (exceptions p)}." else "No exception applies.",
      "ITA 212(10), (12), (17)"⟩,
     ⟨s!"Part XIII tax: {c (tax p rate)}.", "ITA 212(1)"⟩],
    ["the trust's history", "the beneficiaries' residence and the sources of income", "the attribution"]⟩

/-! ## Truths -/

/-- Attributed income is never taxed again under Part XIII. -/
theorem attributed_exempt (p : Payment) (r : Nat) (h : p.attributed = true) : tax p r = 0 := by
  simp [tax, exempt, exceptions, h]

/-- A post-1948 trust's income gets no 212(10) relief. -/
theorem modern_trust (p : Payment) (h : p.pre1949TrustIncome = false) : "ITA 212(10)" ∉ exceptions p := by
  simp [exceptions, h]

/-- `explain` concludes exemption exactly when an exception applies. -/
theorem explain_sound (p : Payment) (r : Nat) : (explain p r).conclusion = exempt p := rfl

end Canteen.ITA.PartXIIIExceptions
