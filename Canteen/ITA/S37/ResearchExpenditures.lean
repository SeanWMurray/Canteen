import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# SR&ED expenditures: 37(8), (9) to (9.3); 127(9) "qualified expenditure", (18), (26); Regulation 2900(4) to (10)

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-37-8-9.5-127-9-18-26-ITR-2900-4-10.txt`):

**37(8)(a)(ii)** Expenditures on SR&ED in Canada are, under the traditional method (A), current expenditures all or
substantially all attributable to it, or directly attributable to it (Reg. 2900(2), overhead included), and capital
expenditures for equipment to be used all or substantially all for it; under the proxy method (B), elected, only the
leases of premises and equipment all or substantially all for it, work done on the taxpayer's behalf, the capital
expenditures, the salary of employees directly engaged (for the time on it, all of it if all or substantially all),
materials consumed or transformed, and half of leases used primarily for it. **(e)** Buildings (other than
special-purpose ones) never count. **37(9)(a)** A specified employee's bonuses and profit-based pay do not, and **(9.1)**
a specified employee's salary counts only up to five times the Year's Maximum Pensionable Earnings (prorated by the days
specified), **(9.2), (9.3)** shared within an associated group only by agreement.

**Reg. 2900(4)** Under the proxy method a *prescribed proxy amount* of 55% of the SR&ED salary base (bonuses, taxable
benefits and 78(4) amounts excluded, 2900(9)) stands in for overhead, **(6)** no more than the business's other
deductions (excluding those under 20, 24, 26, 30, 32, 37, 66 to 66.8 and 104, and building costs), **(7)** a specified
employee's salary in the base at most the lesser of 75% of it and 2.5 times the Year's Maximum Pensionable Earnings
(prorated by days employed), **(8)** 2.5 times across an associated group.

**127(9) "qualified expenditure"** In-house SR&ED expenditures (37(1)(a)(i)), 80% of those on contracts and payments to
others (37(1)(a)(i.01) to (iii)), capital expenditures (37(1)(b)) and the prescribed proxy amount; but not (f) work
done by a non-arm's length person (other than its salary), (g) payments to non-taxable suppliers, (c) prescribed
expenditures, nor, **(18)**, the assistance and contract payments received for it. **(26)** An amount unpaid 180 days
after the year end is incurred only when paid.

The Year's Maximum Pensionable Earnings is given. Amounts are rounded down to the cent.
-/

namespace Canteen.ITA.ResearchExpenditures

structure Employee where
  /-- Salary or wages for the year, excluding bonuses, profit-based remuneration, section 6 and 7 benefits and amounts
  deemed incurred by 78(4) (2900(9)). -/
  wages : Cents
  /-- Bonuses and remuneration based on profits. -/
  bonus : Cents := 0
  /-- The share of the employee's time directly engaged in SR&ED in Canada (basis points). -/
  srBp : Nat
  /-- A specified employee (a specified shareholder, or not at arm's length with the employer). -/
  specified : Bool := false
  /-- The days of the year on which the employee was a specified employee, and was employed. -/
  specifiedDays : Nat := 365
  employedDays : Nat := 365
  /-- 37(9.2), (9.3), 2900(8): the amount allocated to this employer by an associated group's agreement (`none` if not
  shared within an associated group). -/
  allocated : Option Cents := none
  deriving Repr, DecidableEq, Inhabited

/-- The SR&ED portion of an amount: all of it if all or substantially all (90%) of the time was on SR&ED (37(8)(a)(ii)(B)(IV);
2900(5)). -/
def Employee.portion (e : Employee) (amount : Cents) : Cents := if 9000 ≤ e.srBp then amount else amount * e.srBp / 10000

/-- 37(9)(a), (9.1) to (9.3): the employee's salary counted as SR&ED expenditure. -/
def Employee.expenditure (ympe : Cents) (e : Employee) : Cents :=
  let base := e.portion (e.wages + (if e.specified then 0 else e.bonus))
  if e.specified then min (min base (5 * ympe * e.specifiedDays / 365)) (e.allocated.getD base) else base

/-- 2900(4), (7), (8), (9): the employee's salary in the prescribed proxy amount's base. -/
def Employee.proxyBase (ympe : Cents) (e : Employee) : Cents :=
  let base := e.portion e.wages
  if e.specified then min (min base (min (75 * e.wages / 100) (25 * ympe * e.employedDays / 3650))) (e.allocated.getD base)
  else base

structure Facts where
  /-- The Year's Maximum Pensionable Earnings for the calendar year in which the year ends. -/
  ympe : Cents
  /-- 37(8)(a)(ii)(B): the proxy method elected. -/
  proxy : Bool
  employees : List Employee := []
  /-- (B)(V): materials consumed or transformed. -/
  materials : Cents := 0
  /-- (B)(I): leases of premises and equipment all or substantially all for SR&ED (not general office). -/
  dedicatedLeases : Cents := 0
  /-- (B)(VI): leases of premises and equipment used primarily for SR&ED (half counts under the proxy method). -/
  sharedLeases : Cents := 0
  /-- (A): under the traditional method, other current expenditures all or substantially all, or directly, attributable
  (overhead included; the caller excludes buildings, (e)). -/
  otherCurrent : Cents := 0
  /-- 37(1)(a)(i.01) to (iii): SR&ED done on the taxpayer's behalf by arm's length taxable suppliers, and by non-arm's
  length persons (other than salary), and payments to non-taxable suppliers. -/
  contractsArmsLength : Cents := 0
  contractsNonArmsLength : Cents := 0
  nonTaxableSuppliers : Cents := 0
  /-- 37(1)(b): capital expenditures. -/
  capital : Cents := 0
  /-- 2900(6): the business's deductions other than those 2900(6)(b) and (c) exclude (`none`: not binding). -/
  overheadCap : Option Cents := none
  /-- 127(26): in-house current expenditures unpaid 180 days after the year end. -/
  unpaid : Cents := 0
  /-- 127(18): assistance and contract payments for the SR&ED; 127(9)(c): prescribed expenditures. -/
  assistance : Cents := 0
  prescribed : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Facts.salaries (f : Facts) : Cents := (f.employees.map (·.expenditure f.ympe)).sum

/-- 37(8)(a)(ii): the in-house current SR&ED expenditures (37(1)(a)(i)). -/
def Facts.inHouse (f : Facts) : Cents :=
  (f.salaries + f.materials + f.dedicatedLeases + (if f.proxy then f.sharedLeases / 2 else f.otherCurrent)) - f.unpaid

/-- 37(1)(a): the current expenditures in the pool, contracts included. -/
def Facts.current (f : Facts) : Cents :=
  f.inHouse + f.contractsArmsLength + f.contractsNonArmsLength + f.nonTaxableSuppliers

/-- 2900(4), (6): the prescribed proxy amount. -/
def Facts.proxyAmount (f : Facts) : Cents :=
  if f.proxy then
    let ppa := 55 * (f.employees.map (·.proxyBase f.ympe)).sum / 100
    min ppa (f.overheadCap.getD ppa)
  else 0

/-- 127(9)(a), (b), (c), (f), (g), (18): the current qualified expenditures. -/
def Facts.qualifiedCurrent (f : Facts) : Cents :=
  f.inHouse + 80 * f.contractsArmsLength / 100 + f.proxyAmount - (f.assistance + f.prescribed)

/-- 127(9)(a)(iv): the capital qualified expenditures. -/
def Facts.qualifiedCapital (f : Facts) : Cents := f.capital

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨true, [⟨s!"SR&ED current expenditures {c f.current}; qualified {c f.qualifiedCurrent} (proxy amount {c f.proxyAmount}), " ++
    s!"capital {c f.qualifiedCapital}.", "ITA 37(8), (9)-(9.3); 127(9), (18), (26); ITR 2900(4)-(10)"⟩], []⟩

/-! ## Truths -/

/-- 37(9.1): a specified employee's salary counts for at most five times the Year's Maximum Pensionable Earnings, by the
days specified. -/
theorem specified_cap (y : Cents) (e : Employee) (h : e.specified = true) :
    e.expenditure y ≤ 5 * y * e.specifiedDays / 365 := by
  simp only [Employee.expenditure, h, ite_true]
  exact Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_right _ _)

/-- 2900(7): a specified employee's salary in the proxy base is at most 75% of it. -/
theorem proxy_specified (y : Cents) (e : Employee) (h : e.specified = true) : e.proxyBase y ≤ 75 * e.wages / 100 := by
  simp only [Employee.proxyBase, h, ite_true]
  exact Nat.le_trans (Nat.min_le_left _ _) (Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_left _ _))

/-- The traditional method has no proxy amount. -/
theorem traditional_no_proxy (f : Facts) (h : f.proxy = false) : f.proxyAmount = 0 := by simp [Facts.proxyAmount, h]

/-- 127(9)(f), (g): work by non-arm's length persons and payments to non-taxable suppliers never qualify. -/
theorem related_contracts (f : Facts) (a b : Cents) :
    ({ f with contractsNonArmsLength := a, nonTaxableSuppliers := b } : Facts).qualifiedCurrent = f.qualifiedCurrent := rfl

/-- 127(9)(a)(ii): at most 80% of arm's length contracts qualifies. -/
theorem contracts_le (f : Facts) (h : f.employees = []) (hm : f.materials = 0) (hd : f.dedicatedLeases = 0)
    (hs : f.sharedLeases = 0) (ho : f.otherCurrent = 0) : f.qualifiedCurrent ≤ 80 * f.contractsArmsLength / 100 := by
  simp [Facts.qualifiedCurrent, Facts.inHouse, Facts.salaries, Facts.proxyAmount, h, hm, hd, hs, ho]

end Canteen.ITA.ResearchExpenditures
