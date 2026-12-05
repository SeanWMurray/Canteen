import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# 18(5.2) to (5.4), (10) and (11): thin capitalization of non-residents and trusts, employee benefit plans abroad,
and money borrowed for registered plans

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18-5.2-5.4-10-11.txt`):

**18(5.2)** For (4) to (6), a non-resident corporation is a specified shareholder of itself, and a non-resident trust a
specified beneficiary of itself: a branch's debts to its own head office count. **(5.3)** For the non-resident's equity
amount (40% of the cost of property used or held in its Canadian business, less related debts): (a) a property partly so
used counts in proportion to that use; (b) a share of partnership property deemed owned under (7) costs the partnership's
cost times the share of the partnership's debts allocated, and is used in Canada to the extent the partnership uses it so.
**(5.4)** A resident trust may designate interest it or a partnership paid to a non-resident, to the extent included
under 12(1)(l.1) or denied by (4), as income of the trust paid to the non-resident as a beneficiary, not interest:
so Part XIII applies at the trust-distribution rate and the trust deducts it under 104(6).

**18(10)** 18(1)(o) does not stop the deduction of a contribution to an employee benefit plan: (a) for services of a
non-resident employee regularly employed abroad, not referable to a period of Canadian residence; (b) to a plan with a
non-resident custodian, for a non-resident employee, likewise; or (c) to such a plan, for a month in which the employee
had been resident for no more than 60 of the last 72 months and joined the plan by the end of the month after arriving.
**(11)** No interest on money borrowed (20(1)(c) to (f)) for any period after it is used to buy an income-averaging
annuity, or pay or contribute to an RRSP, DPSP, PRPP or RPP (unless deductible under 20(1)(q) or (y)), a 60(l) annuity,
an RCA (if deductible under 8(1)(m.2)), NISA, RESP, RDSP, TFSA or FHSA.

Uses, costs, debts and the facts about employees are given.
-/

namespace Canteen.ITA.ThinCapAttribution

/-! ## 18(5.2) -/

/-- 18(5.2): the lender is a specified shareholder or beneficiary, counting the non-resident itself. -/
def specified (lenderIsSelf otherwise : Bool) : Bool := lenderIsSelf || otherwise

/-! ## 18(5.3): the cost of Canadian business property -/

structure Property where
  cost : Cents
  /-- The use or holding in the Canadian business (out of `totalUse`). -/
  businessUse : Nat
  totalUse : Nat
  deriving Repr, DecidableEq

/-- (5.3)(a): the cost counted, in proportion to Canadian business use. -/
def Property.businessCost (p : Property) : Cents :=
  if p.totalUse = 0 then 0 else p.cost * min p.businessUse p.totalUse / p.totalUse

/-- (5.3)(b)(i): a member's share of partnership property, by its share of the partnership's debts. -/
def partnershipShare (partnershipCost : Cents) (debtsAllocated totalDebts : Cents) : Cents :=
  if totalDebts = 0 then 0 else partnershipCost * min debtsAllocated totalDebts / totalDebts

/-- 18(5)"equity amount"(c), with (5.3): 40% of the business cost of the property, less debts relating to it. -/
def equityAmount (props : List Property) (debts : Cents) : Cents :=
  ((props.map (·.businessCost)).sum - debts) * 40 / 100

private theorem frac_le (c u t : Nat) : c * min u t / t ≤ c :=
  Nat.div_le_of_le_mul (by rw [Nat.mul_comm t c]; exact Nat.mul_le_mul_left c (Nat.min_le_right u t))

theorem businessCost_le (p : Property) : p.businessCost ≤ p.cost := by
  unfold Property.businessCost; split
  · exact Nat.zero_le _
  · exact frac_le _ _ _

theorem share_le (c d t : Cents) : partnershipShare c d t ≤ c := by
  unfold partnershipShare; split
  · exact Nat.zero_le _
  · exact frac_le _ _ _

/-! ## 18(5.4): the trust's designation -/

/-- The most the trust can designate: the interest to the non-resident, to the extent included under 12(1)(l.1) or
denied by (4). -/
def designable (interest l11 denied : Cents) : Cents := min interest (l11 + denied)

def designate (requested interest l11 denied : Cents) : Cents := min requested (designable interest l11 denied)

theorem designate_le (r i l d : Cents) : designate r i l d ≤ l + d :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _)

/-! ## 18(10): employee benefit plans abroad -/

structure Contribution where
  /-- (a)(i), (b)(i): the employee is non-resident. -/
  employeeNonResident : Bool
  /-- (a)(i): regularly employed outside Canada. -/
  employedAbroad : Bool
  /-- (a)(ii), (b)(ii): referable to services while resident in Canada. -/
  forCanadianServices : Bool
  custodianNonResident : Bool
  /-- (c)(i): months resident in the 72 ending with the month. -/
  monthsResident : Nat := 0
  /-- (c)(ii): joined by the end of the month after arriving. -/
  joinedPromptly : Bool := false
  deriving Repr, DecidableEq

def Contribution.deductible (c : Contribution) : Bool :=
  (c.employeeNonResident && c.employedAbroad && !c.forCanadianServices) ||
  (c.custodianNonResident && c.employeeNonResident && !c.forCanadianServices) ||
  (c.custodianNonResident && decide (c.monthsResident ≤ 60) && c.joinedPromptly)

/-! ## 18(11): money borrowed for registered plans -/

inductive Use where
  | business
  | incomeAveragingAnnuity
  | rrsp
  /-- A DPSP, PRPP or RPP contribution; `deductible` if under 20(1)(q) or (y). -/
  | pension (deductible : Bool)
  | annuity60l
  /-- An RCA contribution; `employee` if deductible under 8(1)(m.2). -/
  | rca (employee : Bool)
  | nisa | resp | rdsp | tfsa | fhsa
  deriving Repr, DecidableEq

/-- 18(11): interest on the money for a period after it is so used is deductible. -/
def interestAllowed : Use → Bool
  | .business => true
  | .pension d => d
  | .rca e => !e
  | _ => false

theorem tfsa_blocked : interestAllowed .tfsa = false := rfl

def explain (c : Contribution) : Finding :=
  ⟨c.deductible,
    [⟨s!"Non-resident employee abroad, not for Canadian services: {c.employeeNonResident && c.employedAbroad && !c.forCanadianServices}.", "ITA 18(10)(a)"⟩,
     ⟨s!"Non-resident custodian: {c.custodianNonResident}; months resident of 72: {c.monthsResident}.", "ITA 18(10)(b), (c)"⟩], []⟩

end Canteen.ITA.ThinCapAttribution
