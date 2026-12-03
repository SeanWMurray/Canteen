import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S212.Withholding

/-!
# Subsections 212(13.1) to (13.3): partnerships, non-residents and foreign banks as payers and payees under Part XIII

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-212-13.1-13.3.txt`):

**212(13.1)** For Part XIII (other than section 216): (a) a partnership paying or crediting an amount to a non-resident
is deemed resident in Canada for the portion deductible in computing its income or loss from Canada (96(1)(f), (g) read
for Canada, ignoring section 21); (a.1) a partnership providing a 212(5.1) amount is a person; (b) a partnership other than
a Canadian partnership is deemed non-resident in respect of a payment to it by a person resident in Canada.

**212(13.2)** A non-resident paying or crediting an amount (other than one under 212(13)) to another non-resident or to a
partnership other than a Canadian partnership is deemed resident in Canada for the portion deductible in computing its
taxable income earned in Canada from sources other than treaty-protected businesses and properties, or its section 216
amount.

**212(13.3)** An authorized foreign bank is deemed resident in Canada for Part XIII in respect of amounts paid or credited
to or by it in respect of its Canadian banking business, and for the "Canadian partnership" test on interests held in
that business.

The Part XIII tax itself (212(1)(a), (b), 212(2), the treaty rate) is `Withholding`'s, applied to the portion for which
the payer is resident.
-/

namespace Canteen.ITA.DeemedResidence

open Withholding

inductive Payer where
  | resident
  /-- 212(13.1)(a): a partnership, with the portion deductible in computing its income from Canada. -/
  | partnership (deductibleInCanada : Cents)
  /-- 212(13.2): a non-resident, with the portion deductible in computing its taxable income earned in Canada from
  sources that are not treaty-protected, or its section 216 amount. -/
  | nonResident (deductibleInCanada : Cents)
  /-- 212(13.3)(a): an authorized foreign bank; whether the amount is in respect of its Canadian banking business. -/
  | foreignBank (canadianBanking : Bool)
  deriving Repr, DecidableEq

inductive Payee where
  | resident
  | nonResident
  /-- Section 102: every member resident in Canada (an authorized foreign bank's Canadian banking interests counting as
  resident, 212(13.3)(b)). -/
  | canadianPartnership
  /-- 212(13.1)(b): any other partnership. -/
  | otherPartnership
  /-- 212(13.3)(a): an authorized foreign bank; whether the amount is in respect of its Canadian banking business. -/
  | foreignBank (canadianBanking : Bool)
  deriving Repr, DecidableEq

/-- The portion of the amount for which the payer is (or is deemed) resident in Canada. -/
def residentPortion (payer : Payer) (payee : Payee) (amount : Cents) : Cents :=
  match payer with
  | .resident => amount
  | .partnership d => min amount d
  | .nonResident d =>
    match payee with
    | .nonResident | .otherPartnership | .foreignBank false => min amount d
    | _ => 0
  | .foreignBank b => if b then amount else 0

/-- Whether the payee is (or is deemed) non-resident in respect of a payment from a resident payer. -/
def Payee.nonResidentFor : Payee → Bool
  | .nonResident | .otherPartnership => true
  | .foreignBank b => !b
  | _ => false

/-- Part XIII on the payment: the tax on the portion for which the payer is resident, if the payee is non-resident. -/
def partXIII (payer : Payer) (payee : Payee) (p : Payment) : Cents :=
  if payee.nonResidentFor then ({ p with amount := residentPortion payer payee p.amount } : Payment).tax else 0

/-! ## Results -/

theorem portion_le (payer : Payer) (payee : Payee) (a : Cents) : residentPortion payer payee a ≤ a := by
  unfold residentPortion
  split
  · exact Nat.le_refl _
  · exact Nat.min_le_left _ _
  · split <;> first | exact Nat.min_le_left _ _ | exact Nat.zero_le _
  · split <;> first | exact Nat.le_refl _ | exact Nat.zero_le _

private theorem fee_mono (a b r : Nat) (h : a ≤ b) : a - min a r ≤ b - min b r := by omega

/-- Part XIII grows with the amount: a smaller portion is never taxed more. -/
theorem tax_mono (p : Payment) (a : Cents) (h : a ≤ p.amount) : ({ p with amount := a } : Payment).tax ≤ p.tax := by
  unfold Payment.tax Payment.base Payment.excluded Payment.taxable Payment.rate
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_right
  cases p.kind <;> simp only
  all_goals first
    | (split <;> first | exact h | exact Nat.le_refl _)
    | (split
       · cases hr : p.reasonable with
         | none => simp only [Option.getD_none, Nat.min_self, Nat.sub_self]; exact Nat.zero_le _
         | some r =>
           simp only [Option.getD_some]
           exact fee_mono a p.amount r h
       · simp only [Nat.sub_zero]; exact h)

/-- So no payer owes more than a resident payer would. -/
theorem le_resident (payer : Payer) (payee : Payee) (p : Payment) : partXIII payer payee p ≤ partXIII .resident payee p := by
  unfold partXIII
  split
  · exact tax_mono p _ (portion_le payer payee p.amount)
  · exact Nat.le_refl _

private theorem portion_zero (payee : Payee) (a : Cents) : residentPortion (.nonResident 0) payee a = 0 := by
  rcases payee with _ | _ | _ | _ | ⟨_ | _⟩ <;> simp [residentPortion]

private theorem tax_zero (p : Payment) : ({ p with amount := 0 } : Payment).tax = 0 := by
  unfold Payment.tax Payment.base Payment.excluded
  cases p.kind <;> simp

/-- 212(13.2): a non-resident's payment deductible only against treaty-protected income bears no Part XIII tax. -/
theorem treaty_protected (payee : Payee) (p : Payment) : partXIII (.nonResident 0) payee p = 0 := by
  unfold partXIII
  split
  · rw [portion_zero]; exact tax_zero p
  · rfl

/-- A Canadian partnership, a resident, or a foreign bank's Canadian banking business bears none. -/
theorem resident_payees (payer : Payer) (p : Payment) :
    partXIII payer .canadianPartnership p = 0 ∧ partXIII payer .resident p = 0 ∧
      partXIII payer (.foreignBank true) p = 0 := by
  simp [partXIII, Payee.nonResidentFor]

def explain (payer : Payer) (payee : Payee) (p : Payment) : Finding :=
  ⟨partXIII payer payee p > 0, [⟨s!"Part XIII tax: {formatCents (partXIII payer payee p)} on {formatCents (residentPortion payer payee p.amount)} of {formatCents p.amount}.",
    "ITA 212(13.1)-(13.3)"⟩], []⟩

end Canteen.ITA.DeemedResidence
