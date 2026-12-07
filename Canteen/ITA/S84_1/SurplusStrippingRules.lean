import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Sections 84 and 84.1, the rest: paid-up capital reductions on guaranteed and term preferred shares, contributed surplus
# limits, and the 84.1 arm's length, exemption and control rules: 84(4.2), (4.3), (10), (11), 84.1(2.01), (2.1), (2.2), (3)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-84-4.2-4.3-10-11-84.1-2.01-3.txt`):

**84(4.2)** A reduction of the paid-up capital of a term preferred share (other than by redemption, acquisition,
cancellation or an 84(2) or (4.1) transaction) held by a specified financial institution (or a partnership or trust with
one, or a person related to one, as member or beneficiary) is a dividend, unless the share was not acquired in the
ordinary course of its business. **(4.3)** So is such a reduction after 1987 on a share held by a corporation (or its
partnership or trust) to which 112(2.2) or (2.4) would deny the dividend deduction.

**84(10)** For 84(1)(c.3), a corporation's post-March 1977 contributed surplus is reduced by, for each dividend it paid
while public, the lesser of the dividend's excess over its retained earnings and that contributed surplus just before.
**(11)** Contributed surplus arising on acquiring shares of a corporation then connected with it is the lesser of the
amount added and the excess of the shares' paid-up capital over the consideration given.

