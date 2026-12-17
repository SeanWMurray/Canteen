import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S127.CreditRules

/-!
# Income from logging operations in a province and the recognized logging taxes: Regulation 700

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-700.txt`):

**700(1)** For 127(2)(a), a taxpayer's income for the year from logging operations in a province is the total of (a) its
income from selling there, before or on delivery to a mill, logs it cut (or acquired cut) from standing timber there,
(b) its income from selling standing timber there or the right to cut it, (c) for such logs exported from the province
and sold before or on delivery to a mill, or exported from Canada, the province's value of the logs less the costs of
acquiring, cutting, transporting and selling them, and (d) if it processes the logs in Canada (itself or through
another), its income from all sources less (i) its income from sources other than logging in Canada and processing
and selling logs, timber and their products, (ii) the amounts in (a) to (c), and (iii) a processing allowance of 8% of
the original cost of its Schedule II processing property used in the year, but not more than 65% nor less than 35% of
the income remaining after (i) and (ii). (Amounts in (a) and (b) already included for an earlier year are excluded.)

**700(2)** If it cuts or acquires timber in more than one province, a province's logging income is its own (a) to (c)
amounts plus the share of the (d) income (computed with every province's (a) to (c) amounts) that the quantity of timber
cut or acquired in that province is of the total.

**700(3)** The British Columbia *Logging Tax Act* and Part VII of the Quebec *Taxation Act* impose logging taxes of
general application.

The incomes, the exported logs' values and costs, the Schedule II cost and the quantities are given.
-/

namespace Canteen.ITA.LoggingIncome

open Canteen

/-- One province's operations. -/
structure Province where
  name : String
  /-- (a): income from selling logs there before or on delivery to a mill (not included in an earlier year). -/
  logSales : Int := 0
  /-- (b): income from selling standing timber or cutting rights there (not included in an earlier year). -/
  timberSales : Int := 0
  /-- (c): the province's value of the exported logs, and the costs of acquiring, cutting, transporting and selling them. -/
  exportValue : Cents := 0
  exportCosts : Cents := 0
  /-- (2)(b)(iv): timber cut and logs acquired there in the year. -/
  quantity : Nat := 0
  deriving Repr, DecidableEq, Inhabited

/-- (c). -/
def Province.exports (p : Province) : Int := (p.exportValue : Int) - p.exportCosts

/-- (a) to (c). -/
def Province.direct (p : Province) : Int := p.logSales + p.timberSales + p.exports

/-- The taxpayer's year. -/
structure Taxpayer where
  provinces : List Province
  /-- (d): whether it processes the logs in Canada. -/
  processes : Bool := false
  incomeAllSources : Int := 0
  /-- (d)(i): income from sources other than logging in Canada and processing and selling its products. -/
  otherIncome : Int := 0
  /-- (d)(iii): the original cost of Schedule II processing property used in the year. -/
  scheduleIICost : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- The income remaining after (d)(i) and (ii). -/
def Taxpayer.remaining (t : Taxpayer) : Int :=
  t.incomeAllSources - t.otherIncome - (t.provinces.map Province.direct).sum

/-- (d)(iii): 8% of the Schedule II cost, kept between 35% and 65% of the remaining income. -/
def allowance (remaining : Int) (cost : Cents) : Int :=
  if 8 * (cost : Int) > 65 * remaining then 65 * remaining / 100
  else if 8 * (cost : Int) < 35 * remaining then 35 * remaining / 100
  else 8 * (cost : Int) / 100

/-- (d): the processing part, for all provinces together. -/
def Taxpayer.processing (t : Taxpayer) : Int :=
  if t.processes then t.remaining - allowance t.remaining t.scheduleIICost else 0

def Taxpayer.totalQuantity (t : Taxpayer) : Nat := (t.provinces.map Province.quantity).sum

/-- (1), (2): the logging income for a province. -/
def Taxpayer.loggingIncome (t : Taxpayer) (p : Province) : Int :=
  p.direct + (if t.totalQuantity = 0 then 0 else t.processing * p.quantity / t.totalQuantity)

/-- (3): a provincial logging tax of general application. -/
def recognizedTax (province : String) : Bool := province == "BC" || province == "QC"

/-- The 127(1) credit inputs for a province, with the tax counted only where (3) recognizes it. -/
def Taxpayer.toCredit (t : Taxpayer) (p : Province) (tax : Cents) : CreditRules.Logging :=
  ⟨p.name, if recognizedTax p.name then tax else 0, (t.loggingIncome p).toNat⟩

/-- The 127(1) credit for all provinces. -/
def Taxpayer.credit (t : Taxpayer) (taxes : List (Province × Cents)) (adjustedTaxableIncome : Cents) : Cents :=
  CreditRules.loggingCredit (taxes.map fun (p, tax) => t.toCredit p tax) adjustedTaxableIncome

def explain (t : Taxpayer) (p : Province) : Finding :=
  ⟨decide (0 < t.loggingIncome p),
    [⟨s!"Logging income in {p.name}: {t.loggingIncome p}¢ (direct {p.direct}¢).", "ITR 700(1), (2)"⟩,
     ⟨if recognizedTax p.name then "A logging tax of general application." else "No recognized logging tax.",
      "ITR 700(3)"⟩],
    ["the incomes", "the export values and costs", "the Schedule II cost", "the quantities"]⟩

/-! ## Truths -/

/-- The allowance is never above 65% of the remaining income when that income is positive. -/
theorem allowance_le (r : Int) (c : Cents) (hr : 0 ≤ r) : allowance r c ≤ 65 * r / 100 := by
  unfold allowance
  split
  · exact Int.le_refl _
  · split
    · exact Int.ediv_le_ediv (by decide) (by omega)
    · exact Int.ediv_le_ediv (by decide) (by omega)

/-- With no processing, a province's logging income is just its (a) to (c) amounts. -/
theorem no_processing (t : Taxpayer) (p : Province) (h : t.processes = false) : t.loggingIncome p = p.direct := by
  simp [Taxpayer.loggingIncome, Taxpayer.processing, h]

/-- In a single province all the processing income is attributed to it. -/
theorem single_province (t : Taxpayer) (p : Province) (h : t.provinces = [p]) (hq : 0 < p.quantity) :
    t.loggingIncome p = p.direct + t.processing := by
  have : t.totalQuantity = p.quantity := by simp [Taxpayer.totalQuantity, h]
  simp only [Taxpayer.loggingIncome, this, Nat.pos_iff_ne_zero.mp hq, ite_false]
  rw [Int.mul_ediv_cancel _ (by omega)]

/-- Only British Columbia and Quebec impose recognized logging taxes. -/
theorem ontario_no_tax : recognizedTax "ON" = false := by decide

/-- `explain` concludes whether the province's logging income is positive. -/
theorem explain_sound (t : Taxpayer) (p : Province) : (explain t p).conclusion = decide (0 < t.loggingIncome p) := rfl

end Canteen.ITA.LoggingIncome
