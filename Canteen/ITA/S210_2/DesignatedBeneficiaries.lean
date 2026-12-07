import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Part XII.2: tax on a trust's designated income where it has designated beneficiaries: 210, 210.2, 210.3

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-210-210.2-210.3.txt`):

**210(1)** A *designated beneficiary* is (a) a non-resident; (c) a 149(1) exempt person that acquired its interest from
another beneficiary after October 1, 1987, unless the interest was always held by wholly exempt persons or it is an
RRSP or RRIF trust that acquired it from its annuitant or spouse; (d) another trust (not a graduated rate estate, mutual
fund trust or exempt trust) with a non-resident, a non-qualifying trust or a (c) or (e) beneficiary; or (e) a
partnership with a non-qualifying partnership, non-resident, (d) trust or (with an interest not always held by wholly
exempt persons) exempt member. *Designated income* is the trust's income (ignoring 104(6), (12) and (30)) computed
only from Canadian real property, timber and (post-1971) resource property, Canadian businesses, and taxable capital
gains on taxable Canadian property (and property rolled to a trust in anticipation of emigration), less losses from
those sources. **(2)** Graduated rate estates, mutual fund trusts, exempt trusts, 108(1) (a), (a.1) and (c) trusts and
non-resident trusts pay none.

**210.2(1)** A trust deducting under 104(6)(b) pays 40% of the least of its designated income, its income (ignoring
104(6) and (30)), and 100/60 of the deduction. **(2)** And 2/3 of a 143.1(2) amount included by a designated
beneficiary. **(3)** A beneficiary that is not designated (or a non-resident taxed under Part I through 2(3), not
treaty-exempt) may be allocated A × B/C of the tax, as paid on account of its Part I tax 90 days after the year: the
tax, times its income amount over all the beneficiaries' income amounts; **(4)** a partnership's members share its
allocation by their share of the designated income it received. **(5)** The return and tax are due within 90 days;
**(6)** trustees are personally liable. **210.3(1)** No tax for a year the trustee certifies no beneficiary was
designated; **(2)** a non-resident taxed under Part I is not designated for that.

Beneficiaries' status, income by source and the amounts are given.
-/

namespace Canteen.ITA.DesignatedBeneficiaries

open Canteen

/-! ## Designated beneficiaries, 210(1) -/

inductive Beneficiary where
  | resident
  /-- (a). -/
  | nonResident (taxedUnderPartIViaSection2_3 : Bool)
  /-- (c): an exempt person that acquired its interest from a beneficiary after October 1, 1987; whether the interest
  was always held by wholly exempt persons, or it is an RRSP or RRIF trust that acquired it from its annuitant or
  spouse. -/
  | exemptAcquirer (alwaysExemptHeld rrspFromAnnuitant : Bool)
  /-- An exempt person holding an original interest. -/
  | exemptOriginal
  /-- (d): another trust, whether it is a graduated rate estate, mutual fund trust or exempt trust, and whether it has
  a beneficiary that taints it. -/
  | trust (excludedKind taintedBeneficiary : Bool)
  /-- (e): a partnership, and whether a member taints it. -/
  | partnership (taintedMember : Bool)
  deriving Repr, DecidableEq, Inhabited

def Beneficiary.designated : Beneficiary → Bool
  | .resident | .exemptOriginal => false
  | .nonResident _ => true
  | .exemptAcquirer always rrsp => !(always || rrsp)
  | .trust excl tainted => !excl && tainted
  | .partnership tainted => tainted

/-- 210.3(2): for 210.3(1), a non-resident taxed under Part I through 2(3) (not treaty-exempt) is not designated. -/
def Beneficiary.designatedFor210_3 : Beneficiary → Bool
  | .nonResident taxed => !taxed
  | b => b.designated

/-! ## Designated income, 210(1) -/

inductive Source where
  | canadianRealProperty | timber | canadianResource | canadianBusiness
  /-- Taxable capital gains or allowable losses on taxable Canadian property or emigration-anticipation transfers. -/
  | taxableCanadianGains
  /-- Anything else (portfolio dividends, interest, foreign income, pre-1972 resource property). -/
  | other
  deriving Repr, DecidableEq, Inhabited

def Source.counted : Source → Bool
  | .other => false
  | _ => true

/-- Designated income: income from the counted sources less losses from them (each item an income and a loss). -/
def designatedIncome (items : List (Source × Cents × Cents)) : Cents :=
  let kept := items.filter (·.1.counted)
  (kept.map (·.2.1)).sum - (kept.map (·.2.2)).sum

/-! ## The tax, 210(2), 210.2(1), (2), 210.3(1) -/

inductive TrustKind where
  | graduatedRateEstate | mutualFundTrust | exempt | section108Excluded | nonResident | other
  deriving Repr, DecidableEq, Inhabited

def TrustKind.liable : TrustKind → Bool
  | .other => true
  | _ => false

/-- 210.2(1): 40% of the least of designated income, income before 104(6) and (30), and 100/60 of the 104(6)(b)
deduction; none for an excluded trust or one whose trustee certifies no designated beneficiary. -/
def partXII2Tax (k : TrustKind) (beneficiaries : List Beneficiary) (designated incomeBefore deducted : Cents) : Cents :=
  if k.liable && beneficiaries.any (·.designatedFor210_3) then
    min (min designated incomeBefore) (deducted * 100 / 60) * 40 / 100
  else 0

/-- 210.2(2): 2/3 of a 143.1(2) amount included by a designated beneficiary (despite 210(2)). -/
def amateurTrustTax (beneficiaryDesignated : Bool) (included : Cents) : Cents :=
  if beneficiaryDesignated then included * 2 / 3 else 0

/-! ## Credits to others, 210.2(3), (4) -/

/-- (3): A × B/C, for a beneficiary that is not designated (or a non-resident taxed under Part I). -/
def credit (b : Beneficiary) (tax incomeAmount totalAmounts : Cents) : Cents :=
  if b.designatedFor210_3 || totalAmounts = 0 then 0 else tax * incomeAmount / totalAmounts

/-- (4): a partnership member's share of the partnership's allocation. -/
def memberCredit (allocated share received : Cents) : Cents := if received = 0 then 0 else allocated * share / received

/-- (5): the return's due day. -/
def returnDue (yearEnd : Nat) : Nat := yearEnd + 90

private theorem nat_frac (a b c : Nat) (h : b ≤ c) : a * b / c ≤ a :=
  Nat.div_le_of_le_mul (by rw [Nat.mul_comm c a]; exact Nat.mul_le_mul_left a h)

theorem credit_le (b : Beneficiary) (t i c : Cents) (h : i ≤ c) : credit b t i c ≤ t := by
  unfold credit; split
  · exact Nat.zero_le _
  · exact nat_frac _ _ _ h

theorem mft_none (bs : List Beneficiary) (d i x : Cents) : partXII2Tax .mutualFundTrust bs d i x = 0 := rfl

theorem residents_none (k : TrustKind) (d i x : Cents) : partXII2Tax k [.resident] d i x = 0 := by
  cases k <;> rfl

def explain (k : TrustKind) (bs : List Beneficiary) (d i x : Cents) : Finding :=
  ⟨decide (0 < partXII2Tax k bs d i x),
    [⟨s!"Part XII.2 tax: {formatCents (partXII2Tax k bs d i x)}.", "ITA 210.2(1)"⟩], []⟩

end Canteen.ITA.DesignatedBeneficiaries
