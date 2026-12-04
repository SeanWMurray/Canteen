import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 127, the rest for businesses: the logging tax credit, the longer carry-forward, deemed non-association for the
expenditure limit, the unassociated CCPC's revenue election, manufacturing and processing exclusions, availability
for use, and apprentices with related employers

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127-1-2-9.01-9.02-10-10.23-10.31-11-11.4-36.txt`):

**127(1)** A taxpayer may deduct from tax the lesser of (a) 2/3 of logging tax paid to a province on income for the
year from logging operations there and (b) 6⅔% of that income; the total for all provinces is at most 6⅔% of its
taxable income (or taxable income earned in Canada), read without 60(b), (c) to (c.2), (i) and (v) and 62, 63 and 64.
**(2)** Both terms are as prescribed.

**127(9.01)** For (c) to (f), (h) and (i) of "investment tax credit", "10" years reads as the lesser of 20 and 10 plus the
number by which the taxpayer's years ended after 1997 exceed 11; **(9.02)** for (g), "9" as the lesser of 19 and 9 plus that
number; **(36)** likewise "10" in (27) to (29), (34) and (35).

**127(10.22)** A CCPC associated with another corporation only because of 256(1.2)(a), where it has issued shares to
persons who were issued shares by the other and at least one shareholder of either is not a shareholder of the other,
is not associated with it for its (10.2) expenditure limit; **(10.23)** but only if the Minister is satisfied that they are
not otherwise associated and that the differing shareholders are not there to meet (10.22) or 127.1(2.2).
**(10.31)** A CCPC not associated with any corporation throughout the year may elect, in prescribed form, to have its
limit computed under (10.6) as an eligible Canadian public corporation not in a consolidated group.

**127(11)** For "qualified property" and "qualified resource property", (a) manufacturing or processing excludes the
125.1(3) exclusions (with (f), (j) and (k) read without "in Canada"), and (b) the qualifying purposes exclude storing
(other than grain), shipping, selling or leasing finished goods, purchasing raw materials, administration, purchase
and resale, data processing, and employee facilities. **(11.2)** For (5), (7), (8), (a) and (a.1) of "investment tax credit"
and 127.1, qualified property and first term shared-use equipment are not acquired, and 37(1)(b) expenditures not
incurred, before the property is available for use (without 13(27)(c) and (28)(d)). **(11.4)** An apprentice employed in the
calendar year by related taxpayers (or partnerships with a related member) has nil eligible salary and wages from each
unless all of them designate one as the only employer, whose amount is then computed normally.

Logging tax, logging income, the adjusted taxable income, association, the Minister's satisfaction, activities,
availability and the designation are given; (10), (11.3) and the political contribution credit ((3) to (4.1)) are not
encoded here.
-/

namespace Canteen.ITA.CreditRules

/-- 127(1): a province's logging operations for the year. -/
structure Logging where
  province : String
  loggingTax : Cents
  loggingIncome : Cents
  deriving Repr, DecidableEq

/-- 127(1)(a), (b): the credit for one province. -/
def Logging.credit (l : Logging) : Cents := min (l.loggingTax * 2 / 3) (l.loggingIncome / 15)

/-- 127(1): the total, capped at 6⅔% of the adjusted taxable income. -/
def loggingCredit (ls : List Logging) (adjustedTaxableIncome : Cents) : Cents :=
  min ((ls.map (·.credit)).sum) (adjustedTaxableIncome / 15)

/-- 127(9.01), (36): the carry-forward period (for (9.02), subtract one). -/
def carryForward (yearsEndedAfter1997 : Nat) : Nat := min 20 (10 + (yearsEndedAfter1997 - 11))

/-- 127(10.22), (10.23): whether the CCPC is treated as not associated with the other for its expenditure limit. -/
structure Pair where
  /-- Associated only because of 256(1.2)(a). -/
  only256_1_2a : Bool
  /-- It issued shares to persons the other issued shares to. -/
  commonShareholders : Bool
  /-- At least one shareholder of either is not a shareholder of the other. -/
  differingShareholder : Bool
  /-- (10.23)(a): the Minister is satisfied they are not otherwise associated. -/
  notOtherwise : Bool
  /-- (10.23)(b): the Minister is satisfied the differing shareholders are not there to meet (10.22) or 127.1(2.2). -/
  genuine : Bool
  deriving Repr, DecidableEq

def Pair.unassociated (p : Pair) : Bool :=
  p.only256_1_2a && p.commonShareholders && p.differingShareholder && p.notOtherwise && p.genuine

/-- 127(10.31): whether the revenue election is open: a CCPC not associated with any corporation throughout the year,
filing the prescribed form. -/
def revenueElection (ccpc associatedAtAnyTime filed : Bool) : Bool := ccpc && !associatedAtAnyTime && filed

/-- 127(11)(b): activities that do not count as qualifying purposes. -/
inductive Activity where
  | manufacturing
  | storingGrain
  | storingFinishedGoods
  | shipping
  | selling
  | leasingFinishedGoods
  | purchasingRawMaterials
  | administration
  | purchaseAndResale
  | dataProcessing
  | employeeFacilities
  deriving Repr, DecidableEq

def Activity.qualifies : Activity → Bool
  | .manufacturing | .storingGrain => true
  | _ => false

/-- 127(11.2): the day the property is acquired for the credit: when it becomes available for use. -/
def acquiredFor127 (acquiredOn availableOn : Nat) : Nat := max acquiredOn availableOn

/-- 127(11.4): an apprentice's eligible salary and wages from one employer, given the related employers in the calendar
year and the designation (if any). -/
def apprenticeWages (employer : String) (wages : Cents) (relatedEmployers : List String) (designated : Option String) :
    Cents :=
  if relatedEmployers.isEmpty then wages
  else match designated with
    | some d => if d == employer then wages else 0
    | none => 0

/-- 127(1): never more than 6⅔% of the adjusted taxable income. -/
theorem logging_le (ls : List Logging) (t : Cents) : loggingCredit ls t ≤ t / 15 := Nat.min_le_right _ _

/-- 127(9.01): never more than 20 years. -/
theorem carry_le (n : Nat) : carryForward n ≤ 20 := Nat.min_le_left _ _

/-- 127(9.01): 10 years for a taxpayer with at most 11 years since 1997. -/
theorem carry_ten (n : Nat) (h : n ≤ 11) : carryForward n = 10 := by
  unfold carryForward; omega

/-- 127(10.23): without the Minister's satisfaction, never unassociated. -/
theorem minister_needed (p : Pair) (h : p.notOtherwise = false) : p.unassociated = false := by
  simp [Pair.unassociated, h]

/-- 127(11.4): without a designation, nil from each related employer. -/
theorem undesignated_nil (e : String) (w : Cents) (r : String) (rs : List String) :
    apprenticeWages e w (r :: rs) none = 0 := rfl

def explain (ls : List Logging) (t : Cents) : Finding :=
  ⟨loggingCredit ls t > 0,
    (ls.map fun l => ⟨s!"{l.province}: lesser of 2/3 of logging tax ({l.loggingTax * 2 / 3}) and 6⅔% of logging income ({l.loggingIncome / 15}): {l.credit}.",
      "ITA 127(1)(a), (b)"⟩) ++
    [⟨s!"Cap of 6⅔% of taxable income: {t / 15}.", "ITA 127(1)"⟩,
     ⟨s!"Logging tax credit: {loggingCredit ls t}.", "ITA 127(1)"⟩], []⟩

end Canteen.ITA.CreditRules
