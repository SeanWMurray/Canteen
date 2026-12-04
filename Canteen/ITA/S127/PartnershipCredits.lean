import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Investment tax credits through trusts and partnerships: 127(7), (8) to (8.5) and (12) to (12.3)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127-7-8.5-12-12.3.txt`):

**127(7)** A graduated rate estate (or a 143 communal trust) may designate to each beneficiary the part of its credits
reasonably attributable to it (not designated to another); the beneficiary adds it and the trust deducts it.
**(8)** A partnership's credits are computed as if it were a person with its fiscal period as its year, and each member
adds its reasonable share; a specified member's credits leave out (a.1) and (e.1)(ii) to (iv).
**(8.1), (8.2)** A limited partner's share is capped at the lesser of the credit arising from spending its expenditure
base and its at-risk amount less clean economy credits allocated to it. The expenditure base is the lesser of (a) the
at-risk amount when it last became a limited partner, plus later contributions and net income shares, less
distributions and earlier expenditure-base spending, and (b) its (a) amount's proportion of the partnership's qualifying
expenditures (capped at the total (a) amounts of limited partners).
**(8.3), (8.31)** Credits left unallocated because of those limits go, reasonably by investment, to members who were
members throughout and never specified members. **(8.4)** A member may elect to renounce part of its share.
**(8.5)** At-risk amount and limited partner as in 96(2.2) and (2.4).

**(12)** The part relating to depreciable property is assistance received by the partnership or trust at the end of the
period (reducing capital cost under 13(7.1)); **(12.1)** the part relating to current SR&ED expenditures reduces them;
**(12.2)** a deduction of credits for a later year's property or expenditure is made in that later year (for the 53(2)
adjustments); **(12.3)** a trust's designation relating to flow-through mining expenditure is assistance reducing its
cumulative Canadian exploration expense.

Shares are in basis points; amounts and reasonableness determinations are given. Products are rounded down to the cent.
-/

namespace Canteen.ITA.PartnershipCredits

open Canteen

/-! ## (7) -/

/-- (7): designations are valid if they do not exceed the trust's credits; returns the trust's remaining credits. -/
def designationsValid (trustCredit : Cents) (designations : List Cents) : Bool := decide (designations.sum ≤ trustCredit)
def trustAfter (trustCredit : Cents) (designations : List Cents) : Cents := trustCredit - designations.sum

/-! ## (8), (8.3), (8.31), (8.4) -/

/-- The partnership's credits computed as if it were a person. -/
structure Credits where
  /-- Paragraphs (a), (a.4), (b) and (e.1)(i). -/
  general : Cents
  /-- Paragraphs (a.1) and (e.1)(ii) to (iv), not available to specified members. -/
  restricted : Cents := 0
  deriving Repr

def Credits.total (c : Credits) : Cents := c.general + c.restricted

/-- (8): a member's share, in basis points. -/
def memberShare (c : Credits) (shareBp : Nat) (specified : Bool) : Cents :=
  (c.general + (if specified then 0 else c.restricted)) * shareBp / 10000

/-- (8.31): what is left unallocated after the members' (8) shares (with (8.1) for specified members). -/
def unallocated (c : Credits) (shares : List Cents) : Cents := c.total - shares.sum

/-- (8.3): a full-period, never-specified member's part of the unallocated amount, by investment. -/
def reallocated (left investment totalInvestment : Cents) : Cents :=
  if totalInvestment = 0 then 0 else left * investment / totalInvestment

/-- (8.4): the amount kept after an election to renounce part. -/
def afterElection (amount elected : Cents) : Cents := amount - elected

/-! ## (8.1), (8.2) -/

/-- A limited partner. -/
structure LimitedPartner where
  /-- (8.2)(a)(i): its at-risk amount when it last became a limited partner. -/
  atRiskAtEntry : Cents
  /-- (ii): later 53(1)(e)(iv) contributions increasing its at-risk amount. -/
  contributions : Cents := 0
  /-- (iii): its shares of income and of losses since. -/
  incomeShares : Cents := 0
  lossShares : Cents := 0
  /-- (iv): distributions received since. -/
  distributions : Cents := 0
  /-- (v): its expenditure base spent in earlier years. -/
  earlierSpent : Cents := 0
  /-- Its at-risk amount at the end of the period, and clean economy credits allocated to it. -/
  atRisk : Cents
  cleanEconomy : Cents := 0
  deriving Repr

/-- (8.2)(a) -/
def LimitedPartner.paraA (l : LimitedPartner) : Cents :=
  (l.atRiskAtEntry + l.contributions + (l.incomeShares - l.lossShares)) - (l.distributions + l.earlierSpent)

/-- (8.2): the expenditure base, given the partnership's qualifying expenditures and all limited partners' (a)
amounts. -/
def LimitedPartner.base (l : LimitedPartner) (expenditures totalParaA : Cents) : Cents :=
  let b := if totalParaA = 0 then 0 else min expenditures totalParaA * l.paraA / totalParaA
  min l.paraA b

/-- (8.1): the limited partner's credit: its (8) amount, limited to the credit on its expenditure base (at the
partnership's average rate on its share of expenditures) and to its at-risk amount less clean economy credits. -/
def LimitedPartner.credit (l : LimitedPartner) (amount8 shareOfExpenditures expenditures totalParaA : Cents) : Cents :=
  let onBase := if shareOfExpenditures = 0 then 0
    else amount8 * min (l.base expenditures totalParaA) shareOfExpenditures / shareOfExpenditures
  min amount8 (min onBase (l.atRisk - l.cleanEconomy))

/-! ## (12) to (12.3) -/

/-- (12), (12.1), (12.3): the partnership's or trust's capital cost, current SR&ED pool or exploration pool after the
allocated credits relating to it. -/
def reduced (amount allocatedRelating : Cents) : Cents := amount - allocatedRelating

/-- (12.2): the year a deduction is treated as made. -/
def deductionYear (claimYear propertyYear : Nat) : Nat := max claimYear propertyYear

/-! ## Results -/

private theorem subAdd (c x : Nat) (h : x ≤ c) : c - x + x = c := by omega

theorem designations_total (c : Cents) (ds : List Cents) (h : designationsValid c ds = true) :
    trustAfter c ds + ds.sum = c := by
  simp [designationsValid] at h
  exact subAdd c ds.sum h

private theorem scaled (x b : Nat) (h : b ≤ 10000) : x * b / 10000 ≤ x :=
  Nat.div_le_of_le_mul (by rw [Nat.mul_comm 10000 x]; exact Nat.mul_le_mul_left x h)

theorem share_le_total (c : Credits) (b : Nat) (s : Bool) (h : b ≤ 10000) : memberShare c b s ≤ c.total := by
  unfold memberShare Credits.total
  refine Nat.le_trans (scaled _ b h) ?_
  split
  · exact Nat.le_add_right _ _
  · exact Nat.le_refl _

theorem specified_le (c : Credits) (b : Nat) : memberShare c b true ≤ memberShare c b false := by
  unfold memberShare
  simp only [ite_true, Nat.add_zero]
  exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.le_add_right _ _))

theorem reallocated_le (l i t : Cents) (h : i ≤ t) : reallocated l i t ≤ l := by
  unfold reallocated
  split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm t l]; exact Nat.mul_le_mul_left l h)

theorem base_le (l : LimitedPartner) (e t : Cents) : l.base e t ≤ l.paraA := Nat.min_le_left _ _

theorem lp_credit_le_at_risk (l : LimitedPartner) (a s e t : Cents) : l.credit a s e t ≤ l.atRisk :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _))

theorem lp_credit_le (l : LimitedPartner) (a s e t : Cents) : l.credit a s e t ≤ a := Nat.min_le_left _ _

theorem deduction_not_before (c p : Nat) : p ≤ deductionYear c p := Nat.le_max_right _ _

def explain (l : LimitedPartner) (amount8 share e t : Cents) : Finding :=
  ⟨l.credit amount8 share e t < amount8,
    [⟨s!"Expenditure base: {l.base e t}.", "ITA 127(8.2)"⟩,
     ⟨s!"At-risk amount less clean economy credits: {l.atRisk - l.cleanEconomy}.", "ITA 127(8.1)(b)"⟩,
     ⟨s!"Credit: {l.credit amount8 share e t} of {amount8}.", "ITA 127(8.1)"⟩], []⟩

end Canteen.ITA.PartnershipCredits
