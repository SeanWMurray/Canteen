import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Advertising in foreign media: newspapers, periodicals and foreign broadcasters: 19, 19.01, 19.1

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-19-19.01-19.1.txt`):

**19(1)** No deduction is allowed for advertising space in a newspaper issue for an advertisement directed primarily
to a market in Canada unless the issue is a Canadian issue of a Canadian newspaper, or would be except that its type
was set, or it was printed, wholly or partly in the United States (the rest in Canada). **(3)** A special issue of a
foreign newspaper devoted to Canada, published no more than twice a year, is excepted. **(5)** A *Canadian issue* has
its non-advertising type set in Canada, is printed (apart from comics) in Canada, edited in Canada by residents and
published in Canada. A *Canadian newspaper* is one whose exclusive publishing right is held by Canadian citizens; a
partnership at least 3/4 of whose property value and income goes to them or qualifying corporations; an association
3/4 of whose members are citizens; the Crown or a municipality; or a corporation incorporated in Canada whose chair
and 3/4 of whose directors are citizens and which is either a listed public corporation not foreign-controlled, or
3/4 owned (by votes and by value) by citizens or such public corporations, looking through holding corporations in
proportion to value and through partnerships in the least proportion of income (nil income counting as $1,000,000).
**(5.1)** Pension trusts for mostly Canadians, RRSP and RRIF trusts of citizens, Canadian-held mutual fund trusts,
trusts of qualifying beneficiaries, associations and the Crown are citizens. **(6)** A right held in trust qualifies
only if every beneficiary does. **(7)** A newspaper ceasing to qualify continues to the end of the 12th following
month. **(8)** Non-qualifying persons with influence amounting to control in fact disqualify it.

**19.01** Advertising space in a periodical for an advertisement directed at the Canadian market is fully deductible
if original editorial content is at least 80% of the issue's non-advertising content (by space), and half deductible
otherwise. **19.1(1), (4)** No deduction for an advertisement directed primarily to a market in Canada broadcast by a
foreign broadcasting undertaking (located outside Canada, or on a ship or aircraft not registered in Canada). 19.1(2)
(agreements from 1975 and 1976) is transitional and not encoded.

Ownership percentages are in basis points; values, incomes and the facts are given.
-/

namespace Canteen.ITA.Advertising

open Canteen

/-! ## Look-through ownership, 19(5) "Canadian newspaper" (e)(iii)(B) -/

/-- Shares owned by a holding corporation (not a listed public corporation) attributed to a shareholder: in proportion
to the value of the holding corporation's shares it owns, (C)/(D). -/
def throughHolding (shares shareholderValue totalValue : Nat) : Nat :=
  if totalValue = 0 then 0 else shares * shareholderValue / totalValue

/-- Shares owned by a partnership attributed to a member: the least proportion, over sources, of its share of the
partnership's income or loss to the whole, (E)/(F); a source with nil income counts as $1,000,000 (the member's share
of that deemed income given). -/
def throughPartnership (shares : Nat) (sources : List (Nat × Nat)) : Nat :=
  let props := sources.map fun (m, t) => if t = 0 then (m, 1000000_00) else (m, t)
  match props with
  | [] => 0
  | p :: ps => ps.foldl (fun (acc : Nat) (q : Nat × Nat) => min acc (shares * q.1 / q.2)) (shares * p.1 / p.2)

/-! ## Canadian newspapers, 19(5) to (8) -/

/-- A corporation's share capital, (e)(iii). -/
inductive Capital where
  | none
  /-- (A): a listed public corporation, and whether controlled by foreign citizens. -/
  | listed (foreignControlled : Bool)
  /-- (B): the basis points of full voting shares and of value owned (after look-through) by citizens and qualifying
  public corporations. -/
  | other (votingBp valueBp : Nat)
  deriving Repr, DecidableEq, Inhabited

/-- Holders of the exclusive right to produce and publish, (a) to (e) (5.1 deemed citizens being citizens). -/
inductive Holder where
  | citizen
  /-- (b): basis points of property value owned by, and of each income or loss included in income of, citizens and
  qualifying corporations (the least over sources). -/
  | partnership (valueBp incomeBp : Nat)
  | association (citizenMembersBp : Nat)
  | crown
  | corporation (canadian : Bool) (chairCitizen : Bool) (citizenDirectorsBp : Nat) (capital : Capital)
  | other
  deriving Repr, DecidableEq, Inhabited

def Capital.qualifies : Capital → Bool
  | .none => true
  | .listed f => !f
  | .other v w => decide (7500 ≤ v) && decide (7500 ≤ w)

def Holder.qualifies : Holder → Bool
  | .citizen | .crown => true
  | .partnership v i => decide (7500 ≤ v) && decide (7500 ≤ i)
  | .association m => decide (7500 ≤ m)
  | .corporation c chair d cap => c && chair && decide (7500 ≤ d) && cap.qualifies
  | .other => false

structure Newspaper where
  holders : List Holder
  /-- (6): the right is held in a trust or estate, and whether every beneficiary qualifies. -/
  inTrust : Bool := false
  beneficiariesQualify : Bool := true
  /-- (8): non-qualifying persons with influence that would be control in fact. -/
  foreignInfluence : Bool := false
  /-- (7): it was a Canadian newspaper, and the months after the month it would have ceased to be one. -/
  previouslyCanadian : Bool := false
  monthsSinceCeasing : Nat := 0
  deriving Repr, DecidableEq, Inhabited

/-- Before (7). -/
def Newspaper.qualifiesNow (n : Newspaper) : Bool :=
  !n.holders.isEmpty && n.holders.all (·.qualifies) && (!n.inTrust || n.beneficiariesQualify) && !n.foreignInfluence

/-- "Canadian newspaper", with the 12-month continuation of (7). -/
def Newspaper.canadian (n : Newspaper) : Bool :=
  n.qualifiesNow || (n.previouslyCanadian && decide (n.monthsSinceCeasing ≤ 12))

/-! ## Canadian issues, 19(1), (3), (5) -/

inductive Place where
  | canada | unitedStates | unitedStatesAndCanada | elsewhere
  deriving Repr, DecidableEq, Inhabited

structure Issue where
  typeSet : Place := .canada
  printed : Place := .canada
  editedInCanadaByResidents : Bool := true
  publishedInCanada : Bool := true
  /-- (3): a special issue printed and published outside Canada devoted to Canada, and the number a year. -/
  specialDevotedToCanada : Bool := false
  specialPerYear : Nat := 0
  deriving Repr, DecidableEq, Inhabited

/-- "Canadian issue". -/
def Issue.canadian (i : Issue) : Bool :=
  i.typeSet == .canada && i.printed == .canada && i.editedInCanadaByResidents && i.publishedInCanada

def usOrCanada : Place → Bool
  | .elsewhere => false
  | _ => true

/-- (1)(b): Canadian but for type set or printing wholly or partly in the United States. -/
def Issue.usExcepted (i : Issue) : Bool :=
  usOrCanada i.typeSet && usOrCanada i.printed && i.editedInCanadaByResidents && i.publishedInCanada

/-- (1), (3): the deductible part of a newspaper advertising outlay. -/
def newspaperDeductible (amount : Cents) (directedToCanada : Bool) (i : Issue) (n : Newspaper) : Cents :=
  if !directedToCanada then amount
  else if (i.specialDevotedToCanada && decide (i.specialPerYear ≤ 2)) then amount
  else if (i.canadian || i.usExcepted) && n.canadian then amount
  else 0

/-! ## Periodicals, 19.01 -/

/-- 19.01(2) to (5): full deduction at 80% original editorial content (by space), half below. -/
def periodicalDeductible (amount : Cents) (directedToCanada : Bool) (originalSpace nonAdvertisingSpace : Nat) : Cents :=
  if !directedToCanada then amount
  else if 10 * originalSpace ≥ 8 * nonAdvertisingSpace then amount
  else amount / 2

/-! ## Foreign broadcasters, 19.1 -/

inductive Station where
  | canada
  | abroad
  | ship (registeredInCanada : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- 19.1(4) "foreign broadcasting undertaking". -/
def Station.foreign : Station → Bool
  | .canada => false
  | .abroad => true
  | .ship r => !r

def broadcastDeductible (amount : Cents) (directedToCanada : Bool) (s : Station) : Cents :=
  if directedToCanada && s.foreign then 0 else amount

private theorem nat_refl (a : Nat) : a ≤ a := Nat.le_refl a
private theorem nat_zero (a : Nat) : 0 ≤ a := Nat.zero_le a
private theorem nat_half_refl (a : Nat) : a / 2 ≤ a / 2 ∧ a / 2 ≤ a := by omega
private theorem nat_full (a : Nat) : a / 2 ≤ a ∧ a ≤ a := by omega

theorem newspaper_le (a : Cents) (d : Bool) (i : Issue) (n : Newspaper) : newspaperDeductible a d i n ≤ a := by
  unfold newspaperDeductible
  split
  · exact nat_refl a
  · split
    · exact nat_refl a
    · split
      · exact nat_refl a
      · exact nat_zero a

theorem periodical_half (a : Cents) (d : Bool) (o t : Nat) :
    a / 2 ≤ periodicalDeductible a d o t ∧ periodicalDeductible a d o t ≤ a := by
  unfold periodicalDeductible
  split
  · exact nat_full a
  · split
    · exact nat_full a
    · exact nat_half_refl a

theorem canadian_issue_excepted (i : Issue) (h : i.canadian = true) : i.usExcepted = true := by
  cases i with
  | mk t p e pub s k =>
    cases t <;> cases p <;> simp_all [Issue.canadian, Issue.usExcepted, usOrCanada]

def explain (amount : Cents) (directedToCanada : Bool) (i : Issue) (n : Newspaper) : Finding :=
  ⟨decide (0 < newspaperDeductible amount directedToCanada i n),
    [⟨s!"Deductible newspaper advertising: {formatCents (newspaperDeductible amount directedToCanada i n)}.",
      "ITA 19(1)"⟩], []⟩

end Canteen.ITA.Advertising
