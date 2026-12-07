import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Limited partners not carrying on the partnership's business, partnership interests sold to exempt persons in small
# part, and wholly owned corporations for 85(1): 253.1(1), (2), 100(1.2), 85(1.3)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-253.1-100-1.2-85-1.3.txt`):

**253.1(1)** For the listed provisions (mutual fund trusts and corporations, registered plans, 149(1)(o.2) pension
corporations, 191(1) "private holding corporation", 251.2(1) "investment fund" and others), a trust or corporation
holding a limited liability interest in a partnership does not carry on the partnership's business solely because of
it. **(2)** Nor, for 149.1 and 188.1(1), (2), does a registered charity, amateur athletic association or journalism
organization, if (a) its liability is limited, (b) it deals at arm's length with each general partner, and (c) it and
its non-arm's length group hold interests worth at most 20% of all members' interests.

**100(1.2)** 100(1) does not apply to a disposition of a partnership interest to a partnership or non-discretionary trust
described in 100(1.1)(c) or (d) if the extent to which (1) would otherwise apply because of (1.1) is at most 10% of the
interest.

**85(1.3)** A *wholly owned corporation* of a taxpayer (for 85(1) and (1)(e.2)) is one all of whose shares, other than
directors' qualifying shares, belong to the taxpayer, its wholly owned corporations, or any combination of them.

Liability, relationships, values (basis points of the whole) and the extent of the taint are given.
-/

namespace Canteen.ITA.LimitedPartnerRules

open Canteen

/-! ## Limited partners, 253.1 -/

/-- (1): a trust or corporation with limited liability does not carry on the business by holding the interest. -/
def notCarryingOn (limitedLiability : Bool) : Bool := limitedLiability

/-- (2): a registered charity (or association or journalism organization). -/
def charityNotCarryingOn (limitedLiability armsLengthWithGeneralPartners : Bool) (groupShareBp : Nat) : Bool :=
  limitedLiability && armsLengthWithGeneralPartners && decide (groupShareBp ≤ 2000)

/-! ## Small taints on a sale, 100(1.2) -/

/-- (1.2): 100(1) does not apply where the part acquired by the 100(1.1)(c), (d) partnership or non-discretionary trust
is at most 10% (basis points) of the interest. -/
def section100Applies (taintedBp : Nat) (discretionaryTrust : Bool) : Bool :=
  decide (0 < taintedBp) && (discretionaryTrust || decide (1000 < taintedBp))

/-! ## Wholly owned corporations, 85(1.3) -/

inductive Holder where
  | taxpayer | whollyOwned | directorQualifying | other
  deriving Repr, DecidableEq, Inhabited

def whollyOwned (holders : List Holder) : Bool :=
  holders.any (fun h => h == .taxpayer || h == .whollyOwned) && holders.all (· != .other)

theorem charity_cap (l a : Bool) (g : Nat) (h : 2000 < g) : charityNotCarryingOn l a g = false := by
  simp [charityNotCarryingOn, Nat.not_le.mpr h]

theorem small_taint (b : Nat) (h : b ≤ 1000) : section100Applies b false = false := by
  simp [section100Applies, Nat.not_lt.mpr h]

def explain (taintedBp : Nat) (discretionaryTrust : Bool) : Finding :=
  ⟨section100Applies taintedBp discretionaryTrust,
    [⟨if section100Applies taintedBp discretionaryTrust then "100(1) applies to the sale."
      else "100(1) does not apply: the taint is nil or at most 10% (and not to a discretionary trust).",
      "ITA 100(1), (1.1), (1.2)"⟩], []⟩

end Canteen.ITA.LimitedPartnerRules
