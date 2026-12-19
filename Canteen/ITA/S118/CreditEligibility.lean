import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Personal credit eligibility: support payers, fertility and surrogacy, therapy time, cross-border child care

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118-5-63-4-118.2-118.3.txt`):

**118(5)** No 118(1) credit may be claimed for a person if the individual must pay a support amount to a spouse or
former spouse for that person and either lives apart throughout the year because of the breakdown or deducts support
paid under section 60. **(5.1)** If, solely because of (5), no one could claim the eligible dependant or child amount for
a child, (5) does not apply for that child. **(9.1)** For a child born, adopted or dying in the year, "throughout the year"
means the part of the year the child was alive and in the family.
**118.2(2.2)** Amounts paid so that a patient may conceive are medical expenses if they would be were the patient
medically infertile. **(2.21)** Amounts paid by the individual or spouse, in Canada, to become a parent, that are
reimbursable expenditures of a surrogate mother or donor under the Assisted Human Reproduction regulations and would be
medical expenses if for the individual or spouse, are medical expenses.
**118.3(1.1)** For life-sustaining therapy of at least twice a week averaging 14 hours, count only time taken away from
normal activities, including time to determine daily medication doses or medical food intake and time others spend for
a child or someone unable to do it, but not time for diet and exercise regimes, travel, appointments, shopping or
recuperation. **(1.2)** Type 1 diabetes is deemed to meet the test.
**63(4)** A resident near the United States border may deduct child care across the border (other than boarding school
or camp) if it is closer, by a reasonably accessible route, than any place in Canada where such care is available.
-/

namespace Canteen.ITA.CreditEligibility

open Canteen

/-- One possible claimant for a person. -/
structure Claimant where
  paysSupportForPerson : Bool := false
  separateThroughout : Bool := false
  deductsSupport : Bool := false
  /-- Could claim the credit but for 118(5). -/
  otherwiseEligible : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 118(5). -/
def blocked (c : Claimant) : Bool := c.paysSupportForPerson && (c.separateThroughout || c.deductsSupport)

/-- 118(5), (5.1): whether the claimant may claim for the child, given all the possible claimants. -/
def mayClaim (all : List Claimant) (c : Claimant) : Bool :=
  c.otherwiseEligible && (!blocked c || (all.filter Claimant.otherwiseEligible).all blocked)

/-- 118(9.1): the days that count as "throughout the year". -/
def daysInYear (born died : Option Nat) : Nat := (died.getD 365) - (born.getD 0)

/-- 118.2(2.2). -/
def fertilityExpense (forConception wouldQualifyIfInfertile : Bool) : Bool := forConception && wouldQualifyIfInfertile

/-- 118.2(2.21). -/
structure Surrogacy where
  paidByCoupleMember : Bool := true
  reimbursableUnderAhra : Bool := true
  wouldBeMedical : Bool := true
  inCanada : Bool := true
  toBecomeParent : Bool := true
  deriving Repr, DecidableEq, Inhabited

def surrogacyExpense (s : Surrogacy) : Bool :=
  s.paidByCoupleMember && s.reimbursableUnderAhra && s.wouldBeMedical && s.inCanada && s.toBecomeParent

/-- 118.3(1.1): kinds of time. -/
inductive Activity where
  | administering | dosing | assistance | dietOrExercise | travel | appointment | shopping | recuperation
  deriving Repr, DecidableEq, Inhabited

def counts : Activity → Bool
  | .administering | .dosing | .assistance => true
  | _ => false

/-- Minutes of qualifying therapy in a week. -/
def weekMinutes (log : List (Activity × Nat)) : Nat := ((log.filter fun a => counts a.1).map Prod.snd).sum

/-- 118.3(1)(a.1), (1.1), (1.2): the therapy test over some weeks, sessions per week given. -/
def therapyTest (type1Diabetes : Bool) (weeks : List (Nat × List (Activity × Nat))) : Bool :=
  type1Diabetes ||
    (!weeks.isEmpty && weeks.all (fun w => 2 ≤ w.1) &&
      decide (840 * weeks.length ≤ (weeks.map fun w => weekMinutes w.2).sum))

/-- 63(4): cross-border child care. -/
def crossBorderCare (nearBorder closerThanCanada boardingOrCamp : Bool) : Bool :=
  nearBorder && closerThanCanada && !boardingOrCamp

def explain (all : List Claimant) (c : Claimant) : Finding :=
  ⟨mayClaim all c,
    [⟨s!"Support payer blocked: {blocked c}; every eligible claimant blocked: {(all.filter Claimant.otherwiseEligible).all blocked}.",
      "ITA 118(5), (5.1)"⟩],
    ["support obligations", "separation and support deductions"]⟩

/-! ## Truths -/

/-- Someone not paying support for the person is never blocked. -/
theorem no_support (c : Claimant) (h : c.paysSupportForPerson = false) : blocked c = false := by simp [blocked, h]

/-- An eligible claimant who is not blocked may claim. -/
theorem unblocked (all : List Claimant) (c : Claimant) (he : c.otherwiseEligible = true) (h : blocked c = false) :
    mayClaim all c = true := by simp [mayClaim, he, h]

/-- Type 1 diabetes meets the therapy test. -/
theorem type1 (ws : List (Nat × List (Activity × Nat))) : therapyTest true ws = true := rfl

/-- Travel time never counts. -/
theorem travel_out (n : Nat) (log : List (Activity × Nat)) : weekMinutes ((.travel, n) :: log) = weekMinutes log := by
  simp [weekMinutes, counts]

/-- Surrogacy expenses abroad do not qualify. -/
theorem abroad (s : Surrogacy) (h : s.inCanada = false) : surrogacyExpense s = false := by simp [surrogacyExpense, h]

/-- `explain` concludes exactly as `mayClaim`. -/
theorem explain_sound (all : List Claimant) (c : Claimant) : (explain all c).conclusion = mayClaim all c := rfl

end Canteen.ITA.CreditEligibility
