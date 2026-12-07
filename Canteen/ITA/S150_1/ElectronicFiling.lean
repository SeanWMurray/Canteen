import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Electronic filing and payment: 150.1, 160.5

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-150.1-160.5.txt`):

**150.1(1), (2)** A person meeting the Minister's criteria may file electronically. **(2.1)** A prescribed corporation
must. **(2.2)** A *tax preparer* is paid to prepare more than five corporate, five individual or five trust returns in
a calendar year (not an employee doing so in its employment); **(2.3)** it must file them electronically, except five
of each kind; **(2.4)** unless refused authority for not meeting the criteria, the return is of a Regulation 205.1(2)(a)
to (c) corporation, or the Minister does not accept that type electronically. **(3)** An electronic return is filed on
the day the Minister acknowledges accepting it. **(4)** A taxpayer whose return another files electronically keeps a
signed information return, a 230 record of both. **(4.1)** An individual's notice of assessment on an electronic return
is received when made available electronically, if authorized. **(5)** The section applies to Parts I.2 to XIII.

**160.5(1), (2)** A payment or remittance over $10,000 must be made electronically (through a designated financial
institution or a means the Minister specifies) unless the payer cannot reasonably do so.

Counts and the facts are given.
-/

namespace Canteen.ITA.ElectronicFiling

open Canteen

/-! ## Who must file electronically, 150.1(2.1) to (2.4) -/

inductive Kind where
  | corporation | individual | trust
  deriving Repr, DecidableEq, Inhabited

/-- Returns prepared for consideration in a calendar year, by kind: total and filed on paper. -/
structure Prepared where
  kind : Kind
  total : Nat
  onPaper : Nat
  deriving Repr, DecidableEq, Inhabited

/-- (2.2): a tax preparer. -/
def taxPreparer (employee : Bool) (ps : List Prepared) : Bool := !employee && ps.any fun p => 5 < p.total

/-- (2.4): why a return is exempt from (2.3). -/
inductive Exemption where
  | refusedAuthority | regulation205_1Corporation | typeNotAccepted
  deriving Repr, DecidableEq, Inhabited

/-- (2.3): the paper returns of a kind beyond the five allowed (each a 162(7.3) failure). -/
def paperFailures (employee : Bool) (ps : List Prepared) (p : Prepared) : Nat :=
  if taxPreparer employee ps then p.onPaper - 5 else 0

/-- 162(7.3): $25 for each individual (and trust) return, $100 for each corporate return. -/
def preparerPenalty (employee : Bool) (ps : List Prepared) : Cents :=
  (ps.map fun p => paperFailures employee ps p * (if p.kind == .corporation then 100_00 else 25_00)).sum

/-- (2.1), 162(7.2): a prescribed corporation filing on paper: $1,000. -/
def corporationPenalty (prescribed filedOnPaper : Bool) : Cents := if prescribed && filedOnPaper then 1000_00 else 0

/-! ## When filed and received, 150.1(3), (4.1) -/

/-- (3): an electronic return is filed when its acceptance is acknowledged. -/
def filedOn (acknowledged : Date) : Date := acknowledged

/-- (4.1): an individual's notice of assessment is received when made available, if the return was filed
electronically and online notices were authorized; none otherwise. -/
def noticeReceived (efiled authorized : Bool) (madeAvailable : Date) : Option Date :=
  if efiled && authorized then some madeAvailable else none

/-! ## Electronic payment, 160.5 -/

def mustPayElectronically (amount : Cents) (cannotReasonably : Bool) : Bool :=
  decide (10000_00 < amount) && !cannotReasonably

theorem five_free (e : Bool) (ps : List Prepared) (p : Prepared) (h : p.onPaper ≤ 5) : paperFailures e ps p = 0 := by
  unfold paperFailures; split
  · exact Nat.sub_eq_zero_of_le h
  · rfl

theorem employee_not_preparer (ps : List Prepared) : taxPreparer true ps = false := rfl

theorem small_payment (a : Cents) (c : Bool) (h : a ≤ 10000_00) : mustPayElectronically a c = false := by
  simp [mustPayElectronically, Nat.not_lt.mpr h]

def explain (employee : Bool) (ps : List Prepared) : Finding :=
  ⟨decide (0 < preparerPenalty employee ps),
    [⟨s!"Penalty for paper returns: {formatCents (preparerPenalty employee ps)}.", "ITA 150.1(2.3), 162(7.3)"⟩], []⟩

end Canteen.ITA.ElectronicFiling
