import Canteen.Core.StatuteSyntax
import Canteen.Core.Answer
import Canteen.Core.Money

/-!
# Subsections 112(2) to (2.9): the dividend deduction from non-residents, and its denials

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-112-1-2.9.txt`):

**112(1)** A corporation deducts taxable dividends from a taxable Canadian corporation, or from a resident corporation
it controls (`IntercorporateDividends`). **112(2)** It deducts a share of a dividend from a non-resident corporation
(not its foreign affiliate) taxable under 2(3) that has carried on business in Canada through a permanent establishment
since June 18, 1971: the payer's taxable income earned in Canada for the preceding year over what its taxable income
would have been if resident.

No deduction under (1) or (2) (or 138(6)) where:
* **(2.1)** a specified financial institution receives it on a term preferred share acquired in the ordinary course of
  its business;
* **(2.2)** the share was issued after June 18, 1987 (or (2.22) a guarantee was given later) and a specified financial
  institution (or a person related to one), not the issuer nor an individual, is obliged under a guarantee agreement,
  given as part of the series that included the issue, to limit the holder's loss or ensure its earnings; except, by
  **(2.21)**, (a) a distress share ("term preferred share" (e)), (b) a grandfathered or prescribed share or a taxable
  preferred share issued before December 16, 1987, (c) a listed taxable preferred share guaranteed only by the issuer and
  related persons, unless the recipient group holds more than 10% of the guaranteed shares, or (d) a share neither
  acquired nor guaranteed in the ordinary course of business, whose issuer is related to both the holder and the
  guarantor;
* **(2.3)** there is a dividend rental arrangement for the share (248(1): mainly to receive the dividend while another
  bears the risk of loss or opportunity for gain);
* **(2.4)** the share is not an exempt share and (a) someone is obliged to reduce an investor's loss on it (including,
  (2.8), losses on related obligations and shares in the series), with property securing the undertaking, or (b) the
  consideration for it includes an investor's obligation to make payments included in the issuer's income (other than
  an obligation of a corporation related to the issuer, ignoring 251(5)(b) and, (2.9), relationships made to avoid this
  limit), or a right to such payments that may revert to an investor; but, by **(2.5)**, only where the share was issued
  or acquired as part of a series that lets a corporation earn investment income taxed at less than it would be alone.
  **(2.6), (2.7)** An exempt share is a prescribed share, one issued before November 28, 1986 (unless changed since),
  or a distress share.

Each condition is a fact or a judgment call. The 112(2) proportion is rounded down to the cent.
-/

namespace Canteen.ITA.DividendDeductionDenial

/-- 112(2): a dividend from a non-resident corporation. -/
structure NonResidentPayer where
  /-- Not a foreign affiliate; taxable under 2(3); a permanent establishment in Canada since June 18, 1971. -/
  qualifies : Bool := true
  /-- The payer's taxable income earned in Canada for the preceding year, and its taxable income for it if resident. -/
  earnedInCanada : Cents
  ifResident : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 112(2): the deduction for a dividend of `amount`. -/
def NonResidentPayer.deduction (p : NonResidentPayer) (amount : Cents) : Cents :=
  if !p.qualifies || p.ifResident = 0 then 0 else amount * min p.earnedInCanada p.ifResident / p.ifResident

/-- 112(2.2), (2.21): a guarantee agreement on the share. -/
structure Guarantee where
  /-- (2.2)(a): the guarantor is a specified financial institution or a person specified in relation to one, not the
  issuer nor an individual. -/
  byFinancialInstitution : Bool := true
  /-- (2.2)(a)(i), (ii): it limits the holder's loss or ensures its earnings. -/
  limitsLossOrEnsuresEarnings : Bool := true
  /-- (2.2)(b), (2.22)(a): given in the series that included the issue (after June 18, 1987). -/
  inSeries : Bool := true
  /-- (2.21)(a): a distress share; (b) grandfathered, prescribed, or a taxable preferred share issued before
  December 16, 1987. -/
  distress : Bool := false
  grandfathered : Bool := false
  /-- (2.21)(c): a listed taxable preferred share guaranteed only by the issuer and related persons, and the recipient
  group's share (basis points) of the guaranteed shares. -/
  listedIssuerGuaranteed : Bool := false
  groupShareBp : Nat := 0
  /-- (2.21)(d): not acquired, nor guaranteed, in the ordinary course of business, the issuer related to both. -/
  intraGroup : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 112(2.21): an exception applies. -/
def Guarantee.excepted (g : Guarantee) : Bool :=
  g.distress || g.grandfathered || (g.listedIssuerGuaranteed && decide (g.groupShareBp ≤ 1000)) || g.intraGroup

/-- 112(2.2): the guaranteed share rule denies the deduction. -/
def Guarantee.denies (g : Guarantee) : Bool := g.byFinancialInstitution && g.limitsLossOrEnsuresEarnings && g.inSeries && !g.excepted

/-- 112(2.4) to (2.9): a collateralized share. -/
structure Collateral where
  /-- (2.6), (2.7): an exempt share. -/
  exempt : Bool := false
  /-- (2.4)(a), (2.8): an undertaking to reduce an investor's loss, secured by property. -/
  securedUndertaking : Bool := false
  /-- (2.4)(b)(i): consideration includes an investor's obligation to make payments included in the issuer's income;
  `fromRelated`: the obligor was related to the issuer (ignoring 251(5)(b); with (2.9), not if related to avoid). -/
  investorObligation : Bool := false
  fromRelated : Bool := false
  /-- (2.4)(b)(ii): a right to payments included in the issuer's income that may revert to an investor. -/
  revertingRight : Bool := false
  /-- (2.5): issued or acquired in a series that lets a corporation earn investment income taxed at less than alone.
  Often a judgment call. -/
  taxReduction : Answer := .fact true
  deriving Repr, Inhabited

/-- 112(2.4), (2.5): the collateralized share rule denies the deduction. -/
def Collateral.denies (c : Collateral) : Bool :=
  !c.exempt && c.taxReduction.value &&
    (c.securedUndertaking || (c.investorObligation && !c.fromRelated) || c.revertingRight)

structure Facts where
  /-- The dividend. -/
  amount : Cents
  /-- Deductible under 112(1) (a taxable dividend from a taxable Canadian corporation or a controlled resident one),
  or the non-resident payer for 112(2). -/
  under112_1 : Bool := true
  nonResident : Option NonResidentPayer := none
  /-- (2.1): a specified financial institution, on a term preferred share acquired in the ordinary course of business
  (or a mutual fund or investment corporation share after a 131(10) election). -/
  institutionalTermPreferred : Bool := false
  guarantee : Option Guarantee := none
  /-- (2.3): a dividend rental arrangement of the recipient (or its partnership or trust) for the share. Often a judgment
  call. -/
  dividendRental : Answer := .fact false
  collateral : Option Collateral := none
  deriving Repr, Inhabited

/-- What would be deductible under (1) or (2). -/
def gross (f : Facts) : Cents :=
  match f.nonResident with
  | some p => p.deduction f.amount
  | none => if f.under112_1 then f.amount else 0

/-- (2.1) to (2.4): a denial applies. -/
def denied (f : Facts) : Bool :=
  f.institutionalTermPreferred || (f.guarantee.map Guarantee.denies).getD false || f.dividendRental.value ||
    (f.collateral.map Collateral.denies).getD false

/-- The deduction. -/
def deduction (f : Facts) : Cents := if denied f then 0 else gross f

def judgments (f : Facts) : List String :=
  mergeIds f.dividendRental.judgments ((f.collateral.map fun c => c.taxReduction.judgments).getD [])

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨deduction f > 0, [
    if f.institutionalTermPreferred then ⟨"A term preferred share held by a financial institution in the course of its business.", "ITA 112(2.1)"⟩
    else if (f.guarantee.map Guarantee.denies).getD false then ⟨"A share guaranteed by a financial institution.", "ITA 112(2.2)"⟩
    else if f.dividendRental.value then ⟨"A dividend rental arrangement: someone else bears the risk on the share.", "ITA 112(2.3)"⟩
    else if (f.collateral.map Collateral.denies).getD false then ⟨"A collateralized share, in a series reducing tax on investment income.", "ITA 112(2.4), (2.5)"⟩
    else ⟨s!"Of the {c f.amount} dividend, {c (gross f)} is deductible.", if f.nonResident.isSome then "ITA 112(2)" else "ITA 112(1)"⟩],
    judgments f⟩

/-! ## Truths -/

/-- Never more than the dividend. -/
theorem deduction_le (f : Facts) : deduction f ≤ f.amount := by
  unfold deduction gross; split
  · exact Nat.zero_le _
  · split
    · rename_i p _
      unfold NonResidentPayer.deduction; split
      · exact Nat.zero_le _
      · rename_i h
        have hp : 0 < p.ifResident := by
          rcases Nat.eq_zero_or_pos p.ifResident with h0 | h0
          · simp [h0] at h
          · exact h0
        exact Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul_left _ (Nat.min_le_right _ _)) (Nat.le_of_eq (Nat.mul_comm _ _)))
    · split
      · exact Nat.le_refl _
      · exact Nat.zero_le _

/-- 112(2.3): a dividend rental arrangement leaves nothing deductible. -/
theorem rental_nil (f : Facts) (h : f.dividendRental.value = true) : deduction f = 0 := by
  simp [deduction, denied, h]

/-- 112(2.21)(a): a distress preferred share is outside the guaranteed share rule. -/
theorem distress_excepted (g : Guarantee) (h : g.distress = true) : g.denies = false := by
  simp [Guarantee.denies, Guarantee.excepted, h]

/-- 112(2.5): without the tax reduction, the collateralized share rule never applies. -/
theorem no_reduction (c : Collateral) (h : c.taxReduction.value = false) : c.denies = false := by
  simp [Collateral.denies, h]

/-- 112(2): a payer all of whose taxable income was earned in Canada gives a full deduction. -/
theorem all_in_canada (p : NonResidentPayer) (a : Cents) (h : p.qualifies = true) (hp : 0 < p.ifResident)
    (he : p.ifResident ≤ p.earnedInCanada) : p.deduction a = a := by
  simp [NonResidentPayer.deduction, h, Nat.pos_iff_ne_zero.mp hp, Nat.min_eq_right he, Nat.mul_div_cancel _ hp]

end Canteen.ITA.DividendDeductionDenial
