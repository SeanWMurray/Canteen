import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S39.UpstreamLoanCurrency

/-!
# Paragraphs 95(2)(g.04), (g.1), (g.2), (j), (w) and (x): computing a foreign affiliate's income

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-95-2-g.04-g.1-g.2-j-w-x.txt`):

**95(2)(g.04)** When a Canadian corporation (or a partnership of which one is a member), the *borrowing party*, repays
a loan from a foreign affiliate of a *qualifying entity* (39(2.2)), or from a partnership of which such an affiliate is
a member, the creditor's capital gain or loss on the repayment is reduced, never below nil: (i) a loss, for a creditor
affiliate, by A/B, A being the reduction of the borrowing party's gain under 39(2.1)(a) and B the total participating
percentages of the shares on which qualifying entities would include an amount under 91(1) if the loss were a gain and
the affiliates' only income; for a creditor partnership, by A/(B × C), B being the part of the partnership's loss that
goes to members that are foreign affiliates of qualifying entities, C the total participating percentages; (ii) a gain,
the same with A the reduction of the borrowing party's loss under 39(2.1)(b). So the two sides of an upstream loan's
currency movement cancel within the group (`UpstreamLoanCurrency` is the borrowing party's side).

**(g.1)** In computing an affiliate's foreign accrual property income, the 80(1) "commercial debt obligation" refers to
interest deductible in computing FAPI, and 80(3) to (12) and (15), 80.01(5) to (11) and 80.02 to 80.04 are ignored: the
forgiven amount reduces nothing, so all of it is the 80(13) residual and half of it the 80(13) amount (twice which is
A.1 of FAPI). **(g.2)** An affiliate's 86.1(2)(f) election on a foreign spin-off is deemed filed if the one Canadian
taxpayer of which it is a controlled foreign affiliate files it with its return for the year in which the affiliate's
year ends, or, if there are several, all of them jointly elect and each files it.

**(j)** The adjusted cost base to an affiliate of a partnership interest is the prescribed amount (Regulation 5908).

**(w)** An affiliate of a Canadian corporation carrying on an active business in more than one country carries it on
(i) in a country other than Canada only to the extent its profit or loss can reasonably be attributed to a permanent
establishment there, and (ii) in Canada only to the extent its income is subject to Part I tax.

**(x)** A loss from an active business, a non-qualifying business or property is computed by applying the income rules,
with the modifications the circumstances require.

Participating percentages and proportions are in basis points. Divisions round down.
-/

namespace Canteen.ITA.AffiliateComputation

/-! ## The creditor's side of an upstream loan, (g.04) -/

/-- The creditor on the repayment. -/
inductive Creditor where
  /-- (i)(A), (ii)(A): a creditor affiliate, with B, the total participating percentage (basis points). -/
  | affiliate (participatingBp : Nat)
  /-- (i)(B), (ii)(B): a creditor partnership, with B, the share of its gain or loss going to members that are foreign
  affiliates of qualifying entities, and C, the total participating percentage (both basis points). -/
  | partnership (affiliateShareBp participatingBp : Nat)
  deriving Repr, DecidableEq

/-- (g.04): the reduction of the creditor's capital gain or loss (`mirror`), given A, the borrowing party's
39(2.1) reduction: A/B or A/(B × C), at most the gain or loss. -/
def reduction (mirror a : Cents) : Creditor → Cents
  | .affiliate b => if b = 0 then 0 else min mirror (a * 10000 / b)
  | .partnership b c => if b * c = 0 then 0 else min mirror (a * 100000000 / (b * c))

/-- (g.04): the creditor's capital gain or loss after the reduction. -/
def adjusted (mirror a : Cents) (c : Creditor) : Cents := mirror - reduction mirror a c

/-- (g.04) with 39(2.1): the creditor's side, from the borrowing party's repayment and the creditor's total
participating percentage. -/
def creditorSide (r : UpstreamLoanCurrency.Repayment) (c : Creditor) : Cents := adjusted r.mirror r.reduction c

/-! ## Debt forgiveness in FAPI, (g.1) -/

/-- (g.1)(i): an obligation is a commercial debt obligation of the affiliate if interest on it was or would be
deductible in computing its foreign accrual property income. -/
def commercial (interestDeductibleInFapi : Bool) : Bool := interestDeductibleInFapi

/-- (g.1)(ii): the 80(13) amount for an obligation settled: none of the forgiven amount is applied under 80(3) to (12),
nothing is designated or transferred, so it is the whole remaining unapplied portion times 1/2. -/
def forgivenessAmount (forgiven : Cents) (interestDeductibleInFapi : Bool) : Cents :=
  if commercial interestDeductibleInFapi then forgiven / 2 else 0

/-- FAPI A.1: twice the 80(13) amounts (`ForeignAccrualPropertyIncome.Affiliate.forgiveness` is the 80(13) amount). -/
def fapiA1 (forgiven : Cents) (interestDeductibleInFapi : Bool) : Cents :=
  2 * forgivenessAmount forgiven interestDeductibleInFapi

/-! ## Foreign spin-offs, (g.2) -/

/-- (g.2): the Canadian taxpayers of which the affiliate is a controlled foreign affiliate, and whether each filed the
election with its return for the year in which the affiliate's year ends (and, if several, whether they elected jointly
in writing). -/
def electionFiled (filed : List Bool) (jointInWriting : Bool) : Bool :=
  match filed with
  | [] => false
  | [f] => f
  | fs => jointInWriting && fs.all id

/-! ## Where an active business is carried on, (w) -/

/-- (w): a country in which the affiliate carries on the business. -/
structure Country where
  name : String
  canada : Bool
  /-- (i): the profit or loss reasonably attributable to a permanent establishment there (signed). -/
  attributable : Int
  /-- (ii): for Canada, the income from the business subject to Part I tax. -/
  subjectToPartI : Int
  deriving Repr, DecidableEq

/-- (w): the part of the business deemed carried on in the country. -/
def Country.share (c : Country) : Int := if c.canada then c.subjectToPartI else c.attributable

/-- (w): the business is carried on there at all. -/
def Country.carriesOn (c : Country) : Bool := c.share != 0

/-- (w): the countries in which the business is deemed carried on. -/
def carriedOn (cs : List Country) : List String := (cs.filter Country.carriesOn).map (·.name)

/-! ## Losses, (x) -/

/-- (x): the loss is the income computed by the same rules, when negative. -/
def loss (income : Int) : Cents := (-income).toNat

/-- The income, when positive. -/
def income (income : Int) : Cents := income.toNat

def explain (mirror a : Cents) (c : Creditor) : Finding :=
  ⟨true, [⟨s!"The creditor affiliate's {mirror} (cents) on the repayment is reduced by {reduction mirror a c}.",
    "ITA 95(2)(g.04); 39(2.1)"⟩], []⟩

/-! ## Properties -/

/-- (g.04): never below nil: the reduction is at most the creditor's gain or loss. -/
theorem reduction_le (m a : Cents) (c : Creditor) : reduction m a c ≤ m := by
  cases c <;> simp only [reduction] <;> split <;> first | exact Nat.zero_le _ | exact Nat.min_le_left _ _

/-- (g.04): a wholly-owned creditor whose loss equals the borrowing party's reduction: eliminated. -/
theorem wholly_owned (m : Cents) : adjusted m m (.affiliate 10000) = 0 := by
  simp [adjusted, reduction]

/-- (g.1): forgiveness of an obligation that is not commercial for FAPI adds nothing. -/
theorem not_commercial (f : Cents) : fapiA1 f false = 0 := by
  simp [fapiA1, forgivenessAmount, commercial]

/-- (x): an amount is never both income and a loss. -/
theorem income_or_loss (i : Int) : income i = 0 ∨ loss i = 0 := by
  unfold income loss
  rcases Int.le_total i 0 with h | h
  · exact Or.inl (Int.toNat_eq_zero.mpr h)
  · exact Or.inr (Int.toNat_eq_zero.mpr (by omega))

end Canteen.ITA.AffiliateComputation
