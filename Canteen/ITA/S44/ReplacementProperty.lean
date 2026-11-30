import Canteen.Core.StatuteSyntax
import Canteen.ITA.S38.CapitalGains

/-!
# Subsection 44(1): replacement property

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-44-1.txt`):

> (1) Where at any time in a taxation year (the "initial year") an amount has become receivable by a
> taxpayer as proceeds of disposition of a capital property that is not a share of the capital
> stock of a corporation (the taxpayer's "former property") that is either (a) property the proceeds
> of disposition of which are described in paragraph (b), (c) or (d) of the definition proceeds of
> disposition [compensation for property unlawfully taken, destroyed, or expropriated] …, or (b) a
> property that was, immediately before the disposition, a former business property of the
> taxpayer, and the taxpayer has (c) if the former property is described in paragraph (a), before
> the later of the end of the second taxation year following the initial year and 24 months after
> the end of the initial year, and (d) in any other case, before the later of the end of the first
> taxation year following the initial year and 12 months after the end of the initial year,
> acquired a capital property that is a replacement property for the taxpayer's former property …,
> notwithstanding subsection 40(1), if the taxpayer so elects …, (e) the gain for [the initial year]
> … shall be deemed to be the amount, if any, by which … the lesser of (A) the amount, if any, by
> which the proceeds of disposition of the former property exceed [its adjusted cost base and
> outlays] and (B) the amount, if any, by which the proceeds of disposition of the former property
> exceed the total of the cost … of the taxpayer's replacement property and any outlays and expenses
> …, exceeds (iii) [a reserve] …; and (f) the cost … of the taxpayer's replacement property … shall
> be deemed to be (i) [its cost] … minus (ii) the amount, if any, by which the amount determined
> under clause 44(1)(e)(i)(A) exceeds the amount determined under clause 44(1)(e)(i)(B).

Taxation years are numbered; the deadlines in (c) and (d) are read as the end of the second (or
first) taxation year after the initial year, which for a calendar-year taxpayer is also 24 (or 12)
months after its end. Whether the property is a replacement property (44(5)), whether its proceeds
are of the kinds in (a), whether it was a former business property (248(1)), and the election, are
facts. For depreciable property, (e)(i)(A)(I) uses the lesser of proceeds and cost, which gives the
same excess. **(e)(ii), (iii)** The gain for the initial year is that gain, and for each later year the reserve
claimed the year before, less a reserve claimed for the year, at most the lesser of (C) a reasonable reserve for
proceeds payable after the year and (D) 1/5 of the gain times 4 less the preceding years ending after the
disposition; **44(1.1)** 1/10 and 9 for real property transferred to a child under 73(3), (3.1). The reasonable
reserve is given. **44(7)** No reserve where (a) the taxpayer was non-resident or exempt at the end of the year or
in the next, (b) the buyer was a corporation the taxpayer controlled, controlled by those controlling the taxpayer,
or (for a corporate taxpayer) controlling it, or (c) a partnership in which the taxpayer is a majority-interest
partner (verbatim in `statute/ITA-13-4-44-2-6.txt`). 13(4), 44(2), (4) to (6) are in `ReplacementDepreciable`.
-/

namespace Canteen.ITA.ReplacementProperty

/-- Why the former property was disposed of. -/
inductive Kind where
  /-- (a): stolen, destroyed, expropriated, or the like: two years to replace it. -/
  | involuntary
  /-- (b): a former business property sold: one year to replace it. -/
  | formerBusinessProperty
  /-- Neither. -/
  | other
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- The former property, e.g. `"the warehouse"`. -/
  description : String
  kind : Kind
  /-- The former property is a share of the capital stock of a corporation. -/
  share : Bool := false
  /-- The taxation year the proceeds became receivable. -/
  initialYear : Nat
  /-- The taxation year the replacement property was acquired, if one was. -/
  replacedInYear : Option Nat
  /-- The property acquired is a replacement property (44(5)), not disposed of before the former property. -/
  isReplacement : Bool := true
  /-- The taxpayer elects in the return for the year of the replacement. -/
  elected : Bool := true
  proceeds : Cents
  adjustedCostBase : Cents
  outlaysAndExpenses : Cents := 0
  /-- The replacement property's cost (or capital cost) otherwise determined. -/
  replacementCost : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (c), (d): replaced in time. -/
def inTime (f : Facts) : Bool :=
  match f.replacedInYear with
  | none => false
  | some y => match f.kind with
    | .involuntary => y ≤ f.initialYear + 2
    | .formerBusinessProperty => y ≤ f.initialYear + 1
    | .other => false

/-- Subsection 44(1). -/
statute applies (f : Facts) named "subsection 44(1)" cites "ITA 44(1)"
  applies where
    | "former property" (f.kind != .other && !f.share)
        => "The former property is capital property (not a share) whose proceeds are compensation for its loss, destruction or expropriation, or a former business property."
        else "The former property is a share, or neither property whose proceeds are compensation for its loss, destruction or expropriation nor a former business property."
    | "(c), (d)" (f.isReplacement && inTime f)
        => "A replacement property was acquired in time (by the end of the second taxation year after the initial year for (a), the first for (b))."
        else "No replacement property was acquired in time."
    | "election" f.elected
        => "The taxpayer elects under subsection 44(1)."
        else "The taxpayer does not elect under subsection 44(1)."

/-- (e)(i)(A): the gain otherwise. -/
def gainA (f : Facts) : Cents := f.proceeds - (f.adjustedCostBase + f.outlaysAndExpenses)

/-- (e)(i)(B): the proceeds not reinvested. -/
def gainB (f : Facts) : Cents := f.proceeds - (f.replacementCost + f.outlaysAndExpenses)

/-- (e)(i): the initial year's gain (before any reserve). -/
def gain (f : Facts) : Cents := if applies.holds f then min (gainA f) (gainB f) else gainA f

/-- The gain deferred: (f)(ii). -/
def deferred (f : Facts) : Cents := if applies.holds f then gainA f - gainB f else 0

/-- (f): the replacement property's cost, less the deferred gain. -/
def replacementCostAfter (f : Facts) : Cents := f.replacementCost - deferred f

/-- The disposition of the former property, for the capital gains computation: the gain as 44(1)(e)
deems it, expressed as proceeds over cost. -/
def disposition (f : Facts) : CapitalGains.Disposition :=
  { description := f.description, proceeds := f.proceeds - deferred f, adjustedCostBase := f.adjustedCostBase,
    outlaysAndExpenses := f.outlaysAndExpenses }

def explain (f : Facts) : Finding :=
  let e := applies.explain f
  let c := formatCents
  if !applies.holds f then e else
  ⟨true, e.steps ++ [
    ⟨s!"The gain otherwise would be {c (gainA f)}; the proceeds exceed the replacement property's cost of " ++
      s!"{c f.replacementCost} (and outlays) by {c (gainB f)}. The gain is the lesser, {c (gain f)}.", "ITA 44(1)(e)(i)"⟩,
    ⟨s!"The {c (deferred f)} deferred reduces the replacement property's cost to {c (replacementCostAfter f)}.", "ITA 44(1)(f)"⟩],
    e.reliesOn⟩

/-- Subsection 44(1), as a rule, with its consequences. -/
def rule : Rule Facts where
  name := "subsection 44(1)"
  citation := "ITA 44(1)"
  holds := applies.holds
  explain := explain
  sound := fun f => by unfold explain; split <;> simp_all

/-! ## (e)(ii), (iii): the reserve, with 44(1.1) -/

structure Reserve where
  /-- (e)(i): the gain for the initial year, before the reserve. -/
  initialGain : Cents
  /-- (C): a reasonable reserve for the proceeds payable after the year. -/
  reasonable : Cents
  /-- The amount claimed. -/
  claimed : Cents
  /-- (D): the preceding taxation years ending after the disposition. -/
  yearsAfter : Nat
  /-- 44(1.1): real property transferred to a child under 73(3), (3.1): tenths over 9 years instead of fifths over 4. -/
  toChild : Bool := false
  /-- 44(7)(a): non-resident or exempt at the end of the year or in the next. -/
  nonResidentOrExempt : Bool := false
  /-- 44(7)(b), (c): sold to a controlled or controlling corporation, or a partnership in which the taxpayer is a
  majority-interest partner. -/
  relatedBuyer : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (D): the cap by years. -/
def Reserve.yearsCap (r : Reserve) : Cents :=
  if r.toChild then r.initialGain * (9 - r.yearsAfter) / 10 else r.initialGain * (4 - r.yearsAfter) / 5

/-- (iii): the reserve deducted. -/
def Reserve.allowed (r : Reserve) : Cents :=
  if r.nonResidentOrExempt || r.relatedBuyer then 0 else min r.claimed (min r.reasonable r.yearsCap)

/-- (e): the gain for the year, given the reserve claimed the year before (none in the initial year). -/
def Reserve.yearGain (r : Reserve) (prior : Option Cents) : Cents := prior.getD r.initialGain - r.allowed

/-! ## Truths about replacement property -/

private theorem min_add_sub (a b : Nat) : min a b + (a - b) = a := by omega

/-- **Deferred, not forgiven.** The gain recognized and the gain deferred add up to the gain otherwise. -/
theorem gain_add_deferred (f : Facts) : gain f + deferred f = gainA f := by
  unfold gain deferred; split
  · exact min_add_sub _ _
  · rfl

/-- Reinvesting all the proceeds (the replacement costs at least the proceeds less outlays) defers the whole gain. -/
theorem fully_reinvested (f : Facts) (h : applies.holds f = true) (hr : f.proceeds ≤ f.replacementCost + f.outlaysAndExpenses) :
    gain f = 0 := by
  have : gainB f = 0 := Nat.sub_eq_zero_of_le hr
  simp [gain, h, this]

/-- A share is never former property. -/
theorem not_a_share (f : Facts) (h : f.share = true) : applies.holds f = false := by
  simp [applies, h]

/-- (D): from the fifth year after (the tenth, for a child), no reserve. -/
theorem reserve_ends (r : Reserve) (h : r.toChild = false) (hy : 4 ≤ r.yearsAfter) : r.allowed = 0 := by
  have : 4 - r.yearsAfter = 0 := Nat.sub_eq_zero_of_le hy
  unfold Reserve.allowed; split
  · rfl
  · simp [Reserve.yearsCap, h, this]

/-- (iii): never more than claimed. -/
theorem reserve_le (r : Reserve) : r.allowed ≤ r.claimed := by
  unfold Reserve.allowed; split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

/-- 44(7)(b), (c): no reserve on a sale to a controlled corporation or a majority-owned partnership. -/
theorem related_no_reserve (r : Reserve) (h : r.relatedBuyer = true) : r.allowed = 0 := by simp [Reserve.allowed, h]

end Canteen.ITA.ReplacementProperty
