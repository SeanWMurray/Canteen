import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 135.1: tax deferred cooperative shares

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-135.1.txt`):

**135.1(1)** A *tax deferred cooperative share* is a share issued, after 2005 and before 2031, by an agricultural
cooperative corporation to an eligible member (a Canadian farmer, cooperative, farming corporation or partnership of
them) as a patronage payment, redeemable for no more than the patronage amount, of a class identified as such and not
redeemable within five years except on an *allowable disposition* (disability, terminal illness, ceasing to be a member,
or death). **(2)** The member includes the patronage amount not when the share is received but when it is disposed of:
in a year it includes the part of the year's shares it elects, plus its proceeds of disposition in excess of its *tax
paid balance* (what it elected to include earlier, less proceeds since). **(3)** The cooperative deducts such payments
only up to 85% of its income from business with members. **(4), (5)** Reducing the paid-up capital, or pledging the
share, is a disposition at the patronage amount, with a reacquisition at that cost. **(6)** No withholding on the issue;
**(7)** 15% withheld on the redemption (by the cooperative or a non-arm's length person), unless the holder is an exempt
plan trust. **(8)** 84(2) and (3) do not apply: the redemption is proceeds, not a dividend. **(9), (10)** A share
exchanged on a reorganization for an identical new share keeps its issue date, at nil proceeds.

Amounts are given. Withholding is rounded down to the cent.
-/

namespace Canteen.ITA.CooperativeShares

/-- 135.1(1) "eligible member". -/
inductive Member where
  | individual
  | cooperative
  | farmingCorporation
  | farmingPartnership
  | other
  deriving Repr, DecidableEq, Inhabited

/-- 135.1(1) "tax deferred cooperative share". -/
structure Share where
  issuedYear : Nat
  /-- The holder when it was issued, carrying on an agricultural business. -/
  member : Member
  agricultural : Bool := true
  /-- The patronage amount (what 135(7) would include for it), and the most redeemable for it. -/
  patronage : Cents
  redeemable : Cents
  /-- (d): the class bars redemption within five years (except allowable dispositions) and is identified as such. -/
  fiveYearClass : Bool := true
  /-- (c): deemed disposed of by (4). -/
  deemedDisposed : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Share.qualifies (s : Share) : Bool :=
  decide (2005 < s.issuedYear) && decide (s.issuedYear < 2031) && s.member != .other && s.agricultural &&
    decide (s.redeemable ≤ s.patronage) && s.fiveYearClass && !s.deemedDisposed

/-- 135.1(1) "allowable disposition": early, but on disability or terminal illness, ceasing membership, or death. -/
def allowable (yearsHeld : Nat) (disabledOrIll ceasedMember death : Bool) : Bool :=
  decide (yearsHeld < 5) && (disabledOrIll || ceasedMember || death)

/-- One of the member's years. -/
structure Year where
  /-- (2)(a)(i): the patronage amounts of the shares received in the year. -/
  received : Cents := 0
  /-- (2)(a)(ii): the amount it elects to include. -/
  elected : Cents := 0
  /-- (2)(b)(i): its proceeds of disposition of such shares in the year. -/
  proceeds : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (2)(a). -/
def Year.electedInclusion (y : Year) : Cents := min y.received y.elected

/-- 135.1(2): the year's inclusion, given the tax paid balance at the end of the year before. -/
def Year.inclusion (y : Year) (balance : Cents) : Cents := y.electedInclusion + (y.proceeds - (balance + y.electedInclusion))

/-- 135.1(1) "tax paid balance" at the end of the year. -/
def Year.balance (y : Year) (before : Cents) : Cents := before + y.electedInclusion - y.proceeds

/-- The inclusions year by year, from an opening balance. -/
def inclusions : Cents → List Year → List Cents
  | _, [] => []
  | b, y :: ys => y.inclusion b :: inclusions (y.balance b) ys

/-- 135.1(3): the cooperative's deduction for patronage paid in such shares. -/
def cooperativeDeduction (paidInShares memberIncome : Cents) : Cents := min paidInShares (85 * memberIncome / 100)

/-- 135.1(4), (5): deemed disposed of (and reacquired) at the patronage amount, on a reduction of paid-up capital other
than by redemption, or a pledge. -/
def deemedProceeds (s : Share) (pucReduced pledged : Bool) : Option Cents :=
  if pucReduced || pledged then some s.patronage else none

/-- 135.1(6), (7): the withholding on the issue (none) and on a redemption by the cooperative or a non-arm's length person. -/
def issueWithholding : Cents := 0

def redemptionWithholding (amount : Cents) (byCooperativeOrRelated exemptTrust : Bool) : Cents :=
  if byCooperativeOrRelated && !exemptTrust then 15 * amount / 100 else 0

def explain (b : Cents) (y : Year) : Finding :=
  let c := formatCents
  ⟨y.inclusion b > 0, [⟨s!"Cooperative shares: {c (y.inclusion b)} included; tax paid balance {c (y.balance b)}.",
    "ITA 135.1(2)"⟩], []⟩

/-! ## Truths -/

private theorem identity (e p t : Nat) : e + (p - (t + e)) + t = p + (t + e - p) := by omega

private theorem chain (i b p b' s q f : Nat) (a : i + b = p + b') (h : s + b' = q + f) : i + s + b = p + q + f := by
  omega

/-- Each year, what is included and the change in the tax paid balance account for the proceeds exactly: what is
included now plus the balance before equals the proceeds plus the balance after. -/
theorem accounts (y : Year) (b : Cents) : y.inclusion b + b = y.proceeds + y.balance b :=
  identity _ _ _

/-- Over any run of years, everything included plus the opening balance is the proceeds plus the closing balance: the
patronage is taxed once, when elected or when the shares are disposed of. -/
theorem lifetime : ∀ (b : Cents) (ys : List Year),
    (inclusions b ys).sum + b = (ys.map (·.proceeds)).sum + ys.foldl (fun t y => y.balance t) b
  | b, [] => by simp [inclusions]
  | b, y :: ys => by
    have h := lifetime (y.balance b) ys
    have a := accounts y b
    simp only [inclusions, List.sum_cons, List.map_cons, List.foldl_cons]
    exact chain _ _ _ _ _ _ _ a h

/-- No election and no disposition: nothing is included when the shares are received. -/
theorem deferred (r : Cents) (b : Cents) : ({ received := r } : Year).inclusion b = 0 := by
  simp [Year.inclusion, Year.electedInclusion]

/-- 135.1(3): never more than 85% of member income. -/
theorem cooperative_le (p m : Cents) : cooperativeDeduction p m ≤ 85 * m / 100 := Nat.min_le_right _ _

end Canteen.ITA.CooperativeShares
