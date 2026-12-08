import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Part VI, sections 190 to 190.15: the capital tax on financial institutions

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-190-190.15.txt`):

**190(1) "financial institution"** a bank, a trust company, a deposit-taking mortgage lender, a life insurance
corporation carrying on business in Canada, or a holding corporation substantially all of whose assets are shares or debt
of related such corporations. **190.13(a)** Its capital (other than a life insurer's or an authorized foreign bank's) is
its long-term debt, share capital, retained earnings and surpluses, and reserves not deducted for tax, less its deferred
tax debit balance and any deficit. **190.14** Its investment in related financial institutions is the carrying value of
their shares, long-term debt and contributed surplus. **190.12** Its taxable capital is its capital less that investment;
**190.11(a)** its taxable capital employed in Canada is the proportion of that its Canadian assets are of its total
assets. **190.15** Its capital deduction is $1 billion, shared (by agreement or by the Minister) within a related group
of financial institutions, nil for each member if none is allocated.

**190.1(1)** It pays 1.25% of its taxable capital employed in Canada above its capital deduction, **(2)** prorated by days
over 365 for a year shorter than 51 weeks. **(3)** Its Part I tax (and Part VI.2 tax) is deducted, and so are its unused
Part I tax credits (**(5)**: the excess of its Part I tax over its gross Part VI tax for a year) of the 7 years before
and the 3 after, **(4)** claimed oldest first, each only to the extent not already claimed; **(6)** after an
acquisition of control, a credit crosses it only in the proportion that the Part I tax was on income of a business
carried on throughout.

Balance sheet amounts are given. The life insurer formulas (190.13(b), (c); 190.11(b), (c)), the authorized foreign
bank rules and 190.15(5), (6) are in `InsurerAndForeignBankCapital`. Proportions are rounded down to the cent.
-/

namespace Canteen.ITA.FinancialInstitutionsCapitalTax

/-- 190(1) "financial institution". -/
inductive Kind where
  | bank
  | trustCompany
  | mortgageLender
  | lifeInsurer
  /-- (e): substantially all of its assets are shares or debt of related financial institutions. -/
  | holding
  | other
  deriving Repr, DecidableEq, Inhabited

def Kind.financialInstitution (k : Kind) : Bool := k != .other

structure Balance where
  /-- 190.13(a)(i), (ii), (iii). -/
  longTermDebt : Cents
  equity : Cents
  reserves : Cents := 0
  /-- (iv), (v). -/
  deferredTaxDebit : Cents := 0
  deficit : Cents := 0
  /-- 190.14: the carrying value of its eligible investments in related financial institutions. -/
  relatedInvestments : Cents := 0
  /-- 190.11(a): its Canadian assets and total assets at the end of the year. -/
  canadianAssets : Cents
  totalAssets : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 190.13(a). -/
def Balance.capital (b : Balance) : Cents := b.longTermDebt + b.equity + b.reserves - (b.deferredTaxDebit + b.deficit)

/-- 190.12. -/
def Balance.taxableCapital (b : Balance) : Cents := b.capital - b.relatedInvestments

/-- 190.11(a). -/
def Balance.employedInCanada (b : Balance) : Cents := b.taxableCapital * b.canadianAssets / b.totalAssets

/-- 190.15: the capital deduction: $1 billion, or the amount allocated within a related group (nil if none). -/
def capitalDeduction (relatedToOther : Bool) (allocated : Option Cents := none) : Cents :=
  if !relatedToOther then 100000000000 else (allocated.getD 0)

/-- 190.1(1), (2): the tax before the credits. -/
def gross (employed deduction : Cents) (days : Nat := 365) (shortYear : Bool := false) : Cents :=
  let t := 125 * (employed - deduction) / 10000
  if shortYear then t * days / 365 else t

/-- 190.1(5): an unused Part I tax credit for a year. -/
def unusedCredit (partITax grossVI : Cents) : Cents := partITax - grossVI

/-- One year's unused Part I tax credit, as available to the year (within 7 before or 3 after), with what has been
claimed in respect of it already. -/
structure Credit where
  amount : Cents
  claimedBefore : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 190.1(4)(a), (b): claim the credits oldest first, up to the tax left. -/
def claim : Cents → List Credit → List Cents
  | _, [] => []
  | left, c :: cs => min left (c.amount - c.claimedBefore) :: claim (left - min left (c.amount - c.claimedBefore)) cs

/-- 190.1(3): the tax payable: the gross tax less the year's Part I (and VI.2) tax, then the credits claimed. -/
def payable (grossVI partITax : Cents) (credits : List Credit) : Cents :=
  grossVI - partITax - (claim (grossVI - partITax) credits).sum

/-- 190.1(6): a credit crossing an acquisition of control, limited to the proportion of that year's Part I tax that its
income from a business carried on throughout (less losses deducted for it) is of the greater of that income and its
taxable income. -/
def acrossControl (credit partITax businessIncome taxableIncome : Cents) : Cents :=
  min credit (partITax * businessIncome / max businessIncome taxableIncome)

def explain (b : Balance) (deduction : Cents) : Finding :=
  let c := formatCents
  ⟨gross b.employedInCanada deduction > 0, [⟨s!"Taxable capital employed in Canada {c b.employedInCanada}, less the capital " ++
    s!"deduction {c deduction}: Part VI tax of {c (gross b.employedInCanada deduction)} before credits.", "ITA 190.1(1); 190.11-190.15"⟩], []⟩

/-! ## Truths -/

private theorem take (l a r : Nat) (h : r ≤ l - min l a) : min l a + r ≤ l := by omega

/-- The credits claimed never exceed the tax left. -/
theorem claim_le : ∀ (left : Cents) (cs : List Credit), (claim left cs).sum ≤ left
  | _, [] => Nat.zero_le _
  | left, c :: cs => by
    simp only [claim, List.sum_cons]
    exact take _ _ _ (claim_le (left - min left (c.amount - c.claimedBefore)) cs)

/-- Each credit is claimed only to the extent not claimed before. -/
theorem claim_each : ∀ (left : Cents) (cs : List Credit) (i : Nat) (h : i < cs.length) (h' : i < (claim left cs).length),
    (claim left cs)[i] ≤ cs[i].amount - cs[i].claimedBefore
  | _, [], _, h, _ => absurd h (Nat.not_lt_zero _)
  | left, c :: cs, 0, _, _ => by simp only [claim, List.getElem_cons_zero]; exact Nat.min_le_right _ _
  | left, c :: cs, i + 1, h, h' => by
    simp only [claim, List.getElem_cons_succ]
    exact claim_each _ cs i (Nat.lt_of_succ_lt_succ h) _

/-- A corporation whose Part I tax is at least its gross Part VI tax pays no Part VI tax. -/
theorem part_I_covers (g p : Cents) (cs : List Credit) (h : g ≤ p) : payable g p cs = 0 := by
  simp [payable, Nat.sub_eq_zero_of_le h]

/-- Capital employed in Canada below $1 billion, unrelated: no tax. -/
theorem under_deduction (e : Cents) (h : e ≤ 100000000000) (d : Nat) (s : Bool) : gross e (capitalDeduction false) d s = 0 := by
  simp [gross, capitalDeduction, Nat.sub_eq_zero_of_le h]

/-- Never more than the gross tax. -/
theorem payable_le (g p : Cents) (cs : List Credit) : payable g p cs ≤ g :=
  Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)

/-- 190.1(6): never more than the credit. -/
theorem across_le (c p i t : Cents) : acrossControl c p i t ≤ c := Nat.min_le_left _ _

end Canteen.ITA.FinancialInstitutionsCapitalTax
