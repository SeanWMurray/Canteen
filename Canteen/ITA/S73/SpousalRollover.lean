import Canteen.Core.StatuteSyntax
import Canteen.ITA.S69.NonArmsLength

/-!
# Subsections 73(1) to (1.02): the spousal rollover

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-73-1-1.01.txt` and `statute/ITA-73-1.02.txt`):

> (1) … where at any time any particular capital property of an individual (other than a trust)
> has been transferred in circumstances to which subsection (1.01) applies and both the individual
> and the transferee are resident in Canada at that time, unless the individual elects … that the
> provisions of this subsection not apply, the particular property is deemed (a) to have been
> disposed of at that time by the individual for proceeds equal to, (i) where the particular
> property is depreciable property of a prescribed class, [a proportion of the class's
> undepreciated capital cost], and (ii) in any other case, the adjusted cost base … ; and (b) to
> have been acquired at that time by the transferee for an amount equal to those proceeds.
>
> (1.01) Subject to subsection (1.02), property is transferred … in circumstances to which this
> subsection applies where it is transferred to (a) the individual's spouse or common-law partner;
> (b) a former spouse or common-law partner … in settlement of rights arising out of their marriage
> or common-law partnership; or (c) a trust created by the individual under which (i) [a spousal
> trust], (ii) [an alter ego trust], or (iii) [a joint spousal or common-law partner trust].
>
> (1.02) Subsection (1.01) applies to a transfer of property by an individual to a trust the terms of which satisfy the
> conditions in subparagraph (1.01)(c)(ii) or (iii) only where (a) the trust was created after 1999; (b) either (i) the
> individual had attained 65 years of age at the time the trust was created, or (ii) the transfer does not result in a
> change in beneficial ownership of the property and there is immediately after the transfer no absolute or contingent
> right of a person (other than the individual) or partnership as a beneficiary (determined with reference to subsection
> 104(1.1)) under the trust; and (c) in the case of a trust the terms of which satisfy the conditions in subparagraph
> (1.01)(c)(ii), the trust does not make an election under subparagraph 104(4)(a)(ii.1).

Where the rollover applies it displaces 69(1) ("except as expressly otherwise provided");
otherwise 69(1) governs, as when the individual elects out. The attribution rules that usually follow a transfer to a
spouse are in `Attribution` and `IncomeAttribution`.
-/

namespace Canteen.ITA.SpousalRollover

/-- Who the property is transferred to, for 73(1.01). -/
inductive Transferee where
  /-- (a) the individual's spouse or common-law partner -/
  | spouse
  /-- (b) a former spouse or common-law partner, in settlement of rights arising out of the relationship -/
  | formerSpouseInSettlement
  /-- (c)(i) a trust under which the spouse or common-law partner has all the income for life, and no one else the use of income or capital -/
  | spousalTrust
  /-- (c)(ii) a trust under which the individual has all the income for life, and no one else the use -/
  | alterEgoTrust
  /-- (c)(iii) a trust under which the individual and spouse or common-law partner together have all the income until the later death -/
  | jointTrust
  /-- Anyone else. -/
  | other
  deriving Repr, DecidableEq, Inhabited

/-- 73(1.02): an alter ego or joint trust. -/
structure TrustFacts where
  /-- (a): created after 1999. -/
  createdAfter1999 : Bool := true
  /-- (b)(i): the individual was 65 or older when the trust was created. -/
  age65AtCreation : Bool := true
  /-- (b)(ii): no change in beneficial ownership, and no one else (nor a partnership) a beneficiary (104(1.1)) right
  after the transfer. -/
  noChangeNoOtherBeneficiary : Bool := false
  /-- (c): for an alter ego trust, the trust elects under 104(4)(a)(ii.1). -/
  elected104_4_a_ii1 : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 73(1.02): an alter ego trust (`alterEgo`) or joint trust meets (a) to (c). -/
def TrustFacts.qualifies (t : TrustFacts) (alterEgo : Bool) : Bool :=
  t.createdAfter1999 && (t.age65AtCreation || t.noChangeNoOtherBeneficiary) && !(alterEgo && t.elected104_4_a_ii1)

def Transferee.in1_01 (t : TrustFacts := {}) : Transferee → Bool
  | .other => false
  | .alterEgoTrust => t.qualifies true
  | .jointTrust => t.qualifies false
  | _ => true

structure Facts where
  transfer : NonArmsLength.Transfer
  /-- The transferor is an individual, not a trust. -/
  individual : Bool := true
  /-- The property is capital property of the individual. -/
  capitalProperty : Bool := true
  transferee : Transferee
  /-- Both the individual and the transferee are resident in Canada at the time. -/
  bothResident : Bool := true
  /-- The individual elects, in the return for the year, that 73(1) not apply. -/
  electedOut : Bool := false
  adjustedCostBase : Cents
  /-- (a)(i): for depreciable property of a prescribed class, the proportion of the class's
  undepreciated capital cost that the property's fair market value is of the class's. -/
  prescribedClassShare : Option Cents := none
  /-- 73(1.02): for a transfer to an alter ego or joint trust. -/
  trust : TrustFacts := {}
  deriving Repr, DecidableEq, Inhabited

/-- Subsection 73(1). -/
statute rollover (f : Facts) named "subsection 73(1)" cites "ITA 73(1)"
  applies where
    | "capital property of an individual" (f.individual && f.capitalProperty)
        => "The property is capital property of an individual who is not a trust."
        else "The property is not capital property of an individual other than a trust."
    | "(1.01)" := (Rule.clause "(1.01)" "ITA 73(1.01)" (fun f : Facts => f.transferee.in1_01 f.trust)
        "It was transferred to the individual's spouse or common-law partner, a former one in settlement of rights arising out of the relationship, or a qualifying spousal, alter ego or joint trust."
        "It was not transferred to a spouse or common-law partner, a former one in settlement, or a qualifying trust.")
    | "resident" f.bothResident
        => "Both the individual and the transferee are resident in Canada at the time."
        else "The individual or the transferee is not resident in Canada at the time."
  except where
    | "election" f.electedOut
        => "The individual elects that subsection 73(1) not apply."
        else "The individual does not elect out of subsection 73(1)."

/-- 73(1)(a): the rollover amount, the adjusted cost base (or the prescribed class share). -/
def rolloverAmount (f : Facts) : Cents := f.prescribedClassShare.getD f.adjustedCostBase

/-- The transferor's proceeds: 73(1)(a) where it applies, otherwise 69(1). -/
def proceeds (f : Facts) : Cents :=
  if rollover.holds f then rolloverAmount f else NonArmsLength.sellerProceeds f.transfer

/-- The transferee's cost: 73(1)(b) where it applies, otherwise 69(1). -/
def transfereeCost (f : Facts) : Cents :=
  if rollover.holds f then rolloverAmount f else NonArmsLength.buyerCost f.transfer

/-- The transferor's disposition, for the capital gains computation. -/
def disposition (f : Facts) : CapitalGains.Disposition :=
  { description := f.transfer.description, proceeds := proceeds f, adjustedCostBase := f.adjustedCostBase }

/-! ## Truths about the rollover -/

/-- Where 73(1) applies to property other than prescribed depreciable property, the transferor
has no gain, and the transferee takes over the transferor's cost. -/
theorem no_gain_on_rollover (f : Facts) (h : rollover.holds f = true) (hd : f.prescribedClassShare = none) :
    (disposition f).gain = 0 ∧ transfereeCost f = f.adjustedCostBase := by
  simp [disposition, proceeds, transfereeCost, rolloverAmount, h, hd, CapitalGains.Disposition.gain,
    CapitalGains.Disposition.excess, CapitalGains.Disposition.reserveLimit]

/-- Electing out leaves the transfer to 69(1). -/
theorem elect_out (f : Facts) (h : f.electedOut = true) :
    proceeds f = NonArmsLength.sellerProceeds f.transfer ∧ transfereeCost f = NonArmsLength.buyerCost f.transfer := by
  simp [proceeds, transfereeCost, rollover, h]

/-- 73(1.02): a spouse, a former spouse in settlement, and a spousal trust are not affected. -/
theorem spouse_unaffected (t : TrustFacts) : Transferee.spouse.in1_01 t = true ∧ Transferee.spousalTrust.in1_01 t = true :=
  ⟨rfl, rfl⟩

/-- 73(1.02)(a): an alter ego or joint trust created before 2000 never qualifies. -/
theorem old_trust (t : TrustFacts) (h : t.createdAfter1999 = false) :
    Transferee.alterEgoTrust.in1_01 t = false ∧ Transferee.jointTrust.in1_01 t = false := by
  simp [Transferee.in1_01, TrustFacts.qualifies, h]

/-- 73(1.02)(c): an alter ego trust that elects under 104(4)(a)(ii.1) never qualifies. -/
theorem elected_out (t : TrustFacts) (h : t.elected104_4_a_ii1 = true) : Transferee.alterEgoTrust.in1_01 t = false := by
  simp [Transferee.in1_01, TrustFacts.qualifies, h]

end Canteen.ITA.SpousalRollover
