import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Insurance agents' unearned commissions, and shares received by prospectors and grubstakers: sections 32 and 35

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-32-35.txt`):

**32(1)** An insurance agent or broker deducts no 20(1)(m) reserve for unearned commissions, but may deduct the lesser
of (a) the total, for each commission included in income for the year or an earlier year on an insurance contract (other
than life insurance), of the commission times the days of the contract's period after the year over all its days, and
(b) the total 20(1)(m) would otherwise allow for those commissions. **(2)** Last year's reserve is included this year.
**(3)** The transitional reserve for years ending 1991 to 1999 is spent.

**35(1)** Where (a) an individual receives a share as consideration for disposing to the corporation of a mining
property (or interest in one) acquired through the individual's efforts as a prospector, or (b) a person who advanced
money for or paid a prospector's expenses (under an arrangement made before the work, or as the prospector's employer)
receives a share for a mining property acquired under that arrangement or through the employee's efforts: (c) nothing is
included in income on receiving it (except under (d)), or in F of cumulative Canadian development expense; (d) an
individual, or a partnership whose members are not all taxable Canadian corporations, includes in income, in the year it
disposes of or exchanges the share, the lesser of its fair market value when acquired and when disposed of; (e) the
share's cost includes nothing for the property; (f) the corporation's cost of the property includes nothing for the
share; and (g) identical shares are disposed of first in, first out. **(2)** A mining property is a right to prospect,
explore, drill or mine for minerals in a mineral resource in Canada, or Canadian real property (not depreciable) whose
principal value depends on its mineral content; a prospector is an individual who prospects, explores or develops a
property for minerals, for itself, with others or as an employee.

Commissions with their contract days, and the shares' values, are given. Proportions are rounded down to the cent.
-/

namespace Canteen.ITA.AgentsAndProspectors

open Canteen

/-! ## Unearned commissions, 32 -/

structure Commission where
  amount : Cents
  /-- (a): included in income this year or earlier; not on a life insurance contract. -/
  included : Bool := true
  lifeInsurance : Bool := false
  daysAfterYear : Nat
  daysInPeriod : Nat
  /-- (b): what 20(1)(m) would otherwise allow for it. -/
  reserve20m : Cents
  deriving Repr, DecidableEq, Inhabited

def Commission.counts (c : Commission) : Bool := c.included && !c.lifeInsurance

/-- (1)(a): the unexpired part. -/
def Commission.unexpired (c : Commission) : Cents :=
  if !c.counts || c.daysInPeriod = 0 then 0 else c.amount * min c.daysAfterYear c.daysInPeriod / c.daysInPeriod

/-- 32(1): the reserve. -/
def reserve (cs : List Commission) : Cents :=
  min (cs.map (·.unexpired)).sum ((cs.filter (·.counts)).map (·.reserve20m)).sum

/-- 32(1), (2): this year's net: last year's reserve included, this year's deducted. -/
def net (lastYear : Cents) (cs : List Commission) : Int := (lastYear : Int) - reserve cs

/-! ## Prospectors' shares, 35 -/

/-- Who received the share, (1)(a) or (b). -/
inductive Recipient where
  | prospector
  /-- A grubstaker: an individual, a partnership (whether all members are taxable Canadian corporations), or a
  corporation. -/
  | individualGrubstaker
  | partnership (allTaxableCanadianCorporations : Bool)
  | corporation
  deriving Repr, DecidableEq, Inhabited

/-- (d): who includes an amount on disposition. -/
def Recipient.includesOnDisposition : Recipient → Bool
  | .prospector | .individualGrubstaker => true
  | .partnership allTcc => !allTcc
  | .corporation => false

/-- A lot of identical shares received under 35, with their fair market value each when acquired. -/
structure Lot where
  count : Nat
  valueEach : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (d), (g): disposing of `n` shares at `valueEach`, first in, first out: the inclusion and the lots left. -/
def dispose : List Lot → Nat → Cents → Cents × List Lot
  | [], _, _ => (0, [])
  | l :: ls, n, v =>
    if n = 0 then (0, l :: ls)
    else if n < l.count then (n * min l.valueEach v, { l with count := l.count - n } :: ls)
    else
      let (rest, left) := dispose ls (n - l.count) v
      (l.count * min l.valueEach v + rest, left)

/-- (c), (d): the income on disposing of `n` shares. -/
def inclusion (r : Recipient) (lots : List Lot) (n : Nat) (valueEach : Cents) : Cents :=
  if r.includesOnDisposition then (dispose lots n valueEach).1 else 0

/-- (e), (f): the share's cost for the property, and the corporation's cost of the property for the share: nil. -/
def shareCostForProperty : Cents := 0
def propertyCostForShare : Cents := 0

/-! ## Truths -/

theorem life_excluded (c : Commission) (h : c.lifeInsurance = true) : c.unexpired = 0 := by
  simp [Commission.unexpired, Commission.counts, h]

theorem reserve_le_20m (cs : List Commission) : reserve cs ≤ ((cs.filter (·.counts)).map (·.reserve20m)).sum :=
  Nat.min_le_right _ _

theorem corporation_nil (lots : List Lot) (n : Nat) (v : Cents) : inclusion .corporation lots n v = 0 := rfl

def explain (cs : List Commission) : Finding :=
  ⟨true, [⟨s!"The unearned commission reserve is {formatCents (reserve cs)}.", "ITA 32(1)"⟩], []⟩

end Canteen.ITA.AgentsAndProspectors
