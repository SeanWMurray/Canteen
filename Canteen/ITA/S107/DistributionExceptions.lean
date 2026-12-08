import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Trust distributions: depreciable property's capital cost, elections out of the rollover, distributions by spousal
# and alter ego trusts and to non-residents, and the trust's income election: 107(2)(d), (2.001), (2.002), (2.11),
# (4), (5), (5.1)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-107-2d-2.001-2.002-2.11-4-5-5.1.txt`):

**107(2)(d)** Depreciable property distributed under 107(2) whose capital cost to the trust exceeds the beneficiary's
cost keeps the trust's capital cost for 13 and 20, the excess deemed allowed as capital cost allowance.

**107(2.001)** A trust may elect out of 107(2) for a distribution if it is resident in Canada, or the property is
taxable Canadian property or capital or inventory property of a business carried on through a permanent establishment
in Canada. **(2.002)** For other property of a non-resident trust, the beneficiary may elect out of 107(2), and its
interest's cost amount is then nil for 107(1)(a)(ii).

**107(2.11)** A resident trust may elect that its income for 104(6) and (13) be computed without (a) its distributions
to non-residents (and partnerships other than Canadian partnerships), or (b) all its distributions, under 107(2.1),
other than of Canadian-dollar cash.

**107(4)** 107(2.1) applies instead of (2) to a distribution by a spousal, common-law partner, alter ego or joint
trust to anyone other than the life beneficiary, on or before the earlier of the 104(4)(a) reacquisition after that
beneficiary's death and the trust's end. **107(5)** And to a distribution to a non-resident (or partnership other than
a Canadian partnership) for its capital interest, other than of non-resident-owned investment corporation shares or
128.1(4)(b)(i) to (iii) property. **(5.1)** Where (5) alone made a distribution of taxable Canadian property taxable,
the trust's tax for instalments and interest is the lesser of its tax and its tax without those distributions.

Residence, the elections, the trust's type and the property's status are given.
-/

namespace Canteen.ITA.DistributionExceptions

open Canteen

/-! ## Which rule applies, 107(2.001), (2.002), (4), (5) -/

/-- A 104(4)(a) life-interest trust, and whether the recipient is its life beneficiary. -/
structure LifeTrust where
  toLifeBeneficiary : Bool
  /-- Whether the distribution is on or before the earlier of the 104(4)(a) reacquisition and the trust's end. -/
  inWindow : Bool := true
  deriving Repr, DecidableEq, Inhabited

structure Distribution where
  trustResident : Bool := true
  taxableCanadianProperty : Bool := false
  /-- (2.001)(c): capital or inventory property of a business carried on through a permanent establishment in Canada. -/
  canadianBusinessProperty : Bool := false
  trustElects : Bool := false
  beneficiaryElects : Bool := false
  beneficiaryNonResident : Bool := false
  /-- (5): non-resident-owned investment corporation shares, or 128.1(4)(b)(i) to (iii) property. -/
  excludedFrom5 : Bool := false
  lifeTrust : Option LifeTrust := none
  deriving Repr, DecidableEq, Inhabited

def Distribution.trustElectionAvailable (d : Distribution) : Bool :=
  d.trustResident || d.taxableCanadianProperty || d.canadianBusinessProperty

/-- (2.001). -/
def Distribution.trustOptsOut (d : Distribution) : Bool := d.trustElects && d.trustElectionAvailable

/-- (2.002). -/
def Distribution.beneficiaryOptsOut (d : Distribution) : Bool :=
  !d.trustResident && !d.taxableCanadianProperty && !d.canadianBusinessProperty && d.beneficiaryElects

/-- (4). -/
def Distribution.lifeTrustRule (d : Distribution) : Bool :=
  match d.lifeTrust with
  | some l => !l.toLifeBeneficiary && l.inWindow
  | none => false

/-- (5). -/
def Distribution.nonResidentRule (d : Distribution) : Bool := d.beneficiaryNonResident && !d.excludedFrom5

/-- Whether 107(2.1) (fair market value) applies instead of the 107(2) rollover. -/
def Distribution.atValue (d : Distribution) : Bool :=
  d.trustOptsOut || d.beneficiaryOptsOut || d.lifeTrustRule || d.nonResidentRule

/-- (2.002)(b): the interest's cost amount for 107(1)(a)(ii). -/
def Distribution.interestCostAmount (d : Distribution) (otherwise : Cents) : Cents :=
  if d.beneficiaryOptsOut then 0 else otherwise

/-! ## Depreciable property, 107(2)(d) -/

/-- The beneficiary's capital cost, and the amount deemed allowed as capital cost allowance. -/
def depreciableCost (trustCapitalCost beneficiaryCost : Cents) : Cents × Cents :=
  if beneficiaryCost < trustCapitalCost then (trustCapitalCost, trustCapitalCost - beneficiaryCost)
  else (beneficiaryCost, 0)

/-! ## The trust's income, 107(2.11) -/

inductive Election where
  | none
  /-- (a): distributions to non-residents. -/
  | nonResidents
  /-- (b): all distributions. -/
  | all
  deriving Repr, DecidableEq, Inhabited

structure DistributionGain where
  gain : Cents
  toNonResident : Bool := false
  canadianCash : Bool := false
  deriving Repr, DecidableEq, Inhabited

def DistributionGain.excluded (g : DistributionGain) : Election → Bool
  | .none => false
  | .nonResidents => g.toNonResident && !g.canadianCash
  | .all => !g.canadianCash

/-- (2.11): the income for 104(6) and (13): the gains on the elected distributions stay in the trust. -/
def allocableIncome (income : Cents) (gains : List DistributionGain) (e : Election) : Cents :=
  income - ((gains.filter (·.excluded e)).foldl (fun a g => a + g.gain) 0)

/-! ## Instalments, 107(5.1) -/

def instalmentTax (tax taxWithout5 : Cents) : Cents := min tax taxWithout5

theorem rollover_default : ({} : Distribution).atValue = false := rfl

theorem nonresident_at_value (d : Distribution) (h : d.beneficiaryNonResident = true) (e : d.excludedFrom5 = false) :
    d.atValue = true := by
  simp [Distribution.atValue, Distribution.nonResidentRule, h, e]

theorem depreciable_keeps (t b : Cents) : t ≤ (depreciableCost t b).1 := by
  unfold depreciableCost; split
  · exact Nat.le_refl _
  · exact Nat.not_lt.mp ‹_›

theorem allocable_le (i : Cents) (g : List DistributionGain) (e : Election) : allocableIncome i g e ≤ i :=
  Nat.sub_le _ _

def explain (d : Distribution) : Finding :=
  ⟨d.atValue,
    [⟨if d.atValue then "Distributed at fair market value (107(2.1))." else "Rolled out at cost (107(2)).",
      "ITA 107(2), (2.001), (2.002), (2.1), (4), (5)"⟩], []⟩

end Canteen.ITA.DistributionExceptions
