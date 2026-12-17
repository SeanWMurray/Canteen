import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S91.ForeignAccrualPropertyIncome

/-!
# Foreign accrual tax paid through foreign consolidation or loss transfers: Regulations 5907(1.3) to (1.7)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5907-1.3-1.7.txt`):

**5907(1.3)** For paragraph (b) of "foreign accrual tax" in 95(1), subject to (1.4): (a) where a foreign affiliate (or
a shareholder affiliate of it) and other corporations resident in its country determine their income tax on a
consolidated or combined basis, an amount the affiliate pays to those corporations, to the extent it can reasonably be
regarded as the tax that the affiliate would otherwise have paid on an amount included under 91(1) in the taxpayer's
income, is foreign accrual tax applicable to that amount; (b) likewise where the affiliate deducts a loss of another
corporation in its country (the loss transferor) and pays the transferor for the tax it would otherwise have paid.

**(1.4)** The prescribed amount is reduced to the extent it is in respect of the portion of the other corporation's
loss or capital loss that would not be a foreign accrual property loss or foreign accrual capital loss of a controlled
foreign affiliate of a relevant person of the taxpayer (reading 5903(4) and 5903.1(4) out). **(1.7)** It is further
reduced to the extent it is in respect of the portion of a capital loss that the particular affiliate could not have
deducted in computing its foreign accrual property income had it incurred the loss.

**(1.5)** A (1.4) reduction becomes foreign accrual tax applicable to the FAPI amount in the taxpayer's year that
includes the last day of the affiliate's designated year, if any. **(1.6)** That is the year by which (a) all the
group's losses for their years ending in the FAPI year would, ignoring foreign accrual property income, reasonably have
been fully deducted against the group's income, (b) the taxpayer shows that no other losses were or could have been
deducted against that income, and (c) the year ends in one of the taxpayer's five years after the FAPI year.

Amounts reasonably regarded as tax or as attributable to each portion of a loss, and when the losses are absorbed,
are given. Years are counted from the taxpayer's FAPI year (0).
-/

namespace Canteen.ITA.ConsolidatedFat

open Canteen Canteen.ITA

/-- How the affiliate pays for the tax relief. -/
inductive Basis where
  /-- (1.3)(a): consolidated or combined filing. -/
  | consolidated
  /-- (1.3)(b): a loss transferred from another corporation. -/
  | lossTransfer
  deriving Repr, DecidableEq

/-- The affiliate's payment to the other group corporations. -/
structure Payment where
  basis : Basis
  paid : Cents
  /-- The tax the affiliate would otherwise have paid on the FAPI amount, without consolidation or the transferred
  loss. -/
  taxOtherwise : Cents
  /-- (1.4): the part of the prescribed amount in respect of loss portions that would not be FAPL or FACL of a
  controlled foreign affiliate of a relevant person. -/
  nonFapiLossPart : Cents := 0
  /-- (1.7): the part in respect of capital loss portions the affiliate could not have deducted against its FAPI. -/
  nonDeductibleCapitalLossPart : Cents := 0
  /-- (1.6)(a), (c): the year (counting from the FAPI year) in which the group's losses are fully absorbed, if any. -/
  absorbedIn : Option Nat := none
  /-- (1.6)(b): the taxpayer shows no other losses were or could have been deducted against that income. -/
  shownNoOtherLosses : Bool := false
  deriving Repr, DecidableEq

/-- (1.3): the amount prescribed as foreign accrual tax. -/
def Payment.prescribed (p : Payment) : Cents := min p.paid p.taxOtherwise

/-- (1.4): the prescribed amount after the reduction for losses that are not FAPL or FACL. -/
def Payment.after14 (p : Payment) : Cents := p.prescribed - min p.nonFapiLossPart p.prescribed

/-- (1.4): the reduction itself. -/
def Payment.reduction14 (p : Payment) : Cents := p.prescribed - p.after14

/-- (1.7): foreign accrual tax in the FAPI year. -/
def Payment.fatNow (p : Payment) : Cents := p.after14 - min p.nonDeductibleCapitalLossPart p.after14

