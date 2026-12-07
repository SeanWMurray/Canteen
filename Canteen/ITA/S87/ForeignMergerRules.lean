import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Section 87, the rest: wholly-owned subsidiaries, amalgamated insurers, foreign mergers followed by a sale outside
# the group, and same-country foreign mergers of taxable Canadian property: 87(1.4), (2.2), (8.3) to (8.5)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-87-1.4-2.2-8.3-8.5.txt`):

**87(1.4)** For 87(1.1), (1.2) and (2.11), a *subsidiary wholly-owned corporation* of a parent is one all of whose shares
belong to the parent, to its subsidiary wholly-owned corporations, or to any combination of them. **(2.2)** On an
amalgamation with a predecessor insurer, the new corporation continues each predecessor for 12(1)(d), (e), (e.1), (i),
(s), 12.5(8), 20(1)(l), (l.1), (p), (jj), 20(7)(c), 20(22), 20.4(4), 138, 138.1, 140, 142, 148 and Part XII.3.

**87(8.3)** The (8) foreign merger rollover does not apply to a taxpayer's predecessor shares if (a) the new foreign
corporation is the taxpayer's foreign affiliate immediately after, (b) the merger is part of a series including a
disposition of shares of the new corporation (or substituted property, or property deriving value from them), and (c)
the disposition is to an acquirer that (i) deals at arm's length with the taxpayer or a particular person in respect of
it, unless (A) the acquirer is a foreign affiliate in which the taxpayer (or a successor) has a 95(2)(m) qualifying
interest, or (B) the property disposed of is not excluded property of a group affiliate; or (ii) is a non-resident not
dealing at arm's length with them, unless (A) it is a controlled foreign affiliate of the taxpayer (or a successor), or
(B) the property is a share of a Canadian resident corporation. **(8.31)** A partnership deals at arm's length with
another party if any member does (between two partnerships, if either or any member does); the acquirer is a
non-arm's length non-resident if some member does not deal at arm's length and the acquirer (or a member) is
non-resident; *particular person* and *successor corporation* are as in 85.1(4.2).

**87(8.4)** Subsection (8.5) applies on a foreign merger (winding-up mergers included) of predecessors resident in the
same country and related (ignoring 251(5)(b)), if (b) a disposing predecessor's taxable Canadian property (not
treaty-protected) that is a share, partnership interest or trust interest passes to the new corporation, (c) no outside
shareholder received anything other than new corporation shares, (d) a share's corporation or trust has no loss
restriction event in the series within 24 months, and (e) the new and disposing corporations jointly elect by the
disposing corporation's filing-due date. **(8.5)** Then (a) a partnership interest is not disposed of: the new
corporation acquires it at the same cost and continues the disposing corporation for it; (b) a share or trust interest is
disposed of for its adjusted cost base, which is the new corporation's cost.

Relationships, residence, the excluded-property and qualifying-interest status, values and cost bases are given.
-/

namespace Canteen.ITA.ForeignMergerRules

open Canteen

/-! ## Subsidiary wholly-owned corporations, 87(1.4) -/

/-- Who holds a block of shares of the corporation. -/
inductive Holder where
  | parent
  | whollyOwnedSubsidiary
  | other
  deriving Repr, DecidableEq, Inhabited

/-- (1.4): every share belongs to the parent or its subsidiary wholly-owned corporations, in any combination. -/
def whollyOwned (holders : List Holder) : Bool :=
  !holders.isEmpty && holders.all (· != .other)

/-! ## Amalgamated insurers, 87(2.2) -/

inductive InsurerProvision where
  | reserves12_1 | deductions20_1 | dispositions20_7c | s20_22 | s138 | s138_1 | s140 | s142 | s148 | partXII3
  | other
  deriving Repr, DecidableEq, Inhabited

/-- (2.2): the new corporation is the same corporation as, and a continuation of, each predecessor for the provision. -/
def continuesFor (insurerPredecessor : Bool) (p : InsurerProvision) : Bool := insurerPredecessor && p != .other

/-! ## Partnerships and arm's length, 87(8.31) -/

