import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Part II.1, section 183.1: tax on dividend substitutes paid by public corporations

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-183.1.txt`):

**183.1(1)** The Part applies to a corporation (other than a mutual fund corporation) that at any time in the year was a
public corporation, or a Canadian resident with a class of shares traded on the open market.

**(2)** Where, as part of a transaction or series, the corporation or a non-arm's length person pays an amount as
proceeds of disposition of property that may reasonably be considered paid in place of dividends the corporation would
otherwise have paid in the normal course, the corporation pays tax of 45% of that amount. **(3)** If a stock dividend
was issued for less than the share's value and the corporation (or a non-arm's length person) bought back that or another
of its shares for more than its paid-up capital, the excess is such a substitute. **(4)** So is the part of the price of
a share bought back that pays for a declared but unpaid dividend on it, even if the dividend is later paid. **(5)** A
payment by the corporation to another person to pay the proceeds is paid indirectly by the corporation. **(6)** None of
this applies unless a purpose was to let individual or non-resident shareholders receive proceeds instead of dividends
on publicly traded shares. **(7)** The capital gain is not eligible for the capital gains exemptions.
-/

namespace Canteen.ITA.DividendSubstitutes

structure Corporation where
  publicCorporation : Bool
  /-- Resident in Canada with a class of shares traded on the open market. -/
  residentTraded : Bool := false
  mutualFund : Bool := false
  deriving Repr

def Corporation.subject (c : Corporation) : Bool := !c.mutualFund && (c.publicCorporation || c.residentTraded)

structure Payment where
  /-- Proceeds of disposition paid by the corporation or a non-arm's length person, directly or through another
  ((5)). -/
  proceeds : Cents
  /-- (2)(b): the portion reasonably considered a substitute for normal-course dividends. -/
  substitutePortion : Cents := 0
  /-- (3): the shares were bought back after a stock dividend issued below value: the paid-up capital of the shares. -/
  afterStockDividend : Bool := false
  paidUpCapital : Cents := 0
  /-- (4): the part of the price paying for a declared, unpaid dividend. -/
  declaredDividendPart : Cents := 0
  /-- (6): a purpose was to let individual or non-resident shareholders take proceeds instead of dividends. -/
  purpose : Bool
  deriving Repr

/-- (2) to (4): the amount treated as a dividend substitute (never more than the proceeds). -/
def Payment.substitute (p : Payment) : Cents :=
  let stock := if p.afterStockDividend then p.proceeds - p.paidUpCapital else 0
  min p.proceeds (max p.substitutePortion (max stock p.declaredDividendPart))

/-- (2), (6): the 45% tax. -/
def tax (c : Corporation) (p : Payment) : Cents :=
  if c.subject && p.purpose then 45 * p.substitute / 100 else 0

/-- (7): whether the capital gains exemption is denied on the gain. -/
def exemptionDenied (c : Corporation) (p : Payment) : Bool := tax c p > 0

/-! ## Results -/

theorem tax_le (c : Corporation) (p : Payment) : tax c p ≤ 45 * p.proceeds / 100 := by
  unfold tax
  split
  · exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.min_le_left _ _))
  · exact Nat.zero_le _

theorem no_purpose (c : Corporation) (p : Payment) (h : p.purpose = false) : tax c p = 0 := by simp [tax, h]

theorem mutual_fund (c : Corporation) (p : Payment) (h : c.mutualFund = true) : tax c p = 0 := by
  simp [tax, Corporation.subject, h]

/-- (3): a buyback after a below-value stock dividend is taxed at least on the premium over paid-up capital. -/
theorem premium (c : Corporation) (p : Payment) (hs : c.subject = true) (hp : p.purpose = true)
    (h : p.afterStockDividend = true) : 45 * (p.proceeds - p.paidUpCapital) / 100 ≤ tax c p := by
  simp only [tax, hs, hp, Bool.and_self, ite_true, Payment.substitute, h]
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_left
  exact Nat.le_min.mpr ⟨Nat.sub_le _ _, Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_right _ _)⟩

def explain (c : Corporation) (p : Payment) : Finding :=
  ⟨tax c p > 0, [⟨s!"Part II.1 tax of {formatCents (tax c p)} on {formatCents p.substitute} paid in place of dividends.",
    "ITA 183.1(2)"⟩], []⟩

end Canteen.ITA.DividendSubstitutes
