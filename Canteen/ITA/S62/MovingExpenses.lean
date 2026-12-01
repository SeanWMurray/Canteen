import Canteen.Core.StatuteSyntax
import Canteen.Core.Money

/-!
# Section 62: moving expenses, and "eligible relocation" (248(1))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-62-1-248-eligible-relocation.txt` and
`statute/ITA-62-2-3.txt`):

* **248(1) "eligible relocation"** a relocation (a) to enable the taxpayer to work or carry on business at
  a new work location in Canada, or to be a full-time post-secondary student there, (b) from an old residence
  to a new residence, each ordinarily resided in, (c) both in Canada (unless the taxpayer is absent from but
  resident in Canada), and (d) where the old residence is at least 40 km farther from the new work location
  than the new residence is.
* **62(1)** moving expenses paid in respect of an eligible relocation are deducted, to the extent that (a)
  they were not paid on the taxpayer's behalf by an employer, (b) they were not deductible in the preceding
  year, (c) they do not exceed the income for the year from the employment or business at the new work
  location (for a student, the scholarships and research grants included under 56(1)(n) and (o)), and (d)
  any reimbursements and allowances are included in income.
* **62(2)** a student may also deduct what 62(1) would allow if "eligible relocation" were read without (a)(i) (so only
  for a move to study full time) and with "both" in (c) read as "either or both": one of the residences may be outside
  Canada.
* **62(3)** moving expenses include (a) travel costs, with reasonable meals and lodging, moving the household; (b)
  transporting and storing household effects; (c) meals and lodging near either residence for at most 15 days; (d) the
  cost of cancelling the lease of the old residence; (e) the costs of selling it; (f) where the taxpayer or the spouse
  sold it because of the move, legal fees for buying the new residence and taxes on the transfer or registration of its
  title (not GST or VAT); (g) interest, property taxes, insurance, heating and utilities for the old residence, up to
  $5,000, for the period it is vacant (not occupied by the household nor rented) while reasonable efforts are made to
  sell it; and (h) changing legal documents to the new address, replacing driver's licences and vehicle permits (not
  insurance), and connecting or disconnecting utilities; but not other costs of acquiring the new residence.

Expenses not deductible in a year because of (c) may be deducted in the next (read with (b)). The amount paid is given,
or computed from the 62(3) list (`Costs`); the list is inclusive, so other moving expenses are given as one amount.
(2) does not add to (1): it allows the same expenses on a wider reading, so the deduction is the one rule or the other
(`allowed`). Distances are in whole kilometres, by the shortest normal route (Giannakopoulos).
-/

namespace Canteen.ITA.MovingExpenses

structure Facts where
  /-- (a): to work or carry on business at the new work location (`false`: to study there full time). -/
  toWork : Bool := true
  /-- (b): ordinarily resided at the old residence before, and at the new residence after. -/
  ordinarilyResided : Bool := true
  /-- (a), (c): the new work location and both residences are in Canada (or the taxpayer is absent from but resident in Canada). -/
  inCanada : Bool := true
  /-- 62(2): at least one of the residences is in Canada (or the taxpayer is absent from but resident in Canada); implied by
  `inCanada`. -/
  eitherInCanada : Bool := true
  /-- (d): distances to the new work location, in kilometres. -/
  oldResidenceKm : Nat
  newResidenceKm : Nat
  /-- Moving expenses paid in the year, not paid by an employer on the taxpayer's behalf (62(1)(a)). -/
  paid : Cents
  /-- Moving expenses paid earlier, for this relocation, not yet deducted. -/
  carried : Cents := 0
  /-- 62(1)(c): income for the year from the new work location (or, for a student, 56(1)(n), (o) amounts). -/
  limitIncome : Cents
  /-- 62(1)(d): reimbursements and allowances received are included in income. -/
  reimbursementsIncluded : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 248(1) "eligible relocation". -/
statute eligible (f : Facts) named "\"eligible relocation\" (248(1))" cites "ITA 248(1) \"eligible relocation\""
  applies where
    | (b) f.ordinarilyResided
        => "The taxpayer ordinarily resided at the old residence before the move and at the new residence after."
        else "The taxpayer did not ordinarily reside at both the old and the new residence."
    | "(a), (c)" f.inCanada
        => "The new work location and both residences are in Canada."
        else "The new work location or a residence is outside Canada."
    | (d) decide (f.newResidenceKm + 40 ≤ f.oldResidenceKm)
        => "The old residence is at least 40 km farther from the new work location than the new residence is."
        else "The move does not bring the taxpayer at least 40 km closer to the new work location."

/-- 62(1): the deduction for the year. -/
def deduction (f : Facts) : Cents :=
  if eligible.holds f && f.reimbursementsIncluded then min (f.paid + f.carried) f.limitIncome else 0

/-- What carries to the next year. -/
def unused (f : Facts) : Cents := if eligible.holds f && f.reimbursementsIncluded then f.paid + f.carried - deduction f else 0

/-- 62(2): a move to study full time, with either residence in Canada. -/
def studentEligible (f : Facts) : Bool :=
  !f.toWork && f.ordinarilyResided && f.eitherInCanada && decide (f.newResidenceKm + 40 ≤ f.oldResidenceKm)

/-- 62(1) or (2): the expenses may be deducted. -/
def qualifies (f : Facts) : Bool := (eligible.holds f || studentEligible f) && f.reimbursementsIncluded

/-- 62(1) and (2): the deduction for the year. -/
def allowed (f : Facts) : Cents := if qualifies f then min (f.paid + f.carried) f.limitIncome else 0

/-- What carries to the next year, under (1) or (2). -/
def allowedUnused (f : Facts) : Cents := if qualifies f then f.paid + f.carried - allowed f else 0

