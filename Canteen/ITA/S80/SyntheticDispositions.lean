import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Synthetic dispositions, and who is a limited partner for a partner's negative cost: 80.6, 248(1) "synthetic
# disposition arrangement" and "synthetic disposition period", 40(3.14)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-80.6-248-1-40-3.14.txt`):

**248(1)** A *synthetic disposition arrangement* for a taxpayer's property is one or more arrangements (a) entered into
by the taxpayer or a non-arm's length person or partnership, (b) eliminating all or substantially all the taxpayer's
risk of loss and opportunity for gain or profit on the property for a definite or indefinite period, and (c) where a
non-arm's length person entered into it, reasonably considered entered into at least partly for that effect. Its
*synthetic disposition period* is the period it has that effect.

**80.6(1)** Where a synthetic disposition arrangement is entered into for a taxpayer's property and its period is one
year or more, the taxpayer is deemed to dispose of the property just before the period begins at fair market value then,
and to reacquire it at that cost. **(2)** Not if (a) the disposition would realize no capital gain or income; (b) the
property is mark-to-market property (142.2(1)); (c) the arrangement is a lease of tangible property; (d) it is a 51(1)
exchange; or (e) the property is disposed of as part of the arrangement within one year after the period begins.

**40(3.14)** For 40(3.1), a member is a limited partner at a time if, then or within three years after: (a) its
liability as a member is limited by law (other than limited liability partnership protection from others' negligence or
misconduct); (b) it or a non-arm's length person is entitled to an amount or benefit protecting it from loss, as in
96(2.2)(d) (without (ii) and (vi)); (c) one of the reasons the member exists is to limit someone's liability for the
interest and not to let someone carry on a non-investment business most effectively; or (d) one of the main reasons for
an arrangement to dispose of a partnership interest is to avoid this subsection.

Whether the arrangement has its effect, its purpose, whether the period is a year or more and the member's circumstances
are given.
-/

namespace Canteen.ITA.SyntheticDispositions

open Canteen

/-! ## The arrangement, 248(1) -/

structure Arrangement where
  /-- (a): by the taxpayer, or else by a non-arm's length person or partnership. -/
  byTaxpayer : Bool
  byNonArmsLength : Bool := false
  /-- (b): eliminates all or substantially all the risk of loss and opportunity for gain. -/
  eliminatesRiskAndOpportunity : Bool
  /-- (c): a non-arm's length party's arrangement was entered into at least partly for that effect. -/
  forThatEffect : Bool := false
  /-- The synthetic disposition period is one year or more. -/
  periodYearOrMore : Bool
  deriving Repr, DecidableEq, Inhabited

/-- 248(1) "synthetic disposition arrangement". -/
def Arrangement.isSynthetic (a : Arrangement) : Bool :=
  (a.byTaxpayer || (a.byNonArmsLength && a.forThatEffect)) && a.eliminatesRiskAndOpportunity

/-! ## The deemed disposition, 80.6 -/

inductive Exception where
  | noGainOrIncome
  | markToMarket
  | leaseOfTangibleProperty
  | exchange51_1
  | disposedWithinYear
  deriving Repr, DecidableEq, Inhabited

/-- 80.6(1), (2). -/
def deemedDisposition (a : Arrangement) (exceptions : List Exception) : Bool :=
  a.isSynthetic && a.periodYearOrMore && exceptions.isEmpty

/-- 80.6(1)(a): the gain realized, the fair market value less the cost, when the rule applies. -/
def deemedGain (a : Arrangement) (exceptions : List Exception) (fairMarketValue cost : Cents) : Cents :=
  if deemedDisposition a exceptions then fairMarketValue - cost else 0

/-- 80.6(1)(b): the new cost, the fair market value when the rule applies. -/
def newCost (a : Arrangement) (exceptions : List Exception) (fairMarketValue cost : Cents) : Cents :=
  if deemedDisposition a exceptions then fairMarketValue else cost

/-! ## Limited partners, 40(3.14) -/

structure Member where
  /-- (a): liability limited by law, other than limited liability partnership protection. -/
  limitedByLaw : Bool := false
  /-- (b): entitled to a 96(2.2)(d) protective amount or benefit. -/
  protected_ : Bool := false
  /-- (c): exists to limit liability, not to carry on a non-investment business effectively. -/
  existsToLimitLiability : Bool := false
  /-- (d): an arrangement to dispose of the interest made mainly to avoid this subsection. -/
  avoidanceDisposition : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 40(3.14): at the time or within three years after. -/
def Member.isLimitedPartner (m : Member) : Bool :=
  m.limitedByLaw || m.protected_ || m.existsToLimitLiability || m.avoidanceDisposition

theorem short_period (a : Arrangement) (h : a.periodYearOrMore = false) (e : List Exception) :
    deemedDisposition a e = false := by
  simp [deemedDisposition, h]

theorem excepted (a : Arrangement) (x : Exception) (e : List Exception) : deemedDisposition a (x :: e) = false := by
  simp [deemedDisposition]

theorem cost_bumped (a : Arrangement) (e : List Exception) (v c : Cents) (h : deemedDisposition a e = true) :
    newCost a e v c = v := by
  simp [newCost, h]

theorem llp_general (m : Member) (h : m = {}) : m.isLimitedPartner = false := by
  subst h; rfl

def explain (a : Arrangement) (e : List Exception) (v c : Cents) : Finding :=
  let fc := formatCents
  ⟨deemedDisposition a e,
    [⟨if deemedDisposition a e then
        s!"A synthetic disposition of a year or more: deemed disposed of at {fc v}, gain {fc (deemedGain a e v c)}."
      else "No deemed disposition.", "ITA 80.6"⟩], []⟩

end Canteen.ITA.SyntheticDispositions
