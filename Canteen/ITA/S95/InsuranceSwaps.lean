import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S95.BaseErosion

/-!
# Insurance swaps and specified Canadian risks: 95(2)(a.21) to (a.24)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-95-2-a.21-a.24.txt`):

**95(2)(a.23)** A *specified Canadian risk* is a risk in respect of a person resident in Canada, property situated in
Canada, or a business carried on in Canada. **(a.21)** Risks a foreign affiliate insures that are not specified Canadian
risks (the *foreign policy pool*) are deemed to be, for (a.2), if (i) the affiliate, or a non-arm's length person or
partnership, enters into agreements or arrangements in respect of the pool, (ii) the affiliate's risk of loss and
opportunity for gain on the pool, combined with that on the agreements (counting those of the non-arm's length party as
the affiliate's), can reasonably be considered to be determined, in whole or in part, by the fair market value, revenue,
income, loss or cash flow of, or similar criteria for, risks another person insures (the *tracked policy pool*), and
(iii) 10% or more of the tracked policy pool consists of specified Canadian risks. **(a.22)** Where those conditions are
met for a foreign affiliate of the taxpayer (or of a non-arm's length taxpayer), the activities of a particular foreign
affiliate (or its partnership) in connection with the agreements, to the extent they can reasonably be considered
performed to obtain the result in (a.21)(ii), are a separate business other than an active business, and its income from
it is income from a business other than an active business. **(a.24)** For (a.2), (i) a risk a foreign affiliate
insures or reinsures as part of a series, that would not otherwise be a specified Canadian risk, is deemed to be one if
one of the purposes of the series was to avoid (a.2) to (a.22); and (ii) the activities of the affiliate (or a non-arm's
length affiliate) under agreements in respect of such a risk are a separate business other than an active business.

How (a.2) then includes the income is `BaseErosion.insuranceIncluded`. Amounts are in cents; shares in basis points.
-/

namespace Canteen.ITA.InsuranceSwaps

open Canteen Canteen.ITA

/-! ## Specified Canadian risks, (a.23) and (a.24)(i) -/

inductive Subject where
  | residentPerson
  | propertyInCanada
  | businessInCanada
  | foreign
  deriving Repr, DecidableEq, Inhabited

/-- A risk the affiliate insures or reinsures, with its premiums (net of reinsurance ceded) and income. -/
structure InsuredRisk where
  subject : Subject
  armsLength : Bool := true
  premium : Cents
  income : Cents
  /-- In the foreign policy pool covered by the agreements. -/
  inPool : Bool := false
  /-- (a.24)(i): insured as part of a series one of whose purposes was to avoid (a.2) to (a.22). -/
  avoidance : Bool := false
  deriving Repr, Inhabited

/-- (a.23). -/
def Subject.specified (s : Subject) : Bool := s != .foreign

/-! ## Swaps, (a.21) -/

/-- The agreements or arrangements in respect of the foreign policy pool. -/
structure Swap where
  /-- (i): entered into by the affiliate or a person or partnership not dealing at arm's length with it. -/
  byAffiliateOrNonArmsLength : Bool := true
  /-- (ii): the combined risk and opportunity can reasonably be considered determined, in whole or in part, by the
  value, revenue, income, loss, cash flow or similar criteria of another person's policies. -/
  tracksAnotherPool : Bool := true
  /-- (iii): the share of the tracked policy pool that is specified Canadian risks. -/
  trackedCanadianBp : Nat
  /-- (a.22): the particular affiliate's income from activities under the agreements performed to obtain the (ii)
  result. -/
  activityIncome : Cents := 0
  deriving Repr, Inhabited

/-- (a.21)(i) to (iii). -/
def Swap.deems (s : Swap) : Bool :=
  s.byAffiliateOrNonArmsLength && s.tracksAnotherPool && decide (1000 ≤ s.trackedCanadianBp)

/-! ## The affiliate's insurance income -/

structure Affiliate where
  risks : List InsuredRisk
  swap : Option Swap := none
  /-- (a.2)(iii): income from ceding specified Canadian risks. -/
  cedingIncome : Cents := 0
  /-- (a.24)(ii): income from agreements in respect of risks deemed specified by (a.24)(i). -/
  avoidanceAgreementIncome : Cents := 0
  deriving Repr, Inhabited

def Affiliate.swapDeems (a : Affiliate) : Bool :=
  match a.swap with
  | some s => s.deems
  | none => false

/-- Whether a risk is a specified Canadian risk for (a.2): by (a.23), (a.21) or (a.24)(i). -/
def Affiliate.specified (a : Affiliate) (r : InsuredRisk) : Bool :=
  r.subject.specified || r.avoidance || (r.inPool && a.swapDeems)

def Affiliate.specifiedIncome (a : Affiliate) : Cents :=
  ((a.risks.filter a.specified).map (·.income)).sum
def Affiliate.premiums (a : Affiliate) : Cents := (a.risks.map (·.premium)).sum

/-- The premiums for risks of arm's length persons that are not specified Canadian risks. -/
def Affiliate.armsLengthForeignPremiums (a : Affiliate) : Cents :=
  ((a.risks.filter fun r => r.armsLength && !a.specified r).map (·.premium)).sum

/-- (a.22) and (a.24)(ii): the separate businesses' income. -/
def Affiliate.separateBusinessIncome (a : Affiliate) : Cents :=
  (match a.swap with
    | some s => if s.deems then s.activityIncome else 0
    | none => 0) +
  (if a.risks.any (·.avoidance) then a.avoidanceAgreementIncome else 0)

/-- The income from a business other than an active business: (a.2) on the risks as classified, and the separate
businesses. -/
def Affiliate.included (a : Affiliate) : Cents :=
  BaseErosion.insuranceIncluded a.specifiedIncome a.cedingIncome a.premiums a.armsLengthForeignPremiums +
    a.separateBusinessIncome

/-! ## Properties -/

/-- Tracking a pool less than 10% Canadian deems nothing. -/
theorem under_ten (s : Swap) (h : s.trackedCanadianBp < 1000) : s.deems = false := by
  have : decide (1000 ≤ s.trackedCanadianBp) = false := by simp; omega
  simp [Swap.deems, this]

/-- A risk of a Canadian resident, property or business is always a specified Canadian risk. -/
theorem canadian_specified (a : Affiliate) (r : InsuredRisk) (h : r.subject ≠ .foreign) : a.specified r = true := by
  simp [Affiliate.specified, Subject.specified, h]

/-- Without a swap or an avoidance series, only the ordinary (a.23) risks count. -/
theorem plain_risks (a : Affiliate) (r : InsuredRisk) (hs : a.swap = none) (hv : r.avoidance = false) :
    a.specified r = r.subject.specified := by
  simp [Affiliate.specified, Affiliate.swapDeems, hs, hv]

def explain (a : Affiliate) : Finding :=
  ⟨decide (0 < a.included), [⟨s!"Specified Canadian risk income {formatCents a.specifiedIncome}; premiums " ++
    s!"{formatCents a.premiums}, of which arm's length foreign {formatCents a.armsLengthForeignPremiums}; separate " ++
    s!"business income {formatCents a.separateBusinessIncome}; included {formatCents a.included}.",
    "ITA 95(2)(a.2), (a.21) to (a.24)"⟩], []⟩

end Canteen.ITA.InsuranceSwaps
