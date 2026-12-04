import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Foreign affiliate status: equity percentages, foreign and controlled foreign affiliates, qualifying interests,
look-through, deemed status and tracking interests

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-95-affiliate-status.txt`):

**95(4)** A person's direct equity percentage in a corporation is the largest proportion of any class of its shares
it owns; its equity percentage adds, for each corporation, its equity percentage in that corporation times that
corporation's direct equity percentage. An eligible controlled foreign affiliate is a controlled foreign affiliate
then and at its year end whose shares the taxpayer owns carry at least 90% participating percentage; an affiliate's
relevant cost base of a property is the greater of its surplus-neutral value (A + B − C) and, for an eligible
controlled foreign affiliate, an elected amount up to fair market value.

**95(1)** A foreign affiliate is a non-resident corporation in which the taxpayer's equity percentage is at least 1%,
and the taxpayer's and related persons' together (not counting paths through the taxpayer or related persons) at least
10% (never of a non-resident-owned investment corporation). A controlled foreign affiliate is one controlled by the
taxpayer, or that would be if the taxpayer owned its own shares, those of non-arm's length persons, those of any set of
up to four other Canadian-resident shareholders, and those of persons not at arm's length with them. **95(2)(m)** A
qualifying interest is 10% of the voting shares and 10% of the value, looking through holding corporations by value
and partnerships by income share (a nil-income partnership as if it earned $1,000,000).

**95(2.01), (2.02)** For the controlled foreign affiliate test, a corporation's shares are owned by its shareholders
by value, a partnership's by its members by value, a non-discretionary trust's by its beneficiaries by value, and a
discretionary trust's all by each beneficiary and settlor; no share counts twice. **(2.2), (2.201)** An affiliate that
becomes or ceases to be one (with a qualifying interest, or controlled) in a year because of a share acquisition or
disposition is treated as one all year if it was one at the start or the end; **(2.21)** but not, for a new
corporation that acquired it from a related Canadian resident in the year, for income accrued before it first became
one. **(5)** A foreign income bond is a share unless its interest is deductible abroad. **(6)** Rights whose principal
purpose is to make corporations related are ignored for 95(2)(a); rights whose principal purpose is avoiding tax
are treated as exercised; and acquisitions or dispositions principally to avoid tax are ignored. **(7)** A foreign
affiliate's stock dividend is nil.

**(9)** Tracked property and activities are a separate business, unless already an investment business. **(10) to
(13)** If the taxpayer holds a tracking interest in a non-controlled affiliate and a tracking class is held, the
tracked business is a separate corporation (95(11)); otherwise a tracking interest held by the taxpayer or a non-arm's
length person makes the affiliate a controlled foreign affiliate; either only where one of the purposes was avoiding
91(1).

Percentages are parts per million; ownership facts, values, residence, relationships and purposes are given.
-/

namespace Canteen.ITA.AffiliateStatus

open Canteen

/-- 100%, in parts per million. -/
def ppm : Nat := 1000000

/-- 95(4) "direct equity percentage": the largest proportion owned of any class, given as (owned, issued). -/
def directEquity (classes : List (Nat × Nat)) : Nat :=
  classes.foldl (fun m c => max m (if c.2 = 0 then 0 else ppm * c.1 / c.2)) 0

/-- An ownership world over entities `0 .. size - 1`: `direct e c` is e's direct equity percentage in c. -/
structure World where
  size : Nat
  direct : Nat → Nat → Nat

/-- 95(4) "equity percentage", through up to `tiers` corporations, skipping paths through `skip`. -/
def World.equityVia (w : World) (skip : Nat → Bool) : Nat → Nat → Nat → Nat
  | 0, p, t => w.direct p t
  | tiers + 1, p, t =>
    w.direct p t + (((List.range w.size).filter (fun c => !skip c)).map
      (fun c => w.equityVia skip tiers p c * w.direct c t / ppm)).sum

def World.equity (w : World) (tiers p t : Nat) : Nat := w.equityVia (fun _ => false) tiers p t

/-- 95(1) "foreign affiliate". -/
def foreignAffiliate (w : World) (tiers taxpayer t : Nat) (related : List Nat) (nonResident : Bool)
    (nroic : Bool := false) : Bool :=
  let skip := fun c => c == taxpayer || related.contains c
  nonResident && !nroic && decide (w.equity tiers taxpayer t ≥ ppm / 100) &&
    decide (((taxpayer :: related).map (fun p => w.equityVia skip tiers p t)).sum ≥ ppm / 10)

/-- 95(2)(m): a qualifying interest: 10% of the voting shares and 10% of the value. -/
def qualifyingInterest (votingOwned votingIssued valueOwned valueTotal : Nat) : Bool :=
  decide (10 * votingOwned ≥ votingIssued) && decide (10 * valueOwned ≥ valueTotal)

/-- 95(2)(m)(iv): a member's proportion of a partnership's shares by income share (if the partnership's income and
loss are nil, its share of a deemed $1,000,000). -/
def throughPartnership (shares memberIncome partnershipIncome memberShareOfMillion : Nat) : Nat :=
  if partnershipIncome = 0 then shares * memberShareOfMillion / 1000000_00 else shares * memberIncome / partnershipIncome

/-- What holds shares, for the 95(2.01) look-through. -/
inductive Holder where
  | corporation
  | partnership
  | fixedTrust
  | discretionaryTrust
  deriving Repr, DecidableEq, Inhabited

/-- 95(2.01), (2)(m)(iii): the shares deemed owned by a shareholder, member, beneficiary or settlor with `interest` of
`total` value. -/
def lookThrough (h : Holder) (shares interest total : Nat) : Nat :=
  match h with
  | .discretionaryTrust => shares
  | _ => if total = 0 then 0 else shares * interest / total

/-- A shareholder of the affiliate, for the controlled foreign affiliate test. -/
structure Shareholder where
  id : Nat
  votes : Nat
  taxpayer : Bool := false
  residentCanada : Bool := false
  /-- Not at arm's length with the taxpayer. -/
  nonArmsLength : Bool := false
  /-- The other shareholders it does not deal with at arm's length. -/
  nalWith : List Nat := []
  deriving Repr

/-- Every subset of a list. -/
def subsets {α : Type} : List α → List (List α)
  | [] => [[]]
  | x :: xs => let r := subsets xs; r ++ r.map (x :: ·)

def votesOf (ss : List Shareholder) : Nat := (ss.map (·.votes)).sum

/-- 95(1) "controlled foreign affiliate" (b): the votes counted for a set of relevant Canadian shareholders. -/
def countedVotes (ss : List Shareholder) (relevant : List Shareholder) : Nat :=
  let ids := relevant.map (·.id)
  votesOf (ss.filter fun s => s.taxpayer || s.nonArmsLength || ids.contains s.id ||
    ids.any (fun r => s.nalWith.contains r))

/-- The candidates for relevant Canadian shareholders: resident, not the taxpayer, not at arm's length with it. -/
def candidates (ss : List Shareholder) : List Shareholder :=
  ss.filter fun s => s.residentCanada && !s.taxpayer && !s.nonArmsLength && s.votes > 0

/-- 95(1) "controlled foreign affiliate": (a) controlled by the taxpayer, or (b) controlled with some set of at most
four relevant Canadian shareholders. -/
def controlled (ss : List Shareholder) : Bool :=
  let total := votesOf ss
  decide (2 * votesOf (ss.filter (·.taxpayer)) > total) ||
    (subsets (candidates ss)).any fun r => decide (r.length ≤ 4) && decide (2 * countedVotes ss r > total)

/-- 95(2.2), (2.201): status gained or lost in the year by a share trade is held all year if held at either end. -/
def deemedThroughout (changedByShareTrade atStart atEnd : Bool) : Bool := changedByShareTrade && (atStart || atEnd)

/-- 95(2.21): the income of the year counted under (2.2), leaving out what accrued before the affiliate first became
one, where a new corporation acquired it from a related Canadian resident in the year. -/
def countedIncome (income accruedBefore : Cents) (newCorporationFromRelated : Bool) : Cents :=
  if newCorporationFromRelated then income - accruedBefore else income

/-- 95(5): a foreign income bond is a share unless its interest is deductible abroad. -/
def incomeBondIsShare (deductibleAbroad : Bool) : Bool := !deductibleAbroad

/-- 95(6)(a)(i): corporations related only through a right meant to relate them are not related for 95(2)(a). -/
def relatedFor95_2a (related purposeToRelate : Bool) : Bool := related && !purposeToRelate

/-- 95(6)(a)(ii): shares under a right meant to avoid tax are owned by the right's holder. -/
def deemedOwned (owned rightShares : Nat) (purposeToAvoid : Bool) : Nat :=
  if purposeToAvoid then owned + rightShares else owned

/-- 95(6)(b): a trade principally to avoid tax is ignored: the holding before it stands. -/
def afterTrade (before after : Nat) (purposeToAvoid : Bool) : Nat := if purposeToAvoid then before else after

/-- 95(7) -/
def stockDividend (_amount : Cents) : Cents := 0

/-- 95(4) "eligible controlled foreign affiliate". -/
def eligibleCfa (cfaNow cfaYearEnd : Bool) (participating : Nat) : Bool :=
  cfaNow && cfaYearEnd && decide (participating ≥ 9 * ppm / 10)

/-- 95(4) "relevant cost base". -/
def relevantCostBase (a b c : Cents) (eligible : Bool) (elected fairMarketValue : Cents) : Cents :=
  max (a + b - c) (if eligible then min elected fairMarketValue else 0)

/-- 95(9): tracked property and activities are a separate business unless already an investment business. -/
def separateBusiness (tracked alreadyInvestment : Bool) : Bool := tracked && !alreadyInvestment

/-- 95(10), (11), (13): the separate corporation applies. -/
def separateCorporation (cfa taxpayerHoldsTracking trackingClassHeld purposeToAvoid : Bool) : Bool :=
  !cfa && taxpayerHoldsTracking && trackingClassHeld && purposeToAvoid

/-- 95(12), (13): otherwise, a tracking interest held by the taxpayer or a non-arm's length person makes it a
controlled foreign affiliate. -/
def trackingCfa (separate heldByTaxpayerOrNal purposeToAvoid : Bool) : Bool :=
  !separate && heldByTaxpayerOrNal && purposeToAvoid

/-! ## Results -/

theorem equity_zero (w : World) (p t : Nat) : w.equity 0 p t = w.direct p t := rfl

theorem direct_le_equity (w : World) (k p t : Nat) : w.direct p t ≤ w.equity k p t := by
  cases k
  · exact Nat.le_refl _
  · exact Nat.le_add_right _ _

/-- A foreign affiliate has at least a 1% equity percentage. -/
theorem affiliate_one_percent (w : World) (k tp t : Nat) (r : List Nat) (nr n : Bool)
    (h : foreignAffiliate w k tp t r nr n = true) : w.equity k tp t ≥ ppm / 100 := by
  simp [foreignAffiliate] at h
  exact h.1.2

theorem nroic_none (w : World) (k tp t : Nat) (r : List Nat) (nr : Bool) : foreignAffiliate w k tp t r nr true = false := by
  simp [foreignAffiliate]

/-- Control by the taxpayer alone is control. -/
theorem controlled_by_taxpayer (ss : List Shareholder) (h : 2 * votesOf (ss.filter (·.taxpayer)) > votesOf ss) :
    controlled ss = true := by
  simp [controlled, h]

theorem lookThrough_le (h : Holder) (s i t : Nat) (hi : i ≤ t) : lookThrough h s i t ≤ s := by
  cases h <;> simp only [lookThrough]
  all_goals first
    | exact Nat.le_refl _
    | (split
       · exact Nat.zero_le _
       · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm t s]; exact Nat.mul_le_mul_left s hi))

theorem relevantCostBase_ge (a b c : Cents) (e : Bool) (x f : Cents) : a + b - c ≤ relevantCostBase a b c e x f :=
  Nat.le_max_left _ _

theorem not_eligible_rcb (a b c x f : Cents) : relevantCostBase a b c false x f = a + b - c := by
  simp [relevantCostBase]

theorem tracking_exclusive (h p : Bool) : trackingCfa true h p = false := by simp [trackingCfa]

theorem stock_dividend_nil (a : Cents) : stockDividend a = 0 := rfl

def explain (ss : List Shareholder) : Finding :=
  ⟨controlled ss,
    [⟨s!"The taxpayer's votes: {votesOf (ss.filter (·.taxpayer))} of {votesOf ss}.",
      "ITA 95(1) \"controlled foreign affiliate\" (a)"⟩,
     ⟨"Adding non-arm's length persons and up to four other Canadian-resident shareholders and their non-arm's length persons.",
      "ITA 95(1) \"controlled foreign affiliate\" (b)"⟩], []⟩

end Canteen.ITA.AffiliateStatus
