import Canteen.Core.Date
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Regulations 1100(24) to (29): specified energy property, whose capital cost allowance is limited to the income from it

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-1100-24-29.txt`):

**1100(24)** The capital cost allowance (under 1100(0.1) or (1)) on property of Class 34, 43.1, 43.2, 47 or 48 that is
specified energy property may not exceed the amount by which (a) the total of (i) (A) the taxpayer's income from its
other property of those classes, or from selling its product, after the maximum capital cost allowance on it, and (B)
its income from specified energy property, or from selling its product, before capital cost allowance, and (ii) the
same amounts of a partnership, to the extent of the taxpayer's share, exceeds (b) its losses, and its share of a
partnership's losses, from specified energy property or from selling its product, before capital cost allowance.

**(25)** *Specified energy property* of an owner for a year is Class 34 property acquired after February 9, 1988 and
Class 43.1, 43.2, 47 or 48 property, other than property (a) acquired to be used by the owner primarily to earn income
from a business carried on in Canada (other than selling the property's product) or from other property in Canada, or
(b) leased in the year, in the ordinary course of a business of the owner in Canada, to (i) a person who can reasonably
be expected to use it primarily so, or (ii) a corporation or partnership described in (26), where the owner was (iii) a
corporation whose principal business throughout the year was (A) leasing leasing property (or property that would be
but for 1100(18) to (20)), (B) that combined with selling and servicing property of the same type, or (C)
manufacturing property of those classes that it sells or leases, with at least 90% of its gross revenue from that
business, or (iv) a partnership each member of which is such a corporation, a corporation in (26)(a), or such a
partnership.

**(26)** (24) does not apply to a corporation whose principal business throughout the year was (i) manufacturing or
processing, (ii) mining operations, or (iii) selling, distributing or producing electricity, natural gas, oil, steam,
heat or other energy, or to a partnership each member of which is such a corporation or such a partnership.

**(27)** Property acquired after February 9, 1988 and before 1990 under a written obligation, a prospectus or offering
memorandum, or a project begun before February 10, 1988 is not specified energy property. **(28)** Property acquired in
a butterfly reorganization or from a non-arm's-length person (otherwise than by a 251(5)(b) right) is not specified
energy property if it was not, because of (27), (28) or (29), specified energy property of the person it came from.
**(29)** A replacement property (13(4)) is not specified energy property if the property it replaced was not, because of
(27), (28) or (29).

The incomes and losses, the partnership shares, the principal business and the use are given; the 90% test compares
revenues in cents. Whether a (27) commitment existed is a fact. The limit applies to the total claimed on all specified
energy property of the taxpayer.
-/

namespace Canteen.ITA.SpecifiedEnergyProperty

open Canteen

/-- The classes 1100(24) covers. -/
def energyClass (cls : String) : Bool := ["34", "43.1", "43.2", "47", "48"].contains cls

inductive Principal where
  /-- (25)(b)(iii)(A): leasing leasing property. -/
  | leasing
  /-- (25)(b)(iii)(B): leasing combined with selling and servicing property of the same type. -/
  | leasingAndSelling
  /-- (25)(b)(iii)(C): manufacturing Class 34, 43.1, 43.2, 47 or 48 property that it sells or leases. -/
  | energyEquipment
  /-- (26)(a)(i). -/
  | manufacturing
  /-- (26)(a)(ii). -/
  | mining
  /-- (26)(a)(iii): selling, distributing or producing energy. -/
  | energy
  | other
  deriving Repr, DecidableEq, Inhabited

inductive Owner where
  | individual
  /-- A corporation, its principal business throughout the year, and its gross revenue from that business and in all. -/
  | corporation (principal : Principal) (principalRevenue allRevenue : Cents)
  /-- A partnership: whether each member is a (25)(b)(iii) or (26)(a) corporation or such a partnership, and whether
  each is a (26) corporation or partnership. -/
  | partnership (membersLessors membersExempt : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- (26): exempt from (24). -/
def Owner.exempt : Owner → Bool
  | .corporation p _ _ => p == .manufacturing || p == .mining || p == .energy
  | .partnership _ e => e
  | .individual => false

/-- (25)(b)(iii), (iv): an owner whose leases take property out of the definition. -/
def Owner.lessor : Owner → Bool
  | .corporation p r all =>
    (p == .leasing || p == .leasingAndSelling || p == .energyEquipment) && decide (all * 9 ≤ r * 10)
  | .partnership l _ => l
  | .individual => false

structure Property where
  cls : String
  acquired : Date
  /-- (25)(a): acquired to be used primarily to earn income from a Canadian business (not selling its product) or
  from other Canadian property. -/
  usedInCanada : Bool := false
  /-- (25)(b): leased in the year in the ordinary course of the owner's Canadian business, to (i) a person expected to
  use it as in (a), or (ii) a (26) corporation or partnership. -/
  leasedToQualifyingUser : Bool := false
  /-- (27): acquired after February 9, 1988 and before 1990 under an earlier commitment. -/
  committed : Bool := false
  /-- (28): acquired in a butterfly or from a non-arm's-length person (not only by a 251(5)(b) right), and not
  specified energy property of that person because of (27), (28) or (29). -/
  fromExcludedTransferor : Bool := false
  /-- (29): a replacement property for property that was not specified energy property because of (27) to (29). -/
  replacesExcluded : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (25), with (27) to (29). -/
def specified (o : Owner) (p : Property) : Bool :=
  energyClass p.cls && (p.cls != "34" || Date.before ⟨1988, 2, 9⟩ p.acquired) && !p.usedInCanada &&
    !(p.leasedToQualifyingUser && o.lessor) && !p.committed && !p.fromExcludedTransferor && !p.replacesExcluded

/-- The taxpayer's own or a partnership's amounts, the partnership's to the extent of the taxpayer's share. -/
structure Source where
  /-- (a)(i)(A), (ii)(A): income from other property of the classes, or from selling its product, after the maximum
  capital cost allowance on it. -/
  otherIncome : Cents := 0
  /-- (a)(i)(B), (ii)(B): income from specified energy property or from selling its product, before capital cost
  allowance. -/
  energyIncome : Cents := 0
  /-- (b): loss from specified energy property or from selling its product, before capital cost allowance. -/
  energyLoss : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def incomes : List Source → Cents
  | [] => 0
  | s :: ss => s.otherIncome + s.energyIncome + incomes ss

def losses : List Source → Cents
  | [] => 0
  | s :: ss => s.energyLoss + losses ss

/-- (24): the limit, over the taxpayer's own amounts and its partnerships' shares. -/
def limit (sources : List Source) : Cents := incomes sources - losses sources

/-- The allowance on specified energy property: the amount otherwise allowed, capped by (24) unless (26) applies. -/
def allowed (o : Owner) (otherwise : Cents) (sources : List Source) : Cents :=
  if o.exempt then otherwise else min otherwise (limit sources)

def explain (o : Owner) (otherwise : Cents) (sources : List Source) : Finding :=
  let c := formatCents
  if o.exempt then
    ⟨false, [⟨s!"The owner's principal business is exempt: the full {c otherwise} may be claimed.",
      "ITR 1100(26)"⟩], []⟩
  else
    ⟨decide (allowed o otherwise sources < otherwise), [
      ⟨s!"Income {c (incomes sources)} less losses {c (losses sources)} limits the claim on specified energy " ++
        s!"property to {c (limit sources)}: {c (allowed o otherwise sources)} of {c otherwise} is allowed.",
        "ITR 1100(24)"⟩], []⟩

/-! ## Proofs -/

theorem allowed_le (o : Owner) (x : Cents) (s : List Source) : allowed o x s ≤ x := by
  unfold allowed; split
  · exact Nat.le_refl _
  · exact Nat.min_le_left _ _

theorem allowed_le_limit (o : Owner) (x : Cents) (s : List Source) (h : o.exempt = false) :
    allowed o x s ≤ limit s := by
  simp only [allowed, h]; exact Nat.min_le_right _ _

theorem exempt_full (o : Owner) (x : Cents) (s : List Source) (h : o.exempt = true) : allowed o x s = x := by
  simp [allowed, h]

/-- Property used in the owner's own Canadian business is never specified energy property. -/
theorem own_use (o : Owner) (p : Property) (h : p.usedInCanada = true) : specified o p = false := by
  simp [specified, h]

/-- Property outside the five classes is never specified energy property. -/
theorem other_class (o : Owner) (p : Property) (h : energyClass p.cls = false) : specified o p = false := by
  simp [specified, h]

/-- An individual's leases never take property out of the definition. -/
theorem individual_lease (p : Property) (h1 : energyClass p.cls = true) (h2 : p.cls ≠ "34")
    (h3 : p.usedInCanada = false) (h4 : p.committed = false) (h5 : p.fromExcludedTransferor = false)
    (h6 : p.replacesExcluded = false) : specified .individual p = true := by
  simp [specified, h1, h2, h3, h4, h5, h6, Owner.lessor]

end Canteen.ITA.SpecifiedEnergyProperty
