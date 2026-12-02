import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S125.BusinessLimit

/-!
# Subsections 181.2(1) to (4): taxable capital employed in Canada

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-181.2-1-4.txt`):

**181.2(3)** A corporation's (not a financial institution's) capital is (a) its share capital, retained earnings,
contributed surplus and other surpluses, (b) reserves not deducted for tax, (b.1) deferred unrealized foreign exchange
gains, (c) loans and advances to it, (d) bonds, debentures, notes, mortgages, bankers' acceptances and the like, (e)
dividends declared and unpaid, (f) other debts (not leases) outstanding more than 365 days, and (g) its share of its
partnerships' (b) to (d) and (f) amounts; less (h) its deferred tax debit balance, (i) any deficit, (j) 135(1)
deductions included, and (k) deferred unrealized foreign exchange losses. **(4)** Its investment allowance is the carrying
value of its shares of, loans and advances to, and bonds and the like of other corporations (other than financial
institutions, and except long-term debt of financial institutions), loans to partnerships of such corporations,
partnership interests, and dividends receivable, other than those of corporations exempt from Part I.3. **(2)** Its
taxable capital is its capital less its investment allowance. **(1)** Its taxable capital employed in Canada is the
prescribed proportion of that (Reg. 8601: generally its taxable income earned in Canada over its taxable income).

This amount (with associated corporations') grinds the small business limit (125(5.1)) between $10 million and $50
million, and the SR&ED expenditure limit (127(10.2)) between $15 million and $75 million. Balance sheet amounts are given.
-/

namespace Canteen.ITA.TaxableCapital

structure Facts where
  /-- (a): share capital, retained earnings, contributed surplus and other surpluses. -/
  equity : Cents
  /-- (b), (b.1). -/
  reserves : Cents := 0
  fxGains : Cents := 0
  /-- (c), (d), (e), (f). -/
  loans : Cents := 0
  bonds : Cents := 0
  dividendsPayable : Cents := 0
  longTermOther : Cents := 0
  /-- (g): its share of its partnerships' amounts. -/
  partnershipShare : Cents := 0
  /-- (h), (i), (j), (k). -/
  deferredTaxDebit : Cents := 0
  deficit : Cents := 0
  deducted135 : Cents := 0
  fxLosses : Cents := 0
  /-- (4): the carrying value of its eligible investments. -/
  investments : Cents := 0
  /-- (1): the prescribed proportion (Reg. 8601), in basis points. -/
  canadianBp : Nat := 10000
  deriving Repr, DecidableEq, Inhabited

/-- 181.2(3). -/
def capital (f : Facts) : Cents :=
  (f.equity + f.reserves + f.fxGains + f.loans + f.bonds + f.dividendsPayable + f.longTermOther + f.partnershipShare) -
    (f.deferredTaxDebit + f.deficit + f.deducted135 + f.fxLosses)

/-- 181.2(2). -/
def taxableCapital (f : Facts) : Cents := capital f - f.investments

/-- 181.2(1). -/
def employedInCanada (f : Facts) : Cents := taxableCapital f * min f.canadianBp 10000 / 10000

/-- The business limit facts with the group's taxable capital (this corporation's and its associated corporations'). -/
def toBusinessLimit (group : List Facts) (b : BusinessLimit.Facts) : BusinessLimit.Facts :=
  { b with taxableCapital := (group.map employedInCanada).sum }

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨true, [⟨s!"Capital {c (capital f)}, less investments of {c f.investments}: taxable capital {c (taxableCapital f)}; employed in " ++
    s!"Canada {c (employedInCanada f)}.", "ITA 181.2(1)-(4)"⟩], []⟩

/-! ## Truths -/

/-- Never more than the capital. -/
theorem employed_le (f : Facts) : employedInCanada f ≤ capital f := by
  unfold employedInCanada taxableCapital
  exact Nat.le_trans (Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul_left _ (Nat.min_le_right _ _)) (Nat.le_of_eq (Nat.mul_comm _ _))))
    (Nat.sub_le _ _)

/-- (4): investments in other corporations reduce taxable capital: a pure holding company holding only shares has none. -/
theorem holding (f : Facts) (h : capital f ≤ f.investments) : taxableCapital f = 0 := Nat.sub_eq_zero_of_le h

/-- Wholly Canadian: the taxable capital is all employed in Canada. -/
theorem all_canadian (f : Facts) (h : f.canadianBp = 10000) : employedInCanada f = taxableCapital f := by
  simp [employedInCanada, h]

end Canteen.ITA.TaxableCapital
