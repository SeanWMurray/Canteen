import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Pooled registered pension plans: designated plans, restricted investments and other rules (147.5(1), (12), (20),
(23), (29), (30))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-147.5-designated-restricted.txt`):

**147.5(1)** A *designated pooled pension plan* for a year is one that at any time in the year (other than its year of
registration) (a) has fewer than 10 participating employers; (b) holds more than 50% of its value for the members
employed by one participating employer; (c) has more than 50% of its members employed by one participating employer;
or (d) has employers participating primarily to avoid (a) to (c). A *restricted investment* is (a) a member's debt; (b)
a share of, interest in or debt of an entity in which a member has a significant interest, or of a person not at arm's
length with the member or that entity; (c) a right to acquire any of those; or (d) prescribed property. **(29)**
Related employers are one employer, and all units of a trade union are one employer. **(30)** A member has a
significant interest in a corporation if a specified shareholder of it, and in a partnership or trust if a specified
unitholder or if the member's interests, with those of non-arm's-length and affiliated persons, are worth 10% or more
of all interests. **(12)** A member's PRPP account is deemed an RRSP for listed purposes (including 146(16) and 147(19)
transfers, section 147.3, the 128.1(10) emigration exclusion, 160.2 and Part XIII withholding). **(20)** The post-death
loss deduction under (19) is not available if the last distribution was made after the end of the year following the
year of death, unless the Minister waives this. **(23)** Payments under a qualifying annuity bought with a (21) transfer
are included under this section only.

The participating employers, their related groups, members and values, the facts about each investment, and the years
are given.
-/

namespace Canteen.ITA.PrppInvestments

open Canteen

/-- A participating employer. Related employers (and all units of one trade union) share a `group`. -/
structure Employer where
  group : Nat
  members : Nat
  value : Cents
  deriving Repr, DecidableEq

def groups (es : List Employer) : List Nat := (es.map Employer.group).eraseDups

def groupMembers (es : List Employer) (g : Nat) : Nat := ((es.filter (·.group == g)).map Employer.members).sum

def groupValue (es : List Employer) (g : Nat) : Cents := ((es.filter (·.group == g)).map Employer.value).sum

/-- Whether the plan is a designated pooled pension plan for the year, given its employers, the plan's total members
    and value, whether participation is primarily to avoid the tests, and whether this is the year of registration. -/
def designated (es : List Employer) (totalMembers : Nat) (totalValue : Cents) (avoidance registrationYear : Bool) :
    Bool :=
  !registrationYear &&
    (decide ((groups es).length < 10) ||
      (groups es).any (fun g => decide (groupValue es g * 2 > totalValue)) ||
      (groups es).any (fun g => decide (groupMembers es g * 2 > totalMembers)) ||
      avoidance)

/-- The facts about an investment held by the plan, relative to one member. -/
structure Investment where
  debtOfMember : Bool
  issuerIsCorporation : Bool
  memberSpecifiedShareholder : Bool
  memberSpecifiedUnitholder : Bool
  /-- The percentage of all interests in the partnership or trust held by the member and non-arm's-length and
      affiliated persons, by value. -/
  groupInterestPercent : Nat
  issuerNotArmsLength : Bool
  rightToAcquireSuch : Bool
  prescribed : Bool
  deriving Repr, DecidableEq

/-- (30): significant interest. -/
def significantInterest (i : Investment) : Bool :=
  if i.issuerIsCorporation then i.memberSpecifiedShareholder
  else i.memberSpecifiedUnitholder || decide (10 ≤ i.groupInterestPercent)

def restricted (i : Investment) : Bool :=
  i.debtOfMember || significantInterest i || i.issuerNotArmsLength || i.rightToAcquireSuch || i.prescribed

/-- (12): the purposes for which a member's account is deemed an RRSP. -/
def rrspPurposes : List String :=
  ["18(1)(u)", "60.011", "128.1(10)", "146(8.2)(b)", "146(8.21)", "146(16)", "146(21)", "146.01(1)", "146.02(1)",
   "146.3(14)", "147(19)", "147(20)", "147(21)", "147.3", "160.2", "212(1)(j.1)", "212(1)(m)", "147.1(18)"]

def deemedRrspFor (provision : String) : Bool := rrspPurposes.contains provision

/-- (20): whether the post-death loss under (19) is available. -/
def postDeathLossAvailable (deathYear lastDistributionYear : Nat) (waived : Bool) : Bool :=
  waived || decide (lastDistributionYear ≤ deathYear + 1)

def explain (es : List Employer) (totalMembers : Nat) (totalValue : Cents) (avoidance registrationYear : Bool) :
    Finding :=
  ⟨designated es totalMembers totalValue avoidance registrationYear,
    [⟨s!"Counting related employers as one, there are {(groups es).length} participating employers.",
      "ITA 147.5(1) designated pooled pension plan (a), 147.5(29)"⟩,
     ⟨"The value and members attributable to each employer are compared with half the plan's.",
      "ITA 147.5(1) designated pooled pension plan (b), (c)"⟩,
     ⟨if avoidance then "Participation is primarily to avoid the tests." else "Participation is not to avoid them.",
      "ITA 147.5(1) designated pooled pension plan (d)"⟩,
     ⟨if registrationYear then "The year of registration is excluded." else "This is not the year of registration.",
      "ITA 147.5(1) designated pooled pension plan"⟩],
    ["the participating employers and their related groups", "members and values", "the purpose of participation"]⟩

/-! ## Truths -/

/-- No plan is designated in its year of registration. -/
theorem not_in_registration_year (es : List Employer) (m : Nat) (v : Cents) (a : Bool) :
    designated es m v a true = false := rfl

/-- A member's own debt is always a restricted investment. -/
theorem member_debt (i : Investment) (h : i.debtOfMember = true) : restricted i = true := by
  simp [restricted, h]

/-- A 10% family stake in a trust is a significant interest. -/
theorem ten_percent_trust (i : Investment) (h1 : i.issuerIsCorporation = false) (h2 : 10 ≤ i.groupInterestPercent) :
    significantInterest i = true := by
  simp [significantInterest, h1, h2]

/-- A last distribution within the year after death always keeps the post-death loss. -/
theorem prompt_payout (d l : Nat) (w : Bool) (h : l ≤ d + 1) : postDeathLossAvailable d l w = true := by
  simp [postDeathLossAvailable, h]

/-- `explain` concludes designated exactly when the plan is. -/
theorem explain_sound (es : List Employer) (m : Nat) (v : Cents) (a r : Bool) :
    (explain es m v a r).conclusion = designated es m v a r := rfl

end Canteen.ITA.PrppInvestments