/-- (1.6): the designated year, counting from the FAPI year. -/
def Payment.designatedYear (p : Payment) : Option Nat :=
  match p.absorbedIn with
  | some k => if p.shownNoOtherLosses && decide (1 ≤ k) && decide (k ≤ 5) then some k else none
  | none => none

/-- (1.5): foreign accrual tax applicable to the FAPI amount in a later year `k`. -/
def Payment.fatLater (p : Payment) (k : Nat) : Cents := if p.designatedYear = some k then p.reduction14 else 0

/-- 91(4) in the FAPI year, with this foreign accrual tax added to the holding's other foreign accrual tax. -/
def deductionNow (x : ForeignAccrualPropertyIncome.Affiliate) (h : ForeignAccrualPropertyIncome.Holding)
    (p : Payment) : Cents :=
  ForeignAccrualPropertyIncome.foreignTaxDeduction x { h with foreignAccrualTax := h.foreignAccrualTax + p.fatNow }

def explain (p : Payment) : Finding :=
  let c := formatCents
  ⟨decide (p.fatNow > 0), [
    ⟨s!"Of {c p.paid} paid within the group, {c p.prescribed} is prescribed; {c p.fatNow} is foreign accrual tax now.",
      "ITR 5907(1.3), (1.4), (1.7)"⟩,
    ⟨match p.designatedYear with
      | some k => s!"{c p.reduction14} becomes foreign accrual tax in year {k} after the FAPI year."
      | none => "The loss reduction is not recovered.",
      "ITR 5907(1.5), (1.6)"⟩], []⟩

/-! ## Truths -/

private theorem sub_min_le (a b : Nat) : a - min b a ≤ a := Nat.sub_le _ _
private theorem sub_sub_min (a b : Nat) : a - (a - min b a) ≤ b := by omega

/-- Foreign accrual tax now never exceeds what was paid, or the tax otherwise payable. -/
theorem now_le (p : Payment) : p.fatNow ≤ p.paid ∧ p.fatNow ≤ p.taxOtherwise := by
  have h1 : p.fatNow ≤ p.after14 := sub_min_le _ _
  have h2 : p.after14 ≤ p.prescribed := sub_min_le _ _
  exact ⟨Nat.le_trans (Nat.le_trans h1 h2) (Nat.min_le_left _ _),
    Nat.le_trans (Nat.le_trans h1 h2) (Nat.min_le_right _ _)⟩

/-- The (1.4) reduction never exceeds the loss part it is for. -/
theorem reduction_le (p : Payment) : p.reduction14 ≤ p.nonFapiLossPart := sub_sub_min _ _

/-- What is allowed now and what is reduced together never exceed the prescribed amount. -/
theorem split (p : Payment) : p.after14 + p.reduction14 = p.prescribed := by
  unfold Payment.reduction14
  exact Nat.add_sub_of_le (sub_min_le _ _)

/-- The reduction is recovered only within the five years after the FAPI year. -/
theorem within_five (p : Payment) (k : Nat) (h : p.fatLater k > 0) : 1 ≤ k ∧ k ≤ 5 := by
  unfold Payment.fatLater at h
  split at h
  · rename_i hk
    unfold Payment.designatedYear at hk
    split at hk
    · rename_i j _
      split at hk
      · rename_i hc
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
        cases hk; exact ⟨hc.1.2, hc.2⟩
      · cases hk
    · cases hk
  · exact absurd h (Nat.lt_irrefl 0)

/-- Without the taxpayer showing no other losses were used, nothing is recovered. -/
theorem needs_showing (p : Payment) (h : p.shownNoOtherLosses = false) (k : Nat) : p.fatLater k = 0 := by
  unfold Payment.fatLater Payment.designatedYear
  cases p.absorbedIn <;> simp [h]

/-- `explain` concludes whether there is foreign accrual tax in the FAPI year. -/
theorem explain_sound (p : Payment) : (explain p).conclusion = decide (p.fatNow > 0) := rfl

end Canteen.ITA.ConsolidatedFat
