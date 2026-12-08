import Canteen.ITA.S191.ExcludedDividends
import Canteen.ITA.S191.PreferredShareTax

/-!
# Transferring Part VI.1 tax to a related corporation: who may, filing, the purpose rule, consideration and joint
# liability: 191.3(1)(a), (b), (1.1), (2), (4), (6)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-191-191.3.txt`):

**191.3(1)** A taxable Canadian corporation related to the transferor (not merely through a 251(5)(b) right or Crown
control) (a) throughout the transferor's year and (b) throughout its own last year ending at or before then may agree to
pay part of the transferor's Part VI.1 tax for the year (other than tax another agreement already moved); the amount is
the transferor's deduction, the transferee's addition (its 191.1(1)(a)(iv) tax, which earns it the 110(1)(k)
deduction), and (e) both are jointly liable for it. **(1.1)** Property the transferee receives for the agreement: the
transferor disposes of it at its value and deducts nothing else; the transferee acquires it at that value and includes
nothing; no benefit is conferred on the transferor.

**(2)** The agreement is deemed not filed unless (a) in prescribed form, (b) filed by the transferor's Part VI.1 filing
date, or within 90 days of a notice of assessment (or of no tax) under Part VI.1 or I to either for the year, (c) with
certified copies of each corporation's directors' resolution (or the authorizing document of whoever administers it),
and (d) no amending agreement has since been filed (unless (4) applies). **(4)** If the main purpose of the two becoming
related was to transfer the benefit of the 110(1)(k) deduction to the transferee, the tax specified is deemed nil.
**(6)** On the joint liability, (a) the transferor's payments discharge both; (b) the transferee's discharge the
transferor's only as far as they bring the transferee's own liability below the jointly owed amount.

The relationships, filing facts and purpose are given. **(3)** (the Minister reassesses to give effect to the
agreement, despite 152(4), (5)) and **(5)** (the transferor may be assessed for the joint liability at any time) are
procedural. The tax shift itself is `ExcludedDividends.transferorTax`; 110(1)(k) is `PreferredShareTax.deduction`.
-/

namespace Canteen.ITA.LiabilityTransfer

open Canteen Canteen.ITA

structure Facts where
  /-- The transferor's Part VI.1 tax for the year but for the agreement (other than tax moved by another agreement). -/
  transferorTax : Cents
  /-- The amount the agreement specifies. -/
  specified : Cents
  /-- (1)(a), (b): related throughout both years, otherwise than through a 251(5)(b) right or Crown control. -/
  related : Bool := true
  /-- (2)(a), (c): prescribed form and both corporations' authorizations. -/
  formAndResolutions : Bool := true
  /-- (2)(b): filed by the transferor's Part VI.1 filing date, or within 90 days of a notice of assessment. -/
  onTime : Bool := true
  /-- (2)(d): an amending agreement has since been filed. -/
  amended : Bool := false
  /-- (4): the main purpose of becoming related was to transfer the 110(1)(k) benefit. -/
  purpose : Bool := false
  /-- The end of the transferee's year, for the 110(1)(k) multiple. -/
  transfereeYearEnd : Nat := 2026
  /-- (1.1): property given to the transferee for the agreement, its value and the transferor's cost of it. -/
  consideration : Option (Cents × Cents) := none
  deriving Repr, DecidableEq, Inhabited

/-- (2): the agreement counts as filed ((d) does not apply where (4) does). -/
def filed (f : Facts) : Bool := f.formAndResolutions && f.onTime && (!f.amended || f.purpose)

/-- (1), (4): the tax moved. -/
def transferred (f : Facts) : Cents :=
  if f.related && filed f && !f.purpose then min f.specified f.transferorTax else 0

def transferorTaxAfter (f : Facts) : Cents := ExcludedDividends.transferorTax f.transferorTax (transferred f)

/-- 110(1)(k): the transferee's deduction earned by the tax it takes on. -/
def transfereeDeduction (f : Facts) : Cents :=
  transferred f * PreferredShareTax.multiplierTenths f.transfereeYearEnd / 10

/-- (1.1)(a): the transferor's gain on the consideration (a loss is not given here). -/
def considerationGain (f : Facts) : Cents :=
  match f.consideration with
  | some (value, cost) => value - cost
  | none => 0

/-- (1.1)(b): the transferee's cost of the consideration. -/
def considerationCost (f : Facts) : Cents :=
  match f.consideration with
  | some (value, _) => value
  | none => 0

/-- (6): what the transferor still owes on the joint liability, given the transferee's total Part VI.1 liability and
each one's payments. -/
def transferorOwing (f : Facts) (transfereeTotal transferorPaid transfereePaid : Cents) : Cents :=
  min (transferred f - transferorPaid) (transfereeTotal - transfereePaid - transferorPaid)

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨transferred f > 0, [
    ⟨if !f.related then "Not related throughout both years: no agreement." else if !filed f then
        "The agreement is deemed not filed." else if f.purpose then
        "The corporations became related mainly to move the 110(1)(k) deduction: the tax specified is nil."
      else s!"{c (transferred f)} of Part VI.1 tax moves to the transferee.", "ITA 191.3(1), (2), (4)"⟩,
    ⟨s!"The transferor's tax is {c (transferorTaxAfter f)}; the transferee deducts {c (transfereeDeduction f)}.",
      "ITA 191.3(1)(c), (d); 110(1)(k)"⟩], []⟩

/-! ## Truths -/

theorem transferred_le (f : Facts) : transferred f ≤ f.transferorTax := by
  unfold transferred; split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

/-- The purpose rule leaves the tax where it was. -/
theorem purpose_nil (f : Facts) (h : f.purpose = true) : transferorTaxAfter f = f.transferorTax := by
  simp [transferorTaxAfter, ExcludedDividends.transferorTax, transferred, h]

/-- The transferor never owes more than the amount moved. -/
theorem owing_le (f : Facts) (t a b : Cents) : transferorOwing f t a b ≤ transferred f :=
  Nat.le_trans (Nat.min_le_left _ _) (Nat.sub_le _ _)

end Canteen.ITA.LiabilityTransfer
