import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 93, the rest, and section 93.1: foreign affiliate shares held through partnerships, stop-loss variants,
share-for-share exchanges, late elections

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-93-93.1.txt`). Subsections 93(1), (2) and
(2.01) are in `Canteen.ITA.AffiliateShareDisposition`.

**93(1.1), (1.11)** A corporation is deemed to elect under (1), designating the prescribed amount, when its affiliate
disposes of another affiliate's share at a gain, or a 90(3) election would make it realize a 40(3) gain.
**(1.2), (1.3)** On a partnership's disposition of affiliate shares, a member may designate up to its share of the
partnership's taxable gain (by the shares it was deemed by 93.1(1) to own before less after); twice the designation is
a dividend on those shares, and the member's taxable gain is reduced by it. Gains on excluded property are deemed
elected at the prescribed amount.

**(2.02), (2.1) to (2.32)** The (2.01) stop-loss applies equally to an allowable capital loss on a partnership's
disposition of affiliate shares, to a loss on an interest in a partnership holding them, and to an allowable capital
loss on a partnership's disposition of such an interest: the loss less (exempt dividends less earlier reductions), but
not below the lesser of the currency part and qualifying hedge gains. For the allowable capital loss variants, the
dividends and hedge gains are halved, and earlier reductions are converted between whole losses and allowable capital
losses (halved or doubled). A hedge gain on a debt or agreement that was itself hedged (a specified gain) does not
count. **(3)** An exempt dividend is the 113(1)(a) to (c) deductible part of a dividend to a Canadian corporation, or,
between affiliates, the part not from pre-acquisition surplus less the foreign tax on it.

**(4)** Where a taxpayer or affiliate acquires affiliate shares for other affiliate shares (unless excluded property of
an affiliate transferee or a 40(3.4) disposition), its loss is nil, and each acquired share's adjusted cost base is
bumped by ((A − B) × C / D) / E: the disposed shares' cost less their proceeds and stop-loss reductions, allocated by
class value, per share. **(5) to (7)** A (1) election up to three years late (or later or amended, with the Minister's
consent) is valid with a penalty: the lesser of ¼% of the designation per month and $100 per month, at most $8,000.

**93.1(1), (1.1)** For the listed provisions, partnership members own a partnership's shares by their share of the
value of the interests. **(2)** Members receive a partnership's dividends on affiliate shares in that proportion,
equally on each share. **(3)** A member of a member partnership is a member of the other, with its direct and indirect
rights. **(4)** A partnership whose members are all affiliates is a non-resident corporation for 95(2)(a)(ii)(D), and
resident in their common country if it carries on business only there. **(5), (6)** A partnership taxpayer related
(assuming 100 shares split by value) to a member corporation shares its foreign affiliates and qualifying interests,
for the FAPI and 95(2) provisions.

Gains, losses, exempt dividends, prescribed amounts, cost amounts, values and hedges' facts are given.
-/

namespace Canteen.ITA.PartnershipAffiliates

open Canteen

/-! ## 93(1.1) to (1.3) -/

/-- (1.1), (1.11): an election is deemed made, with the prescribed amount. -/
def deemedElection (affiliateGain deemed40_3 : Bool) : Bool := affiliateGain || deemed40_3

/-- (1.2): a partnership's disposition of affiliate shares. -/
structure PartnershipSale where
  /-- The partnership's taxable capital gain on the shares. -/
  partnershipGain : Cents
  /-- The member's taxable capital gain, before this subsection. -/
  memberGain : Cents
  /-- Shares the member was deemed by 93.1(1) to own immediately before and after. -/
  ownedBefore : Nat
  ownedAfter : Nat
  /-- Shares the partnership owned immediately before. -/
  partnershipShares : Nat
  designated : Cents
  /-- (1.3): the shares are excluded property of an affiliate member, and the prescribed amount applies. -/
  excludedProperty : Bool := false
  prescribed : Cents := 0
  deriving Repr

def PartnershipSale.disposed (p : PartnershipSale) : Nat := p.ownedBefore - p.ownedAfter

/-- (1.2)(a)(i): the cap on the designation. -/
def PartnershipSale.cap (p : PartnershipSale) : Cents :=
  if p.partnershipShares = 0 then 0 else p.partnershipGain * p.disposed / p.partnershipShares

def PartnershipSale.amount (p : PartnershipSale) : Cents :=
  if p.excludedProperty then p.prescribed else min p.designated p.cap

/-- (1.2)(a): the deemed dividend, twice the amount. -/
def PartnershipSale.dividend (p : PartnershipSale) : Cents := 2 * p.amount

/-- (1.2)(b): the member's taxable capital gain after. -/
def PartnershipSale.gainAfter (p : PartnershipSale) : Cents := p.memberGain - p.amount

/-! ## 93(2.02) to (3): the stop-loss variants -/

/-- What was disposed of, and by whom. -/
inductive Route where
  /-- (2), (2.01): a share, by the corporation or an affiliate: a loss. -/
  | share
  /-- (2.1), (2.11): a share, by a partnership: an allowable capital loss. -/
  | partnershipShare
  /-- (2.2), (2.21): an interest in a partnership holding the shares: a loss. -/
  | interest
  /-- (2.3), (2.31): an interest in another partnership, by a partnership: an allowable capital loss. -/
  | partnershipInterest
  deriving Repr, DecidableEq, Inhabited

def Route.halved : Route → Bool
  | .partnershipShare | .partnershipInterest => true
  | .share | .interest => false

/-- An earlier reduction, on its own route. -/
structure Prior where
  route : Route
  reduction : Cents
  deriving Repr

/-- The C items: an earlier reduction in the current measure (½ of a whole-loss reduction for an allowable capital
loss, twice an allowable capital loss reduction for a whole loss). -/
def convert (current : Route) (p : Prior) : Cents :=
  match current.halved, p.route.halved with
  | true, false => p.reduction / 2
  | false, true => 2 * p.reduction
  | _, _ => p.reduction

/-- A gain on a foreign currency debt or agreement, offered as a hedge. -/
structure Hedge where
  gain : Cents
  /-- Within 30 days of the disposition, the debt or agreement within 30 days of the acquisition. -/
  timely : Bool
  /-- With an arm's length person throughout. -/
  armsLength : Bool
  /-- Incurred in relation to (or principally to hedge) the acquisition. -/
  forAcquisition : Bool
  /-- (2.02), (2.12), (2.22), (2.32): a specified gain, the debt or agreement itself hedged by a non-arm's length
  agreement. -/
  hedgedAgain : Bool := false
  deriving Repr

def Hedge.counts (h : Hedge) : Bool := h.timely && h.armsLength && h.forAcquisition && !h.hedgedAgain

def hedgeTotal (hs : List Hedge) : Cents := ((hs.filter (·.counts)).map (·.gain)).sum

/-- A loss on one of the routes. -/
structure Loss where
  route : Route
  /-- A: the loss (or allowable capital loss) before this section. -/
  amount : Cents
  /-- The exempt dividends received on the shares (or those substituted) by the corporation, related corporations and
  their affiliates, in full. -/
  exemptDividends : Cents
  priors : List Prior := []
  /-- (b)(i): the part due to currency fluctuations. -/
  currencyPart : Cents := 0
  hedges : List Hedge := []
  deriving Repr

def Loss.b (l : Loss) : Cents := if l.route.halved then l.exemptDividends / 2 else l.exemptDividends
def Loss.c (l : Loss) : Cents := (l.priors.map (convert l.route)).sum
def Loss.formula (l : Loss) : Cents := l.amount - (l.b - l.c)
def Loss.hedgeAmount (l : Loss) : Cents :=
  if l.route.halved then hedgeTotal l.hedges / 2 else hedgeTotal l.hedges

/-- The loss as reduced: the greater of (a) and (b). -/
def Loss.reduced (l : Loss) : Cents := max l.formula (min l.currencyPart l.hedgeAmount)

/-- The reduction, for later C items. -/
def Loss.reduction (l : Loss) : Cents := l.amount - l.reduced

/-- (3)(b): an exempt dividend between affiliates. -/
def exemptBetweenAffiliates (dividend preAcquisition foreignTax : Cents) : Cents := (dividend - preAcquisition) - foreignTax

/-! ## 93(4) -/

/-- (4): applies to share-for-share exchanges among affiliates, unless the transferee is an affiliate and the shares
were its excluded property, or 40(3.4) applies. -/
def exchangeApplies (transfereeAffiliate excludedProperty rule40_3_4 : Bool) : Bool :=
  !(transfereeAffiliate && excludedProperty) && !rule40_3_4

/-- (4)(b): the bump to each share of a class: ((A − B) × C / D) / E. -/
def bump (cost proceeds reductions classValue totalValue classShares : Cents) : Cents :=
  if totalValue = 0 ∨ classShares = 0 then 0
  else (cost - (proceeds + reductions)) * classValue / totalValue / classShares

/-! ## 93(5) to (7) -/

/-- (5), (5.1): a late election is valid within 3 years, or later or amended with the Minister's consent. -/
def lateValid (monthsLate : Nat) (ministerConsents : Bool) : Bool := monthsLate ≤ 36 || ministerConsents

/-- (6): the penalty: the lesser of ¼% of the designation per month and $100 per month up to $8,000. -/
def penalty (designated : Cents) (months : Nat) : Cents :=
  min (designated * months / 400) (min 8000_00 (100_00 * months))

/-- (7): what remains to pay. -/
def penaltyOwing (assessed paid : Cents) : Cents := assessed - paid

/-! ## 93.1 -/

/-- 93.1(1), (2)(a), (6)(b)(ii): a member's proportion, by the value of its interest. -/
def byValue (x memberValue totalValue : Nat) : Nat := if totalValue = 0 then 0 else x * memberValue / totalValue

/-- 93.1(2)(b): the dividend per share. -/
def perShare (memberDividend shares : Cents) : Cents := if shares = 0 then 0 else memberDividend / shares

/-- 93.1(3): indirect rights through a chain of partnerships, as (numerator, denominator) at each tier. -/
def indirect (value : Nat) : List (Nat × Nat) → Nat
  | [] => value
  | (n, d) :: rest => indirect (if d = 0 then 0 else value * n / d) rest

/-- 93.1(4): a partnership of affiliates is a non-resident corporation; and resident in their common country if it
carries on business only there. -/
def deemedCorporation (allMembersAffiliates : Bool) : Bool := allMembersAffiliates
def deemedResident (allMembersAffiliates allInCountry businessOnlyThere : Bool) : Bool :=
  allMembersAffiliates && allInCountry && businessOnlyThere

/-- 93.1(5), (6): the member's shares of the assumed 100, and control (more than 50) making them related. -/
def assumedShares (memberValue totalValue : Nat) : Nat := byValue 100 memberValue totalValue
def sharesAffiliates (memberValue totalValue : Nat) : Bool := assumedShares memberValue totalValue > 50

/-! ## Results -/

theorem amount_le_cap (p : PartnershipSale) (h : p.excludedProperty = false) : p.amount ≤ p.cap := by
  simp only [PartnershipSale.amount, h]
  exact Nat.min_le_right _ _

theorem gainAfter_le (p : PartnershipSale) : p.gainAfter ≤ p.memberGain := Nat.sub_le _ _

theorem reduced_no_currency (l : Loss) (h : l.currencyPart = 0) : l.reduced = l.formula := by
  simp [Loss.reduced, h]

theorem reduced_le (l : Loss) (h : l.currencyPart ≤ l.amount) : l.reduced ≤ l.amount := by
  unfold Loss.reduced Loss.formula
  exact Nat.max_le.mpr ⟨Nat.sub_le _ _, Nat.le_trans (Nat.min_le_left _ _) h⟩

/-- A whole-loss reduction carried to an allowable capital loss and back is not more than it was. -/
private theorem halfBack (r : Nat) : 2 * (r / 2) ≤ r := by omega

theorem convert_round (r : Cents) : convert .share ⟨.partnershipShare, convert .partnershipShare ⟨.share, r⟩⟩ ≤ r :=
  halfBack r

theorem specified_excluded (h : Hedge) (hh : h.hedgedAgain = true) : h.counts = false := by
  simp [Hedge.counts, hh]

theorem penalty_cap (d : Cents) (m : Nat) : penalty d m ≤ 8000_00 :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _)

theorem byValue_le (x m t : Nat) (h : m ≤ t) : byValue x m t ≤ x := by
  unfold byValue
  split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm t x]; exact Nat.mul_le_mul_left x h)

theorem indirect_nil (v : Nat) : indirect v [] = v := rfl

def explain (l : Loss) : Finding :=
  ⟨l.reduced < l.amount,
    [⟨s!"Exempt dividends, net of earlier reductions: {l.b - l.c}.", "ITA 93(2.01), (2.11), (2.21), (2.31) (a)"⟩,
     ⟨s!"Currency part protected by hedges: {min l.currencyPart l.hedgeAmount}.", "ITA 93(2.01), (2.11), (2.21), (2.31) (b)"⟩,
     ⟨s!"Loss as reduced: {l.reduced}.", "ITA 93(2.01), (2.11), (2.21), (2.31)"⟩], []⟩

end Canteen.ITA.PartnershipAffiliates
