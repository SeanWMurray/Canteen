import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 219(4), (5.1) to (5.3), (7), (8); 138(12) "surplus funds derived from operations": the branch tax on
# non-resident insurers

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-219-4-8-138-12-surplus-funds.txt`):

**219(4)** A non-resident insurer pays no 219(1) branch tax. Instead, when it elects to deduct an amount in computing
its Canadian investment fund at the end of the next year (taking it out of the property backing its Canadian
business), it pays 25% of the amount elected (less any 219(5.2) amount for the year), up to the excess of (a) its
surplus funds derived from operations (plus the excess of value over proceeds on certain pre-1988 transfers to related
Canadian corporations), less amounts already taxed, its accumulated 1968 deficit over its 1968 reserves, its 1964-1968
non-life losses and its earlier 219(5.2) amounts, over (b) its attributed surplus for the year.

**138(12) "surplus funds derived from operations"** (A + B + C) − (D + E + F + G): its incomes from insurance businesses
since 1969 (A), certain pre-1977 losses deemed deductible (B), and gains on non-segregated Canadian insurance property
not otherwise included (C); less its losses (D), such losses on that property (E), its Part I, provincial, I.3 and VI
taxes (F) and its gifts (G).

**219(5.1)** An insurer ceasing to carry on all or substantially all of an insurance business in Canada pays 25% of the
219(4)(a) amount attributable to it, less **(5.2)** what it and a *qualified related corporation* to which it transferred
the business under 138(11.5) jointly elect, up to the lesser of that amount and the paid-up capital and contributed
surplus of the shares it took back. **(5.3)** The corporation is deemed to pay the insurer a dividend of its *tax deferred
account* (**(7)**: the elections less deemed dividends) if it ceases to be a qualified related corporation, or of the
account's excess over its paid-up capital and contributed surplus. **(8)** A qualified related corporation is a Canadian
resident all of whose voting shares are held within the insurer's wholly-owned group.
-/

namespace Canteen.ITA.InsurerBranchTax

/-- 138(12) "surplus funds derived from operations": the totals since 1969. -/
structure Operations where
  incomes : Int            -- A
  deemedLosses : Int := 0  -- B
  otherGains : Int := 0    -- C
  losses : Int := 0        -- D
  otherLosses : Int := 0   -- E
  taxes : Int := 0         -- F
  gifts : Int := 0         -- G
  deriving Repr

def Operations.surplusFunds (o : Operations) : Int :=
  (o.incomes + o.deemedLosses + o.otherGains) - (o.losses + o.otherLosses + o.taxes + o.gifts)

structure Facts where
  operations : Operations
  /-- 219(4)(a)(i.1): value over proceeds on pre-1988 transfers of designated insurance property. -/
  transferExcess : Cents := 0
  /-- (ii) to (v): amounts taxed under Part XIV before, the 1968 deficit excess, the 1964-1968 losses, and earlier
  219(5.2) amounts. -/
  previouslyTaxed : Cents := 0
  items1968 : Cents := 0
  priorElections52 : Cents := 0
  /-- (b): the attributed surplus for the year (Reg. 2400). -/
  attributedSurplus : Cents
  deriving Repr

/-- 219(4)(a). -/
def Facts.accumulated (f : Facts) : Cents :=
  (f.operations.surplusFunds + f.transferExcess - (f.previouslyTaxed + f.items1968 + f.priorElections52)).toNat

/-- 219(4): the most that may be elected and taxed. -/
def Facts.ceiling (f : Facts) : Cents := f.accumulated - f.attributedSurplus

/-- 219(4): 25% of the amount elected (to the ceiling) less the year's 219(5.2) amount. -/
def tax (f : Facts) (elected election52 : Cents) : Cents := 25 * (min elected f.ceiling - election52) / 100

/-- 219(5.2): the most the insurer and the qualified related corporation may elect. -/
def maxElection (attributable pucAndSurplus : Cents) : Cents := min attributable pucAndSurplus

/-- 219(5.1): the tax on ceasing to carry on the business. -/
def cessationTax (attributable election52 : Cents) : Cents := 25 * (attributable - min election52 attributable) / 100

/-- 219(7) "tax deferred account": the elections less the deemed dividends. -/
def taxDeferredAccount (elections deemedDividends : Cents) : Cents := elections - deemedDividends

/-- 219(5.3): the dividend deemed paid by the qualified related corporation. -/
def deemedDividend (account pucAndSurplus : Cents) (stillQualified : Bool) : Cents :=
  if stillQualified then account - pucAndSurplus else account

/-- 219(8): resident in Canada, and all its full voting shares held within the insurer's wholly-owned group. -/
def qualifiedRelated (resident ownedWithinGroup : Bool) : Bool := resident && ownedWithinGroup

/-! ## Results -/

/-- The tax is at most 25% of the ceiling: profits within the attributed surplus are never taxed. -/
theorem tax_le (f : Facts) (e e52 : Cents) : tax f e e52 ≤ 25 * f.ceiling / 100 := by
  unfold tax
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  exact Nat.le_trans (Nat.sub_le _ _) (Nat.min_le_right _ _)

/-- Leaving the profits in the Canadian fund: no election, no tax. -/
theorem no_election (f : Facts) (e52 : Cents) : tax f 0 e52 = 0 := by
  simp [tax]

private theorem zero_sub (a e : Nat) (h : a ≤ e) : a - min e a = 0 := by omega

/-- 219(5.1), (5.2): a transfer to a qualified related corporation for shares with paid-up capital and surplus at least
the amount defers the whole tax. -/
theorem rollover_defers (attributable puc : Cents) (h : attributable ≤ puc) :
    cessationTax attributable (maxElection attributable puc) = 0 := by
  unfold cessationTax maxElection
  rw [Nat.min_eq_left h, Nat.min_self, Nat.sub_self]

private theorem restore (a p : Nat) : a - (a - p) ≤ p := by omega

/-- 219(5.3): after the deemed dividend, the account no longer exceeds the paid-up capital and surplus. -/
theorem account_restored (account puc : Cents) :
    taxDeferredAccount account (deemedDividend account puc true) ≤ puc := by
  unfold taxDeferredAccount deemedDividend
  simp only [ite_true]
  exact restore _ _

/-- Ceasing to qualify: the whole account is a dividend. -/
theorem ceases (account puc : Cents) : taxDeferredAccount account (deemedDividend account puc false) = 0 := by
  simp [taxDeferredAccount, deemedDividend]

def explain (f : Facts) (e e52 : Cents) : Finding :=
  ⟨tax f e e52 > 0, [⟨s!"Branch tax on {formatCents (min e f.ceiling)} elected out of the Canadian investment fund: {formatCents (tax f e e52)}.",
    "ITA 219(4)"⟩], []⟩

end Canteen.ITA.InsurerBranchTax
