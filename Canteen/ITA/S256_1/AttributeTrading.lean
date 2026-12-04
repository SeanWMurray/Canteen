import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer

/-!
# Section 256.1: deemed acquisition of control (attribute trading)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-256.1.txt`):

**256.1(1)** The *attribute trading restrictions* are the limits on tax attributes in this section, 10(10), 13(24),
37, 66(11.4), (11.5), 66.7(10), (11), 69(11), 88(1.1), (1.2), 111, 127, 181.1(7), 190.1(6), 249(4), 251.2 and
256(7). A *person* includes a partnership.

**(2)** Subsection (3) applies at a time to a corporation if (a) a person, or a group of persons together, holds shares
worth more than 75% of the fair market value of all its shares, (b) immediately before, they held shares worth no
more than 75%, (c) the person or group does not control the corporation, and (d) one of the main reasons it does not
is to avoid a specified provision.

**(3)** Then, for the attribute trading restrictions, (a) the person or group is deemed to acquire control of the
corporation and of each corporation it controls at that time (but not to have control afterwards solely because of
this), and (b) while (2)(a) remains met, each of those corporations, and any corporation they later form and control,
is deemed not related to or affiliated with anyone it was related to or affiliated with immediately before.

**(4)** For (2)(a), (a) transactions undertaken in part to keep the person or group at or under 75% are disregarded,
and (b) each right under 251(5)(b) the person or group holds is deemed exercised. **(5)** If the shares are worth nil,
the corporation is deemed to have $100,000 of net assets and $100,000 of income for the year.

**(6)** If control is acquired in a transaction or series one of whose main reasons is that a specified provision not
apply to a corporation, the attribute trading restrictions apply to that corporation as if control were acquired
then.

The fair market values (with rights deemed exercised and the shares the person or group would hold but for
transactions disregarded under (4)(a)) and the values that (5) deems are given; control and the main-reason tests are
facts or judgment calls.
-/

namespace Canteen.ITA.AttributeTrading

open Canteen

/-- One holder's shares of the corporation, by fair market value. -/
structure Holding where
  holder : Nat
  before : Cents
  after : Cents
  /-- (5): the values if the corporation had $100,000 of net assets and of income, used when all shares are worth
  nil. -/
  nilBefore : Cents := 0
  nilAfter : Cents := 0
  deriving Repr

structure Facts where
  /-- Every share of the corporation, with (4)(b) rights deemed exercised and (4)(a) transactions disregarded. -/
  holdings : List Holding
  /-- The person, or the members of the group. -/
  group : List Nat
  /-- (2)(c): the person or group controls the corporation after. -/
  controls : Bool
  /-- (2)(d): one of the main reasons it does not is to avoid a specified provision. -/
  avoidance : Answer
  /-- The corporations the corporation controls at that time. -/
  subsidiaries : List Nat := []
  corporation : Nat
  deriving Repr

def sumOf (hs : List Holding) (v : Holding → Cents) : Cents := (hs.map v).sum

/-- The group's value and the total value, at one moment, with (5) where the shares are worth nil. -/
def values (f : Facts) (v nil : Holding → Cents) : Cents × Cents :=
  let held := f.holdings.filter fun h => f.group.contains h.holder
  if sumOf f.holdings v = 0 then (sumOf held nil, sumOf f.holdings nil) else (sumOf held v, sumOf f.holdings v)

/-- More than 75%. -/
def over (p : Cents × Cents) : Bool := 4 * p.1 > 3 * p.2

def paraA (f : Facts) : Bool := over (values f (·.after) (·.nilAfter))
def paraB (f : Facts) : Bool := !over (values f (·.before) (·.nilBefore))

/-- (2): subsection (3) applies. -/
def applies (f : Facts) : Bool := paraA f && paraB f && !f.controls && f.avoidance.value

/-- (3)(a): the corporations whose control the person or group is deemed to acquire. -/
def deemedAcquired (f : Facts) : List Nat := if applies f then f.corporation :: f.subsidiaries else []

/-- (3)(b): while (2)(a) is met (`stillOver`), corporation `c` is deemed unrelated to, and unaffiliated with, everyone
it was related to or affiliated with immediately before. -/
def deemedUnrelated (f : Facts) (stillOver : Bool) (c : Nat) : Bool := stillOver && (deemedAcquired f).contains c

/-- (6): the attribute trading restrictions apply as if control were acquired, where control is acquired in fact
(even if, say, 256(7) deems it not to be) and one of the main reasons is to avoid a specified provision. -/
def sixApplies (controlAcquired : Bool) (avoidance : Answer) : Bool := controlAcquired && avoidance.value

/-- Whether the restrictions apply to the corporation: a loss restriction event otherwise, (3) or (6). -/
def restricted (f : Facts) (event controlAcquired : Bool) (avoidance6 : Answer) : Bool :=
  event || applies f || sixApplies controlAcquired avoidance6

def judgments (f : Facts) : List String := f.avoidance.judgments

/-! ## Results -/

theorem controlled_no (f : Facts) (h : f.controls = true) : applies f = false := by
  simp [applies, h]

theorem already_over (f : Facts) (h : paraB f = false) : applies f = false := by
  simp [applies, h]

theorem not_over (f : Facts) (h : paraA f = false) : applies f = false := by
  simp [applies, h]

theorem no_avoidance (f : Facts) (h : f.avoidance.value = false) : applies f = false := by
  simp [applies, h]

/-- The corporation itself is caught whenever (3) applies. -/
theorem self_caught (f : Facts) (h : applies f = true) : f.corporation ∈ deemedAcquired f := by
  simp [deemedAcquired, h]

/-- (3)(b) ends when (2)(a) stops being met. -/
theorem relation_restored (f : Facts) (c : Nat) : deemedUnrelated f false c = false := rfl

theorem restricted_of_applies (f : Facts) (e c : Bool) (a : Answer) (h : applies f = true) :
    restricted f e c a = true := by
  simp [restricted, h]

def explain (f : Facts) : Finding :=
  let (g, t) := values f (·.after) (·.nilAfter)
  ⟨applies f,
    [⟨s!"Shares held by the person or group after: {formatCents g} of {formatCents t}.", "ITA 256.1(2)(a)"⟩,
     ⟨if paraB f then "No more than 75% immediately before." else "More than 75% already before.", "ITA 256.1(2)(b)"⟩,
     ⟨if f.controls then "The person or group controls the corporation." else "No control.", "ITA 256.1(2)(c)"⟩],
    judgments f⟩

end Canteen.ITA.AttributeTrading
