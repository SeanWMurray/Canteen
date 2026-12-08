import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The general rate income pool: foreign affiliate dividends, and the grind for losses carried back: 89(1) "general
# rate income pool" E (b), B

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-89-1-grip-e-b.txt`):

**89(1) "general rate income pool"** A − B, A being C + D + E + F − G before taking into account the specified future
tax consequences for the year. **E (b)(i)** A CCPC adds (A) each 113(1)(a) deduction for a foreign affiliate dividend
less the non-business-income tax paid on it, and (B) if it elected under 93.4(3) for the year, the 113(1)(b) and (c)
deductions on the high relevant tax factor amount less the 113(1)(c)(i)(A) amount on it. **(b)(ii)** A deposit
insurance corporation adds the 113(1)(a), (a.1), (b) and (c) amounts, less the corresponding taxes. **B** is H × (I −
J): H the general rate factor (72% for years after 2011), I the full rate taxable incomes of the three preceding years
without the specified future tax consequences arising in this year (losses carried back from it), J those incomes with
them.

The deductions, taxes and incomes are given; B is rounded down to the cent. The other parts of A are in
`GeneralRateIncomePool`, F in `GripAdditions`.
-/

namespace Canteen.ITA.GripRemnants

open Canteen

structure AffiliateDividend where
  /-- The 113(1)(a) deduction. -/
  exemptSurplusDeduction : Cents
  /-- The non-business-income tax paid to a foreign country on the dividend (126(7)). -/
  nonBusinessIncomeTax : Cents := 0
  /-- Under a 93.4(3) election, the 113(1)(b) and (c) deductions on the high relevant tax factor amount. -/
  highRtfDeductions : Cents := 0
  /-- The 113(1)(c)(i)(A) amount on the high relevant tax factor amount. -/
  highRtfReduction : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- E (b)(i) for one dividend. -/
def AffiliateDividend.addition (d : AffiliateDividend) (elected93_4_3 : Bool) : Cents :=
  (d.exemptSurplusDeduction - d.nonBusinessIncomeTax) +
    (if elected93_4_3 then d.highRtfDeductions - d.highRtfReduction else 0)

/-- E (b)(i): the total for the year. -/
def foreignAddition (ds : List AffiliateDividend) (elected93_4_3 : Bool) : Cents :=
  (ds.map (·.addition elected93_4_3)).sum

/-- The general rate factor for a year after 2011, as a percentage. -/
def generalRateFactorPercent : Nat := 72

/-- B: H × (I − J). -/
def carrybackGrind (withoutCarryback withCarryback : Cents) : Cents :=
  (withoutCarryback - withCarryback) * generalRateFactorPercent / 100

/-- A − B, A positive or negative. -/
def grip (a : Int) (b : Cents) : Int := a - b

theorem grind_le (i j : Cents) : carrybackGrind i j ≤ i - j :=
  Nat.div_le_of_le_mul (by rw [Nat.mul_comm 100 (i - j)]; exact Nat.mul_le_mul_left _ (by decide))

theorem no_election (d : AffiliateDividend) : d.addition false = d.exemptSurplusDeduction - d.nonBusinessIncomeTax := by
  simp [AffiliateDividend.addition]

def explain (i j : Cents) : Finding :=
  ⟨decide (0 < carrybackGrind i j),
    [⟨s!"Losses carried back grind the pool by {formatCents (carrybackGrind i j)}.",
      "ITA 89(1) \"general rate income pool\" B"⟩], []⟩

end Canteen.ITA.GripRemnants
