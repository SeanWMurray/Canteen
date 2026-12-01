import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Part IV.1 (187.2, 187.3) and section 123.5: the recipient's tax on taxable preferred share dividends, and the tax on
# personal services business income

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-187.2-187.3-1-123.5.txt`):

**187.2** A corporation pays 10% of the dividends (not excepted) it receives on taxable preferred shares (other than of
a class for which the payer elected under 191.2(1)), to the extent they are deductible under 112 or 113 (or 115(1),
138(6)). **187.3(1)** A restricted financial institution pays 10% of such dividends received on taxable RFI shares
acquired after June 18, 1987. **123.5** A corporation adds 5% of its taxable income from a personal services business
to its Part I tax.

With 191.1 (`PreferredShareTax`), Part IV.1 makes the payer pay (40% if it elects, and the holder nothing) or the payer
pay 25% and the holder 10%. Excepted dividends (187.1) and the acquisition-time rules (187.3(2)) are given by the caller.
-/

namespace Canteen.ITA.PartIV1

/-- A dividend received on a taxable preferred share. -/
structure Received where
  amount : Cents
  /-- The part deductible under 112, 113, 115(1) or 138(6). -/
  deductible : Cents
  /-- The payer elected under 191.2(1) for the class. -/
  payerElected : Bool := false
  /-- 187.1: an excepted dividend (for example, from a corporation in which the recipient has a substantial interest). -/
  excepted : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 187.2: 10% of the deductible part, unless elected or excepted. -/
def Received.tax (d : Received) : Cents := if d.payerElected || d.excepted then 0 else min d.deductible d.amount / 10

def tax (ds : List Received) : Cents := (ds.map Received.tax).sum

/-- 187.3(1): 10% on taxable RFI shares acquired after June 18, 1987, for a restricted financial institution. -/
def rfiTax (deductibleDividends : Cents) (acquiredAfter1987 : Bool) : Cents := if acquiredAfter1987 then deductibleDividends / 10 else 0

/-- 123.5: 5% of taxable income from a personal services business. -/
def psbTax (psbTaxableIncome : Cents) : Cents := psbTaxableIncome * 5 / 100

def explain (ds : List Received) : Finding :=
  ⟨tax ds > 0, [⟨s!"Part IV.1 tax on taxable preferred share dividends received: {formatCents (tax ds)}.", "ITA 187.2"⟩], []⟩

/-! ## Truths -/

/-- 187.2: never more than 10% of the dividend. -/
theorem tax_le (d : Received) : d.tax ≤ d.amount / 10 := by
  unfold Received.tax; split
  · exact Nat.zero_le _
  · exact Nat.div_le_div_right (Nat.min_le_right _ _)

/-- 187.2: no tax on a class the payer elected for (the payer bears 40% under 191.1(1)(a)(ii) instead). -/
theorem elected_nil (d : Received) (h : d.payerElected = true) : d.tax = 0 := by simp [Received.tax, h]

end Canteen.ITA.PartIV1