/-- 62(3): the moving expenses for a relocation. -/
structure Costs where
  /-- (a): travel, with reasonable meals and lodging, moving the household. -/
  travel : Cents := 0
  /-- (b): transporting or storing household effects. -/
  effects : Cents := 0
  /-- (c): the cost of meals and lodging near either residence for each day of one period, in order. -/
  temporaryLodging : List Cents := []
  /-- (d): cancelling the lease of the old residence. -/
  leaseCancellation : Cents := 0
  /-- (e): selling the old residence. -/
  sellingCosts : Cents := 0
  /-- (f): the taxpayer or the spouse or common-law partner sold the old residence because of the move. -/
  oldResidenceSold : Bool := false
  /-- (f): legal fees for buying the new residence, and taxes on transferring or registering its title (not GST or VAT). -/
  purchaseCosts : Cents := 0
  /-- (g): interest, property taxes, insurance, heating and utilities of the old residence while vacant and for sale. -/
  vacantCarrying : Cents := 0
  /-- (h): changing legal documents, replacing licences and permits, connecting and disconnecting utilities. -/
  documents : Cents := 0
  /-- Other moving expenses (the list is inclusive). -/
  other : Cents := 0
  /-- Other costs of acquiring the new residence: never moving expenses. -/
  acquisition : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (c): at most 15 days. -/
def Costs.lodging (c : Costs) : Cents := (c.temporaryLodging.take 15).sum

/-- (f): only where the old residence was sold. -/
def Costs.purchase (c : Costs) : Cents := if c.oldResidenceSold then c.purchaseCosts else 0

/-- (g): at most $5,000. -/
def Costs.carrying (c : Costs) : Cents := min 500000 c.vacantCarrying

/-- 62(3): the moving expenses. -/
def Costs.total (c : Costs) : Cents :=
  c.travel + c.effects + c.lodging + c.leaseCancellation + c.sellingCosts + c.purchase + c.carrying + c.documents + c.other

/-- The facts with the amount paid computed from the 62(3) list. -/
def Facts.withCosts (f : Facts) (c : Costs) : Facts := { f with paid := c.total }

def explain (f : Facts) : Finding :=
  let e := eligible.explain f
  let c := formatCents
  let student := !eligible.holds f && studentEligible f
  ⟨qualifies f, e.steps ++
    (if student then [⟨"Read for a student, one residence in Canada is enough.", "ITA 62(2)"⟩] else []) ++
    (if eligible.holds f || studentEligible f then
      [⟨s!"Moving expenses of {c (f.paid + f.carried)}, up to the {c f.limitIncome} of income " ++
        (if f.toWork then "from the new work location" else "from scholarships and research grants") ++
        (if f.reimbursementsIncluded then s!": {c (allowed f)} deducted, {c (allowedUnused f)} carried to the next year."
         else ": nothing, as reimbursements were left out of income."), if student then "ITA 62(1), (2)" else "ITA 62(1)"⟩] else []), []⟩

/-! ## Truths -/

/-- Never more than the income at the new location, nor than what was paid. -/
theorem deduction_le (f : Facts) : deduction f ≤ f.limitIncome ∧ deduction f ≤ f.paid + f.carried := by
  unfold deduction; split
  · exact ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩
  · exact ⟨Nat.zero_le _, Nat.zero_le _⟩

/-- What is deducted and what is carried add up to what was paid (for an eligible relocation). -/
private theorem add_sub_min (a b : Nat) : min a b + (a - min a b) = a := Nat.add_sub_cancel' (Nat.min_le_left _ _)

theorem deducted_plus_unused (f : Facts) (h : (eligible.holds f && f.reimbursementsIncluded) = true) :
    deduction f + unused f = f.paid + f.carried := by
  simp only [deduction, unused, h, ite_true]; exact add_sub_min _ _

/-- (2) only adds: never less than under (1). -/
theorem deduction_le_allowed (f : Facts) : deduction f ≤ allowed f := by
  unfold deduction allowed qualifies
  cases he : eligible.holds f <;> cases hr : f.reimbursementsIncluded <;> simp

/-- (2) is for students only: a move to work gets what (1) gives. -/
theorem worker_allowed (f : Facts) (h : f.toWork = true) : allowed f = deduction f := by
  simp [allowed, deduction, qualifies, studentEligible, h]

/-- Under (1) or (2), never more than the income or the expenses. -/
theorem allowed_le (f : Facts) : allowed f ≤ f.limitIncome ∧ allowed f ≤ f.paid + f.carried := by
  unfold allowed; split
  · exact ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩
  · exact ⟨Nat.zero_le _, Nat.zero_le _⟩

theorem allowed_plus_unused (f : Facts) (h : qualifies f = true) : allowed f + allowedUnused f = f.paid + f.carried := by
  simp only [allowed, allowedUnused, h, ite_true]; exact add_sub_min _ _

/-- (c): only 15 days of temporary lodging count. -/
theorem lodging_take (c : Costs) : c.lodging = (c.temporaryLodging.take 15).sum := rfl

/-- (g): the old residence's carrying costs count up to $5,000. -/
theorem carrying_le (c : Costs) : c.carrying ≤ 500000 := Nat.min_le_left _ _

/-- (f): no purchase costs unless the old residence was sold. -/
theorem purchase_unsold (c : Costs) (h : c.oldResidenceSold = false) : c.purchase = 0 := by simp [Costs.purchase, h]

/-- Other costs of acquiring the new residence never count. -/
theorem acquisition_excluded (c : Costs) (a : Cents) : { c with acquisition := a }.total = c.total := rfl

end Canteen.ITA.MovingExpenses