/-- (8.31)(a): given whether each relevant pair (the parties, or a partnership's members against the other side) deals
at arm's length, the parties are deemed to deal at arm's length if any pair does. -/
def armsLength (pairs : List Bool) : Bool := pairs.any id

/-- (8.31)(b): the acquirer is a non-resident not dealing at arm's length if some pair does not deal at arm's length
and the acquirer (or, for a partnership, some member of it) is non-resident. -/
def nonArmsNonResident (pairs : List Bool) (acquirerSideNonResident : Bool) : Bool :=
  pairs.any (!·) && acquirerSideNonResident

/-! ## A sale outside the group after a foreign merger, 87(8.3) -/

structure Sale where
  /-- (a): the new foreign corporation is the taxpayer's foreign affiliate immediately after the merger. -/
  affiliateAfter : Bool
  /-- (b): the series includes a disposition of its shares, substituted property, or property deriving value from them. -/
  disposition : Bool
  /-- (c)(i), through (8.31)(a): for each of the taxpayer and its particular persons, the arm's length status of each
  relevant pair with the acquirer. -/
  armsLengthPairs : List (List Bool) := []
  /-- (c)(i)(A): the acquirer is a foreign affiliate in which the taxpayer (or a successor) has a qualifying interest. -/
  qualifyingInterestAffiliate : Bool := false
  /-- (c)(i)(B): the property disposed of is not excluded property of a group affiliate. -/
  notExcludedProperty : Bool := false
  /-- (c)(ii), through (8.31)(b): the acquirer is a non-resident not at arm's length with the taxpayer or a particular
  person. -/
  nonResidentNonArms : Bool := false
  /-- (c)(ii)(A): the acquirer is a controlled foreign affiliate of the taxpayer (or a successor). -/
  controlledAffiliate : Bool := false
  /-- (c)(ii)(B): the disposition is of a share of a corporation resident in Canada. -/
  canadianShare : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (c)(i). -/
def Sale.toArmsLength (s : Sale) : Bool :=
  s.armsLengthPairs.any armsLength && !s.qualifyingInterestAffiliate && !s.notExcludedProperty

/-- (c)(ii). -/
def Sale.toNonResidentInsider (s : Sale) : Bool :=
  s.nonResidentNonArms && !s.controlledAffiliate && !s.canadianShare

/-- (8.3): the (8) rollover is denied for the taxpayer's predecessor shares. -/
def Sale.deniesRollover (s : Sale) : Bool :=
  s.affiliateAfter && s.disposition && (s.toArmsLength || s.toNonResidentInsider)

/-- The taxpayer's gain on its predecessor shares on the merger: nil if (8) rolls them over, otherwise value less cost. -/
def gainOnMerger (s : Sale) (acb value : Cents) : Cents := if s.deniesRollover then value - acb else 0

/-- The cost of the new shares received. -/
def newShareCost (s : Sale) (acb value : Cents) : Cents := if s.deniesRollover then value else acb

/-! ## Same-country mergers of taxable Canadian property, 87(8.4), (8.5) -/

inductive Subject where
  | share | partnershipInterest | trustInterest | other
  deriving Repr, DecidableEq, Inhabited

structure SameCountry where
  /-- (a): the predecessors were resident in the same country and related (ignoring 251(5)(b)). -/
  sameCountry : Bool := true
  related : Bool := true
  /-- (b)(i): the disposing predecessor's subject property. -/
  subject : Subject
  tcp : Bool := true
  treatyProtected : Bool := false
  /-- (b)(ii): it becomes property of the new foreign corporation. -/
  passesToNew : Bool := true
  /-- (c): an outside shareholder received consideration other than new corporation shares. -/
  boot : Bool := false
  /-- (d): a loss restriction event for the share's corporation or trust within 24 months, in the series. -/
  lossRestrictionEvent : Bool := false
  /-- (e): the joint election's filing date and the disposing corporation's filing-due date. -/
  electionFiled : Option Date := none
  filingDue : Date
  cost : Cents
  acb : Cents
  value : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (e): elected on or before the filing-due date. -/
def SameCountry.elected (m : SameCountry) : Bool :=
  match m.electionFiled with
  | some d => !m.filingDue.before d
  | none => false

/-- (8.4): whether (8.5) applies. -/
def SameCountry.applies (m : SameCountry) : Bool :=
  m.sameCountry && m.related && m.subject != .other && m.tcp && !m.treatyProtected && m.passesToNew && !m.boot &&
    (m.subject == .partnershipInterest || !m.lossRestrictionEvent) && m.elected

/-- (8.5): whether the disposing predecessor disposes of the property at all ((a)(i): not for a partnership interest). -/
def SameCountry.disposes (m : SameCountry) : Bool := !(m.applies && m.subject == .partnershipInterest)

/-- (8.5)(b)(i): the disposing predecessor's proceeds; without (8.5), the value. -/
def SameCountry.proceeds (m : SameCountry) : Cents := if m.applies then m.acb else m.value

/-- The disposing predecessor's gain. -/
def SameCountry.gain (m : SameCountry) : Cents := if m.disposes then m.proceeds - m.acb else 0

/-- (8.5)(a)(ii)(A), (b)(ii): the new corporation's cost. -/
def SameCountry.newCost (m : SameCountry) : Cents :=
  if m.applies then (if m.subject == .partnershipInterest then m.cost else m.acb) else m.value

/-- (8.5)(a)(ii)(B): the new corporation continues the disposing predecessor for a partnership interest. -/
def SameCountry.continues (m : SameCountry) : Bool := m.applies && m.subject == .partnershipInterest

/-! ## Results -/

theorem no_holders : whollyOwned [] = false := rfl

/-- (8.3)(a): no denial unless the new corporation is the taxpayer's foreign affiliate. -/
theorem needs_affiliate (s : Sale) (h : s.affiliateAfter = false) : s.deniesRollover = false := by
  simp [Sale.deniesRollover, h]

/-- (8): with the rollover the taxpayer has no gain. -/
theorem rollover_nil (s : Sale) (acb value : Cents) (h : s.deniesRollover = false) : gainOnMerger s acb value = 0 := by
  simp [gainOnMerger, h]

/-- (8.5)(b): a share or trust interest moves with no gain. -/
theorem applies_nil (m : SameCountry) (h : m.applies = true) : m.gain = 0 := by
  unfold SameCountry.gain SameCountry.proceeds; simp [h]

/-- (8.4)(e): without the election, (8.5) does not apply. -/
theorem needs_election (m : SameCountry) (h : m.electionFiled = none) : m.applies = false := by
  simp [SameCountry.applies, SameCountry.elected, h]

def explain (m : SameCountry) : Finding :=
  ⟨m.applies,
    [⟨s!"Same country, related, taxable Canadian property, no boot, elected: {m.applies}.", "ITA 87(8.4)"⟩,
     ⟨s!"Gain to the disposing predecessor: {formatCents m.gain}; new corporation's cost: {formatCents m.newCost}.",
      "ITA 87(8.5)"⟩], []⟩

end Canteen.ITA.ForeignMergerRules
