import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer

/-!
# Labour requirements and partnership allocations for the clean economy credits: 127.46 and 127.47

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.46-127.47.txt`):

**127.46(1)** The *reduced tax credit rate* is the regular rate less 10 points. **(2)** A claimant gets the regular
rate only by electing to meet (3) and (5). **(3)** *Prevailing wage requirements*: each covered worker at a designated
work site is paid under, or at least the wages and benefits of, the closest eligible collective agreement; the
claimant attests and posts notice. **(4)** An expired agreement's amounts are indexed under 117.1. **(5)**
*Apprenticeship requirements*: reasonable efforts so that registered Red Seal apprentices work at least 10% of Red Seal
workers' hours, or (b) the highest share a law or collective agreement allows. **(16)** Posting job advertisements every
four months, contacting a union and a school, and considering applications deems the hours met.

**(6)** Electing but underpaying a covered worker adds $20 to tax for each day; **(7)** apprentices short of the
required hours add $50 for each hour short; **(8)** both indexed after 2023. **(9)** A knowing or grossly negligent
failure denies the regular rate and costs a penalty of 50% of the difference between the credits at the regular and
reduced rates (instead of (6) and (7)); **(10)** not for a CCUS refurbishment credit. **(11), (12)** Notified of a
prevailing wage failure, the claimant may within a year pay each worker the shortfall with interest at the 4301(a)
rate; **(13)** otherwise it pays a penalty of 120% of that amount. **(14)** A top-up is the worker's salary and the
payer's deduction, and earns no credit. **(15)** None of this applies to Class 43.1(d)(i) or Class 56 property. **(17)**
A partnership's liability may be paid by one member, or is shared, with joint liability for the rest.

**127.47(2)** A partner's share of a clean economy credit is what is reasonable, given capital invested and work
performed. **(3)** A limited partner's credits are capped at its at-risk amount. **(4.1)** No member gets more than one
clean economy credit on a property, except the CCUS and clean hydrogen credits together. **(5)** Assistance to members
for partnership expenditures is the partnership's. **(6)** An allocated credit is government assistance the
partnership receives at the end of its fiscal period, for 13(7.1). **(7)** Members of member partnerships are members.

The work, pay and hours are given; the efforts, attestations, the eligible collective agreement that most closely
aligns, and gross negligence are facts or judgment calls.
-/

namespace Canteen.ITA.LabourRequirements

open Canteen

/-- One covered worker's year at a designated work site. -/
structure Worker where
  /-- (6): days not paid the prevailing wage. -/
  daysUnderpaid : Nat := 0
  /-- (12) A, B and C: what prevailing wages and benefits would have been, what was received, and the interest. -/
  prevailing : Cents := 0
  received : Cents := 0
  interest : Cents := 0
  /-- (11): topped up within the year after notification. -/
  toppedUp : Bool := false
  deriving Repr

/-- (12): the top-up amount. -/
def Worker.topUp (w : Worker) : Cents := w.prevailing - w.received + (if w.prevailing > w.received then w.interest else 0)

structure Site where
  workers : List Worker
  /-- (5): hours worked by Red Seal workers, by registered Red Seal apprentices, and those deemed met under (16). -/
  redSealHours : Nat
  apprenticeHours : Nat
  deemedHours : Nat := 0
  /-- (5)(b): the highest apprentice share a law or collective agreement allows, in percent, if below 10. -/
  restrictedPercent : Option Nat := none
  deriving Repr

structure Claim where
  sites : List Site
  /-- (2): elected to meet the requirements, claiming the regular rate. -/
  elected : Bool
  /-- (9): a knowing or grossly negligent failure. -/
  grossNegligence : Answer := .fact false
  /-- (10): a CCUS refurbishment tax credit. -/
  refurbishment : Bool := false
  /-- (15): Class 43.1(d)(i) or Class 56 clean technology property. -/
  excludedClass : Bool := false
  /-- (11): notified of a prevailing wage failure. -/
  notified : Bool := false
  /-- (8): the amounts per day and per hour, indexed ($20 and $50 for 2023). -/
  perDay : Cents := 2000
  perHour : Cents := 5000
  /-- The credit at the regular and at the reduced rate. -/
  regularCredit : Cents
  reducedCredit : Cents
  deriving Repr

/-- (5), (7) A: the apprentice hours required. -/
def Site.required (s : Site) : Nat := s.redSealHours * min (s.restrictedPercent.getD 10) 10 / 100

/-- (7) A − B: the hours short. -/
def Site.shortfall (s : Site) : Nat := s.required - (s.apprenticeHours + s.deemedHours)

def Claim.applies (c : Claim) : Bool := c.elected && !c.excludedClass

def Claim.negligent (c : Claim) : Bool := c.applies && c.grossNegligence.value && !c.refurbishment

/-- (2), (9), (15): the credit allowed. -/
def Claim.credit (c : Claim) : Cents :=
  if c.excludedClass || (c.applies && !c.negligent) then c.regularCredit else c.reducedCredit

/-- (6): $20 a day for each covered worker not paid the prevailing wage. -/
def Claim.wageTax (c : Claim) : Cents :=
  if !c.applies || c.negligent then 0 else c.perDay * (c.sites.map fun s => (s.workers.map (·.daysUnderpaid)).sum).sum

/-- (7): $50 for each apprentice hour short. -/
def Claim.apprenticeTax (c : Claim) : Cents :=
  if !c.applies || c.negligent then 0 else c.perHour * (c.sites.map (·.shortfall)).sum

/-- (9): the gross negligence penalty. -/
def Claim.negligencePenalty (c : Claim) : Cents := if c.negligent then (c.regularCredit - c.reducedCredit) / 2 else 0

/-- (13): 120% of the top-up for each worker not topped up after notification. -/
def Claim.topUpPenalty (c : Claim) : Cents :=
  if !c.applies || c.negligent || !c.notified then 0
  else (c.sites.map fun s => ((s.workers.filter (!·.toppedUp)).map fun w => w.topUp * 12 / 10).sum).sum

/-! ## 127.47: partnerships -/

inductive Credit where
  | ccus
  | cleanTechnology
  | cleanHydrogen
  | manufacturing
  | cleanElectricity
  deriving Repr, DecidableEq, Inhabited

/-- (2), (3): a member's credit: the reasonable share, capped at the at-risk amount for a limited partner. -/
def memberCredit (agreed : Cents) (reasonable : Option Cents) (limitedPartner : Bool) (atRisk : Cents) : Cents :=
  let share := reasonable.getD agreed
  if limitedPartner then min share atRisk else share

/-- (4.1): the credits one member takes on one property are allowed. -/
def allowedCombination (cs : List Credit) : Bool :=
  cs.length ≤ 1 || (cs.length == 2 && cs.contains .ccus && cs.contains .cleanHydrogen)

/-! ## Results -/

/-- Without the election: the reduced rate, and no labour tax. -/
theorem not_elected (c : Claim) (h : c.elected = false) (hx : c.excludedClass = false) :
    c.credit = c.reducedCredit ∧ c.wageTax = 0 ∧ c.apprenticeTax = 0 := by
  simp [Claim.credit, Claim.wageTax, Claim.apprenticeTax, Claim.applies, Claim.negligent, h, hx]

/-- (15): Class 43.1(d)(i) and 56 property keeps the regular rate without the requirements. -/
theorem excluded_regular (c : Claim) (h : c.excludedClass = true) : c.credit = c.regularCredit ∧ c.wageTax = 0 := by
  simp [Claim.credit, Claim.wageTax, Claim.applies, h]

/-- Gross negligence replaces the daily and hourly amounts with the 50% penalty. -/
theorem negligent_no_daily (c : Claim) (h : c.negligent = true) : c.wageTax = 0 ∧ c.apprenticeTax = 0 := by
  simp [Claim.wageTax, Claim.apprenticeTax, h]

theorem shortfall_zero (s : Site) (h : s.required ≤ s.apprenticeHours) : s.shortfall = 0 := by
  unfold Site.shortfall; omega

theorem required_le (s : Site) : s.required ≤ s.redSealHours / 10 := by
  unfold Site.required
  have : min (s.restrictedPercent.getD 10) 10 ≤ 10 := Nat.min_le_right _ _
  calc s.redSealHours * min (s.restrictedPercent.getD 10) 10 / 100 ≤ s.redSealHours * 10 / 100 :=
        Nat.div_le_div_right (Nat.mul_le_mul_left _ this)
    _ = s.redSealHours / 10 := by omega

theorem limited_capped (a : Cents) (r : Option Cents) (k : Cents) : memberCredit a r true k ≤ k := by
  simp [memberCredit, Nat.min_le_right]

theorem two_clean_tech_denied : allowedCombination [.cleanTechnology, .cleanElectricity] = false := by decide

def explain (c : Claim) : Finding :=
  ⟨c.applies,
    [⟨if c.applies then "Elected to meet the labour requirements: the regular rate." else "The reduced rate.",
      "ITA 127.46(2)"⟩,
     ⟨s!"Added to tax: {formatCents c.wageTax} for underpaid days and {formatCents c.apprenticeTax} for apprentice hours.",
      "ITA 127.46(6), (7)"⟩,
     ⟨s!"Penalties: {formatCents c.negligencePenalty} for gross negligence, {formatCents c.topUpPenalty} for top-ups unpaid.",
      "ITA 127.46(9), (13)"⟩], c.grossNegligence.judgments⟩

end Canteen.ITA.LabourRequirements
