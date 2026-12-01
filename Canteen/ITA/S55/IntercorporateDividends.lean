import Canteen.Core.StatuteSyntax
import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Date

/-!
# Subsection 112(1) and subsection 55(2): intercorporate dividends, and when they are gains

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-112-1-55-2.txt`, and all of section 55 in `statute/ITA-55.txt`):

**112(1)** A corporation that receives a taxable dividend from (a) a taxable Canadian corporation,
or (b) a corporation resident in Canada (other than a non-resident-owned investment corporation or
one exempt from tax) and controlled by it, may deduct an amount equal to the dividend in computing
its taxable income.

**55(2.1)** Subsection (2) applies to a taxable dividend received by a corporation resident in
Canada (the dividend recipient) as part of a transaction, event or series if (a) the recipient is
entitled to a 112(1) deduction for it; (b) (i) one of the purposes of the dividend (or, for an
84(3) dividend, one of its results) is to effect a significant reduction in the capital gain that,
but for the dividend, would have been realized on a disposition of any share at fair market value
immediately before the dividend, or (ii) [for a dividend on a share held as capital property, not
on a redemption] one of its purposes is to effect a significant reduction in the fair market
value of any share or a significant increase in the cost of property; and (c) the dividend
exceeds the income earned or realized by any corporation after 1971 and before the safe-income
determination time that could reasonably be considered to contribute to the capital gain on the
share ("safe income").

**55(2)** The dividend is then deemed (a) not to be a dividend received by the recipient, (b) if
received on a redemption, acquisition or cancellation to which 84(2) or (3) applies, to be
proceeds of disposition of the share, and (c) otherwise, to be a gain from the disposition of a
capital property; other than the portion subject to Part IV tax that is not refunded as a consequence
of a dividend paid as part of the series. A dividend is caught only if the recipient may deduct it under 112(1) or another provision.

**55(2.2)** For (2), (2.1), (2.3) and (2.4), the amount of a stock dividend is the greater of the
paid-up capital increase and the fair market value of the shares issued. **(2.3)** Where it applies, a
stock dividend is a separate dividend to the extent of safe income, and that separate dividend reduces
safe income. **(2.4)** It applies where the shares issued are worth more than the paid-up capital increase,
and (2) would apply if (2.1) were read without (c). **(2.5)** For (2.1)(b)(ii)(A), the share's value
immediately before the dividend is increased by any excess of the dividend's value over the share's.

**55(3.01)(f) to (h)**: certain events are ignored for 55(3)(a): (f) an increase in interest from shares
issued solely for money and redeemed before the dividend; (g) a related-group reorganization; (h) a wind-up or amalgamation
of a wholly-owned subsidiary. **55(4)** Where one of the main purposes of transactions was to make persons related (or one
corporation control another) so that (2) would not apply, they are deemed not. **55(1)
"safe-income determination time"**: the earlier of immediately after the earliest (3)(a) event resulting
from the series, and immediately before the earliest dividend in it.

**55(3)(a)** Subsection (2) does not apply to a dividend on a redemption, acquisition or
cancellation to which 84(2) or (3) applies if, as part of the series, there was not (i) a
disposition of property (other than money on a dividend or paid-up capital reduction, or property
for at least fair market value) to an unrelated person, (ii) a significant increase in an unrelated
person's total direct interest in any corporation, (iii) a disposition to an unrelated person of
shares of the dividend payer (or property more than 10% of whose value derives from its shares or
debt), (iv) after the dividend, such a disposition of the recipient's shares (or such property),
or (v) a significant increase in unrelated persons' direct interests in the dividend payer.
**55(3)(b)**: nor to a dividend on a qualifying butterfly reorganization.

**55(5)(f)** The dividend is split into two separate dividends: the lesser of it and safe income,
and the rest.

The purposes in (2.1)(b) are judgment calls (or facts), each kept separately. Each of the events in
55(3)(a)(i) to (v) is given as a fact, with "unrelated person" (55(3.01)(a)) decided by the caller, and
with the (3.01)(f) to (h) exemption that reaches it, if any. Safe income (computed by `SafeIncome`), and the Part IV tax not
refunded, are given. After 55(5)(f), (2) is read as applying to the excess dividend, and the Part IV
tax as reducing it. "Significant" and "reasonably" stay with the caller. 112(2) to (2.9) are in
`DividendDeductionDenial`. Not encoded: 138(6), and 55(3.01)(b) to (e) (relationships as facts). Whether 55(3)(b) applies is a fact here, decided
by `Butterfly`; safe income is computed by `SafeIncome`.
-/

namespace Canteen.ITA.IntercorporateDividends

/-- The payer, for 112(1). -/
inductive Payer where
  /-- (a): a taxable Canadian corporation. -/
  | taxableCanadian
  /-- (b): a corporation resident in Canada, controlled by the recipient (not a NRO or exempt). -/
  | residentControlled
  /-- Anyone else, for example a non-resident corporation. -/
  | other
  deriving Repr, DecidableEq, Inhabited

/-- The events in 55(3)(a)(i) to (v), any of which (involving an unrelated person) takes a
redemption dividend out of the related-party exception. -/
inductive UnrelatedEvent where
  | dispositionOfProperty
  | increaseInInterest
  | dispositionOfPayerShares
  | dispositionOfRecipientShares
  | increaseInPayerInterest
  deriving Repr, DecidableEq, Inhabited

/-- 55(3.01)(f) to (h): the deeming rules that take an event out of 55(3)(a). -/
inductive Exemption where
  /-- (f): an increase in interest from shares issued solely for money and redeemed before the dividend. -/
  | issuedForMoneyAndRedeemed
  /-- (g): a disposition or increase before the dividend, by a disposition of shares to or acquisition of shares
  of a corporation that, with its controller and controlled corporations, owned all the shares of the recipient
  and payer, the payer being related to the recipient before and throughout. -/
  | relatedGroupReorganization
  /-- (h): a winding-up of a subsidiary wholly-owned corporation under 88(1), or an 87(11) amalgamation. -/
  | whollyOwnedWindUpOrAmalgamation
  deriving Repr, DecidableEq, Inhabited

/-- Whether the exemption can reach the event: (f) only increases in direct interest (3)(a)(ii); (g)
dispositions and increases ((i), (ii)); (h) increases in direct interest ((ii), (v)). -/
def Exemption.reaches : Exemption → UnrelatedEvent → Bool
  | .issuedForMoneyAndRedeemed, .increaseInInterest => true
  | .relatedGroupReorganization, .dispositionOfProperty => true
  | .relatedGroupReorganization, .increaseInInterest => true
  | .whollyOwnedWindUpOrAmalgamation, .increaseInInterest => true
  | .whollyOwnedWindUpOrAmalgamation, .increaseInPayerInterest => true
  | _, _ => false

/-- An event of the series, with the date it occurred and any 55(3.01) exemption claimed for it. -/
structure Event where
  kind : UnrelatedEvent
  date : Date := ⟨2025, 1, 1⟩
  exemption : Option Exemption := none
  deriving Repr, DecidableEq, Inhabited

/-- The event counts for 55(3)(a), unless an exemption that reaches it applies. -/
def Event.counts (e : Event) : Bool := match e.exemption with
  | some x => !x.reaches e.kind
  | none => true

/-- 55(2.2): a stock dividend, for 55: the greater of the paid-up capital increase and the value of the shares. -/
structure StockDividend where
  pucIncrease : Cents
  fairMarketValue : Cents
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- The dividend, e.g. `"the dividend on the redemption of Opco's preferred shares"`. -/
  description : String
  amount : Cents
  /-- The dividend recipient is a corporation resident in Canada. -/
  recipientResident : Bool := true
  payer : Payer := .taxableCanadian
  /-- Received on a redemption, acquisition or cancellation of a share to which 84(2) or (3) applies. -/
  onRedemption : Bool := false
  /-- (2.1)(b)(i): one of the purposes (for an 84(3) dividend, one of the results) is a significant
  reduction in the capital gain on a share. -/
  reducesGain : Answer
  /-- (2.1)(b)(ii): on a share held as capital property, one of the purposes is a significant
  reduction in a share's value or a significant increase in the cost of property (both together). -/
  reducesValueOrIncreasesCost : Answer := .fact false
  /-- (2.1)(b)(ii)(A) and (B) separately: a significant reduction in the value of a share (judged with
  (2.5)), or a significant increase in the total cost amounts of the recipient's properties. -/
  reducesValue : Answer := .fact false
  increasesCost : Answer := .fact false
  /-- (2.5): the share's value immediately before and after the dividend, and the dividend's value, if known. -/
  valueBefore : Option Cents := none
  valueAfter : Option Cents := none
  /-- (2.1)(a): entitled to a deduction under 112(2) or 138(6), if not 112(1). -/
  otherDeduction : Bool := false
  /-- 55(2): the portion of the dividend 55(2) would apply to (the separate dividend over safe income, 55(5)(f)(ii))
  that is subject to Part IV tax not refunded on a dividend in the series. -/
  partIVUnrefunded : Cents := 0
  /-- 55(2.2) to (2.4): a stock dividend. -/
  stock : Option StockDividend := none
  /-- 55(3)(a) events with their dates and 55(3.01) exemptions (with `unrelatedEvents`, which have none). -/
  events : List Event := []
  /-- 55(4): one of the main purposes of a transaction was to make persons related or give control, so that
  55(2) would not apply: they are deemed not related. Usually a judgment call. -/
  arrangedRelationship : Answer := .fact false
  /-- (2.1)(c), 55(5)(f): the safe income contributing to the gain on the share. -/
  safeIncome : Cents
  /-- 55(3)(a): the events in the series, each involving an unrelated person. -/
  unrelatedEvents : List UnrelatedEvent := []
  /-- 55(3)(b): a qualifying butterfly reorganization (`Butterfly.qualifies`). -/
  butterfly : Bool := false
  deriving Repr, Inhabited

/-- (2.1)(a): a deduction under 112(1) (from a taxable Canadian corporation or a controlled resident one),
112(2) or 138(6), but for 55(2). -/
def deductible (f : Facts) : Bool := f.payer != .other || f.otherDeduction

/-- (2.1)(b): (i), or for a dividend on a share held as capital property other than a redemption, (ii)(A) or (B). -/
def purposeTest (f : Facts) : Bool :=
  f.reducesGain.value || (!f.onRedemption && (f.reducesValueOrIncreasesCost.value || f.reducesValue.value || f.increasesCost.value))

def purposeJudgments (f : Facts) : List String :=
  mergeIds f.reducesGain.judgments
    (if f.onRedemption then [] else mergeIds f.reducesValueOrIncreasesCost.judgments (mergeIds f.reducesValue.judgments f.increasesCost.judgments))

/-- 55(2.5): the reduction in the share's value, with its value before deemed increased by any excess of the
dividend over that value. -/
def valueReduction (f : Facts) : Option Cents := do
  let b ← f.valueBefore
  let a ← f.valueAfter
  some ((b + (f.amount - b)) - a)

/-- 55(2.2): the amount of the dividend for 55 (a stock dividend at the greater of the paid-up capital
increase and the shares' value). -/
def amount55 (f : Facts) : Cents := match f.stock with
  | some s => max s.pucIncrease s.fairMarketValue
  | none => f.amount

/-- 55(2.4): (2.3) applies to a stock dividend worth more than its paid-up capital increase, if 55(2) would
apply but for (2.1)(c). -/
def stockRule (f : Facts) : Bool := match f.stock with
  | some s => s.pucIncrease < s.fairMarketValue
  | none => false

/-- 55(5)(f)(ii), or 55(2.3) for a stock dividend: the portion over safe income, a separate dividend. -/
def excessPortion (f : Facts) : Cents := amount55 f - f.safeIncome

/-- 55(2.3)(b): the safe income left after a stock dividend (2.3) applies to. -/
def safeIncomeAfter (f : Facts) : Cents := if stockRule f then f.safeIncome - min (amount55 f) f.safeIncome else f.safeIncome

/-- The 55(3)(a) events that count. -/
def countedEvents (f : Facts) : List UnrelatedEvent := f.unrelatedEvents ++ (f.events.filter (·.counts)).map (·.kind)

/-- 55(3)(a): a redemption dividend in a series with no event involving an unrelated person (55(4) takes it away). -/
def relatedPartyException (f : Facts) : Bool := f.onRedemption && (countedEvents f).isEmpty && !f.arrangedRelationship.value

/-- Subsection 55(2), with (2.1), (3) and (5)(f), for the portion of the dividend over safe income. -/
statute subsection55_2 (f : Facts) named "subsection 55(2)" cites "ITA 55(2)"
  applies where
    | "(2.1) recipient" f.recipientResident
        => "The dividend recipient is a corporation resident in Canada."
        else "The dividend recipient is not a corporation resident in Canada."
    | "(2.1)(a)" := (Rule.clause "(2.1)(a)" "ITA 55(2.1)(a)" deductible
        "The recipient is entitled to deduct the dividend under subsection 112(1)."
        "The recipient is not entitled to deduct the dividend under subsection 112(1).")
    | "(2.1)(b)" := (Rule.clause "(2.1)(b)" "ITA 55(2.1)(b)" purposeTest
        "One of the purposes (or, for an 84(3) dividend, one of the results) of the dividend is a significant reduction in the capital gain on a share, or in a share's value or an increase in cost."
        "None of the purposes (or results) of the dividend is a significant reduction in a capital gain or a share's value, or an increase in cost."
        purposeJudgments)
    | "(2.1)(c), (5)(f)" := (Rule.clause "(2.1)(c), (5)(f)" "ITA 55(2.1)(c); 55(5)(f)" (fun f : Facts => 0 < excessPortion f)
        "The dividend exceeds the safe income that could reasonably be considered to contribute to the capital gain on the share; the excess is a separate dividend."
        "The dividend does not exceed the safe income contributing to the capital gain on the share.")
  except where
    | "(3)(a)" := (Rule.clause "(3)(a)" "ITA 55(3)(a)" relatedPartyException
        "The dividend is on a redemption, and no disposition to or increase in interest of an unrelated person in 55(3)(a)(i) to (v) is part of the series."
        "The dividend is not on a redemption in a series free of the dispositions and increases in interest in 55(3)(a)(i) to (v).")
    | "(3)(b)" := (Rule.clause "(3)(b)" "ITA 55(3)(b)" (fun f : Facts => f.butterfly)
        "The dividend is received on a qualifying butterfly reorganization."
        "The dividend is not received on a butterfly reorganization.")

/-- The amount 55(2) recharacterizes: the excess over safe income, but not the portion subject to unrefunded
Part IV tax. -/
def caught (f : Facts) : Cents := if subsection55_2.holds f then excessPortion f - f.partIVUnrefunded else 0

/-- 55(1) "safe-income determination time": the earlier of immediately after the earliest 55(3)(a)(i) to (v)
event resulting from the series and immediately before the earliest dividend in it. Returns the date and
whether it is immediately after an event (true) or immediately before a dividend (false). -/
def safeIncomeDeterminationTime (eventDates : List Date) (firstDividend : Date) : Date × Bool :=
  match eventDates.foldl (fun acc d => match acc with | none => some d | some e => if d.before e then some d else some e) none with
  | some e => if e.before firstDividend then (e, true) else (firstDividend, false)
  | none => (firstDividend, false)

/-- 55(2)(b): added to the proceeds of disposition of the redeemed share. -/
def proceedsAddition (f : Facts) : Cents := if f.onRedemption then caught f else 0

/-- 55(2)(c): a gain from the disposition of a capital property. -/
def gain (f : Facts) : Cents := if f.onRedemption then 0 else caught f

/-- 112(1): the deduction, on what remains a dividend. -/
def deduction (f : Facts) : Cents := if deductible f then f.amount - caught f else 0

def explain (f : Facts) : Finding :=
  let e := subsection55_2.explain f
  let c := formatCents
  let tail : List Step :=
    if subsection55_2.holds f then
      [⟨s!"So {c (caught f)}, the excess over safe income of {c f.safeIncome}, is deemed not to be a dividend, but " ++
          (if f.onRedemption then "proceeds of disposition of the redeemed share." else "a gain from the disposition of a capital property."),
          if f.onRedemption then "ITA 55(2)(a), (b)" else "ITA 55(2)(a), (c)"⟩,
       ⟨s!"The recipient deducts the remaining {c (deduction f)} under subsection 112(1).", "ITA 112(1)"⟩]
    else if deductible f then
      [⟨s!"So the whole dividend of {c f.amount} remains a dividend, deductible under subsection 112(1).", "ITA 112(1)"⟩]
    else []
  ⟨subsection55_2.holds f, e.steps ++ tail, e.reliesOn⟩

/-- Subsection 55(2), as a rule, with its consequences. -/
def rule : Rule Facts where
  name := "subsection 55(2)"
  citation := "ITA 55(2)"
  holds := subsection55_2.holds
  explain := explain
  sound := fun _ => rfl

/-! ## Truths about 55(2) -/

/-- A dividend within safe income is never recharacterized, and is fully deductible. -/
theorem within_safe_income (f : Facts) (h : amount55 f ≤ f.safeIncome) (hd : deductible f = true) :
    caught f = 0 ∧ deduction f = f.amount := by
  have : excessPortion f = 0 := Nat.sub_eq_zero_of_le h
  simp [caught, deduction, hd, this]

/-- The recharacterized amount never exceeds the excess over safe income. -/
theorem caught_le_excess (f : Facts) : caught f ≤ amount55 f - f.safeIncome := by
  unfold caught excessPortion; split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

/-- **55(3)(a).** A redemption dividend in a series involving no unrelated person is never caught. -/
theorem related_redemption (f : Facts) (hr : f.onRedemption = true) (he : f.unrelatedEvents = []) (he' : f.events = [])
    (ha : f.arrangedRelationship.value = false) : caught f = 0 := by
  simp [caught, subsection55_2, relatedPartyException, countedEvents, hr, he, he', ha]

/-- 55(2): where unrefunded Part IV tax covers the whole excess over safe income, nothing is recharacterized. -/
theorem part_iv_kept (f : Facts) (h : excessPortion f ≤ f.partIVUnrefunded) : caught f = 0 := by
  unfold caught; split
  · exact Nat.sub_eq_zero_of_le h
  · rfl

/-- An exemption that reaches its event takes it out of 55(3)(a). -/
theorem exempt_event (e : Event) (x : Exemption) (h : e.exemption = some x) (hr : x.reaches e.kind = true) : e.counts = false := by
  simp [Event.counts, h, hr]

/-- Nothing is lost: what 55(2) takes out of the deduction becomes proceeds or a gain. -/
theorem conserved (f : Facts) (hd : deductible f = true) (h : caught f ≤ f.amount) :
    deduction f + proceedsAddition f + gain f = f.amount := by
  unfold deduction proceedsAddition gain
  simp only [hd, ite_true]
  split <;> simp [Nat.sub_add_cancel h]

end Canteen.ITA.IntercorporateDividends
