import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S13.LeasingPropertyCca

/-!
# Exempt property and the other specified leasing property rules, and property that cannot be leased under a 16.1
# election: Regulations 1100(1.13) to (1.2) and 8200

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-1100-1.13-1.2-8200.txt`):

**1100(1.13)(a)** Exempt property is (i) general purpose office furniture or equipment in Class 8 (with mobile office
equipment) or general purpose data processing equipment in Class 10(f), and (i.1) such equipment in Class 45, 50 or 52,
except a piece costing more than $1,000,000 (the co-owners' costs added); (ii) furniture, appliances, television and
radio receivers, telephones, furnaces, water heaters and similar property designed for residential use; (iii) a motor
vehicle for carrying at most nine people on highways, or a van or pick-up truck; (iv) a highway freight truck or tractor
and (v) its trailer; (vi) a building in Class 1, 3, 6, 20, 31 or 32 with its components, except one leased primarily to
a lessee exempt under 149, using it in a business whose income is exempt, or a Canadian government or public authority,
that owned it before the lease began (other than in a period ending within a year after the later of its completion and
the lessee's acquisition); (vii) vessel mooring space; and (viii) Class 35 property. **(a.1)** It is not exempt if
leased property worth more than $1,000,000 when the lease was entered into goes to a lessee exempt under 149, using it
in an exempt business, a Canadian government, or a non-resident (unless using it primarily in a business in Canada that
is not treaty-protected), and **(a.2)** leases split to stay under $1,000,000 are deemed above it. **(b)** A lease is
for more than a year when the lessee and non-arm's length persons have already leased the property for more than a year,
or the lessor knew or ought to have known they would. **(c)** Leases split to keep the tangible non-exempt property at
or under $25,000 are deemed above it.

**(1.14)** A leasing corporation under (16) may elect, for the year and later years, that property leased in them is not
exempt and every lease is over $25,000. **(1.15)** A taxpayer that acquires, from an arm's length person, property
subject to a lease with more than a year to run is deemed to enter into a lease of more than a year then; **(1.16)** one
that acquires specified leasing property from a non-arm's length person or on an amalgamation continues that person.
**(1.17)** A replacement property provided for the rest of a lease at the same rent takes the original's lease time,
term, notional loan and (1.1)(a)(ii) amount, and the payments for the original; the original ceases to be leased.
**(1.18)** Rent not received because the property broke down during the lease is deemed received. **(1.19)** An addition
or alteration to specified leasing property that raises the rent is deemed leased then, for more than a year, at the
original lease's prescribed rate, without the $25,000 test, for the excess rent. **(1.2)** A bona fide renegotiation
that changes the rent (other than for (1.19)) ends the lease and begins a new one, and the earlier period no longer
counts under (1.13)(b).

**8200** For 16.1(1), prescribed property is (a) exempt property, other than a highway truck or tractor with a gross
vehicle weight rating of at least 11,778 kg, its trailer, or a railway car, leased on or before February 2, 1990; (b)
property under a lease whose tangible non-exempt property was worth at most $25,000 when it was entered into; and (c)
intangible property.

The property's kind, class, cost and value, the lessee's status and the facts behind each anti-avoidance rule are given.
-/

namespace Canteen.ITA.ExemptLeasingProperty

open Canteen

def oneMillion : Cents := 1000000_00
def threshold : Cents := 25000_00

/-- What the property is, for 1100(1.13)(a). -/
inductive Kind where
  /-- (i), (i.1): general purpose office furniture or equipment (Class 8) or data processing equipment (Class 10(f),
  45, 50 or 52). -/
  | officeOrComputer
  /-- (ii): designed for residential use. -/
  | residential
  /-- (iii): a passenger vehicle for at most nine, a van or a pick-up. -/
  | passengerVehicle
  /-- (iv), (v), and for 8200(a)(i), (ii) whether it is heavy (at least 11,778 kg) or hauled by such a truck. -/
  | freightTruck (heavy : Bool)
  | freightTrailer (heavy : Bool)
  /-- (vi): a building in Class 1, 3, 6, 20, 31 or 32; `saleLeaseback` when leased primarily to an exempt person,
  exempt business or public authority that owned it before the lease (outside the one-year window). -/
  | building (saleLeaseback : Bool)
  | mooringSpace
  /-- (viii): Class 35 (railway cars). -/
  | railwayCar
  | other
  deriving Repr, DecidableEq, Inhabited

structure Item where
  kind : Kind
  tangible : Bool := true
  /-- (i), (i.1): its capital cost, the co-owners' costs added. -/
  capitalCost : Cents := 0
  /-- Fair market value when the lease was entered into. -/
  value : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (a): exempt by its kind. -/
def Item.exemptKind (i : Item) : Bool :=
  match i.kind with
  | .officeOrComputer => decide (i.capitalCost ≤ oneMillion)
  | .building saleLeaseback => !saleLeaseback
  | .other => false
  | _ => true

/-- The lessee, for (a.1). -/
structure Lessee where
  exempt149 : Bool := false
  exemptBusiness : Bool := false
  government : Bool := false
  nonResident : Bool := false
  /-- A non-resident using it primarily in a business in Canada that is not treaty-protected. -/
  canadianTaxableBusiness : Bool := false
  armsLength : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Lessee.taxIndifferent (l : Lessee) : Bool :=
  l.exempt149 || l.exemptBusiness || l.government || (l.nonResident && !l.canadianTaxableBusiness)

structure Lease where
  items : List Item
  lessee : Lessee := {}
  entered : Date
  termMonths : Nat
  /-- (1.13)(b)(i): months the lessee and non-arm's length persons had already leased it (since any (1.2)
  renegotiation); (ii): the lessor knew or ought to have known they would lease it for more than a year. -/
  priorMonths : Nat := 0
  knewLonger : Bool := false
  /-- (1.15): acquired from an arm's length person with more than a year left on the lease. -/
  acquiredWithLongTerm : Bool := false
  /-- (a.2), (c): leases split to stay under $1,000,000 or at or under $25,000. -/
  splitUnderMillion : Bool := false
  splitUnderThreshold : Bool := false
  /-- (1.14): the lessor's leasing-corporation election covers the year. -/
  electionCovers : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Lease.value (l : Lease) : Cents := (l.items.map (·.value)).sum

/-- (a.1), (a.2): the lease takes exempt property out of (a). -/
def Lease.overMillion (l : Lease) : Bool :=
  (decide (oneMillion < l.value) || l.splitUnderMillion) && l.lessee.taxIndifferent

/-- (a), (a.1), (1.14): whether an item under the lease is exempt property. -/
def Lease.exempt (l : Lease) (i : Item) : Bool := !l.electionCovers && i.exemptKind && !l.overMillion

/-- (1.11)(c): the tangible property that is not exempt. -/
def Lease.nonExemptTangible (l : Lease) : Cents :=
  ((l.items.filter (fun i => i.tangible && !l.exempt i)).map (·.value)).sum

/-- (1.13)(c), (1.14): above $25,000. -/
def Lease.overThreshold (l : Lease) : Bool :=
  l.electionCovers || l.splitUnderThreshold || decide (threshold < l.nonExemptTangible)

/-- (1.13)(b), (1.15): for more than a year. -/
def Lease.longTerm (l : Lease) : Bool :=
  decide (12 < l.termMonths) || decide (12 < l.priorMonths) || l.knewLonger || l.acquiredWithLongTerm

/-- (1.11) through `LeasingPropertyCca.specified`, for each item. -/
def Lease.specified (l : Lease) (i : Item) : Bool :=
  LeasingPropertyCca.specified true l.lessee.armsLength (if l.longTerm then 13 else l.termMonths)
    (if l.overThreshold then threshold + 1 else 0) (l.exempt i)

/-! ## Continuity, replacements, breakdowns, additions and renegotiations, (1.16) to (1.2) -/

/-- (1.16): the acquirer continues the transferor. -/
def continues (nonArmsLength amalgamation wasSpecified : Bool) : Bool := (nonArmsLength || amalgamation) && wasSpecified

/-- The notional loan of 1100(1.1) as it stands for a property. -/
structure Notional where
  leased : Date
  termMonths : Nat
  loan : Cents
  /-- (1.1)(a)(ii): the amount determined for it. -/
  amount : Cents
  rateBp : Nat
  payments : List Cents
  deriving Repr, DecidableEq, Inhabited

/-- (1.17): a replacement at the same rent takes over the original's notional loan, terms and payments. -/
def replacement (original : Notional) (sameRent : Bool) : Option Notional := if sameRent then some original else none

/-- (1.18): rent lost to a breakdown is deemed received, period by period. -/
def withBreakdowns (received lost : List Cents) : List Cents := List.zipWith (· + ·) received lost

/-- (1.19): an addition that raises the rent: a separate lease from then, at the original rate, for the excess rent. -/
def addition (original : Notional) (at_ : Date) (value : Cents) (rentBefore rentAfter : Cents) : Option Notional :=
  if rentBefore < rentAfter then
    some { leased := at_, termMonths := 13, loan := value, amount := 0, rateBp := original.rateBp,
           payments := [rentAfter - rentBefore] }
  else none

/-- (1.2): a renegotiation that changes the rent: a new lease from then, the earlier months no longer counted. -/
def Lease.renegotiated (l : Lease) (at_ : Date) (termMonths : Nat) : Lease :=
  { l with entered := at_, termMonths := termMonths, priorMonths := 0, acquiredWithLongTerm := false }

/-! ## Prescribed property for 16.1, Regulation 8200 -/

def feb2_1990 : Date := ⟨1990, 2, 2⟩

/-- 8200(a): exempt property, other than heavy freight equipment and railway cars leased on or before February 2,
1990. -/
def Lease.grandfathered (l : Lease) (i : Item) : Bool :=
  decide (l.entered.toDays ≤ feb2_1990.toDays) &&
    match i.kind with
    | .freightTruck true | .freightTrailer true | .railwayCar => true
    | _ => false

def Lease.prescribed16_1 (l : Lease) (i : Item) : Bool :=
  (l.exempt i && !l.grandfathered i) || decide (l.nonExemptTangible ≤ threshold) || !i.tangible

/-! ## Truths -/

theorem other_never_exempt (l : Lease) (i : Item) (h : i.kind = .other) : l.exempt i = false := by
  simp [Lease.exempt, Item.exemptKind, h]

theorem election_not_exempt (l : Lease) (i : Item) (h : l.electionCovers = true) : l.exempt i = false := by
  simp [Lease.exempt, h]

theorem intangible_prescribed (l : Lease) (i : Item) (h : i.tangible = false) : l.prescribed16_1 i = true := by
  simp [Lease.prescribed16_1, h]

theorem exempt_not_specified (l : Lease) (i : Item) (h : l.exempt i = true) : l.specified i = false := by
  simp [Lease.specified, LeasingPropertyCca.specified, h]

def explain (l : Lease) (i : Item) : Finding :=
  ⟨l.specified i,
    [⟨s!"Exempt property: {l.exempt i}; tangible non-exempt property under the lease " ++
      s!"{formatCents l.nonExemptTangible}; more than a year: {l.longTerm}; specified leasing property: " ++
      s!"{l.specified i}.", "ITR 1100(1.11), (1.13)"⟩], []⟩

end Canteen.ITA.ExemptLeasingProperty
