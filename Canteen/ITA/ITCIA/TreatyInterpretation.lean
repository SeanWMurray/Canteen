import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Reading Canada's tax treaties: Income Tax Conventions Interpretation Act 3, 4, 4.1 to 4.3, 5, 6.2 and 6.3

*Income Tax Conventions Interpretation Act*, as consolidated to 2025-07-24 (verbatim in `statute/ITCIA-3-6.3.txt`):

**3** A term a convention does not define, does not fully define, or defines by reference to Canadian law has, unless the
context otherwise requires, its meaning under the Income Tax Act as amended from time to time, not its meaning when the
convention was made. **4** The profits attributable to a permanent establishment in Canada (a) include, unless the
convention expressly provides otherwise, everything a Canadian resident carrying on the activity would include in
business income under the Income Tax Act, and (b) exclude, unless an agreement of the competent authorities expressly
provides otherwise, any deduction such a resident could not take. **4.1** Section 245 applies to any benefit under a
convention. **4.2** A reference to a prescribed stock exchange is to a designated stock exchange. **4.3** A trust 94(3)
deems resident in Canada is a resident of Canada, and not of the other state, for the convention, for that year and for
others in any period that includes it.

**5** In the convention, "immovable property" and "real property" in Canada include (a) rights to explore for or exploit
mineral deposits and other natural resources in Canada and (b) rights to amounts computed by reference to their
production or its value. **6.2** For a Canadian resident, a partnership of which it is a member is neither a resident
nor an enterprise of the other state. **6.3** Unless the convention expressly provides otherwise, income, gains and
losses from disposing of taxable Canadian property arise in Canada.

Whether a term is defined, whether the convention or a competent authority agreement expressly provides otherwise,
and each amount's treatment under the Income Tax Act are given.
-/

namespace Canteen.ITA.TreatyInterpretation

open Canteen

/-- Where a treaty term's meaning comes from. -/
inductive Source where
  | convention
  /-- The Income Tax Act as amended from time to time. -/
  | currentAct
  deriving DecidableEq, Repr

/-- 3: a term fully defined by the convention itself keeps that meaning; otherwise, unless the context requires
otherwise, the current Income Tax Act meaning. -/
def meaning (fullyDefined byReferenceToCanadianLaw contextRequires : Bool) : Source :=
  if (fullyDefined && !byReferenceToCanadianLaw) || contextRequires then .convention else .currentAct

/-- An amount of a permanent establishment's business activity. -/
structure Item where
  /-- The amount: revenue, or an expense where `isDeduction`. -/
  amount : Cents
  isDeduction : Bool
  /-- A Canadian resident carrying on the activity would include it (revenue) or deduct it (expense). -/
  domestic : Bool
  /-- The convention expressly provides otherwise (revenue), or a competent authority agreement does (expense). -/
  overridden : Bool := false
  deriving Repr

/-- 4(a): revenue counted; 4(b): deductions allowed. -/
def Item.counts (i : Item) : Bool := if i.isDeduction then i.domestic || i.overridden else i.domestic && !i.overridden

/-- 4: the profits attributable to the permanent establishment (revenue counted less deductions allowed). -/
def profits (items : List Item) : Cents :=
  ((items.filter (fun i => !i.isDeduction && i.counts)).map (·.amount)).sum -
  ((items.filter (fun i => i.isDeduction && i.counts)).map (·.amount)).sum

/-- 4.1: section 245 applies to treaty benefits. -/
def gaarApplies : Bool := true

/-- 5: immovable or real property in Canada, given whether it is land or buildings, a resource right, or a right to
production-based amounts. -/
def immovable (landOrBuildings resourceRight productionRoyalty : Bool) : Bool :=
  landOrBuildings || resourceRight || productionRoyalty

/-- 4.3, 6.2: residence for the convention. A trust 94(3) deems resident is resident in Canada; a partnership with a
Canadian resident member is not resident in the other state. -/
def residentOfOtherState (otherwiseResident deemedBy94_3 partnershipWithCanadianMember : Bool) : Bool :=
  otherwiseResident && !deemedBy94_3 && !partnershipWithCanadianMember

/-- 6.3: a gain from disposing of property arises in Canada if the property is taxable Canadian property, unless the
convention expressly provides otherwise. -/
def arisesInCanada (taxableCanadianProperty conventionOtherwise : Bool) : Bool :=
  taxableCanadianProperty && !conventionOtherwise

def explain (items : List Item) : Finding :=
  ⟨profits items != 0, [
    ⟨s!"The profits attributable to the permanent establishment, computed as a Canadian resident would compute them, are {formatCents (profits items)}.", "ITCIA 4"⟩], []⟩

/-! ## Truths -/

/-- A term the convention leaves undefined takes the current Act's meaning unless the context requires otherwise. -/
theorem undefined_current (r : Bool) : meaning false r false = .currentAct := by cases r <;> rfl

/-- A non-deductible expense never reduces profits unless a competent authority agreement says so. -/
theorem nondeductible_ignored (items : List Item) (amt : Cents) :
    profits (items ++ [⟨amt, true, false, false⟩]) = profits items := by
  simp [profits, List.filter_append, Item.counts]

/-- A 94(3) trust is never resident in the other state for the convention. -/
theorem deemed_trust (o p : Bool) : residentOfOtherState o true p = false := by cases o <;> rfl

/-- Resource royalties are immovable property in Canada. -/
theorem royalty_immovable (l r : Bool) : immovable l r true = true := by cases l <;> cases r <;> rfl

/-- `explain` concludes whether there are profits. -/
theorem explain_sound (items : List Item) : (explain items).conclusion = (profits items != 0) := rfl

end Canteen.ITA.TreatyInterpretation
