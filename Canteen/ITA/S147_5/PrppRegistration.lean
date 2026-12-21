import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Pooled registered pension plans: registration, revocable plans and revocation (147.5(2) to (7), (9), (24) to (28))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-147.5-registration.txt`):

**147.5(2)** The Minister registers a pooled pension plan only on the administrator's application and only if (a) its
primary purpose is to invest contributions for members' retirement income; (b) each member has a single separate
account; (c) benefits depend only on the account; (d) earnings are allocated reasonably at least annually; (e) the
holding arrangement is acceptable; (f) rights cannot be assigned, except on a family breakdown, by an estate or by a
qualifying survivor's surrender; (g) everything vests immediately; (h) amounts can be paid to reduce Part X.1 tax; (i)
amounts payable after death are paid as soon as practicable; (j) there is no reason to expect it to become revocable;
and (k) prescribed conditions are met. **(3)** A PRPP becomes revocable when (a) a contribution is made by anyone other
than a member, an employer or a permitted transfer; (b) a member's contribution is made after the year the member turns
71; (c) an employer contributes more than the RRSP dollar limit for a member in a year without the member's direction;
(d) a distribution is made other than a permitted benefit or return of contributions; (e) it holds a restricted
investment the administrator knew or ought to have known of, or (for a designated plan) a participating employer's
shares or debt; (f) a member's right depends on such property; (g) the administrator borrows; or (h) a prescribed
condition is breached. **(4)** It becomes revocable at the start of a year whose distributions from an account fall
short of the RRIF-style minimum for money purchase accounts. **(5)** The permitted benefits are money purchase style
payments and a single amount. **(6)**, **(7)** The Minister may impose conditions, and accepts an amendment only on
application and if the plan as amended still meets (2). **(9)** The administrator must act as a prudent trustee to avoid
revocation. **(24)** The Minister may give a notice of intent to revoke if the plan fails (2), is not administered as
registered, becomes revocable, breaches a condition under (6), or loses its PRPP Act registration; **(25)** the
effective date may not precede the earliest such event. **(26)**, **(27)** More than 30 days after mailing it, the
Minister may revoke, effective no earlier than the date in the notice of intent, unless the Federal Court of Appeal
orders otherwise. **(28)** The administrator may ask for revocation, effective no earlier than the date it asks for.

The terms of the plan, its contributions, distributions and holdings, and the dates (as day numbers) are given.
-/

namespace Canteen.ITA.PrppRegistration

open Canteen

/-- The plan's terms, as given. -/
structure Terms where
  appliedInPrescribedManner : Bool
  retirementPurpose : Bool
  separateAccounts : Bool
  accountBasedBenefits : Bool
  earningsAllocatedAnnually : Bool
  holdingAcceptable : Bool
  nonAssignable : Bool
  vestsImmediately : Bool
  permitsPartX1Refunds : Bool
  deathPaymentsPrompt : Bool
  noExpectedRevocation : Bool
  meetsPrescribed : Bool
  deriving Repr, DecidableEq

def registrationConditions (t : Terms) : List (Bool × String) :=
  [(t.appliedInPrescribedManner, "ITA 147.5(2)"),
   (t.retirementPurpose, "ITA 147.5(2)(a)"),
   (t.separateAccounts, "ITA 147.5(2)(b)"),
   (t.accountBasedBenefits, "ITA 147.5(2)(c)"),
   (t.earningsAllocatedAnnually, "ITA 147.5(2)(d)"),
   (t.holdingAcceptable, "ITA 147.5(2)(e)"),
   (t.nonAssignable, "ITA 147.5(2)(f)"),
   (t.vestsImmediately, "ITA 147.5(2)(g)"),
   (t.permitsPartX1Refunds, "ITA 147.5(2)(h)"),
   (t.deathPaymentsPrompt, "ITA 147.5(2)(i)"),
   (t.noExpectedRevocation, "ITA 147.5(2)(j)"),
   (t.meetsPrescribed, "ITA 147.5(2)(k)")]

def registrable (t : Terms) : Bool := (registrationConditions t).all Prod.fst

/-- An amendment is accepted only on application and if the amended plan meets (2). -/
def amendmentAccepted (applied : Bool) (amended : Terms) : Bool := applied && registrable amended

/-- Who made, or where a contribution came from. -/
inductive Source where
  | member
  | employer
  | permittedTransfer
  | other
  deriving Repr, DecidableEq

/-- A year's events for one member's account. -/
structure Year where
  contributions : List Source
  /-- Member contributions (other than transfers) after the year the member turned 71. -/
  memberContributionAfter71 : Bool
  employerContributions : Cents
  rrspDollarLimit : Cents
  memberDirected : Bool
  improperDistribution : Bool
  knownRestrictedInvestment : Bool
  /-- For a designated pooled pension plan: holds a participating employer's (or non-arm's-length person's) shares,
      debt or interests. -/
  designatedEmployerHolding : Bool
  rightLinkedToSuchProperty : Bool
  borrowed : Bool
  prescribedBreach : Bool
  distributed : Cents
  minimumAmount : Cents
  deriving Repr, DecidableEq

/-- The 147.5(3) and (4) events that make the plan revocable, by citation. -/
def revocableEvents (y : Year) : List String :=
  (if y.contributions.contains .other then ["ITA 147.5(3)(a)"] else []) ++
  (if y.memberContributionAfter71 then ["ITA 147.5(3)(b)"] else []) ++
  (if y.employerContributions > y.rrspDollarLimit && !y.memberDirected then ["ITA 147.5(3)(c)"] else []) ++
  (if y.improperDistribution then ["ITA 147.5(3)(d)"] else []) ++
  (if y.knownRestrictedInvestment || y.designatedEmployerHolding then ["ITA 147.5(3)(e)"] else []) ++
  (if y.rightLinkedToSuchProperty then ["ITA 147.5(3)(f)"] else []) ++
  (if y.borrowed then ["ITA 147.5(3)(g)"] else []) ++
  (if y.prescribedBreach then ["ITA 147.5(3)(h)"] else []) ++
  (if y.distributed < y.minimumAmount then ["ITA 147.5(4)"] else [])

def revocable (y : Year) : Bool := !(revocableEvents y).isEmpty

/-- Ministerial revocation: the notice of intent's date is no earlier than the earliest event, the notice of revocation
    is given more than 30 days after the notice of intent was mailed, and revocation takes effect no earlier than the
    notice of intent's date. -/
def revocationValid (earliestEvent intentEffective intentMailed revocationGiven revocationEffective : Nat) : Bool :=
  decide (earliestEvent ≤ intentEffective) && decide (intentMailed + 30 < revocationGiven) &&
    decide (intentEffective ≤ revocationEffective)

/-- Revocation at the administrator's request takes effect no earlier than the date requested. -/
def requestedRevocationValid (requested effective : Nat) : Bool := decide (requested ≤ effective)

def explain (t : Terms) : Finding :=
  ⟨registrable t,
    (registrationConditions t).map (fun c =>
      ⟨if c.1 then "The plan meets this condition." else "The plan fails this condition.", c.2⟩),
    ["the terms of the plan"]⟩

/-! ## Truths -/

/-- A registrable plan vests everything immediately. -/
theorem registrable_vests (t : Terms) (h : registrable t = true) : t.vestsImmediately = true := by
  simp [registrable, registrationConditions] at h
  exact h.2.2.2.2.2.2.2.1

/-- An employer contribution within the RRSP dollar limit never triggers (3)(c). -/
theorem within_limit (y : Year) (h : y.employerContributions ≤ y.rrspDollarLimit) :
    "ITA 147.5(3)(c)" ∉ revocableEvents y := by
  have hn : ¬ y.employerContributions > y.rrspDollarLimit := Nat.not_lt.mpr h
  simp [revocableEvents, hn]

/-- A notice of revocation given within 30 days of mailing the notice of intent is not valid. -/
theorem too_soon (e i m g r : Nat) (h : g ≤ m + 30) : revocationValid e i m g r = false := by
  have hn : ¬ m + 30 < g := Nat.not_lt.mpr h
  simp [revocationValid, hn]

/-- `explain` concludes registrable exactly when the plan is. -/
theorem explain_sound (t : Terms) : (explain t).conclusion = registrable t := rfl

end Canteen.ITA.PrppRegistration
