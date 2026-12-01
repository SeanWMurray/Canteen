import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 118.1(13) to (16): gifts of non-qualifying securities, and loanbacks

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118.1-13-18.txt`):

**118.1(18)** A non-qualifying security of an individual is, immediately after the gift, (a) an unlisted obligation of
the individual (or estate) or a non-arm's length person (not a bank deposit), (b) an unlisted share of a corporation
not at arm's length with the individual, and (c) a beneficial interest in a trust in the same position.

**118.1(13)** A gift of a non-qualifying security (other than an excepted gift) is (a) deemed not made, except for the
118.1(6) designation; (b) if within 60 months it ceases to be a non-qualifying security, the donee not having disposed of
it, a gift is made then of the lesser of its value then and its value when given; (c) otherwise, if the donee disposes
of it within 60 months, a gift is made then of the lesser of the consideration (other than non-qualifying securities)
and its value when given; (d) the designation may then be made for the later year. **(14)** A share exchanged under 51,
85.1, 86 or 87 is the same share. **(15)** A gift deemed made after the donor's death is made in the year of death.

**118.1(16)** Where, within 60 months after a gift, the donee holds a non-qualifying security of the donor acquired after
60 months before the gift, or the donor (or a non-arm's length person) uses the donee's property (not in its
charitable activities) under an agreement made or changed after then, the gift's value is reduced by what the donee
paid for the security and by the property's value.

Times are months after the gift. Whether a security is non-qualifying is a fact; whether the gift is an excepted gift is given (computed by
`OptionsToDonees.Excepted.holds`, 118.1(19)). (13.1) to (13.3) (third-party accommodations) are not
encoded.
-/

namespace Canteen.ITA.NonQualifyingSecurities

structure Gift where
  /-- The security's value when given. -/
  value : Cents
  /-- (18): a non-qualifying security of the donor when given. -/
  nonQualifying : Bool := true
  /-- (13): an excepted gift. -/
  excepted : Bool := false
  /-- (b): it ceases to be a non-qualifying security, months after the gift, and its value then. -/
  ceases : Option (Nat × Cents) := none
  /-- (c): the donee disposes of it, months after the gift, for consideration other than non-qualifying securities. -/
  disposed : Option (Nat × Cents) := none
  /-- (15): the donor died; a gift deemed made after the death is made in the year of death. -/
  deathMonth : Option Nat := none
  deriving Repr, DecidableEq, Inhabited

/-- (13)(b), (c): the release, in months after the gift, and the value then (before the cap). -/
def Gift.release (g : Gift) : Option (Nat × Cents) :=
  let fromDisposal : Option (Nat × Cents) := match g.disposed with
    | some (d, c) => if d ≤ 60 then some (d, c) else none
    | none => none
  let disposedBy (m : Nat) : Bool := match g.disposed with | some (d, _) => decide (d ≤ m) | none => false
  match g.ceases with
  | some (m, v) => if m ≤ 60 && !disposedBy m then some (m, v) else fromDisposal
  | none => fromDisposal

/-- (13)(b), (c): the gift deemed made, and when: capped at the value when given. -/
def Gift.deemedGift (g : Gift) : Option (Nat × Cents) :=
  if !g.nonQualifying || g.excepted then some (0, g.value)
  else g.release.map fun (m, v) => (m, min v g.value)

/-- (15): the month for the gift, capped at the month of death. -/
def Gift.effectiveMonth (g : Gift) : Option Nat :=
  g.deemedGift.map fun (m, _) => match g.deathMonth with | some d => min m d | none => m

/-- The amount of the gift (nil if never made). -/
def Gift.amount (g : Gift) : Cents := match g.deemedGift with | some (_, v) => v | none => 0

/-! ## (16): loanbacks -/

structure Loanback where
  value : Cents
  /-- (c)(i): what the donee paid for non-qualifying securities of the donor it holds within 60 months. -/
  securitiesPaid : Cents := 0
  /-- (c)(ii): the value of the donee's property the donor (or a non-arm's length person) uses outside its charitable activities. -/
  propertyUsed : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Loanback.giftValue (l : Loanback) : Cents := l.value - (l.securitiesPaid + l.propertyUsed)

def explain (g : Gift) : Finding :=
  let c := formatCents
  ⟨g.amount > 0, [
    match g.deemedGift with
    | some (0, v) => ⟨s!"Not a non-qualifying security, or an excepted gift: a gift of {c v} now.", "ITA 118.1(13)"⟩
    | some (m, v) => ⟨s!"A gift of a non-qualifying security, deemed not made until {m} months later, then of {c v}.", "ITA 118.1(13)(b), (c)"⟩
    | none => ⟨"A gift of a non-qualifying security that neither ceased to be one nor was sold within 60 months: never made.", "ITA 118.1(13)(a)"⟩],
    []⟩

/-! ## Truths -/

/-- Never more than the security's value when given. -/
theorem deemed_le (g : Gift) (m : Nat) (v : Cents) (h : g.deemedGift = some (m, v)) : v ≤ g.value := by
  unfold Gift.deemedGift at h
  split at h
  · cases h; exact Nat.le_refl _
  · cases hr : g.release with
    | none => simp [hr] at h
    | some q =>
      simp only [hr, Option.map_some, Option.some.injEq, Prod.mk.injEq] at h
      rw [← h.2]; exact Nat.min_le_right _ _

theorem amount_le (g : Gift) : g.amount ≤ g.value := by
  unfold Gift.amount
  cases h : g.deemedGift with
  | none => exact Nat.zero_le _
  | some p => exact deemed_le g p.1 p.2 h

/-- (13)(a): a non-qualifying security, not excepted, never released within 60 months: no gift. -/
theorem never_made (g : Gift) (h : g.nonQualifying = true) (he : g.excepted = false) (hc : g.ceases = none) (hd : g.disposed = none) :
    g.amount = 0 := by
  simp [Gift.amount, Gift.deemedGift, Gift.release, h, he, hc, hd]

/-- (16): a loanback never increases the gift. -/
theorem loanback_le (l : Loanback) : l.giftValue ≤ l.value := Nat.sub_le _ _

end Canteen.ITA.NonQualifyingSecurities