**84.1(2.01)** For 84.1(2)(a.1), (a) a corporation and the taxpayer it issues a share to, (b) a taxpayer deemed by
110.6(19) to reacquire a share (acquired then from a non-arm's length person), and (c) persons along a chain of
non-arm's length transactions by which a share vested, do not deal at arm's length. **(2.1)** Where the transferor claimed
a 40(1)(a)(iii) reserve, the capital gains deduction claimed is deemed to be the lesser of (a) the reserve plus twice the
deduction claimed, and (b) twice the maximum deduction had there been no reserve (other gains deducted first).
**(2.2)** For 84.1(2)(b), shares of the taxpayer's minor children and spouse or common-law partner, of family trusts and
of corporations they control are the taxpayer's; a group is two or more shareholders; a corporation controlled by some
members is controlled by the group; and more than one person or group may control.

**84.1(3)** The paid-up capital of a class is increased by the lesser of (a) the excess of the 84(3), (4) and (4.1)
deemed dividends on it after May 22, 1985 over those there would have been without 84.1(1)(a), and (b) the 84.1(1)(a)
reductions of the class.

Relationships, the ordinary-course test, connection and votes are given; groups are of distinct persons.
-/

namespace Canteen.ITA.SurplusStrippingRules

open Canteen

/-! ## Paid-up capital reductions deemed dividends, 84(4.2), (4.3) -/

structure PucReduction where
  amount : Cents
  /-- By redemption, acquisition or cancellation, or an 84(2) or (4.1) transaction. -/
  otherwiseCovered : Bool := false
  /-- (4.2): a term preferred share held by a specified financial institution (or its partnership or trust). -/
  termPreferredSfi : Bool := false
  /-- (4.2): acquired in the ordinary course of its business. -/
  ordinaryCourse : Bool := true
  /-- (4.3): after 1987, held by a corporation to which 112(2.2) or (2.4) would deny the deduction. -/
  guaranteed : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (4.2), (4.3): the amount deemed a dividend. -/
def PucReduction.dividend (r : PucReduction) : Cents :=
  if !r.otherwiseCovered && ((r.termPreferredSfi && r.ordinaryCourse) || r.guaranteed) then r.amount else 0

/-! ## Contributed surplus, 84(10), (11) -/

structure PublicDividend where
  amount : Cents
  retainedEarningsBefore : Cents
  /-- Post-March 1977 contributed surplus just before the dividend. -/
  surplusBefore : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (10): the deduction for one dividend. -/
def PublicDividend.deduction (d : PublicDividend) : Cents := min (d.amount - d.retainedEarningsBefore) d.surplusBefore

/-- (10): the contributed surplus left for 84(1)(c.3). -/
def surplusFor_c3 (surplus : Cents) (dividends : List PublicDividend) : Cents :=
  surplus - (dividends.map (·.deduction)).sum

/-- (11): contributed surplus arising on acquiring a connected corporation's shares. -/
def connectedSurplus (added pucOfShares consideration : Cents) : Cents := min added (pucOfShares - consideration)

/-! ## Non-arm's length acquisitions, 84.1(2.01) -/

structure Acquisition where
  /-- Not at arm's length in fact. -/
  nonArmsInFact : Bool := false
  /-- (a): the share was issued to the taxpayer by the corporation. -/
  issued : Bool := false
  /-- (b): deemed reacquired by 110.6(19). -/
  election110_6_19 : Bool := false
  /-- (c): the share vested through transactions between non-arm's length persons. -/
  vestedThroughNonArms : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (2.01): the share is acquired from a non-arm's length person for 84.1(2)(a.1). -/
def Acquisition.nonArms (a : Acquisition) : Bool :=
  a.nonArmsInFact || a.issued || a.election110_6_19 || a.vestedThroughNonArms

/-! ## The exemption claimed with a reserve, 84.1(2.1) -/

/-- (2.1): the deemed capital gains deduction claimed: the lesser of the reserve plus twice the deduction, and twice the
maximum deduction had no reserve been claimed. -/
def deemedExemption (reserve deducted maxWithoutReserve : Cents) : Cents :=
  min (reserve + 2 * deducted) (2 * maxWithoutReserve)

/-! ## Groups of fewer than six, 84.1(2.2) -/

inductive Owner where
  | taxpayer
  /-- (a)(i): the taxpayer's child under 18, or spouse or common-law partner. -/
  | minorChildOrSpouse
  /-- (a)(ii): a trust of which the taxpayer, those persons or those corporations are beneficiaries. -/
  | familyTrust
  /-- (a)(iii): a corporation controlled by them. -/
  | controlledCorporation
  /-- Another person. -/
  | other
  deriving Repr, DecidableEq, Inhabited

def Owner.attributed : Owner → Bool
  | .other => false
  | _ => true

/-- (a): the voting shares deemed the taxpayer's. -/
def taxpayerShares (holders : List (Owner × Nat)) : Nat :=
  ((holders.filter (·.1.attributed)).map (·.2)).sum

private def insertDesc (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if y < x then x :: y :: ys else y :: insertDesc x ys

private def sortDesc : List Nat → List Nat
  | [] => []
  | x :: xs => insertDesc x (sortDesc xs)

/-- (a) to (d): the taxpayer is a member of a group of fewer than 6 persons controlling the corporation: with the four
largest other shareholders, it holds more than half the votes. -/
def inControllingGroup (holders : List (Owner × Nat)) : Bool :=
  let others := sortDesc ((holders.filter (!·.1.attributed)).map (·.2))
  let total := (holders.map (·.2)).sum
  decide (total < 2 * (taxpayerShares holders + (others.take 4).sum))

/-! ## Paid-up capital restored, 84.1(3) -/

/-- (3): the addition to the class's paid-up capital. -/
def pucAddition (deemedDividends withoutGrind grind : Cents) : Cents := min (deemedDividends - withoutGrind) grind

/-! ## Results -/

theorem redemption_no_dividend (r : PucReduction) (h : r.otherwiseCovered = true) : r.dividend = 0 := by
  simp [PucReduction.dividend, h]

theorem connected_le (a p c : Cents) : connectedSurplus a p c ≤ a := Nat.min_le_left _ _

theorem addition_le (d w g : Cents) : pucAddition d w g ≤ g := Nat.min_le_right _ _

theorem surplus_le (s : Cents) (ds : List PublicDividend) : surplusFor_c3 s ds ≤ s := Nat.sub_le _ _

theorem issued_nonArms (a : Acquisition) (h : a.issued = true) : a.nonArms = true := by
  simp [Acquisition.nonArms, h]

def explain (holders : List (Owner × Nat)) : Finding :=
  ⟨inControllingGroup holders,
    [⟨s!"Shares deemed the taxpayer's: {taxpayerShares holders}.", "ITA 84.1(2.2)(a)"⟩,
     ⟨if inControllingGroup holders then "The taxpayer is a member of a group of fewer than 6 persons that controls."
      else "No group of fewer than 6 persons including the taxpayer controls.", "ITA 84.1(2)(b), (2.2)"⟩], []⟩

end Canteen.ITA.SurplusStrippingRules
