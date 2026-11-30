import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 118.1(4.1) to (5.2), and "total charitable gifts": gifts on death, and when a gift can be claimed

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118.1-4.1-5.2.txt`):

**118.1(4.1), (5)** Where an individual dies after 2015, a gift by will, a gift (5.2) deems made in respect of the
death, or a gift by the estate, is deemed made by the estate (and no one else), when the property is transferred to
the donee. **(5.1)** It is a graduated rate estate gift if made within 60 months after the death, and either (a) (5.2)
deems it made in respect of the death, or (b) its subject is property the estate acquired on the death (or a
substitute). **(5.2)** Money paid to a qualified donee as a consequence of the death, solely because it is the
beneficiary of (a) a life insurance policy on the individual's life (from the insurer, the donee not being a
policyholder or assignee), or (b) an RRSP, RRIF or TFSA of which the individual was the annuitant or holder, is a gift
in respect of the death.

**118.1(1) "total charitable gifts"** counts, for a particular year, gifts (c)(i) by an individual: (A) by the individual
or spouse in that year or the five preceding years, (B) by the individual in the year of death, for the preceding
year, or (C) by the estate, if (5.1) applies, for the year of death or the preceding year; and (ii) by a trust: (A) by
it in that year or the five preceding years, (B) by an estate, if (5.1) applies, for an earlier year in which it was
the graduated rate estate, or (C) after a 104(13.4)(a) year end on a beneficiary's death, by the filing-due date,
of property held at the death.

Years are numbered taxation years; whether the estate was a graduated rate estate in a year, the 60 months, and
the property's origin are facts. A gift is claimable once (the eligible amount "not otherwise included").
-/

namespace Canteen.ITA.GiftsOnDeath

inductive Maker where
  /-- By the individual (or spouse), while alive. -/
  | individual
  /-- By the individual's will, deemed by the estate. -/
  | will
  /-- (5.2): a designated beneficiary payment from life insurance, an RRSP, RRIF or TFSA. -/
  | designated
  /-- By the estate. -/
  | estate
  deriving Repr, DecidableEq, Inhabited

structure Gift where
  maker : Maker
  /-- The taxation year in which it is made (for (5), when the property is transferred to the donee). -/
  year : Nat
  /-- (5.1): within 60 months after the death. -/
  within60Months : Bool := true
  /-- (5.1)(b): the property was acquired by the estate on the death, or substituted for such property. -/
  fromDeath : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- (4.1), (5): deemed made by the estate. -/
def Gift.byEstate (g : Gift) : Bool := g.maker != .individual

/-- (5.1): a graduated rate estate gift. -/
def Gift.greGift (g : Gift) : Bool := g.byEstate && g.within60Months && (g.maker == .designated || g.fromDeath)

/-- "total charitable gifts" (c)(i): may the deceased individual claim it for year `y`? `death` is the year of death. -/
def Gift.individualMayClaim (g : Gift) (death y : Nat) : Bool :=
  if g.byEstate then g.greGift && (y == death || y + 1 == death)
  else (g.year ≤ y && y ≤ g.year + 5) || (g.year == death && y + 1 == death)

/-- (c)(ii): may the estate claim it for its year `y`, given the years in which it is a graduated rate estate? -/
def Gift.estateMayClaim (g : Gift) (y : Nat) (greYear : Nat → Bool) : Bool :=
  g.byEstate && ((g.year ≤ y && y ≤ g.year + 5) || (g.greGift && greYear y && y < g.year))

def explain (g : Gift) (death : Nat) : Finding :=
  ⟨g.greGift, [
    ⟨if g.byEstate then
        (if g.greGift then s!"Deemed made by the estate when transferred (year {g.year}): a graduated rate estate gift, claimable by the " ++
            s!"deceased in the year of death ({death}) or the year before, or by the estate in that year or an earlier one."
         else "Deemed made by the estate, but not a graduated rate estate gift: only the estate can claim it, in the year or the next five.")
      else s!"Made by the individual in {g.year}: claimable in that year or the next five" ++
        (if g.year == death then ", or the year before death." else "."),
      "ITA 118.1(1) \"total charitable gifts\"; 118.1(4.1) to (5.2)"⟩], []⟩

/-! ## Truths -/

/-- A gift by will made within 60 months, of property from the death, can be claimed in the year of death. -/
theorem will_in_death_year (g : Gift) (death : Nat) (h : g.maker = .will) (h60 : g.within60Months = true) (hf : g.fromDeath = true) :
    g.individualMayClaim death death = true := by
  simp [Gift.individualMayClaim, Gift.byEstate, Gift.greGift, h, h60, hf]

/-- (5.2): a designated RRSP or insurance payment to a charity is a graduated rate estate gift within 60 months. -/
theorem designated_gre (g : Gift) (h : g.maker = .designated) (h60 : g.within60Months = true) : g.greGift = true := by
  simp [Gift.greGift, Gift.byEstate, h, h60]

/-- After 60 months, the deceased can no longer claim an estate's gift. -/
theorem after_60_months (g : Gift) (death y : Nat) (h : g.byEstate = true) (h60 : g.within60Months = false) :
    g.individualMayClaim death y = false := by
  simp [Gift.individualMayClaim, Gift.greGift, h, h60]

/-- A living individual's gift is claimable for five years after the year, and not before it. -/
theorem not_before (g : Gift) (death y : Nat) (h : g.maker = .individual) (hy : y < g.year) (hd : g.year ≠ death) :
    g.individualMayClaim death y = false := by
  simp [Gift.individualMayClaim, Gift.byEstate, h]
  omega

end Canteen.ITA.GiftsOnDeath
