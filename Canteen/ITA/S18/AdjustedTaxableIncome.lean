import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Adjusted taxable income, specified pre-regime losses and exempt interest and financing expenses: 18.2(1)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18.2-1-pre-regime-exempt.txt`;
"adjusted taxable income" in `statute/ITA-18.2-core.txt`):

**18.2(1) "adjusted taxable income"** A + B − C. **A** = D − E: D the taxable income (or taxable income earned in
Canada) without 18.2(2), 12(1)(l.2), 111(1)(a.1) and 95(2)(f.11)(ii)(D); E the non-capital loss so computed, (a.1) a
111(1)(a) claim not reducing taxable income, and (b) for each controlled foreign affiliate, the part of its foreign
accrual property loss attributable to its interest and financing expenses included in the taxpayer's. **B** (other than
for exempt interest and financing expenses) (a) the interest and financing expenses; (b) capital cost allowance and
resource deductions (20(1)(a), 59.1(a), 66(4), 66.1(2), (3), 66.2(2), 66.21(4), 66.4(2), 66.7) other than their interest
part; (c) 20(16) terminal losses; (d) for a partnership, F × G − H: its CCA and terminal losses times the taxpayer's
specified proportion, less what is not deductible because of the at-risk rules; (e) the 111(1)(e) part for those; (f)
the 110(1)(k) deduction; (g) the 104(6) deduction not designated under 104(19) nor attributable to an amount 18.2(2)
denies; (h) I × J / K for each 111(1)(a) claim (other than of a specified pre-regime loss): I the claim, K the loss
year's non-capital loss, J the lesser of K and W − X − Y, W the loss year's interest and financing expenses and B
add-backs, X its C deductions, Y the controlled foreign affiliates' part; (i) 25% of claims of specified pre-regime
losses; (j) controlled foreign affiliates' earlier losses used; (k) losses of activities funded by exempt borrowing; (l)
investment tax credits that reduced capital cost in earlier years; and (m) 12(1)(x) assistance reducing cost. **C** (a)
the interest and financing revenues; (b), (c) recapture under 13(1) (and partnership shares); (d) 59(1), (3.2) and
59.1(b) inclusions; (e) for a corporation, 100/28 of the 126(1) credit (without 123.3, 123.4) and the 126(2) credit
times the relevant factor; (f) for a trust, its 126 credits ÷ (R × S), R the 122(1)(a) rate and S one plus the 120(1)
rate; (g) 110.5 additions; (h) 104(13) inclusions (not designated under 104(19) nor deducted in a controlled foreign
affiliate's FAPI under 94.2(3)(a)); (i) taxable income exempt by an Act of Parliament; and (j) income of activities
funded by exempt borrowing.

**"specified pre-regime loss"** A non-capital loss for a year ending before February 4, 2022, for which the taxpayer
elects (specifying the loss, its claims for the year and earlier years, and the year's adjusted taxable income) by the
filing-due date. **"exempt interest and financing expenses"** Those on a borrowing for an agreement with a public sector
authority to design, build and finance (and perhaps maintain and operate) its property, borne all or substantially all
by the authority, and paid to arm's length persons (or passed on to them).

Each amount is given; percentages and rates are in parts per million. Products and quotients are rounded down.
-/

namespace Canteen.ITA.AdjustedTaxableIncome

open Canteen

def ppm : Nat := 1000000

/-! ## Loss claims, B (h), (i) -/

structure LossClaim where
  /-- I: the 111(1)(a) claim this year. -/
  claimed : Cents
  /-- The loss year's end, and whether "specified pre-regime loss" was elected for it in time. -/
  lossYearEnd : Date
  elected : Bool := false
  /-- K: the loss year's non-capital loss. -/
  loss : Cents
  /-- W: the loss year's interest and financing expenses (with what 18.2(2) denied), B (b) to (g), (j) to (m)
  add-backs and 111(1)(a.1) deduction; X: its C (a) to (f), (h), (j) and 12(1)(l.2) amounts; Y: its controlled foreign
  affiliates' part. -/
  w : Cents
  x : Cents := 0
  y : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def LossClaim.preRegime (l : LossClaim) : Bool :=
  l.elected && decide (l.lossYearEnd.toDays < (⟨2022, 2, 4⟩ : Date).toDays)

/-- (h): I × J / K. -/
def LossClaim.h (l : LossClaim) : Cents :=
  if l.preRegime || l.loss = 0 then 0 else l.claimed * min l.loss (l.w - l.x - l.y) / l.loss

/-- (i): 25% of a claim of a specified pre-regime loss. -/
def LossClaim.i (l : LossClaim) : Cents := if l.preRegime then l.claimed / 4 else 0

/-! ## Partnership add-backs, B (d), C (c) -/

structure PartnershipShare where
  /-- F: the partnership's CCA and terminal losses (other than their interest part); O: its recapture. -/
  deductions : Cents := 0
  recapture : Cents := 0
  /-- G, P: the taxpayer's specified proportion (ppm). -/
  proportion : Nat
  /-- H: the part not deductible to it because of the at-risk rules. -/
  atRisk : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def PartnershipShare.addBack (p : PartnershipShare) : Cents := p.deductions * p.proportion / ppm - p.atRisk
def PartnershipShare.recaptureShare (p : PartnershipShare) : Cents := p.recapture * p.proportion / ppm

/-! ## Foreign tax credits, C (e), (f) -/

inductive Taxpayer where
  /-- (e): the 126(1) credit (without 123.3, 123.4), and the 126(2) credit (without 123.4) with the relevant factor
  (ppm). -/
  | corporation (nonBusinessCredit businessCredit : Cents) (relevantFactor : Nat)
  /-- (f): the 126(1), (2) credits, R the 122(1)(a) rate and S one plus the 120(1) rate (ppm). -/
  | trust (credits : Cents) (r s : Nat)
  | other
  deriving Repr, DecidableEq, Inhabited

def Taxpayer.creditGrossUp : Taxpayer → Cents
  | .corporation n b f => n * 100 / 28 + b * f / ppm
  | .trust q r s => if r * s = 0 then 0 else q * ppm * ppm / (r * s)
  | .other => 0

/-! ## The definition -/

structure Facts where
  /-- D, E: taxable income, the non-capital loss, a 111(1)(a) claim not reducing taxable income, and the controlled
  foreign affiliates' interest-related FAPL. -/
  taxableIncome : Cents
  nonCapitalLoss : Cents := 0
  unusedClaim : Cents := 0
  affiliateLoss : Cents := 0
  /-- B (a) to (c), (e) to (g), (j) to (m). -/
  ife : Cents := 0
  depreciation : Cents := 0
  terminalLoss : Cents := 0
  partnershipLossAddBack : Cents := 0
  partVI1 : Cents := 0
  trustDeduction : Cents := 0
  affiliatePriorLosses : Cents := 0
  exemptFundedLoss : Cents := 0
  creditsReducingCost : Cents := 0
  assistance : Cents := 0
  partnerships : List PartnershipShare := []
  lossClaims : List LossClaim := []
  /-- C (a), (b), (d), (g) to (j). -/
  ifr : Cents := 0
  recapture : Cents := 0
  resourceInclusions : Cents := 0
  section1105 : Cents := 0
  trustInclusions : Cents := 0
  exemptTaxableIncome : Cents := 0
  exemptFundedIncome : Cents := 0
  taxpayer : Taxpayer := .other
  deriving Repr, DecidableEq, Inhabited

def Facts.a (f : Facts) : Int := (f.taxableIncome : Int) - (f.nonCapitalLoss + f.unusedClaim + f.affiliateLoss : Nat)

def Facts.b (f : Facts) : Cents :=
  f.ife + f.depreciation + f.terminalLoss + (f.partnerships.map PartnershipShare.addBack).sum +
    f.partnershipLossAddBack + f.partVI1 + f.trustDeduction + (f.lossClaims.map LossClaim.h).sum +
    (f.lossClaims.map LossClaim.i).sum + f.affiliatePriorLosses + f.exemptFundedLoss + f.creditsReducingCost +
    f.assistance

def Facts.c (f : Facts) : Cents :=
  f.ifr + f.recapture + (f.partnerships.map PartnershipShare.recaptureShare).sum + f.resourceInclusions +
    f.taxpayer.creditGrossUp + f.section1105 + f.trustInclusions + f.exemptTaxableIncome + f.exemptFundedIncome

/-- "adjusted taxable income", which may be negative. -/
def Facts.ati (f : Facts) : Int := f.a + f.b - f.c

/-! ## Exempt interest and financing expenses -/

structure Borrowing where
  /-- (a), (b): for an agreement with a public sector authority to design, build and finance its property. -/
  publicPartnership : Bool := true
  /-- (c): all or substantially all borne by the authority. -/
  borneByAuthority : Bool := true
  /-- (d): paid to arm's length persons, or passed on to them. -/
  armsLength : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Borrowing.exempt (b : Borrowing) : Bool := b.publicPartnership && b.borneByAuthority && b.armsLength

/-! ## Truths -/

theorem pre_regime_no_h (l : LossClaim) (h : l.preRegime = true) : l.h = 0 := by simp [LossClaim.h, h]

theorem h_le_claim (l : LossClaim) : l.h ≤ l.claimed := by
  unfold LossClaim.h; split
  · exact Nat.zero_le _
  · rename_i hk
    have hpos : 0 < l.loss := Nat.pos_of_ne_zero (fun h0 => hk (by simp [h0]))
    exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm l.loss]; exact Nat.mul_le_mul_left _ (Nat.min_le_left _ _))

theorem ati_plain (t : Cents) : ({ taxableIncome := t } : Facts).ati = t := by
  simp [Facts.ati, Facts.a, Facts.b, Facts.c, Taxpayer.creditGrossUp]

def explain (f : Facts) : Finding :=
  ⟨decide (0 < f.ati), [⟨s!"Adjusted taxable income: {f.ati} cents.", "ITA 18.2(1)"⟩], []⟩

end Canteen.ITA.AdjustedTaxableIncome
