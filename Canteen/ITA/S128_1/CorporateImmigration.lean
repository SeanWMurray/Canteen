import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# 128.1(1)(a), (c.1) to (c.3), (1.1), (1.2), (2) and (3): corporations and trusts becoming resident

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-128.1-1-a-c.1-c.3-1.1-3.txt`):

**128.1(1)(a)** A corporation or trust becoming resident in Canada has its taxation year end immediately before, a new one
beginning then. **(c.1)** A corporation that owned shares of a Canadian corporation is deemed to have received a dividend
on each share equal to its fair market value less its paid-up capital and, for taxable Canadian property that is not
treaty-protected, less its accrued gain (fair market value less cost amount). **(1.2)** For (c.1), a beneficiary of a
trust or member of a partnership owning shares owns A × B / C of each class: A the conduit's shares of the class, B the
fair market value of the holder's interest, C that of all interests.

**(2)(a)** The paid-up capital adjustment of a class is (A × B / C) − D: A the total cost under (1)(c) of the
corporation's property less its debts and other obligations; B the fair market value of the class; C that of all
classes; D the class's paid-up capital otherwise. **(b)** Afterwards, its paid-up capital is increased by a positive
adjustment if the corporation elects within 90 days for all classes, and decreased by a negative one. **(1)(c.2)** An
increase is a dividend paid on the class immediately before, received by each holder (other than one of which it is a
foreign affiliate) pro rata to shares held. **(3)** Later, for 84(3), (4) and (4.1) dividends: (a) with A the absolute
difference between those dividends and those that would be without (2), deduct the lesser of A and the (2) additions,
and add the lesser of A and the (2) deductions; (b) add the lesser of the excess of those dividends paid after March 28,
2012 over those that would be without (c.3)(i), and the (c.3)(i) deductions.

**(1)(c.3)** A corporation controlled by a non-resident parent (or a non-arm's-length group of parents) that owns shares
of non-resident corporations that are or become its foreign affiliates (subject affiliates): **(i)** each class's
paid-up capital is reduced by A × B / C, A the lesser of the paid-up capital of all its shares immediately after and the
fair market value of the subject affiliates' shares and debts it owns, B the class's paid-up capital, C all classes';
**(ii)** for Part XIII, each parent is deemed paid a dividend of (affiliate value − all paid-up capital) × its share of
the fair market value of the corporation's shares held by parents. So the affiliates' value comes in as paid-up capital
only to the extent it is matched by paid-up capital already there; the rest is a dividend.

**(1.1)** (1)(b) does not apply to a trust resident for the year for computing its income (a deemed-resident trust).

Fair market values, costs, paid-up capital, debts, the election and control are given. Fractions round down to the cent.
(1)(d) (a foreign affiliate becoming resident: prescribed foreign accrual property income) is the caller's.
-/

namespace Canteen.ITA.CorporateImmigration

/-- 128.1(1)(a): a corporation or trust has a year-end immediately before becoming resident. -/
def yearEnds (corporationOrTrust : Bool) : Bool := corporationOrTrust

/-- 128.1(1.1): the deemed disposition of (1)(b) applies to a trust unless it is already resident for computing its
income for the year. -/
def trustDisposes (residentForIncome : Bool) : Bool := !residentForIncome

/-! ## The immigration dividend on shares of Canadian corporations, (1)(c.1) and (1.2) -/

structure CanadianShare where
  fairMarketValue : Cents
  paidUpCapital : Cents
  costAmount : Cents := 0
  /-- Taxable Canadian property that is not treaty-protected property. -/
  taxableUnprotected : Bool := false
  deriving Repr, DecidableEq

/-- (c.1)(ii): the accrued gain on unprotected taxable Canadian property. -/
def CanadianShare.gain (s : CanadianShare) : Cents :=
  if s.taxableUnprotected then s.fairMarketValue - s.costAmount else 0

/-- (c.1): the deemed dividend. -/
def CanadianShare.dividend (s : CanadianShare) : Cents := s.fairMarketValue - (s.paidUpCapital + s.gain)

/-- (1.2): the shares of a class a holder is deemed to own through a trust or partnership. -/
def throughConduit (conduitShares : Nat) (holderValue allValue : Cents) : Nat :=
  if allValue = 0 then 0 else conduitShares * holderValue / allValue

/-! ## The paid-up capital adjustment, (2), (1)(c.2) and (3) -/

structure ShareClass where
  fairMarketValue : Cents
  paidUpCapital : Cents
  issued : Nat
  deriving Repr, DecidableEq

structure Immigrant where
  /-- (2)(a)A(i): the total cost under (1)(c) of the property deemed acquired. -/
  propertyCost : Cents
  /-- (2)(a)A(ii): debts and other obligations outstanding. -/
  debts : Cents
  /-- (2)(b)(i): the election within 90 days. -/
  elects : Bool
  classes : List ShareClass
  deriving Repr, DecidableEq

/-- A: net cost of the property. -/
def Immigrant.netCost (i : Immigrant) : Cents := i.propertyCost - i.debts

/-- C: the fair market value of all classes. -/
def Immigrant.totalValue (i : Immigrant) : Cents := (i.classes.map (·.fairMarketValue)).sum

/-- A × B / C: the paid-up capital the class would have, its share of net cost. -/
def Immigrant.target (i : Immigrant) (k : ShareClass) : Cents :=
  if i.totalValue = 0 then 0 else i.netCost * k.fairMarketValue / i.totalValue

/-- (2)(a), a positive adjustment. -/
def Immigrant.up (i : Immigrant) (k : ShareClass) : Cents := i.target k - k.paidUpCapital

/-- (2)(a), the absolute value of a negative adjustment. -/
def Immigrant.down (i : Immigrant) (k : ShareClass) : Cents := k.paidUpCapital - i.target k

/-- (2)(b): the class's paid-up capital afterwards. -/
def Immigrant.newPaidUpCapital (i : Immigrant) (k : ShareClass) : Cents :=
  k.paidUpCapital + (if i.elects then i.up k else 0) - i.down k

/-- (1)(c.2)(i): the dividend deemed paid on a class whose paid-up capital is increased. -/
def Immigrant.dividend (i : Immigrant) (k : ShareClass) : Cents := if i.elects then i.up k else 0

/-- (1)(c.2)(ii): a holder's share of it (nil for a holder of which the corporation is a foreign affiliate). -/
def Immigrant.holderDividend (i : Immigrant) (k : ShareClass) (held : Nat) (affiliateOfHolder : Bool) : Cents :=
  if affiliateOfHolder || k.issued = 0 then 0 else i.dividend k * held / k.issued

private theorem nat_down (p t : Nat) (h : t ≤ p) : p + 0 - (p - t) = t := by omega
private theorem nat_up (p t : Nat) : p + (t - p) - (p - t) = t := by omega

/-- A negative adjustment brings the class's paid-up capital down to its share of net cost. -/
theorem down_to_target (i : Immigrant) (k : ShareClass) (h : i.target k ≤ k.paidUpCapital) (hn : i.elects = false) :
    i.newPaidUpCapital k = i.target k := by
  simp only [Immigrant.newPaidUpCapital, hn, Bool.false_eq_true, ↓reduceIte, Immigrant.down]
  exact nat_down _ _ h

/-- With the election, the class's paid-up capital is exactly its share of net cost. -/
theorem elected_target (i : Immigrant) (k : ShareClass) (h : i.elects = true) :
    i.newPaidUpCapital k = i.target k := by
  simp only [Immigrant.newPaidUpCapital, h, ↓reduceIte, Immigrant.up, Immigrant.down]
  exact nat_up _ _

/-- (3): the later correction for 84(3), (4) and (4.1) dividends. -/
structure Correction where
  /-- (a)A(i): those dividends paid on the class. -/
  dividends : Cents
  /-- (a)A(ii): those dividends were (2) not to apply. -/
  dividendsWithout2 : Cents
  /-- (a)B: (2) additions. -/
  added : Cents
  /-- (a)C: (2) deductions. -/
  deducted : Cents
  /-- (b)(i)(A): those dividends paid after March 28, 2012. -/
  dividendsAfter2012 : Cents := 0
  /-- (b)(i)(B): those were (c.3)(i) not to apply. -/
  withoutC3 : Cents := 0
  /-- (b)(ii): (c.3)(i) deductions. -/
  c3Deducted : Cents := 0
  deriving Repr, DecidableEq

def Correction.a (c : Correction) : Cents :=
  if c.dividends ≤ c.dividendsWithout2 then c.dividendsWithout2 - c.dividends else c.dividends - c.dividendsWithout2

def Correction.subtract (c : Correction) : Cents := min c.a c.added

def Correction.add (c : Correction) : Cents := min c.a c.deducted + min (c.dividendsAfter2012 - c.withoutC3) c.c3Deducted

/-- The class's paid-up capital after (3). -/
def Correction.apply (c : Correction) (puc : Cents) : Cents := puc + c.add - c.subtract

/-! ## Foreign affiliates brought in, (1)(c.3) -/

structure Pushdown where
  /-- Paid-up capital of all shares immediately after. -/
  paidUpCapital : Cents
  /-- The fair market value of the subject affiliates' shares and debts owned. -/
  affiliateValue : Cents
  /-- Controlled by a non-resident parent or group of parents. -/
  parentControlled : Bool
  deriving Repr, DecidableEq

/-- (c.3)(i)A. -/
def Pushdown.grind (p : Pushdown) : Cents := if p.parentControlled then min p.paidUpCapital p.affiliateValue else 0

/-- (c.3)(i): a class's reduction, A × B / C. -/
def Pushdown.classGrind (p : Pushdown) (classPuc : Cents) : Cents :=
  if p.paidUpCapital = 0 then 0 else p.grind * classPuc / p.paidUpCapital

/-- (c.3)(ii): the dividend to all parents together. -/
def Pushdown.dividend (p : Pushdown) : Cents := if p.parentControlled then p.affiliateValue - p.paidUpCapital else 0

/-- (c.3)(ii): one parent's share, C / D of the parents' fair market value. -/
def Pushdown.parentDividend (p : Pushdown) (held allParents : Cents) : Cents :=
  if allParents = 0 then 0 else p.dividend * held / allParents

private theorem nat_split (a b : Nat) : min b a + (a - b) = a := by omega

/-- The affiliates' value is either a paid-up capital grind or a dividend, never both and never less. -/
theorem grind_plus_dividend (p : Pushdown) (h : p.parentControlled = true) :
    p.grind + p.dividend = p.affiliateValue := by
  simp only [Pushdown.grind, Pushdown.dividend, h, ↓reduceIte]
  exact nat_split _ _

theorem grind_le_puc (p : Pushdown) : p.grind ≤ p.paidUpCapital := by
  unfold Pushdown.grind; split
  · exact Nat.min_le_left _ _
  · exact Nat.zero_le _

def explain (i : Immigrant) : Finding :=
  ⟨true,
    (i.classes.map fun k =>
      ⟨s!"Class worth {formatCents k.fairMarketValue}: share of net cost {formatCents (i.target k)}; paid-up capital {formatCents k.paidUpCapital} becomes {formatCents (i.newPaidUpCapital k)}; dividend {formatCents (i.dividend k)}.",
        "ITA 128.1(2), (1)(c.2)"⟩), []⟩

end Canteen.ITA.CorporateImmigration
