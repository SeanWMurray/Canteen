import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer

/-!
# Subsections 248(30) to (33): the eligible amount of a gift, and split receipting

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-248-30-33.txt`):

**248(30)** An advantage does not in itself disqualify a transfer from being a gift to a qualified donee if (a) it is
no more than 80% of the value of the property, or (b) the transferor establishes to the Minister's satisfaction that
it intended to make a gift. **(31)** The eligible amount of a gift is the value of the property less the advantage.
**(32)** The advantage is the total of (a) the value of any property, service, compensation, use or other benefit the
donor (or a non-arm's length person) receives or is entitled to, as consideration, in gratitude, or otherwise related
to the gift, and (b) any limited-recourse debt in respect of it (143.2(6.1)). **(33)** Property received as an
advantage costs the donor its value.

The values of the benefits, the limited-recourse debt, and the intention in (30)(b) (a judgment call, often the
Minister's) are given. Whether the transfer is otherwise a gift at common law is a fact. The eligible amount is what
118.1 credits (`Donations`).
-/

namespace Canteen.ITA.EligibleAmount

structure Benefit where
  description : String
  value : Cents
  deriving Repr, DecidableEq, Inhabited

structure Gift where
  /-- The value of the property given (or the money). -/
  value : Cents
  /-- (32)(a): the benefits the donor (or a non-arm's length person) receives, related to the gift. -/
  benefits : List Benefit := []
  /-- (32)(b): the limited-recourse debt. -/
  limitedRecourseDebt : Cents := 0
  /-- (30)(b): the donor establishes it intended to make a gift. -/
  intention : Answer := .fact false
  deriving Repr, DecidableEq, Inhabited

/-- (32): the advantage. -/
def Gift.advantage (g : Gift) : Cents := (g.benefits.map (·.value)).sum + g.limitedRecourseDebt

/-- (30): not disqualified by the advantage: no more than 80% of the value, or an established intention. -/
def Gift.qualifies (g : Gift) : Bool := 10 * g.advantage ≤ 8 * g.value || g.intention.value

/-- (31): the eligible amount (nil if the advantage disqualifies the gift). -/
def Gift.eligibleAmount (g : Gift) : Cents := if g.qualifies then g.value - g.advantage else 0

/-- (33): the donor's cost of a benefit received. -/
def Benefit.cost (b : Benefit) : Cents := b.value

def explain (g : Gift) : Finding :=
  let c := formatCents
  ⟨g.eligibleAmount > 0, [
    ⟨s!"A gift worth {c g.value}, with an advantage of {c g.advantage}" ++
      (if g.qualifies then s!": its eligible amount is {c g.eligibleAmount}." else ": over 80% of its value, and no intention to give shown: not a gift."),
      "ITA 248(30) to (32)"⟩], g.intention.judgments⟩

/-! ## Truths -/

/-- Never more than the value given. -/
theorem eligible_le (g : Gift) : g.eligibleAmount ≤ g.value := by
  unfold Gift.eligibleAmount; split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

/-- (30)(a): an advantage of at most 80% never disqualifies the gift. -/
theorem within_80 (g : Gift) (h : 10 * g.advantage ≤ 8 * g.value) : g.qualifies = true := by
  simp [Gift.qualifies, h]

/-- No advantage: the eligible amount is the whole value. -/
theorem no_advantage (g : Gift) (h : g.benefits = []) (hd : g.limitedRecourseDebt = 0) : g.eligibleAmount = g.value := by
  have ha : g.advantage = 0 := by simp [Gift.advantage, h, hd]
  simp [Gift.eligibleAmount, Gift.qualifies, ha]

end Canteen.ITA.EligibleAmount
