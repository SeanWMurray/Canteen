import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 53(1.1), (1.2) and (4) to (6): pre-1974 section 85 contributions, flow-through entity interests worth
nil, and carrying debt-forgiveness reductions of adjusted cost base over to a transferee

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-53-1.1-1.2-4-6.txt`):

**53(1.1)** For 53(1)(c), a disposition before May 7, 1974 under a section 85 election, for consideration that included
no shares of the corporation, is a contribution of capital of the agreed amount less the value of the consideration.
**(1.2)** For 53(1)(r), if all of a taxpayer's interests in and shares of a flow-through entity are worth nil when it
disposes of them, each is deemed worth $1.

**53(4)** Where a vendor disposes of a specified property and its proceeds are determined under one of the rollover or
deemed-disposition provisions listed (48.1(1)(c), 70, 73, 85(1), 87(4)(a) or (c), 88(1)(a), 97(2), 98(2), 98(3)(f) or (5)(f),
104(4), 107(2)(a) or (2.1)(a), 107.4(3)(a), 111(4)(e), 128.1), the transferee that acquires or reacquires it (a) deducts
from its adjusted cost base the excess of the 53(2)(g.1) reductions in the vendor's adjusted cost base over the vendor's
capital gain on the disposition (without 40(1)(a)(iii) and 100(2)), and (b) adds the same amount back. **(5)** The same
applies on any other disposition of a specified property to a transferee not at arm's length (or that would not be
under 80(2)(j)), where it would not be at arm's length even ignoring the transferee's 251(5)(b) rights to acquire it or
other property in the same series. **(6)** On an amalgamation, the new corporation deducts the predecessors' 53(2)(g.1)
reductions for a capital property that is a specified property (unless already deducted) and adds them back.

The (a)/(b) and (e)/(f) pairs leave the transferee's adjusted cost base unchanged in total, but keep the reductions
recorded as 53(2)(g.1) amounts (relevant to 80(2) and, with 40(3), to negative bases). The list of provisions,
relationships and amounts are given; 53(1.2)'s $1 is 100 cents.
-/

namespace Canteen.ITA.ForgivenBaseCarryover

/-- 53(1.1): the contribution of capital on a pre-1974 section 85 transfer for non-share consideration. -/
def contribution (before1974 elected sharesReceived : Bool) (agreed consideration : Cents) : Cents :=
  if before1974 && elected && !sharesReceived then agreed - consideration else 0

/-- 53(1.2): the value of each of the interests and shares disposed of. -/
def valueEach (values : List Cents) : List Cents :=
  if values.sum = 0 then values.map (fun _ => 100) else values

/-- How the vendor's proceeds were determined, and the relationship. -/
inductive Route where
  /-- (4): one of the listed provisions. -/
  | listed
  /-- (5): any other route, to a non-arm's length transferee (even ignoring the 251(5)(b) rights). -/
  | nonArmsLength (evenIgnoringRights : Bool)
  /-- (6): an amalgamation (capital property). -/
  | amalgamation
  | armsLength
  deriving Repr, DecidableEq

/-- The disposition of a specified property. -/
structure Transfer where
  route : Route
  /-- The total of the 53(2)(g.1) reductions in the vendor's adjusted cost base immediately before. -/
  vendorReductions : Cents
  /-- The vendor's capital gain on it, read without 40(1)(a)(iii) and 100(2) (for (6), nil). -/
  vendorGain : Cents := 0
  /-- (6): reductions the new corporation otherwise deducts under 53(2)(g.1). -/
  alreadyDeducted : Cents := 0
  deriving Repr, DecidableEq

/-- (4)(a), (5)(e), (6)(a): the amount carried over as a reduction in the transferee's adjusted cost base. -/
def Transfer.carried (t : Transfer) : Cents :=
  match t.route with
  | .listed => t.vendorReductions - t.vendorGain
  | .nonArmsLength true => t.vendorReductions - t.vendorGain
  | .nonArmsLength false => 0
  | .amalgamation => t.vendorReductions - t.alreadyDeducted
  | .armsLength => 0

/-- The transferee's adjusted cost base: its cost, less the carried reduction, plus the same amount back ((4)(b), (5)(f),
(6)(b)). Returned as (adjusted cost base, 53(2)(g.1)-type reductions recorded). -/
def Transfer.transfereeBase (t : Transfer) (cost : Cents) : Cents × Cents := (cost - t.carried + t.carried, t.carried)

/-- The carried reduction never exceeds the vendor's reductions. -/
theorem carried_le (t : Transfer) : t.carried ≤ t.vendorReductions := by
  unfold Transfer.carried; split <;> first | exact Nat.sub_le _ _ | exact Nat.zero_le _

/-- An arm's length sale carries nothing over. -/
theorem arms_length_nil (t : Transfer) (h : t.route = .armsLength) : t.carried = 0 := by
  simp [Transfer.carried, h]

/-- A vendor gain at least the reductions carries nothing over. -/
theorem gain_absorbs (t : Transfer) (h1 : t.route = .listed) (h2 : t.vendorReductions ≤ t.vendorGain) : t.carried = 0 := by
  simp only [Transfer.carried, h1]; exact Nat.sub_eq_zero_of_le h2

/-- 53(1.2): nil values become $1 each. -/
theorem nil_to_dollar (n : Nat) : valueEach (List.replicate n 0) = List.replicate n 100 := by
  unfold valueEach
  have : (List.replicate n (0 : Cents)).sum = 0 := by
    induction n with
    | zero => rfl
    | succ k ih => simp [List.replicate_succ, List.sum_cons]
  simp [this, List.map_replicate]

def explain (t : Transfer) : Finding :=
  ⟨t.carried > 0,
    [⟨s!"The vendor's 53(2)(g.1) reductions: {t.vendorReductions}.", "ITA 53(4)(a)(i), (5)(e)(i), (6)(a)"⟩,
     ⟨s!"Less the vendor's capital gain: {t.vendorGain}.", "ITA 53(4)(a)(ii), (5)(e)(ii)"⟩,
     ⟨s!"Carried over to the transferee (deducted and added back): {t.carried}.", "ITA 53(4), (5), (6)"⟩], []⟩

end Canteen.ITA.ForgivenBaseCarryover
