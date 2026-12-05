import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 123.6 and Part VI.2 (191.5): the additional tax on banks and life insurers and the Canada Recovery Dividend

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-123.6-191.5.txt`):

**123.6(1)** A *bank or life insurer group member* is a bank, a life insurance corporation carrying on business in
Canada, or a financial institution (190(1)) related to one. **(2)** Such a corporation adds to its Part I tax 1.5% ×
(A − B): A its taxable income (or taxable income earned in Canada); B, if not related at year-end to another member,
$100 million (prorated by days for a year under 51 weeks), otherwise its allocation. **(3) to (5)** A related group may
allocate up to $100 million among members for their years ending in a calendar year (or the Minister may, after 30
days' notice); a member's B is the least amount allocated to it, nil without an allocation. **(6)** A deduction for a
payment to a non-arm's-length non-member, one of the purposes of which was to reduce this tax, is added back for it.

**191.5(1), (2)** A member at any time in a 2021 taxation year pays, for its 2022 taxation year, 15% × (A ÷ 2 − B): A
its taxable income (before 111(1)(a) and (b) loss deductions) for its 2020 and 2021 taxation years; B $1 billion if not
related at the end of each 2021 year to another member, otherwise its allocation. **(3)** The latest 2022 year counts.
**(4)** Each year's income is prorated to 365 days where several years together exceed 365. **(5) to (7)** A related
group allocates up to $1 billion (the Minister after 30 days); B is the least allocated, nil without. **(9)** It is
paid in five equal instalments, on the balance-due days for 2022 and the four following years.

Taxable incomes, days, relationships and allocations are given. Amounts round down to the cent.
-/

namespace Canteen.ITA.BankSurtax

/-- "bank or life insurer group member". -/
def member (bank lifeInsurerInCanada relatedFinancialInstitution : Bool) : Bool :=
  bank || lifeInsurerInCanada || relatedFinancialInstitution

/-! ## 123.6 -/

/-- B: the deduction. `allocations` are the amounts allocated to the member (under the agreement or by the Minister);
the least of them counts, nil if none. -/
def deduction (related : Bool) (days : Nat) (allocations : List Cents) : Cents :=
  if !related then (if 357 ≤ days then 100000000_00 else 100000000_00 * days / 365)
  else allocations.min?.getD 0

/-- (6): the taxable income, adding back deductions for payments made to reduce this tax. -/
def surtaxBase (taxableIncome addedBack : Cents) : Cents := taxableIncome + addedBack

/-- 123.6(2): the additional tax, 1.5%. -/
def surtax (base : Cents) (related : Bool) (days : Nat) (allocations : List Cents) : Cents :=
  (base - deduction related days allocations) * 15 / 1000

/-- An allocation agreement is valid when the group's total does not exceed $100 million. -/
def validAllocation (amounts : List Cents) : Bool := decide ((amounts.sum) ≤ 100000000_00)

theorem unrelated_small (b : Cents) (d : Nat) (a : List Cents) (h : b ≤ 100000000_00) (hd : 357 ≤ d) :
    surtax b false d a = 0 := by
  simp [surtax, deduction, hd, Nat.sub_eq_zero_of_le h]

theorem related_unallocated (b : Cents) (d : Nat) : surtax b true d [] = b * 15 / 1000 := by
  simp [surtax, deduction]

/-! ## 191.5: the Canada Recovery Dividend -/

structure Year where
  taxableIncome : Cents
  days : Nat
  deriving Repr, DecidableEq

/-- (4): a calendar year's taxation incomes, prorated to 365 days where several years exceed it. -/
def yearIncome (ys : List Year) : Cents :=
  let d := (ys.map (·.days)).sum
  let i := (ys.map (·.taxableIncome)).sum
  if 1 < ys.length && 365 < d then i * 365 / d else i

/-- (2): the tax, 15% × (A ÷ 2 − B). -/
def recoveryDividend (y2020 y2021 : List Year) (related : Bool) (allocations : List Cents) : Cents :=
  let b : Cents := if !related then 1000000000_00 else allocations.min?.getD 0
  ((yearIncome y2020 + yearIncome y2021) / 2 - b) * 15 / 100

/-- (9): each of the five instalments (the last takes any remainder). -/
def instalment (tax : Cents) (n : Nat) : Cents := if n < 4 then tax / 5 else tax - 4 * (tax / 5)

private theorem nat_five (t : Nat) : t / 5 + t / 5 + t / 5 + t / 5 + (t - 4 * (t / 5)) = t := by omega

theorem instalments_sum (t : Cents) :
    instalment t 0 + instalment t 1 + instalment t 2 + instalment t 3 + instalment t 4 = t :=
  nat_five t

def explain (base : Cents) (related : Bool) (days : Nat) (allocations : List Cents) : Finding :=
  ⟨decide (0 < surtax base related days allocations),
    [⟨s!"Deduction (B): {formatCents (deduction related days allocations)}.", "ITA 123.6(2), (5)"⟩,
     ⟨s!"Additional tax: {formatCents (surtax base related days allocations)}.", "ITA 123.6(2)"⟩], []⟩

end Canteen.ITA.BankSurtax
