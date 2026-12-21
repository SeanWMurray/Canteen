import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Advanced life deferred annuities (146.5)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-146.5.txt`):

**146.5(1)** An *advanced life deferred annuity* is a contract (a) issued by a licensed annuities provider, (b) stated
to be intended to qualify, (c) whose periodic payments begin by the end of the year the annuitant turns 85 and are paid
for life (or joint lives with a spouse), (d) in equal amounts, or amounts varying only with the Consumer Price Index,
increases of up to 2% a year, or a reduction on a death; (e) a surviving spouse's payments begin no later than the
annuitant's would have, adjusted actuarially if earlier; (f) any death benefit is paid as soon as practicable and does
not exceed the amounts transferred in less the annuity payments made; (g) the premium may be refunded to reduce Part XI
tax, to the annuitant or directly to an RRSP, RRIF, PRPP or money purchase RPP; (h) a spouse's commutation does not
exceed the present value of the payments it replaces; (i) no right can be assigned or surrendered; and (j) no other
payment is provided. **(2)** Payments received, other than death benefits and refunds, are income. **(3)** A death
benefit is income of the recipient if a spouse or a financially dependent child or grandchild, otherwise of the deceased
for the year of death. **(4)** A refund paid to the annuitant is income; **(5)** one transferred directly to a plan is
neither income nor deductible. **(6)** A death benefit paid to the estate can be designated as received by such a
beneficiary of the estate. **(7)** An amendment that disqualifies the contract deems the annuitant to receive, and
reacquire at, its fair market value.

The contract's terms, payments, transfers, relationships and fair market values are given.
-/

namespace Canteen.ITA.AdvancedLifeAnnuity

open Canteen

inductive Indexing where
  | level
  | cpi
  /-- A fixed rate, in basis points a year. -/
  | fixed (bp : Nat)
  deriving Repr, DecidableEq

structure Contract where
  licensedIssuer : Bool
  statedIntent : Bool
  /-- The age by the end of whose year payments begin. -/
  startAge : Nat
  lifeOrJointLives : Bool
  indexing : Indexing
  spouseStartsNoLater : Bool
  deathBenefitLimited : Bool
  refundsOnlyForPartXI : Bool
  commutationAtPresentValue : Bool
  nonAssignable : Bool
  noOtherPayments : Bool
  deriving Repr, DecidableEq

def conditions (c : Contract) : List (Bool × String) :=
  [(c.licensedIssuer, "ITA 146.5(1) advanced life deferred annuity (a)"),
   (c.statedIntent, "ITA 146.5(1) advanced life deferred annuity (b)"),
   (decide (c.startAge ≤ 85) && c.lifeOrJointLives, "ITA 146.5(1) advanced life deferred annuity (c)"),
   (match c.indexing with
    | .level | .cpi => true
    | .fixed bp => decide (bp ≤ 200), "ITA 146.5(1) advanced life deferred annuity (d)"),
   (c.spouseStartsNoLater, "ITA 146.5(1) advanced life deferred annuity (e)"),
   (c.deathBenefitLimited, "ITA 146.5(1) advanced life deferred annuity (f)"),
   (c.refundsOnlyForPartXI, "ITA 146.5(1) advanced life deferred annuity (g)"),
   (c.commutationAtPresentValue, "ITA 146.5(1) advanced life deferred annuity (h)"),
   (c.nonAssignable, "ITA 146.5(1) advanced life deferred annuity (i)"),
   (c.noOtherPayments, "ITA 146.5(1) advanced life deferred annuity (j)")]

def qualifies (c : Contract) : Bool := (conditions c).all Prod.fst

/-- (f)(ii): the most a death benefit may be. -/
def maxDeathBenefit (transferred paid : Cents) : Cents := transferred - paid

inductive Recipient where
  | spouse
  | dependentChild
  | other
  deriving Repr, DecidableEq

/-- (3), (6): whether a death benefit is taxed to the person entitled to it (true) or to the deceased (false). A
    benefit paid to the estate counts as received by a spouse or dependent child beneficiary only if jointly
    designated. -/
def deathBenefitToRecipient (r : Recipient) (paidToEstate designated : Bool) : Bool :=
  match r with
  | .spouse | .dependentChild => !paidToEstate || designated
  | .other => false

/-- (4), (5): a refund is income only if paid to the annuitant rather than transferred to a plan. -/
def refundIncome (amount : Cents) (transferredToPlan : Bool) : Cents := if transferredToPlan then 0 else amount

/-- (7): the amount deemed received when an amendment disqualifies the contract. -/
def amendmentInclusion (before after : Contract) (fmv : Cents) : Cents :=
  if qualifies before && !qualifies after then fmv else 0

def explain (c : Contract) : Finding :=
  ⟨qualifies c,
    (conditions c).map (fun x => ⟨if x.1 then "The contract meets this condition." else "The contract fails it.",
      x.2⟩),
    ["the contract's terms"]⟩

/-! ## Truths -/

/-- A qualifying contract starts payments by 85. -/
theorem starts_by_85 (c : Contract) (h : qualifies c = true) : c.startAge ≤ 85 := by
  simp [qualifies, conditions] at h
  exact h.2.2.1.1

/-- The death benefit never exceeds what was transferred in. -/
theorem death_benefit_le (t p : Cents) : maxDeathBenefit t p ≤ t := Nat.sub_le _ _

/-- A refund transferred to a plan is never income. -/
theorem transfer_not_income (a : Cents) : refundIncome a true = 0 := rfl

/-- A death benefit for anyone but a spouse or dependent child is taxed to the deceased. -/
theorem other_to_deceased (e d : Bool) : deathBenefitToRecipient .other e d = false := rfl

/-- An amendment to a contract that already failed triggers nothing. -/
theorem no_double (b a : Contract) (v : Cents) (h : qualifies b = false) : amendmentInclusion b a v = 0 := by
  simp [amendmentInclusion, h]

/-- `explain` concludes the contract qualifies exactly when it does. -/
theorem explain_sound (c : Contract) : (explain c).conclusion = qualifies c := rfl

end Canteen.ITA.AdvancedLifeAnnuity
