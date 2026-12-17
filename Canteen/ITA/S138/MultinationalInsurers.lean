import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer
import Canteen.Core.Date

/-!
# Insurers carrying on business in and outside Canada: 138(1), (2) to (2.6), (4.01), (4.4) to (5.1), (8), (10), (15);
# 138(12) "designated foreign insurance business"

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-138-1-2.6-4.4-10.txt`):

**138(1)** A corporation (mutual or not) that undertakes to insure others against loss, or to pay insurance money on a
death, a life contingency, for a term dependent on life or at a fixed time, carries on an insurance business of that
class for profit; everything it receives under those arrangements is received in the business, and income and gains
on property vested in it are its own.

**(2)** A Canadian life insurer with a foreign insurance business, and a non-resident insurer with a Canadian one,
computes its insurance income from its Canadian business alone, counting the gross investment revenue and the capital
gains and losses of designated insurance property only. **138(12) "designated foreign insurance business"** A Canadian
life insurer's foreign insurance business is designated unless more than 90% of its net premiums are for risks (other
than specified Canadian risks) of arm's length persons. **(2.1)** Then its specified Canadian risks are part of its
Canadian business, and in the first such year it is deemed to have claimed the maximum reserves for them the year
before. **(2.2), (2.6)** Risks are deemed specified Canadian risks where 95(2)(a.21) would make them so for a foreign
affiliate, or where one purpose of a transaction was to avoid a designated foreign insurance business or (2.1) to
(2.5). **(2.3), (2.4), (2.6)(b)** Then the activities (and income) of an agreeing party (the insurer, a non-arm's length
Canadian life insurer, a foreign affiliate, or a partnership of one) under the arrangements for those risks are part of
the Canadian insurance business, or, for a foreign affiliate, a separate non-active business. **(2.5)** Income from
ceding specified Canadian risks that 95(2)(a.2)(iii) would make non-active is Canadian insurance income, except as
already included. **(4.01)** Group life and group annuity benefits are life insurance policies for (3), (4).

**(4.4)** A life insurer's land not held for income, and buildings under construction or renovation (with the land
under and beside them), held as designated insurance property or in its Canadian business: the prescribed amount on
their cost is income, and is added to the land's cost or the building's capital cost. **(4.5)** Property transferred or
lent to an affiliated or non-arm's length person that is such property in its hands brings the same inclusion, added to
the cost of the insurer's shares or interest in that person, or by joint election to the property's cost. **(4.6)**
Construction ends at the earlier of completion and substantially all use.

**(5)** No 20(1)(l) reserve for life insurance premiums; and a non-resident insurer or multinational Canadian life
insurer deducts 20(1)(c), (d) interest only on borrowing for (or amounts payable for) designated insurance property while
held, and on policy deposits. **(5.1)** No 20(12) deduction, and **(8)** no 126 credit, for foreign taxes on a Canadian
life insurer's insurance business. **(10)** For such insurers 142.3 to 142.51 apply only to designated insurance
property. **(15)** "Group term insurance policy" here is not the 248(1) "group term life insurance policy".

Revenues, premiums, prescribed amounts and the facts are given.

The prescribed amount for (4.4) is computed under Regulation 2410 in `InsurerCarryingCost`.
-/

namespace Canteen.ITA.MultinationalInsurers

open Canteen

/-! ## Insurance business, (1) -/

/-- (1): undertaking to insure against loss, or to pay insurance money on a death, a life contingency, for a life-term
or at a fixed time: an insurance business carried on for profit. -/
def insuranceBusiness (insuresLoss paysOnLife : Bool) : Bool := insuresLoss || paysOnLife

/-! ## The Canadian computation, (2), (10) -/

structure Insurer where
  /-- A Canadian resident life insurer with a foreign insurance business, or a non-resident insurer with a Canadian one. -/
  canadianLife : Bool := true
  nonResident : Bool := false
  inAndOutsideCanada : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- (2), (5)(b), (10): the insurer computes on the Canadian business alone. -/
def Insurer.split (i : Insurer) : Bool := (i.canadianLife && i.inAndOutsideCanada) || i.nonResident

/-- A property used or held in an insurance business. -/
structure Holding where
  designated : Bool
  grossRevenue : Cents := 0
  taxableGain : Cents := 0
  allowableLoss : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def counted (i : Insurer) (hs : List Holding) : List Holding := if i.split then hs.filter (·.designated) else hs

/-- (2)(b)(i), (d)(i): the gross investment revenue included. -/
def investmentRevenue (i : Insurer) (hs : List Holding) : Cents := ((counted i hs).map (·.grossRevenue)).sum

/-- (2)(b)(ii), (d)(ii): the taxable capital gains and allowable capital losses included. -/
def gains (i : Insurer) (hs : List Holding) : Cents × Cents :=
  (((counted i hs).map (·.taxableGain)).sum, ((counted i hs).map (·.allowableLoss)).sum)

/-- (10): 142.3 to 142.51 apply to the property. -/
def markToMarketRules (i : Insurer) (designated : Bool) : Bool := !i.split || designated

/-- (2): property that is not designated insurance property changes nothing in the Canadian computation. -/
theorem undesignated_ignored (i : Insurer) (h : i.split = true) (p : Holding) (hp : p.designated = false)
    (hs : List Holding) : investmentRevenue i (p :: hs) = investmentRevenue i hs := by
  simp [investmentRevenue, counted, h, hp, List.filter]

/-! ## Designated foreign insurance businesses and specified Canadian risks, (2.1) to (2.6), 138(12) -/

/-- 138(12) "designated foreign insurance business": not more than 90% of net premiums from arm's length risks other
than specified Canadian risks. -/
def designatedForeign (netPremiums armsLengthForeignPremiums : Cents) : Bool :=
  !decide (netPremiums * 9 < armsLengthForeignPremiums * 10)

structure InsuredRisk where
  /-- A specified Canadian risk read without (2.2) and (2.6). -/
  specified : Bool := false
  /-- (2.2): 95(2)(a.21) would deem it one for a foreign affiliate. -/
  by95_2a21 : Bool := false
  /-- (2.6)(a): one purpose of the series was to avoid a designated foreign insurance business or (2.1) to (2.5). -/
  avoidance : Answer := .fact false
  deriving Repr, DecidableEq, Inhabited

def InsuredRisk.specifiedCanadian (r : InsuredRisk) : Bool := r.specified || r.by95_2a21 || r.avoidance.value

/-- (2.3)(b), (2.6)(b): who entered into the arrangements. -/
inductive AgreeingParty where
  | insurer | relatedLifeInsurer | insurerPartnership | foreignAffiliate | affiliatePartnership | other
  deriving Repr, DecidableEq, Inhabited

/-- (2.4), (2.6)(b): where the activities and income belong. -/
inductive Treatment where
  | canadianInsuranceBusiness | nonActiveBusiness | unaffected
  deriving Repr, DecidableEq, Inhabited

def treatment (deemed : Bool) : AgreeingParty → Treatment
  | .insurer | .relatedLifeInsurer | .insurerPartnership => if deemed then .canadianInsuranceBusiness else .unaffected
  | .foreignAffiliate | .affiliatePartnership => if deemed then .nonActiveBusiness else .unaffected
  | .other => .unaffected

structure ForeignBusiness where
  netPremiums : Cents
  armsLengthForeignPremiums : Cents
  /-- Income from the specified Canadian risks insured in it. -/
  specifiedRiskIncome : Cents := 0
  /-- (2.1)(b): designated for the first time: the maximum reserves deemed claimed the year before. -/
  firstYear : Bool := false
  deemedPriorReserves : Cents := 0
  /-- (2.5): ceding income that 95(2)(a.2)(iii) would make non-active, and the part already included. -/
  cedingIncome : Cents := 0
  cedingAlreadyIncluded : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (2.1), (2.5): what the foreign business adds to the Canadian insurance income. -/
def addedToCanada (f : ForeignBusiness) : Cents :=
  (if designatedForeign f.netPremiums f.armsLengthForeignPremiums then
      f.specifiedRiskIncome + (if f.firstYear then f.deemedPriorReserves else 0)
    else 0)
  + (f.cedingIncome - f.cedingAlreadyIncluded)

/-! ## Land and construction, (4.4) to (4.6) -/

/-- (4.4)(a) to (d): the property for a period. -/
inductive Carrying where
  | idleLand | buildingUnderConstruction | subjacentLand | contiguousLand
  deriving Repr, DecidableEq, Inhabited

structure Period where
  kind : Carrying
  /-- Designated insurance property, or used in the Canadian insurance business. -/
  inCanadianBusiness : Bool := true
  /-- The prescribed amount on its cost for the period. -/
  prescribed : Cents
  /-- (4.5): transferred or lent to an affiliated or non-arm's length person, and the joint election. -/
  transferred : Bool := false
  elected : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- Where (4.4)(e), (f) or (4.5)(e) adds the amount. -/
inductive AddedTo where
  | landCost | buildingCapitalCost | sharesOfTransferee | transfereeLandCost | transfereeBuildingCapitalCost | nothing
  deriving Repr, DecidableEq, Inhabited

def Period.included (p : Period) : Cents := if p.inCanadianBusiness || p.transferred then p.prescribed else 0

def Period.addedTo (p : Period) : AddedTo :=
  if p.included = 0 then .nothing
  else if p.transferred then
    (if p.elected then (if p.kind == .idleLand then .transfereeLandCost else .transfereeBuildingCapitalCost)
     else .sharesOfTransferee)
  else if p.kind == .idleLand then .landCost else .buildingCapitalCost

/-- (4.6): construction ends at the earlier of completion and substantially all use. -/
def completed (actual substantialUse : Date) : Date :=
  if actual.toDays ≤ substantialUse.toDays then actual else substantialUse

/-! ## Deductions, (5), (5.1), (8) -/

inductive InterestUse where
  /-- (5)(b)(i), (ii): borrowing for, or amounts payable for, designated insurance property while held. -/
  | designatedProperty
  /-- (iii): policy deposits for Canadian policies or risks. -/
  | policyDeposits
  | other
  deriving Repr, DecidableEq, Inhabited

/-- (5)(b): the interest deductible in the Canadian computation. -/
def interestDeductible (i : Insurer) (items : List (InterestUse × Cents)) : Cents :=
  ((items.filter fun (u, _) => !i.split || u != .other).map (·.2)).sum

/-- (5)(a): a 20(1)(l) reserve for a life insurance premium in Canada. -/
def premiumReserveAllowed (lifePolicyPremium : Bool) : Bool := !lifePolicyPremium

/-- (5.1), (8): foreign tax on a Canadian life insurer's insurance business: no 20(12) deduction, no 126 credit. -/
def foreignTaxRelief (canadianLifeInsurer insuranceBusinessTax : Bool) : Bool := !(canadianLifeInsurer && insuranceBusinessTax)

theorem interest_le (i : Insurer) (items : List (InterestUse × Cents)) :
    interestDeductible i items ≤ (items.map (·.2)).sum := by
  unfold interestDeductible
  induction items with
  | nil => simp
  | cons x xs ih =>
    simp only [List.filter_cons]
    split
    · simp only [List.map_cons, List.sum_cons]; exact Nat.add_le_add_left ih _
    · simp only [List.map_cons, List.sum_cons]; exact Nat.le_trans ih (Nat.le_add_left _ _)

def explain (i : Insurer) (hs : List Holding) : Finding :=
  ⟨i.split,
    [⟨s!"Gross investment revenue included: {formatCents (investmentRevenue i hs)}.", "ITA 138(2)"⟩], []⟩

end Canteen.ITA.MultinationalInsurers
