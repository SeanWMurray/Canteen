import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 74.3: property lent or transferred to a trust

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-74.3.txt`):

**74.3(1)** Where an individual has lent or transferred property, directly or indirectly, to a trust in which a
designated person in respect of the individual is at any time beneficially interested: (a) for section 74.1, the
designated person's income for a year from the property is the lesser of (i) the amount included in the person's
income under 12(1)(m) from the trust, and (ii) the share of the trust's income for the year from the property (or
substituted property), computed without the 104(6) and (12) deductions, that the person's (i) amount is of the (i)
amounts of the person and of everyone else who is a designated person throughout the year; and (b) for section 74.2,
the lesser of (i) the amount designated under 104(21) for the person, and (ii) the trust's taxable capital gains less
its allowable capital losses for the year from disposing of the property (or substituted property), is deemed a
taxable capital gain of the person from disposing of lent or transferred property (not listed personal property).

**74.3(2)** "Designated person" is as in 74.5(5): the spouse or common-law partner, or a person under 18 who does not
deal at arm's length with the individual or is the individual's niece or nephew.

The amounts the designated persons include under 12(1)(m), the 104(21) designations, and the trust's income, gains and
losses from the property are given. The results are the amounts 74.1 and 74.2 attribute back to the individual
(`IncomeAttribution`, `Attribution`). Proportions are rounded down to the cent.
-/

namespace Canteen.ITA.TrustAttribution

/-- A beneficiary who is a designated person in respect of the individual. -/
structure Beneficiary where
  name : String
  /-- (a)(i): the amount included in the person's income from the trust under 12(1)(m). -/
  included : Cents
  /-- (b)(i): the amount the trust designated under 104(21) for the person. -/
  designated : Cents := 0
  /-- The person is a designated person throughout the year. -/
  throughout : Bool := true
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- (a)(ii): the trust's income for the year from the property, without the 104(6) and (12) deductions. -/
  trustIncome : Cents
  /-- (b)(ii): the trust's taxable capital gains and allowable capital losses for the year from the property. -/
  taxableGains : Cents := 0
  allowableLosses : Cents := 0
  beneficiaries : List Beneficiary
  deriving Repr, DecidableEq, Inhabited

/-- (a)(ii)(B): the (i) amounts of the person and of those who are designated persons throughout the year. -/
def denominator (f : Facts) (b : Beneficiary) : Cents :=
  ((f.beneficiaries.filter (·.throughout)).map (·.included)).sum + (if b.throughout then 0 else b.included)

/-- 74.3(1)(a): the person's income from the property, for 74.1. -/
def income (f : Facts) (b : Beneficiary) : Cents :=
  let d := denominator f b
  min b.included (if d = 0 then 0 else f.trustIncome * b.included / d)

/-- 74.3(1)(b): the person's taxable capital gain from the property, for 74.2. -/
def gain (f : Facts) (b : Beneficiary) : Cents := min b.designated (f.taxableGains - f.allowableLosses)

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨(f.beneficiaries.map (income f)).sum + (f.beneficiaries.map (gain f)).sum > 0,
    f.beneficiaries.map (fun b =>
      ⟨s!"{b.name}: {c (income f b)} of income from the property (of {c b.included} included from the trust), and " ++
        s!"{c (gain f b)} of taxable capital gain, attributed back to the individual.", "ITA 74.3(1)"⟩), []⟩

/-! ## Truths -/

/-- (a): never more than the person included from the trust. -/
theorem income_le (f : Facts) (b : Beneficiary) : income f b ≤ b.included := Nat.min_le_left _ _

/-- (b): never more than the 104(21) designation, nor the trust's net gain. -/
theorem gain_le (f : Facts) (b : Beneficiary) : gain f b ≤ b.designated ∧ gain f b ≤ f.taxableGains - f.allowableLosses :=
  ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

private theorem addDiv (a b s : Nat) : a / s + b / s ≤ (a + b) / s := by
  rcases Nat.eq_zero_or_pos s with h | h
  · simp [h]
  · apply (Nat.le_div_iff_mul_le h).mpr
    rw [Nat.add_mul]
    exact Nat.add_le_add (Nat.div_mul_le_self a s) (Nat.div_mul_le_self b s)

private theorem sum_div_le (m s : Nat) : ∀ (l : List Nat), (l.map fun c => m * c / s).sum ≤ m * l.sum / s
  | [] => by simp
  | c :: cs => by
    simp only [List.map_cons, List.sum_cons]
    calc m * c / s + (cs.map fun c => m * c / s).sum ≤ m * c / s + m * cs.sum / s := Nat.add_le_add_left (sum_div_le m s cs) _
      _ ≤ (m * c + m * cs.sum) / s := addDiv _ _ _
      _ = m * (c + cs.sum) / s := by rw [Nat.mul_add]

private theorem income_le_share (f : Facts) (b : Beneficiary) (s : Cents) (hs : 0 < s) (h : denominator f b = s) :
    income f b ≤ f.trustIncome * b.included / s := by
  unfold income; simp only [h, Nat.pos_iff_ne_zero.mp hs, ite_false]; exact Nat.min_le_right _ _

private theorem sum_le_of_le {α : Type} (g h : α → Nat) : ∀ (l : List α), (∀ x ∈ l, g x ≤ h x) → (l.map g).sum ≤ (l.map h).sum
  | [], _ => by simp
  | x :: xs, hx => by
    simp only [List.map_cons, List.sum_cons]
    exact Nat.add_le_add (hx x (List.mem_cons_self ..)) (sum_le_of_le g h xs fun y hy => hx y (List.mem_cons_of_mem _ hy))

/-- Where every beneficiary is a designated person throughout the year, the income attributed through the trust never
exceeds the trust's income from the property. -/
theorem total_le (f : Facts) (h : ∀ b ∈ f.beneficiaries, b.throughout = true) :
    (f.beneficiaries.map (income f)).sum ≤ f.trustIncome := by
  have hf : f.beneficiaries.filter (·.throughout) = f.beneficiaries := List.filter_eq_self.mpr (fun b hb => by simp [h b hb])
  rcases Nat.eq_zero_or_pos (f.beneficiaries.map (·.included)).sum with hz | hs
  · -- nothing included: every income is nil
    have : ∀ b ∈ f.beneficiaries, income f b = 0 := by
      intro b hb
      have hd : denominator f b = 0 := by simp [denominator, hf, h b hb, hz]
      simp [income, hd]
    have hm : f.beneficiaries.map (income f) = f.beneficiaries.map (fun _ => 0) := List.map_congr_left this
    rw [hm]; induction f.beneficiaries <;> simp_all
  · have hd : ∀ b ∈ f.beneficiaries, denominator f b = (f.beneficiaries.map (·.included)).sum := by
      intro b hb; simp [denominator, hf, h b hb]
    calc (f.beneficiaries.map (income f)).sum
        ≤ (f.beneficiaries.map fun b => f.trustIncome * b.included / (f.beneficiaries.map (·.included)).sum).sum :=
          sum_le_of_le _ _ _ fun b hb => income_le_share f b _ hs (hd b hb)
      _ = ((f.beneficiaries.map (·.included)).map fun c => f.trustIncome * c / (f.beneficiaries.map (·.included)).sum).sum := by
          rw [List.map_map]; rfl
      _ ≤ f.trustIncome * (f.beneficiaries.map (·.included)).sum / (f.beneficiaries.map (·.included)).sum := sum_div_le _ _ _
      _ = f.trustIncome := Nat.mul_div_cancel _ hs

end Canteen.ITA.TrustAttribution
