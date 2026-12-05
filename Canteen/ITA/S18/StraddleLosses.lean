import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 18(17) to (23): straddle losses deferred

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18-17-23.txt`):

**18(17)** A position is one or more properties, obligations or liabilities, each a share, partnership or trust
interest, commodity, foreign currency, swap, forward, futures, option or similar agreement, a debt that is in a foreign
currency, a 7000(1)(d)-type obligation or convertible into such property, an obligation to return borrowed property of
those kinds, or an interest in any of them, reasonably held in connection with each other. An offsetting position is
one or more positions held by the holder or a connected (non-arm's length or affiliated) person, or both, that
eliminate (or would, if the holder held them) all or substantially all of the holder's risk of loss and opportunity for
gain on the position, held by a connected person for that purpose. A successor position is an offsetting position for
a second position that was itself an offsetting position for the initial position and was disposed of, entered into
within 30 days before or after that disposition. Unrecognized loss and profit are what a sale at fair market value
just before the time would produce.

**18(18)** (19) applies to a disposition of a position (not deemed by 70, 104(4), 128.1, 138(11.3) or 149(10)) by a
transferor that is not a financial institution, mutual fund corporation or mutual fund trust, of a position that was not
on capital account. **(19)** The loss deductible in a year is A + B − C: A the loss (after (15)) in the year of disposition,
otherwise nil; B the previous year's C; C the lesser of the loss and D − (E + F), D the unrecognized profit at the year end
on the position, its offsetting positions, successor positions and their offsetting positions; E the unrecognized
losses on them; F the losses of earlier-disposed positions in the chain not yet deducted (G − H).

**18(20)** (19) does not apply where (a) one side is the holder's own production (or debt of that business) and the other
hedges its price, currency or interest risk; (b) the transferor or a connected person keeps the offsetting position for
30 days after the disposition without materially reducing its risk by another position; or (c) none of the main
purposes of the series is to avoid, reduce or defer tax. **(21)** (a) An obligation not a property is held while it is one
and disposed of when settled; (b) part of a position is a position; (c) a highly negatively correlated position held
mainly to avoid tax is an offsetting position; (d) a retained part of a partly disposed position, with new positions
entered within 30 days that offset the second position, is a successor position, where the principal purpose is
avoiding tax. **(22), (23)** Where a connected person with a later year end disposes of a gain position in the
transferor's year, the part of its profit for its days after the transferor's year end (A × B/C) stays unrecognized
profit until the end of its year.

Positions, connections, risk elimination, correlations, purposes and the year-end values are given; F is given as a
total. A deduction that the formula would make negative is nil.
-/

namespace Canteen.ITA.StraddleLosses

/-- (17) "position" (a): the kinds of property, obligation or liability. -/
inductive Kind where
  | share | partnershipInterest | trustInterest | commodity | foreignCurrency | derivative
  /-- (vii): a debt in a foreign currency, of the 7000(1)(d) kind, or convertible. -/
  | qualifyingDebt
  /-- A debt of none of those kinds. -/
  | ordinaryDebt
  /-- (viii): an obligation to return borrowed property of those kinds. -/
  | returnObligation
  /-- (ix): an interest in any of those. -/
  | interest
  /-- Anything else (land, say). -/
  | other
  deriving Repr, DecidableEq

def Kind.counts : Kind → Bool
  | .ordinaryDebt | .other => false
  | _ => true

/-- (17): a position: every element of a counted kind. -/
def isPosition (ks : List Kind) : Bool := !ks.isEmpty && ks.all (·.counts)

/-- (17), (21)(c): an offsetting position. -/
structure Offset where
  /-- (b): eliminates all or substantially all the risk and opportunity (or would, if the holder held it). -/
  eliminatesRisk : Bool
  /-- Held by a connected person. -/
  connected : Bool := false
  /-- (c): if connected, held for that effect. -/
  forThatPurpose : Bool := true
  /-- (21)(c): highly negatively correlated, and held mainly to avoid tax. -/
  correlatedForTax : Bool := false
  deriving Repr, DecidableEq

def Offset.holds (o : Offset) : Bool :=
  (o.eliminatesRisk && (!o.connected || o.forThatPurpose)) || o.correlatedForTax

/-- (17) "successor position": entered within 30 days before or after the second position's disposition. -/
def successor (offsetsSecond secondOffsetInitial : Bool) (enteredOn secondDisposedOn : Nat) : Bool :=
  offsetsSecond && secondOffsetInitial && secondDisposedOn ≤ enteredOn + 30 && enteredOn ≤ secondDisposedOn + 30

/-- (18), (20): the disposition. -/
structure Disposition where
  deemed : Bool := false
  /-- A financial institution, mutual fund corporation or mutual fund trust. -/
  excludedTransferor : Bool := false
  capital : Bool := false
  /-- (20)(a): a hedge of the holder's own production or business debt. -/
  productionHedge : Bool := false
  /-- (20)(b): the offsetting position kept 30 days without materially reducing its risk. -/
  keptThirtyDays : Bool := false
  /-- (20)(c): none of the main purposes of the series is to avoid, reduce or defer tax. -/
  noTaxPurpose : Bool := false
  deriving Repr, DecidableEq

/-- (18), (20): whether (19) applies. -/
def Disposition.deferred (d : Disposition) : Bool :=
  !d.deemed && !d.excludedTransferor && !d.capital && !d.productionHedge && !d.keptThirtyDays && !d.noTaxPurpose

/-- (19): the figures at the end of a year. -/
structure YearEnd where
  /-- D: unrecognized profit on the position, offsetting and successor positions. -/
  d : Cents
  /-- E: unrecognized losses on them. -/
  e : Cents := 0
  /-- F: losses of earlier-disposed positions in the chain not yet deducted. -/
  f : Cents := 0
  deriving Repr, DecidableEq

/-- (19) C: the loss deferred at the end of a year. -/
def deferredAt (loss : Cents) (y : YearEnd) : Cents := min loss (y.d - (y.e + y.f))

/-- (19): the deductions for the year of disposition and each later year, given the year-end figures. -/
def schedule (loss : Cents) : List YearEnd → List Cents
  | [] => []
  | y :: ys =>
    let c0 := deferredAt loss y
    (loss - c0) :: (go c0 ys)
where
  go (prev : Cents) : List YearEnd → List Cents
    | [] => []
    | y :: ys => let c := deferredAt loss y; (prev - c) :: go c ys

/-- (22), (23): the part of a connected person's profit deemed still unrecognized: A × B / C. -/
def stillUnrecognized (profit daysAfter yearDays : Nat) : Cents :=
  if yearDays = 0 then 0 else profit * daysAfter / yearDays

/-- (19): the loss deferred never exceeds the loss. -/
theorem deferred_le (l : Cents) (y : YearEnd) : deferredAt l y ≤ l := Nat.min_le_left _ _

private theorem subAdd (a c : Nat) (h : c ≤ a) : a - c + c = a := by omega

/-- (19): in the year of disposition, the deduction and the amount deferred add up to the loss. -/
theorem first_year (l : Cents) (y : YearEnd) (ys : List YearEnd) :
    ∃ r, schedule l (y :: ys) = (l - deferredAt l y) :: r ∧ (l - deferredAt l y) + deferredAt l y = l :=
  ⟨_, rfl, subAdd l _ (deferred_le l y)⟩

/-- (19): with no unrecognized profit at the year end, the whole loss is deducted. -/
theorem no_profit (l : Cents) (y : YearEnd) (ys : List YearEnd) (h : y.d = 0) :
    (schedule l (y :: ys)).head? = some l := by
  simp [schedule, deferredAt, h]

/-- (20)(c): without a tax purpose, nothing is deferred. -/
theorem no_purpose (d : Disposition) (h : d.noTaxPurpose = true) : d.deferred = false := by
  simp [Disposition.deferred, h]

/-- (18)(c): capital property is outside the rule. -/
theorem capital_out (d : Disposition) (h : d.capital = true) : d.deferred = false := by
  simp [Disposition.deferred, h]

def explain (d : Disposition) (loss : Cents) (y : YearEnd) : Finding :=
  ⟨d.deferred && deferredAt loss y > 0,
    [⟨s!"Subject to deferral: {d.deferred}.", "ITA 18(18), (20)"⟩,
     ⟨s!"Unrecognized profit at year end, D: {y.d}; less E and F: {y.e + y.f}.", "ITA 18(19) D, E, F"⟩,
     ⟨s!"Deferred, C: {if d.deferred then deferredAt loss y else 0}.", "ITA 18(19) C"⟩,
     ⟨s!"Deductible this year: {if d.deferred then loss - deferredAt loss y else loss}.", "ITA 18(19)"⟩], []⟩

end Canteen.ITA.StraddleLosses
