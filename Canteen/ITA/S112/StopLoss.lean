import Canteen.ITA.S38.CapitalGains

/-!
# Subsections 112(3) to (4.22), (5.5), (5.6) and (6.1): the stop-loss on shares

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-112-3-3.01-6.1.txt` and
`statute/ITA-112-3.1-4.txt`, `statute/ITA-112-4.01-5.6.txt`):

* **112(3)** a loss (of a taxpayer other than a trust) on a share that is capital property is reduced by
  (a) for an individual, the lesser of the capital dividends received on the share (83(2), not deemed
  taxable by 83(2.1)) and the loss less all taxable dividends received on it; (b) for a corporation, the
  taxable dividends received on it to the extent deducted under section 112 (or 115(1), 138(6)), the
  capital dividends and the life insurance capital dividends.
* **112(3.01)** a qualified dividend is not counted if the taxpayer establishes it was received while the
  taxpayer and non-arm's length persons held no more than 5% of any class of the payer's shares, on a
  share owned throughout the 365 days before the disposition.
* **112(3.1)** a partner's (other than a partnership's or a mutual fund trust's) share of a partnership's loss
  on a share held as capital property is reduced the same way, by the dividends the partner received on
  it ((a), (b)), and for a trust partner (c) by the taxable and life insurance capital dividends received
  on it and designated under 104(19) or (20) to a beneficiary that is a corporation, partnership or trust.
* **112(3.11)** a qualified dividend is left out of (3.1)(a)(i), (b) and (c) if the partner establishes it was
  received while the partnership, the partner and non-arm's length persons held no more than 5% of any class of
  the payer's shares, on a share the partnership held throughout the 365 days before the disposition.
* **112(3.2)** a trust's (other than a mutual fund trust's) loss on a share that is capital property is reduced
  by (a) the lesser of its capital dividends on the share and the loss less the taxable dividends on it, less
  (iii) for a graduated rate estate disposing in its first three years of a share acquired on the death, half
  the lesser of the loss and the deceased's gain on the share; and (b) the taxable and life insurance capital
  dividends it designated under 104(19) or (20) to a corporation, partnership or trust. **(3.3)** For a share
  it acquired because of 104(4) (a deemed disposition), only dividends after then count, (iii) half the lesser
  of the loss and its 104(4) gain is subtracted instead, and (b) counts only taxable dividends.
  **(3.31), (3.32)** Qualified dividends are left out of (a)(i) and (b) where the trust (with the beneficiary,
  for a designated dividend) and non-arm's length persons held no more than 5% of any class, on a share
  owned 365 days.
* **112(4)** a loss on a share that is not capital property is reduced (a) for an individual, by all the
  dividends received on it from a corporation resident in Canada; (b) for a partnership, by all the
  dividends it received on it; (c) for a corporation, by the taxable dividends deducted under 112, 113,
  115(1) or 138(6), and all dividends that are not taxable dividends.
* **112(4.01)** a qualified dividend is left out of (4)(a) to (c) if received while the taxpayer and non-arm's length
  persons held no more than 5% of any class, on a share owned throughout the 365 days before the disposition.
* **112(4.1)** for section 10 (inventory at the lower of cost and value), a share's value is its value plus the
  dividends received on it that (4)(a) to (c) would count for the holder (for a trust, as if 104(19) did not apply);
  **(4.11)** less qualified dividends on a small holding held 365 days before then.
* **112(4.2)** subject to (5.5) and (5.6), a trust's loss on a share that is not capital property is reduced by (a) the
  dividends it received on the share, except those designated under 104(20), and (b) the dividends on it designated
  under 104(19) or (20); **(4.21)**, **(4.22)** qualified dividends on a small holding (for (b), counting the
  beneficiary and those not at arm's length with it) owned 365 days are left out.
* **112(5.5)** (3) to (4) and (4.2) do not apply to a financial institution's mark-to-market property, or where 112(5.2)
  applies; **(5.6)** and the 365-day conditions are read out where the disposition is under 142.5(2) or 142.6(1)(b), or
  the share was mark-to-market property of a financial institution.
* **112(6.1)** a dividend is qualified unless received under 84(3), in which case only if received by an
  individual, or by a private corporation from another private corporation; for a share a trust holds, if the trust
  keeps it ((iii)(A), which I read as not designating it under 104(19)) or designates it to an individual, to a
  private corporation (from a private corporation), to a trust that does not designate it further or to a
  partnership of such persons, or establishes that it reaches one ((B), (C)); for a share a partnership holds, if the
  member is such an individual or corporation, or a trust member designates it to such a beneficiary ((iv)).

The reduction is applied as a lower adjusted cost base, which reduces the loss by the same amount and
leaves a gain unchanged. For 112(3.1), the loss given is the partner's share. For (3.3), the dividends
given are those after the 104(4) time. The (3.32) alternative "received by an individual" is not
encoded. For (4.2), a dividend designated under 104(19) counts under both (a) and (b), as the words say (my reading:
the reduction is still capped at the loss). For (4.1), whether the share was held 365 days before the valuation is
given. Whether (5.5) or (5.6) applies is a fact; 112(5.2) itself is in `FinancialInstitutionShares`.
-/

namespace Canteen.ITA.StopLoss

inductive Kind where
  /-- A taxable dividend; for a corporation, the part deducted under 112 (or 115(1), 138(6)). -/
  | taxable (deducted : Cents := 0)
  /-- A capital dividend (83(2)) not deemed taxable by 83(2.1). -/
  | capital
  /-- A life insurance capital dividend. -/
  | lifeInsuranceCapital
  deriving Repr, DecidableEq, Inhabited

/-- A trust's designation of a dividend to a beneficiary. -/
inductive Designation where
  /-- 104(19): a taxable dividend designated to a beneficiary. -/
  | s104_19
  /-- 104(20): a non-taxable dividend designated to a beneficiary. -/
  | s104_20
  deriving Repr, DecidableEq, Inhabited

structure Dividend where
  amount : Cents
  kind : Kind
  /-- Received under 84(3) (a redemption). -/
  onRedemption : Bool := false
  /-- 112(6.1)(b)(ii): received by a private corporation from another private corporation. -/
  privateToPrivate : Bool := false
  /-- 112(6.1)(b)(iii)(B), (C), (iv): for a share a trust or partnership holds, the dividend designated to (or
  included in the income of) a beneficiary or member described there, or established to reach one. -/
  recipientQualifies : Bool := false
  /-- 112(3.01)(a): the holder and non-arm's length persons held no more than 5% of any class; for a partner (112(3.11)(a)),
  the partnership, the partner and those persons. -/
  smallHolding : Bool := false
  /-- 112(3.1)(c): designated by a trust partner under 104(19) or (20) to a corporation, partnership or trust. -/
  designatedToNonIndividual : Bool := false
  /-- 112(4)(c)(i): for a corporation holding inventory shares, the part deducted under 113 (besides 112). -/
  deducted113 : Cents := 0
  /-- 112(4.2): designated by the trust under 104(19) or (20). -/
  designatedUnder : Option Designation := none
  /-- 112(4.22)(a): the trust, the beneficiary and those not at arm's length with it held no more than 5% of any class. -/
  beneficiarySmallHolding : Bool := false
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- The holder is an individual (`false`: a corporation). -/
  individual : Bool
  dividends : List Dividend
  /-- 112(3.01)(b): the share was owned throughout the 365 days before the disposition; for a partner (112(3.11)(b)), held
  by the partnership. -/
  held365 : Bool := false
  /-- 112(3.1): the loss is the holder's share of a partnership's loss on a share it holds as capital property. -/
  partnershipMember : Bool := false
  /-- 112(3.1)(c): the partner is a trust. -/
  trust : Bool := false
  /-- 112(4): the share is capital property (`false`: inventory, say). -/
  capitalProperty : Bool := true
  /-- 112(4)(b): the holder is a partnership. -/
  partnership : Bool := false
  /-- 112(4)(a): the corporation is resident in Canada. -/
  payerResident : Bool := true
  /-- 112(3.2): the holder is a trust (not a mutual fund trust), the share its capital property. -/
  trustHolder : Bool := false
  /-- 112(3.2)(a)(iii), (3.3)(a)(iii): the deceased's (or the trust's 104(4)) gain on the share, where the relief
  applies (a graduated rate estate, acquired on the death, disposed of in its first three years; or 104(4)). -/
  relief : Option Cents := none
  /-- 112(3.3): the share was acquired because of 104(4). -/
  after104_4 : Bool := false
  /-- 112(5.5): a financial institution's mark-to-market property, or 112(5.2) applies. -/
  stopLossOff : Bool := false
  /-- 112(5.6): the 365-day conditions are read out. -/
  noHoldingPeriod : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- The 365-day condition, met or read out by 112(5.6). -/
def held (f : Facts) : Bool := f.held365 || f.noHoldingPeriod

/-- 112(6.1)(b)(iii): for a share a trust holds. -/
def trustQualified (d : Dividend) : Bool :=
  !d.onRedemption || d.privateToPrivate || d.recipientQualifies ||
    (d.designatedUnder != some .s104_19 && !d.designatedToNonIndividual)

/-- 112(6.1). -/
def qualified (f : Facts) (d : Dividend) : Bool :=
  if f.trustHolder then trustQualified d
  else !d.onRedemption || f.individual || d.privateToPrivate || d.recipientQualifies

/-- 112(3.01), (3.11): excluded from the reduction under 112(3) or, for a partner, 112(3.1). -/
def excluded (f : Facts) (d : Dividend) : Bool :=
  f.capitalProperty && qualified f d && d.smallHolding && held f

/-- 112(4), (4.1): what a dividend counts for, before (4.01) and (4.11). -/
def counted4Raw (f : Facts) (d : Dividend) : Cents :=
  if f.partnership then d.amount
  else if f.individual then (if f.payerResident then d.amount else 0)
  else match d.kind with
    | .taxable deducted => min (deducted + d.deducted113) d.amount
    | _ => d.amount

/-- 112(4.01): a qualified dividend on a small holding owned 365 days. -/
def excluded401 (f : Facts) (d : Dividend) : Bool := qualified f d && d.smallHolding && held f

/-- 112(4): what a dividend on a share that is not capital property counts for. -/
def counted4 (f : Facts) (d : Dividend) : Cents := if excluded401 f d then 0 else counted4Raw f d

/-- 112(4.1), (4.11): the share's value for section 10; `heldAtTime`: held 365 days before then (or read out). -/
def inventoryValue (f : Facts) (fairMarketValue : Cents) (heldAtTime : Bool) : Cents :=
  fairMarketValue + (f.dividends.map fun d =>
    if qualified f d && d.smallHolding && (heldAtTime || f.noHoldingPeriod) then 0 else counted4Raw f d).sum

/-- What a dividend counts for in 112(3)(a)(i) or (b). -/
def counted (f : Facts) (d : Dividend) : Cents :=
  if !f.capitalProperty then counted4 f d
  else if excluded f d then 0
  else if f.partnershipMember && f.trust then
    (match d.kind with | .capital => 0 | _ => if d.designatedToNonIndividual then d.amount else 0)
  else match d.kind, f.individual with
    | .capital, _ => d.amount
    | .taxable deducted, false => min deducted d.amount
    | .lifeInsuranceCapital, false => d.amount
    | _, true => 0

def taxableReceived (f : Facts) : Cents :=
  ((f.dividends.filter fun d => match d.kind with | .taxable _ => true | _ => false).map (·.amount)).sum

/-- 112(3.31), (3.32): a qualified dividend on a small holding owned 365 days, left out for a trust. -/
def trustExcluded (f : Facts) (d : Dividend) : Bool := trustQualified d && d.smallHolding && held f

/-- 112(4.2), (4.21), (4.22): what a dividend counts for against a trust's loss on a share that is not capital property. -/
def trustInventory (f : Facts) (d : Dividend) : Cents :=
  let q := trustQualified d && held f
  let a := if d.designatedUnder == some .s104_20 || (q && d.smallHolding) then 0 else d.amount
  let b := if d.designatedUnder.isNone || (q && d.beneficiarySmallHolding) then 0 else d.amount
  a + b

/-- 112(3.2)(a)(i), (3.3)(a)(i): the capital dividends. -/
def trustCapital (f : Facts) (d : Dividend) : Cents :=
  match d.kind with | .capital => if trustExcluded f d then 0 else d.amount | _ => 0

/-- 112(3.2)(b), (3.3)(b): the dividends designated to corporations, partnerships and trusts. -/
def trustDesignated (f : Facts) (d : Dividend) : Cents :=
  if !d.designatedToNonIndividual || trustExcluded f d then 0
  else match d.kind with
    | .taxable _ => d.amount
    | .lifeInsuranceCapital => if f.after104_4 then 0 else d.amount
    | .capital => 0

/-- 112(3.2), (3.3): the reduction of a trust's loss. -/
def trustReduction (f : Facts) (loss : Cents) : Cents :=
  let a := min (f.dividends.map (trustCapital f)).sum (loss - taxableReceived f)
  let relief := match f.relief with | some g => min loss g / 2 | none => 0
  min ((a - relief) + (f.dividends.map (trustDesignated f)).sum) loss

/-- 112(3): the amount the loss is reduced by. -/
def reduction (f : Facts) (loss : Cents) : Cents :=
  let total := (f.dividends.map (counted f)).sum
  if f.stopLossOff then 0
  else if !f.capitalProperty && f.trustHolder then min (f.dividends.map (trustInventory f)).sum loss
  else if f.capitalProperty && f.trustHolder && !f.partnershipMember then trustReduction f loss
  else if f.capitalProperty && f.individual && !(f.partnershipMember && f.trust) then min total (loss - taxableReceived f)
  else min total loss

/-- The disposition, with the reduction applied to the adjusted cost base where there is a loss. -/
def apply (f : Facts) (d : CapitalGains.Disposition) : CapitalGains.Disposition :=
  { d with adjustedCostBase := d.adjustedCostBase - reduction f d.loss }

/-! ## Truths -/

/-- The reduction never exceeds the loss. -/
theorem reduction_le (f : Facts) (loss : Cents) : reduction f loss ≤ loss := by
  unfold reduction; simp only; split
  · exact Nat.zero_le _
  · split
    · exact Nat.min_le_right _ _
    · split
      · exact Nat.min_le_right _ _
      · split
        · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _)
        · exact Nat.min_le_right _ _

private theorem min_mono (a b c : Nat) (h : a ≤ b) : min a c ≤ min b c := by omega

/-- 112(3.2)(a)(iii): the estate's relief never increases the reduction. -/
theorem relief_helps (f : Facts) (loss : Cents) : trustReduction f loss ≤ trustReduction { f with relief := none } loss := by
  unfold trustReduction
  simp only
  exact min_mono _ _ _ (Nat.add_le_add_right (Nat.sub_le _ _) _)

private theorem sum_zeros {α : Type} (l : List α) : (l.map fun _ => (0 : Nat)).sum = 0 := by
  induction l with
  | nil => rfl
  | cons _ _ ih => simp [ih]

/-- An individual who received no capital dividends on the share keeps the whole loss. -/
theorem individual_taxable_only (f : Facts) (h : f.individual = true) (hc : f.capitalProperty = true)
    (ht : f.trust = false) (hh : f.trustHolder = false) (hs : f.stopLossOff = false)
    (hd : ∀ d ∈ f.dividends, d.kind ≠ .capital) (loss : Cents) : reduction f loss = 0 := by
  have hz : (f.dividends.map (counted f)) = f.dividends.map (fun _ => 0) := by
    apply List.map_congr_left
    intro d hm
    have := hd d hm
    unfold counted
    simp only [hc, Bool.not_true, Bool.false_eq_true, ite_false, ht, Bool.and_false]
    split
    · rfl
    · split <;> simp_all
  unfold reduction; simp [h, hc, ht, hh, hz, sum_zeros, hs]

/-- 112(3.11): the small-holding exclusion reaches a partner's share under 112(3.1) just as 112(3.01) reaches a holder. -/
theorem partner_same_exclusion (f : Facts) (d : Dividend) :
    excluded { f with partnershipMember := true } d = excluded { f with partnershipMember := false } d := rfl

/-- 112(4)(a): an individual's loss on an inventory share is reduced by all its dividends from a resident
corporation, up to the loss. -/
theorem inventory_individual (f : Facts) (h : f.capitalProperty = false) (hi : f.individual = true) (hp : f.partnership = false)
    (hr : f.payerResident = true) (hs : f.stopLossOff = false) (ht : f.trustHolder = false)
    (hx : ∀ d ∈ f.dividends, excluded401 f d = false) (loss : Cents) :
    reduction f loss = min (f.dividends.map (·.amount)).sum loss := by
  have : f.dividends.map (counted f) = f.dividends.map (·.amount) := by
    apply List.map_congr_left; intro d hd; simp [counted, counted4, counted4Raw, h, hi, hp, hr, hx d hd]
  simp [reduction, h, this, hs, ht]

/-- 112(5.5): a financial institution's mark-to-market share keeps its whole loss. -/
theorem stop_loss_off (f : Facts) (h : f.stopLossOff = true) (loss : Cents) : reduction f loss = 0 := by
  simp [reduction, h]

/-- 112(4.1): the value of an inventory share for section 10 is never below its value. -/
theorem inventoryValue_ge (f : Facts) (v : Cents) (b : Bool) : v ≤ inventoryValue f v b := Nat.le_add_right _ _

/-- 112(4.01): a qualified dividend on a small holding owned 365 days does not count. -/
theorem small_inventory (f : Facts) (d : Dividend) (h : excluded401 f d = true) : counted4 f d = 0 := by
  simp [counted4, h]

end Canteen.ITA.StopLoss
