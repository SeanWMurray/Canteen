import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# 93.2 and 93.3: equity interests in non-resident corporations without share capital, and specified (Australian and
# Indian) unit trusts treated as corporations

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-93.2-93.3.txt`):

**93.2(1)** An *equity interest* in a non-resident corporation without share capital is a right (not as creditor) to
any of its capital, revenue or income. **(2)** Equity interests with identical rights and obligations (ignoring
proportionate differences) are a separate class of shares; each class has 100 shares, held in proportion to the value
of the interests, with the interests' attributes. **(3)** For 51, 85.1(3), 86 and 95(2)(c), shares or debt of a foreign
affiliate transferred to such a corporation (that is then a foreign affiliate) in a way that increases the value of a
class are exchanged for new shares of the class, unless the taxpayer elects otherwise by its filing-due date.

**93.3(1)** A *specified trust* is a trust that would otherwise be an exempt foreign trust under 94(1)(h), resident in
Australia or India, with unit-based interests and limited liability. **(2)** (3) applies to a Canadian taxpayer for a
trust in which its foreign affiliate (in which it has a qualifying interest) is beneficially interested, where the
affiliate and its non-arm's length persons hold at least 10% of the value of a class of fixed interests (continuing
only if it applied just before to the taxpayer or a non-arm's length Canadian corporation, unless the interest or
affiliate status is new). **(3)** Then, for the (4) purposes (the taxpayer's Canadian tax results for its affiliate
shares, 233.4 reporting and 212.3), the trust is a corporation resident in that country, each class of fixed interests
is 100 shares held by value, the corporation is controlled by the Canadian taxpayer with the greatest equity percentage,
the taxpayer's directly held affiliates with an equity percentage in the beneficiary affiliate are controlled foreign
affiliates, and 94.2 does not apply. **(5)** Amalgamated and wound-up corporations continue their predecessors.

Values, rights and relationships are given.
-/

namespace Canteen.ITA.ForeignEntityShares

open Canteen

/-! ## Deemed shares, 93.2(2), 93.3(3)(b), (c) -/

/-- A holder's interests of one class, at value. -/
structure Interest where
  holder : String
  value : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 93.2(2)(b), (c), 93.3(3)(b), (c): each holder's number of the 100 deemed shares, by value. -/
def deemedShares (is : List Interest) : List (String × Nat) :=
  let total := (is.map (·.value)).sum
  is.map fun i => (i.holder, if total = 0 then 0 else 100 * i.value / total)

/-- 93.2(2)(a): equity interests are of the same class when their rights and obligations are identical apart from
proportion (each interest given by a description of its rights per unit). -/
def classes (rights : List (String × String)) : List String := (rights.map (·.2)).eraseDups

private theorem le_sum : ∀ (l : List Nat) (x : Nat), x ∈ l → x ≤ l.sum
  | [], _, h => by simp at h
  | y :: ys, x, h => by
    simp only [List.mem_cons] at h
    rcases h with rfl | h
    · simp only [List.sum_cons]; exact Nat.le_add_right _ _
    · simp only [List.sum_cons]; exact Nat.le_trans (le_sum ys x h) (Nat.le_add_left _ _)

theorem deemed_le_100 (is : List Interest) : ∀ p ∈ deemedShares is, p.2 ≤ 100 := by
  intro p hp
  simp only [deemedShares, List.mem_map] at hp
  obtain ⟨i, hi, rfl⟩ := hp
  split
  · exact Nat.zero_le _
  · rename_i h
    have : i.value ≤ (is.map (·.value)).sum := le_sum _ _ (List.mem_map_of_mem hi)
    exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm _ 100]; exact Nat.mul_le_mul_left 100 this)

/-- 93.2(1): an equity interest (a right to capital, revenue or income, not as creditor). -/
def equityInterest (rightToCapitalOrIncome asCreditor : Bool) : Bool := rightToCapitalOrIncome && !asCreditor

/-! ## Contributions, 93.2(3) -/

/-- 93.2(3): new shares are deemed issued for a transfer of affiliate shares or debt that increases a class's value,
unless the taxpayer elected out. -/
def newSharesIssued (affiliateSharesOrDebt capitalProperty affiliateAfter increasesClass electedOut : Bool) : Bool :=
  affiliateSharesOrDebt && capitalProperty && affiliateAfter && increasesClass && !electedOut

/-! ## Specified trusts, 93.3 -/

structure Trust where
  /-- (1)(a) to (d). -/
  exemptUnder94_1h : Bool := true
  country : String := "Australia"
  unitBased : Bool := true
  limitedLiability : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Trust.specified (t : Trust) : Bool :=
  t.exemptUnder94_1h && (t.country == "Australia" || t.country == "India") && t.unitBased && t.limitedLiability

structure Situation where
  trust : Trust
  /-- (2)(a), (b): a foreign affiliate in which the taxpayer has a qualifying interest is beneficially interested. -/
  affiliateInterested : Bool := true
  qualifyingInterest : Bool := true
  /-- (2)(d): the value of a class's fixed interests held by the affiliate and its non-arm's length persons, and of all. -/
  heldByGroup : Cents
  classTotal : Cents
  /-- (2)(e): it applied just before (to the taxpayer or a non-arm's length Canadian corporation), or the interest or
  the affiliate status is new. -/
  appliedBefore : Bool := false
  newNow : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 93.3(2): (3) applies. -/
def Situation.applies (s : Situation) : Bool :=
  s.affiliateInterested && s.qualifyingInterest && s.trust.specified && decide (s.classTotal ≤ 10 * s.heldByGroup)
    && (s.appliedBefore || s.newNow)

/-- 93.3(3)(d): the controller is the Canadian taxpayer with the greatest equity percentage (basis points). -/
def controller (equity : List (String × Nat)) : Option String :=
  (equity.foldl (fun acc x => match acc with
    | some a => if a.2 < x.2 then some x else some a
    | none => some x) none).map (·.1)

/-- 93.3(3)(e): a directly held affiliate that is not controlled becomes a controlled foreign affiliate if it is, or
has an equity percentage in, the beneficiary affiliate. -/
def deemedControlled (directlyHeld controlled isOrHoldsBeneficiary : Bool) : Bool :=
  directlyHeld && !controlled && isOrHoldsBeneficiary

/-- 93.3(3)(f): 94.2 applies to the taxpayer for the trust. -/
def section94_2Applies (applies : Bool) : Bool := !applies

/-- 93.3(4): the purposes for which (3) applies. -/
def purposes : List String :=
  ["Canadian tax results for shares of foreign affiliates", "233.4 reporting", "212.3 (a Canadian corporation's investments)"]

def explain (s : Situation) : Finding :=
  ⟨s.applies,
    [⟨if s.applies then s!"The {s.trust.country} unit trust is treated as a non-resident corporation."
      else "93.3(3) does not apply to the trust.", "ITA 93.3(2), (3)"⟩], []⟩

end Canteen.ITA.ForeignEntityShares
