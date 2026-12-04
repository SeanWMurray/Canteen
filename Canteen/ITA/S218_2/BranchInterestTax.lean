import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 218.2: the branch interest tax on authorized foreign banks (Part XIII.1)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-218.2.txt`):

**218.2(1)** An authorized foreign bank pays 25% of its taxable interest expense for the year. **(2)** Its taxable interest
expense is 15% of the excess of (a) the interest it deducted under 20.2 in computing its income from its Canadian banking
business over (b) the part of that interest on its liabilities to other persons or partnerships (so: interest notionally
charged on the branch's own capital, which 20.2 allows). **(3)** No tax if, at the end of the year, the bank is resident in
a treaty country that would impose no similar tax on a Canadian bank doing business there. **(4)** For a bank resident in a
treaty country on the last day of the year, the 25% is the rate the treaty sets for this Part, or else the treaty's
maximum rate on interest paid by a Canadian resident to a related resident of that country, or else 25%. **(5)** The
Part I administrative provisions apply.

Residence, the treaty and its rates, and the foreign tax are given; rates are in basis points and the tax is rounded
down. (5) is recorded in the doc only.
-/

namespace Canteen.ITA.BranchInterestTax

/-- The treaty position at the end of the year. -/
structure Treaty where
  /-- (3)(b): the treaty country imposes no similar tax on a Canadian bank there. -/
  noSimilarTax : Bool
  /-- (4)(a): the maximum rate set for this Part, in basis points. -/
  partRate : Option Nat := none
  /-- (4)(b): the maximum rate on related-party interest, in basis points. -/
  relatedInterestRate : Option Nat := none
  deriving Repr, DecidableEq

structure Bank where
  /-- (2)(a): interest deducted under 20.2 for the Canadian banking business. -/
  interest20_2 : Cents
  /-- (2)(b): the part on liabilities to other persons or partnerships. -/
  externalInterest : Cents
  treaty : Option Treaty := none
  deriving Repr, DecidableEq

/-- (2): the taxable interest expense. -/
def Bank.taxableInterestExpense (b : Bank) : Cents := (b.interest20_2 - b.externalInterest) * 15 / 100

/-- (1), (4): the rate, in basis points. -/
def Bank.rateBp (b : Bank) : Nat :=
  match b.treaty with
  | some t => match t.partRate, t.relatedInterestRate with
    | some r, _ => r
    | none, some r => r
    | none, none => 2500
  | none => 2500

/-- (1), (3): the tax. -/
def Bank.tax (b : Bank) : Cents :=
  match b.treaty with
  | some t => if t.noSimilarTax then 0 else b.taxableInterestExpense * b.rateBp / 10000
  | none => b.taxableInterestExpense * b.rateBp / 10000

/-- A branch funded only by outside borrowing pays nothing. -/
theorem external_nil (b : Bank) (h : b.interest20_2 ≤ b.externalInterest) : b.taxableInterestExpense = 0 := by
  unfold Bank.taxableInterestExpense
  rw [Nat.sub_eq_zero_of_le h]

/-- (3): reciprocity exempts. -/
theorem reciprocal_nil (b : Bank) (t : Treaty) (h1 : b.treaty = some t) (h2 : t.noSimilarTax = true) : b.tax = 0 := by
  simp [Bank.tax, h1, h2]

/-- Without a treaty, never more than 25% of the taxable interest expense. -/
theorem no_treaty_25 (b : Bank) (h : b.treaty = none) : b.rateBp = 2500 := by
  simp [Bank.rateBp, h]

def explain (b : Bank) : Finding :=
  ⟨b.tax > 0,
    [⟨s!"Interest deducted under 20.2 less interest on outside liabilities: {b.interest20_2 - b.externalInterest}.",
      "ITA 218.2(2)"⟩,
     ⟨s!"Taxable interest expense (15%): {b.taxableInterestExpense}.", "ITA 218.2(2)"⟩,
     ⟨s!"Rate: {b.rateBp} basis points.", "ITA 218.2(1), (4)"⟩,
     ⟨s!"Branch interest tax: {b.tax}.", "ITA 218.2(1), (3)"⟩], []⟩

end Canteen.ITA.BranchInterestTax
