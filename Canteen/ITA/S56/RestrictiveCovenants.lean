import Canteen.Core.Money
import Canteen.Core.Answer
import Canteen.Core.Finding

/-!
# Section 56.4: restrictive covenants

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-56.4.txt`):

**56.4(1) "restrictive covenant"** an agreement, undertaking or waiver by a taxpayer, enforceable or not, that affects
the acquisition or provision of property or services by it or a non-arm's length person (such as a non-competition
agreement), other than one that disposes of its property. **"eligible interest"** a partnership interest or share of a
corporation carrying on a business (or 90% of whose value is in one such corporation's shares), held as capital
property. **"goodwill amount"** an amount that would be proceeds of Class 14.1 property (or under 13(38)) for a business
carried on through a permanent establishment in Canada.

**56.4(2)** An amount received or receivable for a restrictive covenant (by the taxpayer or a non-arm's length person)
is income, unless **(3)**, for a covenant granted to an arm's length purchaser: (a) it is employment income under 5 or
6; (b) it would be a goodwill amount for the business and the taxpayer elects (jointly with the purchaser if the
purchaser carries on the business in Canada); or (c) it relates directly to the disposition of an eligible interest in
the business to the purchaser (or a related person), for a non-compete undertaking to preserve the interest's value,
84(3) not applying, and is added to the proceeds of disposition (with a joint election), unless (9) it would otherwise
be income from an office, employment, business or property.

**56.4(4)** The purchaser treats the amount accordingly: (a) as wages, (b) as the cost of Class 14.1 property, (c) as the
cost of the eligible interest.

**56.4(5)** Section 68 does not allocate consideration to a covenant where (6) an arm's length employee gives a
non-compete to the purchaser of the employer's business for no proceeds, the vendors receiving everything; or (7) the
vendor gives a non-compete, for no proceeds, to an arm's length purchaser (or, with (c)'s further conditions, to an
adult related individual), integral to the sale of goodwill, of property, or of the shares of a target corporation (84(3)
not applying), to preserve their value, with a joint election for goodwill, unless (10) that would turn ordinary income
into something else. **(12)** The consideration is then part of the proceeds of the sale. **(14)** Section 42 does not
apply.

Each condition is a fact or a judgment call; the amount is given.
-/

namespace Canteen.ITA.RestrictiveCovenants

/-- What the amount is, under 56.4. -/
inductive Treatment where
  /-- 56.4(5) (with (6) or (7)): no consideration is for the covenant; all of it is for the sale. -/
  | partOfSale
  /-- 56.4(3)(a): employment income. -/
  | employment
  /-- 56.4(3)(b): a goodwill amount (Class 14.1 or 13(38)), on the election. -/
  | goodwill
  /-- 56.4(3)(c): added to the proceeds of disposition of the eligible interest. -/
  | proceeds
  /-- 56.4(2): income. -/
  | income
  /-- Not a restrictive covenant: 56.4 does not apply. -/
  | outside
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- The amount received or receivable for the covenant. -/
  amount : Cents
  /-- "restrictive covenant": an agreement, undertaking or waiver affecting the provision or acquisition of property or
  services (not a disposition of property). Often a judgment call. -/
  isCovenant : Answer := .fact true
  /-- (5) via (6): an arm's length employee's non-compete, for no proceeds, the vendors receiving everything. -/
  employeeCovenant : Bool := false
  /-- (5) via (7): the vendor's non-compete, for no proceeds, integral to the sale of goodwill, property or target shares,
  84(3) not applying, to preserve their value (with the joint election for goodwill), and (10) not barring it. -/
  integralToSale : Answer := .fact false
  /-- (3): granted to a purchaser at arm's length (ignoring 251(5)(b)). -/
  armsLengthPurchaser : Bool := true
  /-- (3)(a): included in employment income under 5 or 6. -/
  employmentIncome : Bool := false
  /-- (3)(b): would be a goodwill amount, and elected. -/
  goodwillElected : Bool := false
  /-- (3)(c): relates directly to the disposition of an eligible interest, a non-compete preserving its value, 84(3) not
  applying, added to proceeds, elected. -/
  eligibleInterestSale : Bool := false
  /-- (9): it would otherwise be income from an office, employment, business or property. -/
  otherwiseIncome : Bool := false
  deriving Repr, Inhabited

/-- The treatment of the amount. -/
def treatment (f : Facts) : Treatment :=
  if !f.isCovenant.value then .outside
  else if f.employeeCovenant || f.integralToSale.value then .partOfSale
  else if f.armsLengthPurchaser && f.employmentIncome then .employment
  else if f.armsLengthPurchaser && f.goodwillElected then .goodwill
  else if f.armsLengthPurchaser && f.eligibleInterestSale && !f.otherwiseIncome then .proceeds
  else .income

/-- 56.4(2): the income inclusion. -/
def inclusion (f : Facts) : Cents := if treatment f == .income then f.amount else 0

/-- 56.4(4): how the purchaser treats what it pays. -/
def purchaserTreatment (f : Facts) : String :=
  match treatment f with
  | .employment => "wages paid to the employee (56.4(4)(a))"
  | .goodwill => "the capital cost of Class 14.1 property (56.4(4)(b))"
  | .proceeds => "the cost of the eligible interest acquired (56.4(4)(c))"
  | .partOfSale => "part of the cost of what was bought (56.4(5), (12))"
  | .income => "an amount paid for the covenant, under the general rules"
  | .outside => "under the general rules (not a restrictive covenant)"

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨inclusion f > 0, [⟨s!"The {c f.amount} for the restrictive covenant is " ++
      (match treatment f with
       | .partOfSale => "part of the consideration for the sale; section 68 allocates nothing to the covenant."
       | .employment => "employment income."
       | .goodwill => "a goodwill amount, on the election."
       | .proceeds => "added to the proceeds of the eligible interest."
       | .income => "income."
       | .outside => "not for a restrictive covenant: section 56.4 does not apply."),
      match treatment f with
       | .partOfSale => "ITA 56.4(5)–(7), (12)"
       | .employment => "ITA 56.4(3)(a)"
       | .goodwill => "ITA 56.4(3)(b)"
       | .proceeds => "ITA 56.4(3)(c)"
       | .income => "ITA 56.4(2)"
       | .outside => "ITA 56.4(1) \"restrictive covenant\""⟩],
    mergeIds f.isCovenant.judgments f.integralToSale.judgments⟩

/-! ## Truths -/

/-- Only the residual case is income under (2), and then all of it. -/
theorem inclusion_cases (f : Facts) : inclusion f = 0 ∨ inclusion f = f.amount := by
  unfold inclusion; split
  · exact .inr rfl
  · exact .inl rfl

/-- 56.4(5), (7): a non-compete integral to the sale gives no income under (2). -/
theorem integral_nil (f : Facts) (hc : f.isCovenant.value = true) (h : f.integralToSale.value = true) : inclusion f = 0 := by
  simp [inclusion, treatment, hc, h]

/-- 56.4(3): a non-arm's length purchaser gets none of the (3) exceptions. -/
theorem related_purchaser (f : Facts) (hc : f.isCovenant.value = true) (h1 : f.employeeCovenant = false)
    (h2 : f.integralToSale.value = false) (h : f.armsLengthPurchaser = false) : treatment f = .income := by
  simp [treatment, hc, h1, h2, h]

/-- 56.4(9): an amount that would otherwise be ordinary income is not saved by (3)(c). -/
theorem anti_avoidance (f : Facts) (hc : f.isCovenant.value = true) (h1 : f.employeeCovenant = false)
    (h2 : f.integralToSale.value = false) (he : f.employmentIncome = false) (hg : f.goodwillElected = false)
    (h : f.otherwiseIncome = true) : treatment f = .income := by
  simp [treatment, hc, h1, h2, he, hg, h]

end Canteen.ITA.RestrictiveCovenants
