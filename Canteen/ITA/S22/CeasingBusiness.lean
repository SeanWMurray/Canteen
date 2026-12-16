import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Selling or ceasing a business: receivables sold with it, inventory sold after it, and a proprietor's fiscal period:
# sections 22, 23 and 25

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-22-23-25.txt`):

**22(1)** Where a person who has carried on a business sells, in a year, all or substantially all the property used in
it, including the debts included in its income and still outstanding (and, for a money-lender, the loans made in the
ordinary course), to a purchaser who proposes to continue the business, and they jointly elect: (a) the vendor deducts
the face value of the debts (other than those it has deducted as bad under 20(1)(p)) less the consideration paid for
them; (b) the purchaser includes the same amount; (c) the debts are treated as included in the purchaser's income, for
its reserves and bad debts under 20(1)(l) and (p), but it deducts nothing under (p) on a debt the vendor already
deducted; and (d) the vendor's earlier 20(1)(p) deductions on the debts are treated as the purchaser's, for 12(1)(i).
**(2)** The election states the consideration for the debts, which binds both, subject to 69(1).

**23(1)** Inventory sold on or after disposing of or ceasing to carry on a business, or part of one, is deemed sold in
the course of carrying on the business. **(3)** Inventory includes what would have been inventory but for the cash
method of 28(1) or the 34(a) election.

**25(1)** An individual who disposes of a business during its fiscal period may elect, if 249.1(4) does not apply to it,
that the fiscal period end when it would have ended had it not been disposed of; **(2)** only if resident in Canada
then; **(3)** and section 13 is then read without 13(8).

Each debt's face value and whether the vendor deducted it as bad, the consideration, and the dates are given.
-/

namespace Canteen.ITA.CeasingBusiness

open Canteen

/-! ## Receivables, 22 -/

structure Debt where
  description : String := ""
  face : Cents
  /-- The vendor deducted it as bad under 20(1)(p). -/
  writtenOff : Bool := false
  /-- The vendor's earlier 20(1)(p) deductions on it. -/
  deductedBefore : Cents := 0
  deriving Repr, DecidableEq, Inhabited

structure Sale where
  /-- (1): all or substantially all the property used in the business, with its receivables. -/
  substantiallyAll : Bool
  purchaserContinues : Bool
  jointElection : Bool
  debts : List Debt
  /-- (2): the consideration for the debts stated in the election. -/
  consideration : Cents
  deriving Repr, DecidableEq, Inhabited

def Sale.applies (s : Sale) : Bool := s.substantiallyAll && s.purchaserContinues && s.jointElection

/-- (a): the face value of the debts not written off. -/
def Sale.face (s : Sale) : Cents := ((s.debts.filter (!·.writtenOff)).map (·.face)).sum

/-- (a): the vendor's deduction, and (b): the purchaser's inclusion. -/
def Sale.vendorDeduction (s : Sale) : Cents := if s.applies then s.face - s.consideration else 0
def Sale.purchaserInclusion (s : Sale) : Cents := s.vendorDeduction

/-- (c): whether the purchaser may deduct a debt as bad under 20(1)(p) (or reserve for it under 20(1)(l)). -/
def Sale.purchaserMayDeduct (s : Sale) (d : Debt) : Bool := s.applies && !d.writtenOff

/-- (d): the purchaser's 12(1)(i) base: the vendor's earlier bad-debt deductions; what it recovers on them, up to that,
is income. -/
def Sale.recoveryIncome (s : Sale) (d : Debt) (recovered : Cents) : Cents :=
  if s.applies then min recovered d.deductedBefore else 0

/-! ## Inventory, 23 -/

/-- 23(1), (3): inventory (or what would be but for 28(1) or 34(a)) sold on or after ceasing the business is sold in the
course of it: its profit is business income. -/
def inventoryIncome (ceasedOrDisposing : Bool) (proceeds cost : Cents) : Int :=
  if ceasedOrDisposing then (proceeds : Int) - cost else 0

/-! ## A proprietor's fiscal period, 25 -/

structure Proprietor where
  disposed : Date
  /-- When the fiscal period would have ended had the business not been disposed of. -/
  normalEnd : Date
  elects : Bool
  /-- 249.1(4): the alternative method applies to the business. -/
  alternativeMethod : Bool := false
  /-- (2): resident in Canada at the normal end. -/
  residentAtEnd : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Proprietor.extended (p : Proprietor) : Bool := p.elects && !p.alternativeMethod && p.residentAtEnd

/-- (1): the end of the fiscal period. -/
def Proprietor.fiscalEnd (p : Proprietor) : Date := if p.extended then p.normalEnd else p.disposed

/-- (3): 13(8) is not applied. -/
def Proprietor.section13_8 (p : Proprietor) : Bool := !p.extended

/-! ## Truths -/

theorem no_election_nil (s : Sale) (h : s.jointElection = false) : s.vendorDeduction = 0 := by
  simp [Sale.vendorDeduction, Sale.applies, h]

theorem symmetric (s : Sale) : s.purchaserInclusion = s.vendorDeduction := rfl

theorem written_off_not_again (s : Sale) (d : Debt) (h : d.writtenOff = true) : s.purchaserMayDeduct d = false := by
  simp [Sale.purchaserMayDeduct, h]

theorem nonresident_not_extended (p : Proprietor) (h : p.residentAtEnd = false) : p.fiscalEnd = p.disposed := by
  simp [Proprietor.fiscalEnd, Proprietor.extended, h]

def explain (s : Sale) : Finding :=
  ⟨s.applies, [⟨s!"Receivables with a face value of {formatCents s.face} sold for {formatCents s.consideration}: " ++
    s!"the vendor deducts {formatCents s.vendorDeduction} and the purchaser includes it.", "ITA 22(1)"⟩], []⟩

end Canteen.ITA.CeasingBusiness
