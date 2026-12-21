import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Trusts: contributions to testamentary trusts, trust income for spousal tests, and what is not a use of a spousal
trust (108(1.1), (3) to (4.1))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-108-1.1-3-4.1.txt`):

**108(1.1)** For the *testamentary trust* definition, a contribution does not include a beneficiary's qualifying
expenditure under 118.04, 118.041 or 122.92, or a payment to a graduated rate estate by another trust that made a joint
104(13.4)(b.1)(iii) election, on account of the deceased's federal or provincial tax for the year of death, not
exceeding the extra tax caused by that election. **(3)** A trust's income, for the income interest definition and
similar tests, is its income computed without the Act; and for the pre-1972 spousal trust definition, 70(6)(b) and
(6.1)(b), 73(1.01)(c) and 104(4)(a), it is that income less capital dividends and capital gains dividends from mutual
fund and investment corporations. **(4)** For those spousal and alter ego tests, no one is treated as using the trust's
income or capital merely because the trust pays death duties or income tax, or because the settlor, the spouse or
common-law partner, a former spouse or partner, or a child lives in a home that is the trust's principal residence.
**(4.1)** Sections 63 and 64 apply from January 1, 2007, but not to monetary contributions made before then.

Accounting income, the dividends, the payments, the taxes and dates (YYYYMMDD) are given.
-/

namespace Canteen.ITA.TrustInterpretation

open Canteen

/-- (1.1): a payment to the trust. -/
inductive Payment where
  /-- A beneficiary's qualifying expenditure under 118.04, 118.041 or 122.92. -/
  | qualifyingExpenditure
  /-- A payment from another trust toward the deceased's year-of-death tax, with the extra tax from the election. -/
  | electionTax (toGraduatedRateEstate jointElection : Bool) (amount extraTax : Cents)
  | other
  deriving Repr, DecidableEq

def isContribution : Payment → Bool
  | .qualifyingExpenditure => false
  | .electionTax gre joint amount extra => !(gre && joint && decide (amount ≤ extra))
  | .other => true

/-- (3): the trust's income for the spousal tests. -/
def spousalTestIncome (accountingIncome capitalDividends capitalGainsDividends : Cents) : Cents :=
  accountingIncome - capitalDividends - capitalGainsDividends

/-- (4): who occupies the home. -/
inductive Occupant where
  | settlor | spouse | formerSpouse | child | other
  deriving Repr, DecidableEq

/-- (4): a use of the trust's income or capital. -/
inductive Use where
  | deathDuties | incomeTax
  | occupiesHome (who : Occupant) (principalResidence : Bool)
  | other
  deriving Repr, DecidableEq

/-- Whether the use counts as someone receiving or using the trust's income or capital. -/
def countsAsUse : Use → Bool
  | .deathDuties | .incomeTax => false
  | .occupiesHome w pr => !(pr && w != .other)
  | .other => true

/-- (4.1): whether 63 and 64 apply to a monetary contribution. -/
def sections63And64Apply (contributionDate : Nat) : Bool := decide (20070101 ≤ contributionDate)

def explain (u : Use) : Finding :=
  ⟨countsAsUse u,
    [⟨match u with
        | .deathDuties => "The trust paid death duties."
        | .incomeTax => "The trust paid income tax."
        | .occupiesHome w pr => s!"{repr w} lives in a home of the trust; principal residence: {pr}."
        | .other => "Another use of the trust's income or capital.", "ITA 108(4)"⟩],
    ["the payment or use"]⟩

/-! ## Truths -/

/-- Spousal test income never exceeds accounting income. -/
theorem income_le (a c g : Cents) : spousalTestIncome a c g ≤ a := by
  unfold spousalTestIncome
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- A child living in the trust's principal residence does not taint a spousal trust. -/
theorem child_home : countsAsUse (.occupiesHome .child true) = false := rfl

/-- An election tax payment above the extra tax is a contribution. -/
theorem excess_payment (a e : Cents) (h : e < a) : isContribution (.electionTax true true a e) = true := by
  simp [isContribution, Nat.not_le.mpr h]

/-- `explain` concludes use exactly when it counts. -/
theorem explain_sound (u : Use) : (explain u).conclusion = countsAsUse u := rfl

end Canteen.ITA.TrustInterpretation
