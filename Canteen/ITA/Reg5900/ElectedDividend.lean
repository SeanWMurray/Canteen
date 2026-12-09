import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.Reg5900.SurplusOrdering
import Canteen.ITA.Reg5900.SurplusAccounts

/-!
# The surplus a 93(1) elected dividend comes from, and the accounts it reduces: Regulation 5902(1), (2)(b), (5), (6)

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-5902-1-2-5-6.txt`):

**5902(1)(a)** When a 93(1) election deems dividends (elected dividends) received on shares of an affiliate, (i) its
surplus accounts and net surplus are those just before, after every lower-tier affiliate has paid up its net surplus
(from the bottom up), and (ii) it is deemed to have paid a whole dividend on the class of A × B: A the elected
dividends, and B the greater of one and C / D, C its net surplus and D the greater of one unit of currency and what the
elected shares would receive if it paid out that net surplus. The elected dividends then come out of the accounts as
5901(1) and 5900(1) order any dividend. **(b)** Each account (exempt, hybrid and taxable surplus, hybrid underlying tax
and underlying foreign tax) is then reduced by the elected dividends' part of it times the specified adjustment factor.
**(2)(b)** That factor is A / B: A is 100% if the corporation receives the dividend, or its surplus entitlement
percentage in the affiliate that receives it; B its surplus entitlement percentage in the particular affiliate.

**(5)** The election is filed by the corporation's filing-due date for the year of the disposition (or, for a
disposition by an affiliate, the year in which the affiliate's year of disposition ends), and in any case not before
December 31, 1989. **(6)** For a 93(1.11) deemed election, the prescribed amount is the lesser of the capital gain and
what the share would receive if the affiliate paid out its net surplus.

The balances, net surplus and entitlement after the lower-tier dividends, the elected dividends, the underlying taxes
and the surplus entitlement percentages (parts per million) are given. Products and proportions are rounded down to the
cent.
-/

namespace Canteen.ITA.ElectedDividend

open Canteen
open Canteen.ITA.SurplusOrdering (Balances Parts parts share)
open Canteen.ITA.SurplusAccounts (Accounts uftApplicable)

def ppm : Nat := 1000000

structure Facts where
  /-- (a)(i): the affiliate's accounts and net surplus just before, after the lower-tier dividends. -/
  accounts : Accounts
  netSurplus : Cents
  /-- D: what the elected shares would receive if it paid out that net surplus. -/
  entitlement : Cents
  /-- A: the elected dividends. -/
  elected : Cents
  /-- 5901(1.1): the corporation's election to take taxable surplus before hybrid surplus. -/
  taxableFirst : Bool := false
  /-- (2)(b): whether the corporation receives the dividend, its surplus entitlement percentage in the receiving
  affiliate otherwise, and in the particular affiliate. -/
  receivedByCorporation : Bool := true
  receiverSep : Nat := ppm
  particularSep : Nat := ppm
  deriving Repr, DecidableEq, Inhabited

/-- (a)(ii): A × B, with B the greater of one and C / max(one unit, D). -/
def Facts.denominator (f : Facts) : Cents := max 100 f.entitlement

def Facts.whole (f : Facts) : Cents :=
  if f.netSurplus ≤ f.denominator then f.elected else f.elected * f.netSurplus / f.denominator

def Facts.balances (f : Facts) : Balances := ⟨f.accounts.exempt, f.accounts.hybrid, f.accounts.taxable⟩

/-- 5901(1), 5900(1): the elected dividends' parts. -/
def Facts.electedParts (f : Facts) : Parts := share (parts f.balances f.whole f.taxableFirst) f.elected f.whole

/-- (2)(b): the specified adjustment factor, in parts per million. -/
def Facts.factor (f : Facts) : Nat :=
  if f.particularSep = 0 then 0
  else (if f.receivedByCorporation then ppm else f.receiverSep) * ppm / f.particularSep

def adjust (x : Cents) (factor : Nat) : Cents := x * factor / ppm

/-- 5900(1)(c.1), (d): the hybrid underlying tax and underlying foreign tax applicable to the parts. -/
def Facts.hybridTax (f : Facts) : Cents :=
  let h := SurplusOrdering.pos f.accounts.hybrid
  if h = 0 then 0 else min f.accounts.hybridUft (f.accounts.hybridUft * f.electedParts.hybrid / h)

def Facts.taxableTax (f : Facts) : Cents :=
  uftApplicable f.accounts.taxableUft f.accounts.taxable f.electedParts.taxable

/-- (1)(b): the accounts after the reductions. -/
def Facts.after (f : Facts) : Accounts :=
  let p := f.electedParts
  let k := f.factor
  { exempt := f.accounts.exempt - adjust p.exempt k
    hybrid := f.accounts.hybrid - adjust p.hybrid k
    taxable := f.accounts.taxable - adjust p.taxable k
    hybridUft := f.accounts.hybridUft - adjust f.hybridTax k
    taxableUft := f.accounts.taxableUft - adjust f.taxableTax k }

/-! ## Filing and deemed elections, (5), (6) -/

/-- (5): the deadline: the filing-due date, but not before December 31, 1989. -/
def deadline (filingDue : Date) : Date :=
  if filingDue.toDays < (⟨1989, 12, 31⟩ : Date).toDays then ⟨1989, 12, 31⟩ else filingDue

/-- (6): the prescribed amount for a 93(1.11) deemed election. -/
def deemedAmount (gain entitlement : Cents) : Cents := min gain entitlement

/-! ## Truths -/

theorem whole_ge (f : Facts) : f.elected ≤ f.whole := by
  unfold Facts.whole; split
  · exact Nat.le_refl _
  · rename_i h
    have hd : 0 < f.denominator := Nat.lt_of_lt_of_le (by decide) (Nat.le_max_left 100 f.entitlement)
    exact (Nat.le_div_iff_mul_le hd).mpr (Nat.mul_le_mul_left _ (Nat.le_of_lt (Nat.lt_of_not_le h)))

theorem full_factor (f : Facts) (h : f.receivedByCorporation = true) (hs : f.particularSep = ppm) :
    f.factor = ppm := by
  simp [Facts.factor, h, hs, ppm]

theorem deemed_le_gain (g e : Cents) : deemedAmount g e ≤ g := Nat.min_le_left _ _

def explain (f : Facts) : Finding :=
  let p := f.electedParts
  let c := formatCents
  ⟨decide (0 < p.exempt),
    [⟨s!"Whole dividend {c f.whole}; the elected {c f.elected} is paid {c p.exempt} from exempt, " ++
    s!"{c p.hybrid} from hybrid and {c p.taxable} from taxable surplus, {c p.preAcquisition} from pre-acquisition " ++
    "surplus.", "ITR 5902(1); 5901(1); 5900(1)"⟩], []⟩

end Canteen.ITA.ElectedDividend
