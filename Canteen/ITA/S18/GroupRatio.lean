import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S18.InterestLimitation

/-!
# Section 18.21: the group ratio

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18.21.txt`):

**18.21(1)** For a consolidated group's audited consolidated financial statements (under IFRS or an acceptable GAAP) for
a relevant period:

* **"specified interest expense"** A − B: interest expense, capitalized interest, guarantee fees, standby charges and
  similar fees, and the group's share of an equity-accounted entity's (other than exempt interest and financing
  expenses), less dividends included in them. **"specified interest income"** likewise, for interest income and fees
  received.
* **"group net interest expense"** A − B: A the specified interest expense less the specified interest income; B for
  each specified non-member (a non-member not at arm's length with a member, or holding or held 25% or more by votes or
  value, or deemed one by (8)), the expense paid or payable to it less the income received or receivable from it.
* **"group adjusted net book income"** A − B: A = C + D + E + F + G: net income, income tax expense, the specified
  interest expense without capitalized interest, depreciation, amortization, impairment and losses on disposal of those
  assets (and a negative net fair value amount, if elected under (4)), and the equity-accounted share of D and F; B = H +
  I + J + K + L + M + N: net loss, income tax recoverable, the specified interest income, a positive net fair value
  amount (if elected), gains on disposal of those assets up to their original cost, the equity-accounted share of I, K
  and L, and net income earned by borrowers whose interest is exempt.
* **"group ratio"** (a) 1.1 × the group net interest expense ÷ the group adjusted net book income; (b) nil if the latter
  is nil.

**18.21(2)** A taxpayer and each corporation or trust that is, throughout the period, an eligible group entity in
respect of it and a member of the same consolidated group (the Canadian group members) may jointly elect to allocate
amounts to each member for its taxation years ending in the period; the amount allocated is the member's 18.2(2) B
if (a) the statements are audited, (b) the election specifies each amount and is filed by the latest filing-due date
(or 90 days after an assessment or a notification of no tax), (c) the total allocated does not exceed the least of
(i) the sum over the members of the group ratio times each one's adjusted taxable income, (ii) the group net interest
expense, and (iii) the sum of the members' adjusted taxable incomes without section 257, (d) no amended election has
been filed, and (e) an amended election meets (c) on the prior election, with no 18.2(9) benefit, or the Minister
permits it under **(3)**. **(4)** Net fair value amounts count only if elected for the first year of the election, and
then always. **(5)** The Minister assesses to give effect to the election. **(7)** A resident taxpayer that is not a
member of a consolidated group is a group of itself, its own ultimate parent, and its statements are consolidated.

The financial statement amounts are given; whether a person is a specified non-member (including by (8)'s purpose test)
is a fact or a judgment call. The group ratio is kept exact: each member's (c)(i) amount is rounded down to the cent.
-/

namespace Canteen.ITA.GroupRatio

/-- A consolidated group's statements for a relevant period. -/
structure Statements where
  /-- C or H: the net income (positive) or net loss (negative) reported. -/
  netIncome : Int
  /-- D or I: income tax expense (positive) or recoverable (negative). -/
  incomeTax : Int := 0
  /-- Specified interest expense A: (a) interest expense, (c) fees paid, (d) the equity-accounted share; and (b)
  capitalized interest, apart (E leaves it out); all other than exempt interest and financing expenses. -/
  interestExpense : Cents
  capitalizedInterest : Cents := 0
  /-- Specified interest expense B: dividends included in A. -/
  expenseDividends : Cents := 0
  /-- Specified interest income A: (a) interest income, (b) fees received, (c) the equity-accounted share; and B. -/
  interestIncome : Cents := 0
  incomeDividends : Cents := 0
  /-- F (a) to (c), (e): depreciation, amortization, impairment and losses on disposal of those assets. -/
  depreciation : Cents := 0
  /-- F (d), K: the net fair value amount, positive or negative, and whether (4) elects to include it. -/
  netFairValue : Int := 0
  fairValueElected : Bool := false
  /-- G: the equity-accounted share of D and F. M: of I, K and L. -/
  equityAddBacks : Cents := 0
  equityTakeOffs : Cents := 0
  /-- L: gains on disposal of depreciable or amortizable assets, up to their original cost. -/
  disposalGains : Cents := 0
  /-- N: net income earned by borrowers whose interest and financing expenses are exempt (18.2(1)). -/
  exemptBorrowerIncome : Cents := 0
  /-- Each specified non-member: the specified interest expense paid or payable to it, and the specified interest
  income received or receivable from it. -/
  nonMembers : List (Cents × Cents) := []
  deriving Repr, DecidableEq, Inhabited

namespace Statements

/-- "specified interest expense". -/
def sie (s : Statements) : Cents := s.interestExpense + s.capitalizedInterest - s.expenseDividends

/-- "specified interest income". -/
def sii (s : Statements) : Cents := s.interestIncome - s.incomeDividends

/-- "group net interest expense": (C − D) − Σ (E − F). -/
def netInterestExpense (s : Statements) : Cents :=
  (s.sie - s.sii) - (s.nonMembers.map fun (e, f) => e - f).sum

/-- "group adjusted net book income" A. -/
def bookA (s : Statements) : Cents :=
  s.netIncome.toNat + s.incomeTax.toNat + (s.interestExpense - s.expenseDividends) + s.depreciation +
    (if s.fairValueElected && s.netFairValue < 0 then s.netFairValue.natAbs else 0) + s.equityAddBacks

/-- "group adjusted net book income" B. -/
def bookB (s : Statements) : Cents :=
  (-s.netIncome).toNat + (-s.incomeTax).toNat + s.sii +
    (if s.fairValueElected && 0 < s.netFairValue then s.netFairValue.toNat else 0) + s.disposalGains +
    s.equityTakeOffs + s.exemptBorrowerIncome

/-- "group adjusted net book income": A − B (nil if negative). -/
def adjustedNetBookIncome (s : Statements) : Cents := s.bookA - s.bookB

/-- "group ratio", in basis points for display: 1.1 × A ÷ B, nil if B is nil. -/
def ratioBp (s : Statements) : Nat :=
  if s.adjustedNetBookIncome = 0 then 0 else 11000 * s.netInterestExpense / s.adjustedNetBookIncome

/-- The group ratio times an adjusted taxable income, exactly then rounded down. -/
def times (s : Statements) (ati : Cents) : Cents :=
  if s.adjustedNetBookIncome = 0 then 0 else 11 * s.netInterestExpense * ati / (10 * s.adjustedNetBookIncome)

end Statements

/-- A Canadian group member, for its taxation year ending in the period. -/
structure Member where
  name : String
  /-- Its adjusted taxable income before section 257 (may be negative). -/
  atiRaw : Int
  /-- The amount the election allocates to it. -/
  allocated : Cents
  deriving Repr, DecidableEq, Inhabited

structure Election where
  statements : Statements
  members : List Member
  /-- (a): audited consolidated financial statements. -/
  audited : Bool := true
  /-- (b)(ii): filed by the latest filing-due date, or within 90 days of an assessment or notification (or extended by
  the Minister under (3)). -/
  onTime : Bool := true
  /-- (d): superseded by an amended election. -/
  superseded : Bool := false
  /-- (e): an amended election: (i) the prior election met (c) and 18.2(9) did not apply to it, or (ii) the Minister
  permitted the amendment under (3). -/
  amended : Bool := false
  amendmentAllowed : Bool := true
  deriving Repr, DecidableEq, Inhabited

namespace Election

/-- (c)(i): the sum of the group ratio times each member's adjusted taxable income (257 applied). -/
def ratioAmount (e : Election) : Cents := (e.members.map fun m => e.statements.times m.atiRaw.toNat).sum

/-- (c)(iii): the members' adjusted taxable incomes, without section 257 (a negative one reduces the total). -/
def atiTotal (e : Election) : Cents := (e.members.map fun (m : Member) => m.atiRaw).sum.toNat

/-- (c): the most that may be allocated: the least of (i), (ii) and (iii). -/
def limit (e : Election) : Cents := min e.ratioAmount (min e.statements.netInterestExpense e.atiTotal)

def total (e : Election) : Cents := (e.members.map (·.allocated)).sum

/-- 18.21(2): the election is effective. -/
def valid (e : Election) : Bool :=
  e.audited && e.onTime && decide (e.total ≤ e.limit) && !e.superseded && (!e.amended || e.amendmentAllowed)

/-- The amount for a member: its 18.2(2) B, if the election is effective. -/
def amountFor (e : Election) (name : String) : Option Cents :=
  if e.valid then (e.members.find? (·.name == name)).map (·.allocated) else none

/-- The member's 18.2 facts with the group ratio applied. -/
def apply (e : Election) (name : String) (f : InterestLimitation.Facts) : InterestLimitation.Facts :=
  { f with groupRatioAmount := e.amountFor name }

def explain (e : Election) : Finding :=
  let c := formatCents
  let s := e.statements
  ⟨e.valid, [
    ⟨s!"Group net interest expense {c s.netInterestExpense}; group adjusted net book income {c s.adjustedNetBookIncome}; " ++
      s!"group ratio {s.ratioBp / 100}.{s.ratioBp % 100 / 10}{s.ratioBp % 10}%.", "ITA 18.21(1)"⟩,
    ⟨s!"Of {c e.total} allocated, at most {c e.limit} may be (the least of {c e.ratioAmount}, {c s.netInterestExpense} " ++
      s!"and {c e.atiTotal}).", "ITA 18.21(2)(c)"⟩,
    if e.valid then ⟨"The election is effective: each member's allocation replaces its fixed-ratio amount.", "ITA 18.21(2); 18.2(2) B"⟩
    else ⟨"The election is not effective.", "ITA 18.21(2)"⟩], []⟩

end Election

/-! ## Truths -/

/-- (b) of "group ratio": nil book income gives a nil ratio. -/
theorem nil_book (s : Statements) (h : s.adjustedNetBookIncome = 0) (a : Cents) : s.times a = 0 := by
  simp [Statements.times, h]

/-- (c)(ii): an effective election never allocates more than the group net interest expense. -/
theorem total_le_net (e : Election) (h : e.valid = true) : e.total ≤ e.statements.netInterestExpense := by
  simp only [Election.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  exact Nat.le_trans h.1.1.2 (Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _))

/-- (c)(iii): nor more than the members' adjusted taxable incomes. -/
theorem total_le_ati (e : Election) (h : e.valid = true) : e.total ≤ e.atiTotal := by
  simp only [Election.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  exact Nat.le_trans h.1.1.2 (Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _))

/-- Unaudited statements: no group ratio. -/
theorem unaudited (e : Election) (h : e.audited = false) (n : String) : e.amountFor n = none := by
  simp [Election.amountFor, Election.valid, h]

/-- Interest paid to a specified non-member, with nothing received from it, comes out of the group net interest
expense. -/
theorem non_member (s : Statements) (x : Cents) :
    ({ s with nonMembers := [(x, 0)] } : Statements).netInterestExpense = (s.sie - s.sii) - x := by
  simp [Statements.netInterestExpense, Statements.sie, Statements.sii]

/-- Under an effective election, the member's 18.2(2) B is its allocation, and it has no excess capacity. -/
theorem applied (e : Election) (n : String) (f : InterestLimitation.Facts) (a : Cents) (h : e.amountFor n = some a) :
    InterestLimitation.permitted (e.apply n f) = a ∧ InterestLimitation.excessCapacity (e.apply n f) = 0 := by
  refine ⟨by simp [Election.apply, InterestLimitation.permitted, h], ?_⟩
  exact InterestLimitation.group_no_capacity _ (by simp [Election.apply, h])

end Canteen.ITA.GroupRatio
