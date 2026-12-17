import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer
import Canteen.Core.Date
import Canteen.ITA.S118_1.OptionsToDonees
import Canteen.ITA.S118_1.ReturnedProperty

/-!
# Subsections 110.1(2), (4), (5), (7) and (10) to (18): the rest of a corporation's gifts

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-110.1-2-4-5-7-10-18.txt`):

**110.1(2)** A gift counts for the 110.1(1) deduction only if it is evidenced by filing (a) a receipt with the prescribed
information, (b) for a gift of cultural property under (1)(c), the certificate under 33(1) of the *Cultural Property
Export and Import Act*, and (c) for an ecological gift under (1)(d), both certificates that paragraph refers to.

**110.1(4)** A corporation that is a member of a partnership at the end of the partnership's fiscal period is deemed to
have made, in its taxation year in which that fiscal period ends, its share of the eligible amount of each gift the
partnership made (as if the partnership were a person).

**110.1(5)** For an ecological gift under (1)(d) (for 69(1)(b)(ii), this section and 207.31), the gift's fair market
value and the proceeds are deemed to be the amount the Minister of the Environment determines to be (a) for land, its
fair market value, and (b) for a covenant, easement or servitude, the greater of its fair market value otherwise
determined and the reduction in the land's value caused by the gift.

**110.1(7)** A corporation that 118.1(13) would deem to make a gift after it ceased to exist (a gift of its own
non-qualifying security, which becomes a gift when the donee disposes of it) is deemed to have made it in its last
taxation year, unless it was a predecessor in an 87(1) amalgamation or a subsidiary wound up under 88(1). Interest is
computed as if (7) did not apply.

**110.1(10)** Granting an option to a qualified donee gives no amount under (1)(a) to (d), subject to (12) and (13).
**(11), (12)** Where the option is exercised and either 80% of the property's value then is at least the consideration
for the property and the option, or the corporation establishes an intention to give, the proceeds are the property's
value and the excess over that consideration is added to the (1)(a) total for that year. **(13)** Where the donee
disposes of the option otherwise, the corporation disposes of a property with a cost equal to what the donee paid for
the option, for the lesser of the property's value and the consideration (other than non-qualifying securities) the
donee received; the excess of those proceeds over what the donee paid is added to the (1)(a) total. These are the
individual's rules in 118.1(21) to (24), and use their mechanics (`OptionsToDonees`).

**110.1(14), (15)** Where a donee that issued a receipt to a corporation later transfers to it the original property
(other than as reasonable consideration or remuneration) or property that is compensation for or a substitute for it,
(a) the corporation is deemed not to have disposed of the original property or made a gift, (b) identical property is
deemed to be the original, and (c) otherwise the original is deemed disposed of when the other property is returned,
for the greater of the returned property's value and the original's value when given, and the gift is cut to the
excess of the original's value over the returned property's. **(16)** The transferor files an information return within
90 days where the returned property is worth more than $50, and **(17)** the Minister may reassess anyone to the extent
the reassessment relates to the transfer. These are the individual's rules in 118.1(25) to (27) (`ReturnedProperty`).

**110.1(18)** A gift of cash (or by cheque, credit card, money order or electronic payment) made before March 2025 and
after the end of a taxation year that ended after November 14, 2024 and before 2025 (the donation year) is deemed made
in the donation year, not in 2025, where it would be deductible had it been made immediately before the end of that
year and the corporation deducts it for that year.

The certificates, the receipt, the partnership's gifts and the corporation's share, the Minister of the Environment's
determinations, the intention to give and whether the transferred property is compensation or a substitute are facts
or judgment calls. Reassessment ((17)) is administrative, and is recorded only as available.
-/

namespace Canteen.ITA.CorporateGiftRules

open Canteen

/-! ## (2): proof of a gift -/

inductive Kind where
  /-- (1)(a): a gift to a qualified donee. -/
  | charitable
  /-- (1)(c): certified cultural property to a designated institution. -/
  | cultural
  /-- (1)(d): certified ecologically sensitive land, or a covenant, easement or servitude on it. -/
  | ecological
  deriving Repr, DecidableEq, Inhabited

structure Evidence where
  kind : Kind
  /-- (a): a receipt with the prescribed information, filed. -/
  receipt : Bool
  /-- (b): the 33(1) certificate under the Cultural Property Export and Import Act. -/
  culturalCertificate : Bool := false
  /-- (c): both certificates referred to in (1)(d). -/
  ecologicalCertificates : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (2): the gift is evidenced, so its eligible amount counts. -/
def Evidence.evidenced (e : Evidence) : Bool :=
  e.receipt && match e.kind with
    | .charitable => true
    | .cultural => e.culturalCertificate
    | .ecological => e.ecologicalCertificates

/-- (2): the eligible amount that counts for 110.1(1). -/
def counted (e : Evidence) (eligible : Cents) : Cents := if e.evidenced then eligible else 0

/-! ## (4): gifts made by a partnership -/

structure PartnershipGift where
  /-- The eligible amount of the gift, as if the partnership were a person. -/
  eligible : Cents
  /-- The corporation's share, as a fraction `num / den`. -/
  shareNum : Nat
  shareDen : Nat
  /-- The corporation is a member at the end of the partnership's fiscal period. -/
  memberAtEnd : Bool := true
  /-- The calendar year of the corporation's taxation year in which that fiscal period ends. -/
  yearEnding : Nat
  deriving Repr, DecidableEq, Inhabited

/-- (4): the eligible amount of the gift the corporation is deemed to make (rounded down). -/
def PartnershipGift.share (p : PartnershipGift) : Cents :=
  if p.memberAtEnd && p.shareDen != 0 then p.eligible * p.shareNum / p.shareDen else 0

/-! ## (5): ecological gifts -/

inductive Ecological where
  /-- (a): land, at the fair market value the Minister of the Environment determines. -/
  | land (determined : Cents)
  /-- (b): a covenant, easement or servitude: the greater of its value otherwise determined and the reduction in the
  land's value, as the Minister determines. -/
  | covenant (fairMarketValue : Cents) (landReduction : Cents)
  deriving Repr, DecidableEq, Inhabited

/-- (5): the deemed fair market value and proceeds of the gift. -/
def Ecological.value : Ecological → Cents
  | .land v => v
  | .covenant v r => max v r

/-! ## (7): a corporation that has ceased to exist -/

structure Ceased where
  /-- The calendar year in which 118.1(13) would deem the gift made (after the corporation ceased to exist). -/
  deemedYear : Nat
  /-- The corporation's last taxation year. -/
  lastYear : Nat
  /-- A predecessor in an 87(1) amalgamation, or a subsidiary wound up under 88(1). -/
  amalgamatedOrWoundUp : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (7): the year in which the gift counts. -/
def Ceased.year (c : Ceased) : Nat := if c.amalgamatedOrWoundUp then c.deemedYear else c.lastYear

/-! ## (10) to (13): options -/

/-- (10): granting the option itself gives nothing under (1)(a) to (d). -/
def grantAmount : Cents := 0

/-- (12)(b): the amount added to the (1)(a) total when the option is exercised. -/
def exercisedAmount (x : OptionsToDonees.Exercised) : Cents := x.gift

/-- (12)(a): the corporation's proceeds of the property (its value, where (12) applies). -/
def exercisedProceeds (x : OptionsToDonees.Exercised) : Cents := x.proceeds

/-- (13)(b): the amount added to the (1)(a) total when the donee disposes of the option otherwise. -/
def soldAmount (s : OptionsToDonees.Sold) : Cents := s.gift

/-! ## (14) to (17): returned property -/

/-- (15)(a), (c)(ii): the gift that survives a return. -/
def returnedGift (f : ReturnedProperty.Facts) : Cents := ReturnedProperty.gift f

/-- (15)(c)(i): the corporation's proceeds for the original property (none where it came back itself). -/
def returnedProceeds (f : ReturnedProperty.Facts) : Option Cents := ReturnedProperty.proceeds f

/-- (16): the transferor files an information return (the returned property is worth more than $50). -/
def informationReturn (f : ReturnedProperty.Facts) : Bool := ReturnedProperty.informationReturn f

/-! ## (18): gifts early in 2025 -/

inductive Form where
  | cash | cheque | creditCard | moneyOrder | electronic
  | other
  deriving Repr, DecidableEq, Inhabited

structure Extension where
  /-- The end of the taxation year before the gift. -/
  yearEnd : Date
  /-- When the gift was made. -/
  made : Date
  form : Form
  /-- (a): it would be deductible for that year had it been made immediately before its end. -/
  wouldBeDeductible : Bool
  /-- (b): the corporation deducts it for that year. -/
  deducted : Bool
  deriving Repr, DecidableEq, Inhabited

/-- (18): the gift is deemed made in the donation year (the year ending on `yearEnd`). -/
def Extension.applies (e : Extension) : Bool :=
  Date.before ⟨2024, 11, 14⟩ e.yearEnd && Date.before e.yearEnd ⟨2025, 1, 1⟩ &&
  Date.before e.yearEnd e.made && Date.before e.made ⟨2025, 3, 1⟩ &&
  e.form != .other && e.wouldBeDeductible && e.deducted

/-- (18): the calendar year in which the gift is treated as made. -/
def Extension.year (e : Extension) : Nat := if e.applies then e.yearEnd.year else e.made.year

def explain (e : Evidence) (eligible : Cents) : Finding :=
  let c := formatCents
  ⟨counted e eligible > 0, [
    if e.evidenced then
      ⟨s!"The gift is evidenced by a filed receipt (and any certificate its kind needs): {c eligible} counts.", "ITA 110.1(2)"⟩
    else
      ⟨s!"The gift is not evidenced by a filed receipt and the certificates its kind needs: the {c eligible} does not count.",
        "ITA 110.1(2)"⟩], []⟩

/-! ## Truths -/

/-- (2): without a filed receipt, nothing counts. -/
theorem no_receipt (e : Evidence) (x : Cents) (h : e.receipt = false) : counted e x = 0 := by
  simp [counted, Evidence.evidenced, h]

/-- (2)(c): an ecological gift needs its certificates as well as a receipt. -/
theorem ecological_needs_certificates (e : Evidence) (x : Cents) (hk : e.kind = .ecological)
    (h : e.ecologicalCertificates = false) : counted e x = 0 := by
  simp [counted, Evidence.evidenced, hk, h]

/-- (4): a corporation's share never exceeds the partnership's gift, where its share is at most the whole. -/
theorem partnership_share_le (p : PartnershipGift) (h : p.shareNum ≤ p.shareDen) : p.share ≤ p.eligible := by
  unfold PartnershipGift.share
  split
  · next hc =>
    have hd : 0 < p.shareDen := by simp at hc; omega
    exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm]; exact Nat.mul_le_mul_right _ h)
  · exact Nat.zero_le _

/-- (5)(b): a covenant is never valued below the reduction in the land's value. -/
theorem covenant_ge (v r : Cents) : r ≤ (Ecological.covenant v r).value := Nat.le_max_right _ _

/-- (7): an amalgamated or wound-up predecessor keeps the year 118.1(13) gives. -/
theorem amalgamated_keeps (c : Ceased) (h : c.amalgamatedOrWoundUp = true) : c.year = c.deemedYear := by
  simp [Ceased.year, h]

/-- (12): where the option is exercised and the rule applies, the amount added and the consideration make up the
property's value. -/
theorem exercised_split (x : OptionsToDonees.Exercised) (h : x.applies = true) (hc : x.consideration ≤ x.value) :
    exercisedAmount x + x.consideration = x.value :=
  OptionsToDonees.exercised_split x h hc

/-- (13): the amount added never exceeds the property's value. -/
theorem sold_le (s : OptionsToDonees.Sold) : soldAmount s ≤ s.value := (OptionsToDonees.sold_gift_le s).2

/-- (15)(a): the original property itself returned: no gift and no disposition. -/
theorem same_returned (f : ReturnedProperty.Facts) (h : f.returned = .same) :
    returnedGift f = 0 ∧ returnedProceeds f = none :=
  ReturnedProperty.same_returned f h

/-- (18): a gift in another form stays in the year it was made. -/
theorem other_form (e : Extension) (h : e.form = .other) : e.year = e.made.year := by
  simp [Extension.year, Extension.applies, h]

end Canteen.ITA.CorporateGiftRules
