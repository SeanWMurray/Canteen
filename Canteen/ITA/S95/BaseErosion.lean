import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Paragraphs 95(2)(a.1) to (a.4) and (b): the base erosion rules for foreign affiliates

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-95-2-a.1-a.4-b.txt`):

**95(2)(a.1)** A foreign affiliate's income from selling property (or acting as agent in its purchase or sale) is income
from a business other than an active business (so foreign accrual property income) where (i) the property's cost is
relevant in computing the income of the taxpayer or a non-arm's length Canadian business, and (ii) it was not
manufactured, produced, grown, extracted or processed in the affiliate's country (where it is governed and principally
does business), nor real or resource property there, nor Canadian debt bought and sold on its own account; unless more
than 90% of its gross revenue from sales is from sales to arm's length persons (not of such property). **(a.2)** Likewise
its income from insuring or reinsuring specified Canadian risks, unless more than 90% of its premiums are for
non-Canadian risks of arm's length persons, and from ceding them. **(a.3)** Its income from debts and leases of Canadian
residents or Canadian businesses, unless more than 90% of that revenue is from arm's length non-residents; **(a.4)**
and the proportion of its income from debts and leases of a foreign partnership that the taxpayer's (or a non-arm's
length Canadian's) share of the partnership's income bears to it.

**95(2)(b)** Providing services is a separate business other than an active business to the extent the fees are
deductible in computing income from a business carried on in Canada (or foreign accrual property income) by the taxpayer
or a non-arm's length person, or the services are performed by the taxpayer, a non-arm's length relevant person, or a
partnership of them.

Each item's facts are given; the reasonable-relevance tests are often judgment calls. Shares are in basis points;
amounts are rounded down to the cent.

Which risks are specified Canadian risks for (a.2), with the swap and avoidance rules of (a.21) to
(a.24), is `InsuranceSwaps`.
-/

namespace Canteen.ITA.BaseErosion

/-! ## Sales, (a.1) -/

structure Sale where
  income : Cents
  grossRevenue : Cents
  /-- (i): the property's cost is relevant in computing a Canadian (or non-arm's length) business's income. -/
  canadianCost : Answer
  /-- (ii)(A)-(C): manufactured etc. in the affiliate's country; real or resource property there; Canadian debt traded. -/
  localProperty : Bool := false
  /-- Sold to an arm's length person (or a non-arm's length non-resident corporation for resale to one). -/
  armsLength : Bool
  deriving Repr, Inhabited

def Sale.tainted (s : Sale) : Bool := s.canadianCost.value && !s.localProperty

/-- (a.1): the 90% test: gross revenue from arm's length sales (not of local property with a Canadian cost) over all
sales revenue. -/
def salesExcepted (ss : List Sale) : Bool :=
  let total : Nat := (ss.map (·.grossRevenue)).sum
  let arm : Nat := ((ss.filter fun s => s.armsLength && !(s.localProperty && s.canadianCost.value)).map (·.grossRevenue)).sum
  decide (total * 9 < arm * 10)

/-- (a.1): the income included as income from a business other than an active business. -/
def salesIncluded (ss : List Sale) : Cents :=
  if salesExcepted ss then 0 else ((ss.filter (·.tainted)).map (·.income)).sum

/-! ## Insurance, (a.2) -/

/-- (a.2): income from insuring specified Canadian risks, unless more than 90% of net premiums are for other risks of
arm's length persons; and income from ceding them. -/
def insuranceIncluded (canadianRiskIncome cedingIncome : Cents) (premiums armsLengthForeignPremiums : Cents) : Cents :=
  (if premiums * 9 < armsLengthForeignPremiums * 10 then 0 else canadianRiskIncome) + cedingIncome

/-! ## Debts and leases, (a.3), (a.4) -/

/-- (a.3): income from Canadian debts and leases, unless more than 90% of debt and lease revenue is from arm's length
non-residents. -/
def debtIncluded (canadianIncome revenue armsLengthNonResidentRevenue : Cents) : Cents :=
  if revenue * 9 < armsLengthNonResidentRevenue * 10 then 0 else canadianIncome

/-- (a.4): the Canadian share (basis points of the partnership's income) of income from a foreign partnership's debts. -/
def partnershipDebtIncluded (income : Cents) (canadianShareBp : Nat) (excepted : Bool) : Cents :=
  if excepted then 0 else income * canadianShareBp / 10000

/-! ## Services, (b) -/

structure Service where
  income : Cents
  /-- (i): the fees are deductible against Canadian business income or FAPI of the taxpayer or a non-arm's length person. -/
  deductibleInCanada : Answer
  /-- (ii): performed by the taxpayer, a non-arm's length relevant person, or a partnership of them. -/
  performedByCanadian : Bool := false
  deriving Repr, Inhabited

/-- (b): the income from services that is not active business income. -/
def servicesIncluded (ss : List Service) : Cents :=
  ((ss.filter fun s => s.deductibleInCanada.value || s.performedByCanadian).map (·.income)).sum

def judgments (sales : List Sale) (services : List Service) : List String :=
  (sales.map (·.canadianCost.judgments) ++ services.map (·.deductibleInCanada.judgments)).foldl mergeIds []

def explain (sales : List Sale) (services : List Service) : Finding :=
  let c := formatCents
  ⟨salesIncluded sales + servicesIncluded services > 0, [
    ⟨s!"Sales income recharacterized: {c (salesIncluded sales)}.", "ITA 95(2)(a.1)"⟩,
    ⟨s!"Services income recharacterized: {c (servicesIncluded services)}.", "ITA 95(2)(b)"⟩], judgments sales services⟩

/-! ## Truths -/

private theorem filter_sum_le {α} (p : α → Bool) (f : α → Nat) : ∀ xs : List α, ((xs.filter p).map f).sum ≤ (xs.map f).sum
  | [] => Nat.le_refl _
  | x :: xs => by
    have := filter_sum_le p f xs
    by_cases h : p x <;> simp [h] <;> omega

/-- (a.1): never more than the sales income. -/
theorem sales_le (ss : List Sale) : salesIncluded ss ≤ (ss.map (·.income)).sum := by
  unfold salesIncluded; split
  · exact Nat.zero_le _
  · exact filter_sum_le _ _ _

/-- (a.1)(ii)(A): goods made in the affiliate's own country are never caught. -/
theorem local_goods (ss : List Sale) (h : ∀ s ∈ ss, s.localProperty = true) : salesIncluded ss = 0 := by
  unfold salesIncluded; split
  · rfl
  · have : ss.filter (·.tainted) = [] := List.filter_eq_nil_iff.mpr fun s hs => by simp [Sale.tainted, h s hs]
    simp [this]

/-- (b): never more than the services income. -/
theorem services_le (ss : List Service) : servicesIncluded ss ≤ (ss.map (·.income)).sum := filter_sum_le _ _ _

end Canteen.ITA.BaseErosion
