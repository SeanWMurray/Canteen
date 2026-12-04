import Canteen.ITA.S247.TransferPricing

/-!
# The rest of section 247: the order of operations, the documentation exemption, gross revenue through partnerships
and its anti-inflation rule, loans to and guarantees for controlled foreign affiliates, and the (12) dividend's
interaction with other provisions

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-247-1.1-2.1-4.1-7.1-9-11-14-15.txt`):

**247(1.1)** A transaction or series is analyzed by its economically relevant characteristics; **(1.2)** "conditions" is
read broadly (price, rate, margins, profit division, cost contributions and relevant information); **(2.03)** the
analysis, the arm's length conditions and the (2.02) amounts are determined to best achieve consistency with the
Transfer Pricing Guidelines; **(2.04)** whether actual conditions differ from arm's length conditions is found by the
most appropriate method under the Guidelines. **(2.1)** Order: (a) determine the initial amounts; (b) make the
adjustments; (c) apply the other provisions, 245 included, to the adjusted amounts.

**247(4.1)** (4) does not apply for a year to a transaction or series if the taxpayer meets prescribed conditions and
makes, obtains and provides prescribed documentation in the prescribed manner.

**247(5)** For (3)(b)(i), a member's gross revenue from activities carried on through a partnership is its share of the
partnership's gross revenue from them (not counting amounts from other partnerships of which it is a member) for a
fiscal period ending in the year, in the ratio of its share of the partnership's income or loss from them to the whole;
where both are nil, the income is deemed $1,000,000 for working out the share. **(6)** A member of a partnership that is
a member of another is deemed a member of the other, with a share equal to what it is directly or indirectly entitled to.
**(9)** For gross revenue under (3)(b)(i) and (5), a transaction or series one of whose purposes was to increase gross
revenue for (3) is deemed not to have occurred.

**247(7)** (2.02) does not adjust interest in a year on an amount a non-resident owes a Canadian-resident corporation, if
the non-resident is its controlled foreign affiliate for section 17 throughout the period the amount is owing in the
year and the amount is established to be described in 17(8)(a) or (b). **(7.1)** Nor a guarantee fee paid to such a parent
for guaranteeing a lender's loan to such an affiliate, where the loan would be within 17(8)(a) or (b) if owed to the
parent.

**247(11)** Sections 152, 158, 159, 162 to 167 and Division J apply to Part XVI.1 with the necessary changes. **(14)** Where
(13)(a) reduces the deemed dividend, the interest under (13)(b) may be reduced to what the Minister considers
appropriate, including given reciprocal treatment by the non-resident's country. **(15)** Section 15, 56(2), 212.3(2) and 246
do not apply to an amount to the extent a dividend is deemed paid for it by (12) (without (13)).

Economically relevant characteristics, the Guidelines, the most appropriate method, prescribed conditions and
documentation, the (9) purpose, the 17(8) character and the Minister's amount are given. Shares through tiers are in
parts per million, rounded down at each tier. (1.1), (1.2), (2.03), (2.04) and (11) are recorded in the doc only.
-/

namespace Canteen.ITA.TransferPricingRules

open Canteen.ITA.TransferPricing

/-- (2.1): the other provisions see the adjusted amounts: initial amounts plus increases, less decreases. -/
def adjustedAmounts (initial : List (Cents × Cents × Cents)) : List Cents :=
  initial.map fun (x, up, down) => x + up - down

/-- (4.1): whether the (4) contemporaneous documentation requirement applies. -/
def documentationRequired (prescribedConditions prescribedDocumentation : Bool) : Bool :=
  !(prescribedConditions && prescribedDocumentation)

/-- A member's interest in a partnership, for (5). -/
structure Interest where
  /-- The partnership's gross revenue from the activities for the fiscal period ending in the year. -/
  revenue : Cents
  /-- Of it, amounts from other partnerships of which the taxpayer is a member. -/
  fromOtherPartnerships : Cents := 0
  /-- (a): the member's share of the partnership's income or loss from the activities (in absolute value). -/
  memberShare : Cents
  /-- (b): the partnership's income or loss (in absolute value). -/
  whole : Cents
  /-- Where both are nil: the member's share of a deemed $1,000,000. -/
  shareOfDeemed : Cents := 0
  deriving Repr, DecidableEq

/-- (5): the member's deemed gross revenue from the partnership. -/
def Interest.grossRevenue (i : Interest) : Cents :=
  let base := i.revenue - i.fromOtherPartnerships
  if i.whole = 0 then base * i.shareOfDeemed / 1000000_00 else base * i.memberShare / i.whole

/-- (6): a share through tiers of partnerships, in parts per million at each tier. -/
def throughTiers : List Nat → Nat
  | [] => 1000000
  | p :: ps => p * throughTiers ps / 1000000

/-- A revenue item, for (9). -/
structure Revenue where
  amount : Cents
  /-- One of the purposes of the transaction or series was to increase gross revenue for (3). -/
  toInflate : Bool := false
  deriving Repr, DecidableEq

/-- (3)(b)(i) with (5) and (9): gross revenue, ignoring transactions meant to inflate it, plus partnership shares. -/
def grossRevenue (own : List Revenue) (partnerships : List Interest) : Cents :=
  ((own.filter (!·.toInflate)).map (·.amount)).sum + (partnerships.map (·.grossRevenue)).sum

/-- (7), (7.1): the transaction is interest on, or a guarantee fee for, a 17(8)(a) or (b) amount owed by an affiliate
that was a controlled foreign affiliate throughout the period. -/
structure Carveout where
  cfaThroughout : Bool
  /-- The amount owing is (or, for a guarantee, would be if owed to the parent) within 17(8)(a) or (b). -/
  within17_8 : Bool
  deriving Repr, DecidableEq

def Carveout.applies (c : Carveout) : Bool := c.cfaThroughout && c.within17_8

/-- (7), (7.1): the facts with the carved-out transactions not adjusted. -/
def withCarveouts (f : Facts) (carve : List (Transaction × Carveout)) : Facts :=
  { f with transactions := f.transactions ++ (carve.filter (!·.2.applies)).map (·.1) }

/-- (14): the (13)(b) interest after the Minister's reduction, never more than before. -/
def interestAfter (original : Cents) (reducedBy13a : Bool) (ministerAmount : Option Cents) : Cents :=
  match reducedBy13a, ministerAmount with
  | true, some m => min original m
  | _, _ => original

/-- (15): the part of an amount that 15, 56(2), 212.3(2) or 246 can still reach. -/
def stillReached (amount deemedDividend : Cents) : Cents := amount - deemedDividend

private theorem mulDivLe (a b c : Nat) (h : b ≤ c) : a * b / c ≤ a := by
  rcases Nat.eq_zero_or_pos c with hc | hc
  · subst hc; simp
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm c a]; exact Nat.mul_le_mul_left a h)

/-- (5): a member never has more than the partnership's revenue, if its share is within the whole. -/
theorem share_le (i : Interest) (h1 : i.memberShare ≤ i.whole) (h2 : i.shareOfDeemed ≤ 1000000_00) :
    i.grossRevenue ≤ i.revenue := by
  unfold Interest.grossRevenue; simp only
  split
  · exact Nat.le_trans (mulDivLe _ _ _ h2) (Nat.sub_le _ _)
  · exact Nat.le_trans (mulDivLe _ _ _ h1) (Nat.sub_le _ _)

/-- (9): an inflating transaction adds nothing. -/
theorem inflate_nil (r : Revenue) (rs : List Revenue) (ps : List Interest) (h : r.toInflate = true) :
    grossRevenue (r :: rs) ps = grossRevenue rs ps := by
  simp [grossRevenue, h]

/-- (7): a carved-out loan's interest is not adjusted. -/
theorem carveout_nil (f : Facts) (t : Transaction) (c : Carveout) (h : c.applies = true) :
    withCarveouts f [(t, c)] = f := by
  simp [withCarveouts, h]

/-- (14): the Minister can only reduce. -/
theorem interest_le (o : Cents) (r : Bool) (m : Option Cents) : interestAfter o r m ≤ o := by
  unfold interestAfter; split
  · exact Nat.min_le_left _ _
  · exact Nat.le_refl _

/-- (6): a tier never raises the share. -/
theorem tiers_le (ps : List Nat) (h : ∀ p ∈ ps, p ≤ 1000000) : throughTiers ps ≤ 1000000 := by
  induction ps with
  | nil => simp [throughTiers]
  | cons p ps ih =>
    simp only [throughTiers]
    have hp := h p (by simp)
    have := ih (fun q hq => h q (by simp [hq]))
    exact Nat.div_le_of_le_mul (Nat.mul_le_mul hp this)

def explain (own : List Revenue) (ps : List Interest) : Finding :=
  ⟨own.any (·.toInflate),
    [⟨s!"Own gross revenue, ignoring transactions meant to inflate it: {((own.filter (!·.toInflate)).map (·.amount)).sum}.",
      "ITA 247(9)"⟩,
     ⟨s!"Shares of partnership gross revenue: {(ps.map (·.grossRevenue)).sum}.", "ITA 247(5)"⟩,
     ⟨s!"Gross revenue for the penalty threshold: {grossRevenue own ps}.", "ITA 247(3)(b)(i)"⟩], []⟩

end Canteen.ITA.TransferPricingRules
