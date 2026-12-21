import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S146.RrspOtherRules

/-!
# RRIFs: registration, the fund trust's tax, security, amendments and transfers (146.3(2) to (4), (6.4), (7), (9) to
(12), (14.1), (14.2), (15))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-146.3-registration.txt`):

**146.3(2)** The Minister registers a retirement income fund only if (a) the carrier makes only permitted payments; (b)
payments cannot be assigned; (c) a depositary carrier has no right of offset and the property cannot be pledged; (d) on
death the property is distributed unless the spouse or common-law partner becomes the annuitant; (e) the carrier
transfers property to another RRIF of the annuitant on direction, (e.1) and (e.2) retaining enough to pay the year's
minimum amount; (f) it accepts property only from the annuitant's RRSPs and RRIFs, 60(l)(v) amounts, a spouse's or
former spouse's plans on a breakdown, DPSPs, RPPs, specified pension plans, PRPPs, ALDA refunds and FHSAs; and (h) the
regulations are met. **(3)** The fund trust pays no Part I tax, except on all its taxable income if it has borrowed and
not repaid, or holds a gift (other than a transfer from the annuitant's RRSP or RRIF), and otherwise on business income
not from qualified investments; **(3.1)** and on all its income for years after the year following the last annuitant's
death. **(4)** If the trust sells for less than fair market value or buys for more, twice the difference is the
annuitant's income. **(6.4)** The (6.3) post-death deduction is denied, unless waived, if the trust held a
non-qualified investment after the death or the last payment was late. **(7)** Pledging trust property as security puts
its fair market value in the annuitant's income; **(10)** when the loan ends, that amount less the trust's net loss on
the security is deductible. **(9)** The trust pays tax on income and full gains from non-qualified investments. **(11),
(12)** An amendment or substitution (including a loan on the security of a right under the fund) that disqualifies the
fund puts its fair market value in the annuitant's income. **(14.1)** The annuitant may transfer directly to a PRPP
account, a money purchase provision of an RPP of which the annuitant was a member or of a specified pension plan, or an
ALDA; **(14.2)** such transfers, and those under (2)(e) and (14), are neither included nor deducted. **(15)** Interest
credited to a deposit fund is not received merely because it is credited while the annuitant lives.

The fund's terms, the trust's borrowing, gifts, businesses and investments, the minimum amount and values are given.
-/

namespace Canteen.ITA.RrifRules

open Canteen

/-- (2)(f): where property comes from. -/
inductive Source where
  | ownRrsp | ownRrif | section60lv | spouseOnBreakdown | dpsp | rppMember | rppTransfer | specifiedPensionPlan
  | prpp | aldaRefund | fhsa | other
  deriving Repr, DecidableEq

def acceptable : Source → Bool
  | .other => false
  | _ => true

structure Terms where
  onlyPermittedPayments : Bool
  nonAssignable : Bool
  noOffsetOrPledge : Bool
  distributesOnDeath : Bool
  transfersOnDirection : Bool
  retainsMinimum : Bool
  sources : List Source
  meetsRegulations : Bool
  deriving Repr, DecidableEq

def conditions (t : Terms) : List (Bool × String) :=
  [(t.onlyPermittedPayments, "ITA 146.3(2)(a)"), (t.nonAssignable, "ITA 146.3(2)(b)"),
   (t.noOffsetOrPledge, "ITA 146.3(2)(c)"), (t.distributesOnDeath, "ITA 146.3(2)(d)"),
   (t.transfersOnDirection, "ITA 146.3(2)(e)"), (t.retainsMinimum, "ITA 146.3(2)(e.1), (e.2)"),
   (t.sources.all acceptable, "ITA 146.3(2)(f)"), (t.meetsRegulations, "ITA 146.3(2)(h)")]

def registrable (t : Terms) : Bool := (conditions t).all Prod.fst

/-- (2)(e.1), (e.2): what must stay in the fund on a transfer: the rest of the year's minimum, up to all the
property. -/
def retainOnTransfer (minimum receivedSoFar fmv : Cents) : Cents := min (minimum - receivedSoFar) fmv

/-- The fund trust's year. -/
structure TrustYear where
  taxableIncome : Cents
  borrowed : Bool
  /-- Holds a gift (or property substituted for it) other than a transfer from the annuitant's RRSP or RRIF. -/
  holdsGift : Bool
  businessIncome : Cents
  businessFromQualified : Cents
  yearsAfterDeath : Option Nat
  nonQualifiedIncome : Cents
  deriving Repr, DecidableEq

/-- (3), (3.1), (9): the trust's taxable amount. -/
def trustTaxable (y : TrustYear) : Cents :=
  let afterDeath := match y.yearsAfterDeath with
    | some n => decide (2 ≤ n)
    | none => false
  if y.borrowed || y.holdsGift || afterDeath then y.taxableIncome
  else (y.businessIncome - y.businessFromQualified) + y.nonQualifiedIncome

/-- (4): twice the difference from fair market value. -/
def offMarketInclusion (fmv consideration : Cents) (trustSells : Bool) : Cents :=
  2 * RrspOtherRules.offMarketInclusion fmv consideration trustSells

/-- (7): the inclusion when trust property is pledged. -/
def pledgeInclusion (fmvWhenPledged : Cents) : Cents := fmvWhenPledged

/-- (10): the deduction when the loan ends. -/
def loanEndDeduction (included netLoss : Cents) : Cents := included - netLoss

/-- (11), (12): the inclusion when the fund is amended or a new fund substituted. -/
def amendmentInclusion (amended : Terms) (fmv : Cents) : Cents := if registrable amended then 0 else fmv

/-- (6.4): whether the (6.3) post-death deduction is available. -/
def postDeathAllowed (nqiAfterDeath lateLastPayment waived : Bool) : Bool :=
  waived || !(nqiAfterDeath || lateLastPayment)

/-- (14.1): where a direct transfer may go. -/
inductive Destination where
  | prppAccount | rppMoneyPurchase (wasMember : Bool) | specifiedPensionPlan | alda | other
  deriving Repr, DecidableEq

def qualifyingTransfer : Destination → Bool
  | .prppAccount => true
  | .rppMoneyPurchase m => m
  | .specifiedPensionPlan => true
  | .alda => true
  | .other => false

/-- (14.2): the amount included in income because of a direct transfer (none if it qualifies). -/
def transferIncluded (d : Destination) (amount : Cents) : Cents := if qualifyingTransfer d then 0 else amount

/-- (15): credited deposit interest is received by someone only if the fund is unregistered or the annuitant died
before the preceding calendar year. -/
def creditedReceived (registered aliveThisOrPrior : Bool) : Bool := !(registered && aliveThisOrPrior)

def explain (t : Terms) : Finding :=
  ⟨registrable t,
    (conditions t).map (fun c => ⟨if c.1 then "The fund meets this condition." else "The fund fails this condition.",
      c.2⟩),
    ["the fund's terms"]⟩

/-! ## Truths -/

/-- (4) is twice the RRSP rule in 146(9). -/
theorem double_rrsp (v c : Cents) (s : Bool) :
    offMarketInclusion v c s = 2 * RrspOtherRules.offMarketInclusion v c s := rfl

/-- What is retained never exceeds the fund's property. -/
theorem retain_le (m r v : Cents) : retainOnTransfer m r v ≤ v := Nat.min_le_right _ _

/-- A fund that takes property from an unlisted source cannot be registered. -/
theorem other_source (t : Terms) (h : Source.other ∈ t.sources) : registrable t = false := by
  have : t.sources.all acceptable = false := by
    rw [List.all_eq_false]; exact ⟨_, h, by decide⟩
  simp [registrable, conditions, this]

/-- A transfer to an ALDA is never included. -/
theorem alda_free (a : Cents) : transferIncluded .alda a = 0 := rfl

/-- `explain` concludes registrable exactly when the fund is. -/
theorem explain_sound (t : Terms) : (explain t).conclusion = registrable t := rfl

end Canteen.ITA.RrifRules
