import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer

/-!
# Subsections 118.1(19) and (21) to (24): excepted gifts, and options granted to a qualified donee

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118.1-19-21-24.txt`):

**118.1(19)** A gift is an excepted gift (for (13)) if (a) the security is a share, (b) the donee is not a private
foundation, (c) the donor deals at arm's length with the donee (for a graduated rate estate, the individual did
immediately before death and the estate does, without 251(1)(b)), and (d) for a charitable organization or public
foundation, the donor deals at arm's length with each of its directors, trustees, officers and like officials.

**118.1(21)** Granting an option to a qualified donee is not itself a gift. **(22), (23)** Where the option is exercised,
and either 80% of the property's value then is at least the consideration for the property and the option together,
or the individual establishes an intention to give: (a) the proceeds are the property's value, and (b) the excess of
that value over that consideration is a charitable gift. **(24)** Where the donee disposes of the option otherwise,
the individual is deemed to dispose of a property with a cost equal to what the donee paid for the option, for the
lesser of the property's value and the (non-qualifying-security-free) consideration the donee received; the excess of
those proceeds over what the donee paid is a charitable gift.

Being at arm's length, and the intention in (22)(c)(ii), are facts or judgment calls. "Greater than or equal to" is
read as written.
-/

namespace Canteen.ITA.OptionsToDonees

/-! ## (19) -/

structure Excepted where
  share : Bool
  privateFoundation : Bool
  /-- (c): the donor (and, for a graduated rate estate, the deceased) at arm's length with the donee. -/
  armsLengthDonee : Bool
  /-- (d): for a charitable organization or public foundation, at arm's length with each official. -/
  armsLengthOfficials : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Excepted.holds (e : Excepted) : Bool := e.share && !e.privateFoundation && e.armsLengthDonee && e.armsLengthOfficials

/-! ## (22), (23): an option exercised -/

structure Exercised where
  /-- The property's value when the option is exercised. -/
  value : Cents
  /-- (22)(c)(i)(A), (B): what the donee paid for the property, and for the option. -/
  paidForProperty : Cents
  paidForOption : Cents := 0
  /-- (22)(c)(ii): the individual establishes an intention to give. -/
  intention : Answer := .fact false
  deriving Repr, DecidableEq, Inhabited

def Exercised.consideration (x : Exercised) : Cents := x.paidForProperty + x.paidForOption

/-- (22): 80% of the value at least covers the consideration, or the intention is established. -/
def Exercised.applies (x : Exercised) : Bool := 10 * x.consideration ≤ 8 * x.value || x.intention.value

/-- (23)(a): the proceeds (the value, where (23) applies; otherwise the consideration for the property). -/
def Exercised.proceeds (x : Exercised) : Cents := if x.applies then x.value else x.paidForProperty

/-- (23)(b): the charitable gift. -/
def Exercised.gift (x : Exercised) : Cents := if x.applies then x.value - x.consideration else 0

/-! ## (24): an option disposed of otherwise -/

structure Sold where
  /-- The property's value when the donee disposes of the option. -/
  value : Cents
  /-- (a)(i): what the donee paid for the option. -/
  paidForOption : Cents := 0
  /-- (a)(ii): the consideration (other than non-qualifying securities) the donee receives for it. -/
  received : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (24)(a)(ii): the individual's proceeds. -/
def Sold.proceeds (s : Sold) : Cents := min s.value s.received

/-- (24)(a): the individual's gain on the deemed property (cost: what the donee paid). -/
def Sold.gain (s : Sold) : Cents := s.proceeds - s.paidForOption

/-- (24)(b): the charitable gift. -/
def Sold.gift (s : Sold) : Cents := s.proceeds - s.paidForOption

def explain (x : Exercised) : Finding :=
  let c := formatCents
  ⟨x.gift > 0, [
    if x.applies then
      ⟨s!"The option is exercised on property worth {c x.value}, for {c x.consideration} in all: proceeds of {c x.value}, and a gift of " ++
        s!"{c x.gift}.", "ITA 118.1(22), (23)"⟩
    else ⟨s!"The consideration of {c x.consideration} is more than 80% of the value, and no intention to give is shown: no gift.", "ITA 118.1(22)"⟩],
    x.intention.judgments⟩

/-! ## Truths -/

/-- (23): the gift and the consideration add up to the value. -/
theorem exercised_split (x : Exercised) (h : x.applies = true) (hc : x.consideration ≤ x.value) :
    x.gift + x.consideration = x.value := by
  simp only [Exercised.gift, h, ite_true]; exact Nat.sub_add_cancel hc

/-- (22)(c)(i): at 80% or less of the value, the exercise is a gift. -/
theorem within_80 (x : Exercised) (h : 10 * x.consideration ≤ 8 * x.value) : x.applies = true := by
  simp [Exercised.applies, h]

/-- (24): the gift equals the gain on the deemed disposition, and never exceeds the property's value. -/
theorem sold_gift_le (s : Sold) : s.gift = s.gain ∧ s.gift ≤ s.value :=
  ⟨rfl, Nat.le_trans (Nat.sub_le _ _) (Nat.min_le_left _ _)⟩

/-- (19)(b): a gift to a private foundation is never excepted. -/
theorem private_foundation (e : Excepted) (h : e.privateFoundation = true) : e.holds = false := by simp [Excepted.holds, h]

end Canteen.ITA.OptionsToDonees
