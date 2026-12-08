import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsection 95(1) "investment business", "active business" and paragraph 95(2)(a): what a foreign affiliate's income is

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-95-1-active-investment-2-a.txt`):

**95(1) "investment business"** a business of a foreign affiliate whose principal purpose is to derive income from
property (interest, dividends, rents, royalties and the like), from insurance or reinsurance, factoring, or profits from
investment property, unless it is established that throughout the period (a) the business (other than one conducted
principally with non-arm's length persons) is a regulated foreign bank, trust company, credit union, insurer or
securities or commodities dealer, or the development of real property for sale, lending money, leasing or licensing
property, or insurance, (b) carried on by the affiliate (or as a qualifying member of a partnership), and (c) the
operator employs more than five employees full time in its active conduct (or the equivalent, counting related
affiliates' services). **"active business"** any business other than an investment business, a business deemed by 95(2)
not to be active, or a non-qualifying business.

**95(2)(a)** For an affiliate in which the taxpayer has a qualifying interest (or a controlled foreign affiliate), income
from property is included in active business income to the extent (i) it is from activities directly related to active
business activities of another qualifying-interest affiliate (or itself, or a related partnership), or (ii) it is
derived from amounts paid or payable by another such affiliate that are deductible in computing that affiliate's active
business earnings (the recharacterization: a sister affiliate's interest paid out of its active business is active).

The facts of each business and item of income are given; the part of a payment deductible against the payer's active
business earnings is given as a share. Qualifying members and shareholders, and designated corporations and partnerships
(95(2)(o) to (t)), are decided in `QualifyingParticipants`. Proportions are rounded down to the cent.
-/

namespace Canteen.ITA.AffiliateIncomeCharacter

inductive Item where
  /-- A business: its income; whether its principal purpose is income from property (and the like); (a) a listed
  regulated or specified activity, not principally with non-arm's length persons; (b) carried on by the affiliate (or a
  qualifying partnership); (c) full-time employees in its active conduct, in tenths. -/
  | business (income : Cents) (propertyPurpose listedActivity operator : Bool) (employeesTenths : Nat)
  /-- Income from property: (2)(a)(i) directly related to active business activities of a qualifying-interest
  affiliate (often a judgment call); (ii) the share (basis points) derived from payments deductible against a
  qualifying-interest affiliate's active business earnings. -/
  | property (income : Cents) (relatedActivity : Answer) (deductibleBp : Nat)
  deriving Repr, Inhabited

/-- 95(1) "investment business": the principal purpose is property income, and the exception is not established. -/
def Item.investmentBusiness : Item → Bool
  | .business _ p l o e => p && !(l && o && decide (50 < e))
  | .property _ _ _ => false

/-- The part of an item that is active business income. -/
def Item.active : Item → Cents
  | .business i p l o e => if (Item.business i p l o e).investmentBusiness then 0 else i
  | .property i r bp => if r.value then i else i * min bp 10000 / 10000

/-- The part that is income from property or an investment business (95(1) "foreign accrual property income" A). -/
def Item.passive : Item → Cents
  | .business i p l o e => i - (Item.business i p l o e).active
  | .property i r bp => i - (Item.property i r bp).active

def Item.income : Item → Cents
  | .business i _ _ _ _ => i
  | .property i _ _ => i

def Item.judgments : Item → List String
  | .business _ _ _ _ _ => []
  | .property _ r _ => r.judgments

/-- The affiliate's active business income and its FAPI A, from its items. -/
def active (items : List Item) : Cents := (items.map Item.active).sum
def passive (items : List Item) : Cents := (items.map Item.passive).sum

def explain (items : List Item) : Finding :=
  let c := formatCents
  ⟨passive items > 0, [
    ⟨s!"Active business income {c (active items)}; income from property and investment businesses {c (passive items)}.",
      "ITA 95(1) \"active business\", \"investment business\"; 95(2)(a)"⟩],
    items.foldl (fun acc i => mergeIds acc i.judgments) []⟩

/-! ## Truths -/

/-- The active part never exceeds the income. -/
theorem active_le : ∀ i : Item, i.active ≤ i.income
  | .business inc p l o e => by
    show (if (Item.business inc p l o e).investmentBusiness then 0 else inc) ≤ inc
    split
    · exact Nat.zero_le _
    · exact Nat.le_refl _
  | .property inc r bp => by
    show (if r.value then inc else inc * min bp 10000 / 10000) ≤ inc
    split
    · exact Nat.le_refl _
    · exact Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul_left _ (Nat.min_le_right _ _)) (Nat.le_of_eq (Nat.mul_comm _ _)))

theorem passive_eq : ∀ i : Item, i.passive = i.income - i.active
  | .business _ _ _ _ _ => rfl
  | .property _ _ _ => rfl

/-- Every item splits into its active and passive parts. -/
theorem split (i : Item) : i.active + i.passive = i.income := by
  rw [passive_eq]; exact Nat.add_sub_cancel' (active_le i)

/-- (c): a regulated lender with six full-time employees carries on an active business. -/
theorem six_employees (i : Cents) : (Item.business i true true true 60).active = i := by
  simp [Item.active, Item.investmentBusiness]

/-- (c): with five, it is an investment business: all of it is FAPI. -/
theorem five_employees (i : Cents) : (Item.business i true true true 50).passive = i := by
  simp [Item.passive, Item.active, Item.investmentBusiness]

/-- 95(2)(a)(ii): interest from a sister affiliate wholly deductible against its active business earnings is active. -/
theorem recharacterized (i : Cents) (r : Answer) (hr : r.value = false) : (Item.property i r 10000).active = i := by
  simp [Item.active, hr, Nat.mul_div_cancel _ (by decide : 0 < 10000)]

end Canteen.ITA.AffiliateIncomeCharacter
