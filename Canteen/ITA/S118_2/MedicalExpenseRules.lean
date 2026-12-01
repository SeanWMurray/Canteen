import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Paragraphs 118.2(2)(b.1), (g), (h) and subsections 118.2(3), (4): attendant care, travel, and reimbursements

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118.2-2-b.1-g-h-3-4.txt`):

**118.2(2)(b.1)** Remuneration for attendant care in Canada for a patient eligible for the disability credit (118.3), by
an attendant who is not the individual's spouse and is 18 or over, with receipts (and the payee's SIN), not claimed
elsewhere: up to $10,000 a year, or $20,000 in the year of death.

**(g)** Payments to a transportation business for the patient (and one certified attendant) to travel at least 40 km to
obtain medical services, where (iii) substantially equivalent services are not available locally, (iv) the route is
reasonably direct, and (v) it is reasonable to travel there. **(h)** Reasonable other travel expenses (meals, lodging,
and the like), where the place is at least 80 km away and (g)(iii) to (v) apply. **118.2(4)** Where public
transportation is not readily available, a reasonable amount for using a vehicle is deemed paid to a transportation
business.

**118.2(3)** (a) Medical expenses paid by an employer and included in the individual's employment income are paid by the
individual; (b) an expense is not a medical expense to the extent the individual, the patient, a related person, or a
legal representative is entitled to be reimbursed for it, except a reimbursement included in income (and not
deducted).

The 118.3 eligibility, the certification, the distance (in km), and whether (g)(iii) to (v) apply are facts; the
reasonable amount in (h) and (4) is given.
-/

namespace Canteen.ITA.MedicalExpenseRules

/-- (b.1): attendant care counted, up to $10,000 ($20,000 in the year of death). -/
def attendantCare (paid : Cents) (deathYear : Bool := false) : Cents := min paid (if deathYear then 2000000 else 1000000)

structure Trip where
  /-- The distance from the patient's locality, in km. -/
  km : Nat
  /-- (g)(iii) to (v): no equivalent services locally, a reasonably direct route, and reasonable to go. -/
  conditions : Bool
  /-- (g): fares paid to a transportation business (or, under (4), a reasonable amount for a vehicle). -/
  transport : Cents
  /-- (h): reasonable other travel expenses (meals, lodging). -/
  other : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (g), (h), (4): the medical expense for a trip. -/
def Trip.expense (t : Trip) : Cents :=
  if !t.conditions then 0
  else (if 40 ≤ t.km then t.transport else 0) + (if 80 ≤ t.km then t.other else 0)

/-- (3)(b): the expense less what anyone named may be reimbursed for it, except taxable reimbursements. -/
def net (expense reimbursable taxableReimbursement : Cents) : Cents := expense - (reimbursable - taxableReimbursement)

/-- (3)(a): employer-paid expenses included in income count as the individual's. -/
def withEmployerPaid (expense includedInIncome : Cents) : Cents := expense + includedInIncome

def explain (t : Trip) : Finding :=
  let c := formatCents
  ⟨t.expense > 0, [⟨s!"A medical trip of {t.km} km: {c t.expense} counts (fares from 40 km, other travel costs from 80 km).",
    "ITA 118.2(2)(g), (h); 118.2(4)"⟩], []⟩

/-! ## Truths -/

/-- (b.1): never more than $20,000. -/
theorem attendant_le (p : Cents) (d : Bool) : attendantCare p d ≤ 2000000 := by
  unfold attendantCare; cases d
  · exact Nat.le_trans (Nat.min_le_right _ _) (by decide)
  · exact Nat.min_le_right _ _

/-- (g): under 40 km, nothing counts. -/
theorem short_trip (t : Trip) (h : t.km < 40) : t.expense = 0 := by
  unfold Trip.expense; split
  · rfl
  · have h1 : ¬ 40 ≤ t.km := by omega
    have h2 : ¬ 80 ≤ t.km := by omega
    simp [h1, h2]

/-- (3)(b): fully reimbursable and untaxed: nothing counts. -/
theorem reimbursed (e : Cents) : net e e 0 = 0 := by simp [net]

end Canteen.ITA.MedicalExpenseRules
