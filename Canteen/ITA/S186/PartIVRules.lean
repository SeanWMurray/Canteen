import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Part IV, the rest: assessable dividends, subject corporations, the Part IV.1 reduction and partnerships: 186(1.1), (3),
# (6)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-186-1.1-3-6.txt`):

**186(3)** An *assessable dividend* is a taxable dividend received while the recipient is a private corporation or a
subject corporation, to the extent deductible under 112, 113(1)(a), (a.1), (b) or (d) or 113(2). A *subject corporation*
is a Canadian-resident corporation (other than a private corporation) controlled, directly or through trusts, by or for
an individual (other than a trust) or a related group of individuals. **186(1.1)** If the dividend was also counted in
the Part IV.1 tax, the Part IV tax is reduced by 10% of a 186(1)(a) dividend, or 30% of the 186(1)(b) amount for a
connected payer's dividend. **186(6)** A partnership's taxable dividends are received by each member, in its year in which
the partnership's fiscal period ends, to the extent of its share; and each member owns the partnership's shares in the
proportion its share of their dividends bears to all of them.

186(1)(a) taxes non-connected assessable dividends at 38 1/3%; 186(1)(b) taxes a connected payer's dividends at the
recipient's share of the payer's dividend refund (given). Control and the deductible part are given; amounts are rounded
down.
-/

namespace Canteen.ITA.PartIVRules

open Canteen

/-! ## Definitions, 186(3) -/

/-- "subject corporation". -/
def subjectCorporation (resident privateCorp controlledByIndividuals : Bool) : Bool :=
  resident && !privateCorp && controlledByIndividuals

/-- "assessable dividend": the deductible part, received while private or a subject corporation. -/
def assessable (privateOrSubject : Bool) (deductible : Cents) : Cents := if privateOrSubject then deductible else 0

/-! ## The tax, and the Part IV.1 reduction, 186(1), (1.1) -/

structure Dividend where
  /-- The assessable dividend. -/
  amount : Cents
  /-- 186(1)(b): from a connected payer, and the recipient's share of the payer's dividend refund. -/
  connected : Bool := false
  refundShare : Cents := 0
  /-- (1.1): counted in an amount on which Part IV.1 tax was payable. -/
  partIV1 : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 186(1)(a), (b): the tax before (1.1). -/
def Dividend.tax (d : Dividend) : Cents := if d.connected then d.refundShare else d.amount * 23 / 60

/-- (1.1)(a), (b): the reduction. -/
def Dividend.reduction (d : Dividend) : Cents :=
  if !d.partIV1 then 0 else if d.connected then d.refundShare * 3 / 10 else d.amount / 10

def Dividend.taxPayable (d : Dividend) : Cents := d.tax - d.reduction

def partIVTax (ds : List Dividend) : Cents := (ds.map (·.taxPayable)).sum

/-! ## Partnerships, 186(6) -/

/-- (a): the member's share of the partnership's taxable dividends. -/
def memberDividends (partnershipDividends memberShareBp : Nat) : Cents := partnershipDividends * memberShareBp / 10000

/-- (b): the shares of a class the member is deemed to own: in proportion to its share of their dividends. -/
def memberShares (partnershipShares memberDivs totalDivs : Nat) : Nat :=
  if totalDivs = 0 then 0 else partnershipShares * memberDivs / totalDivs

/-! ## Results -/

theorem public_not_subject (r c : Bool) : subjectCorporation r true c = false := by simp [subjectCorporation]

theorem payable_le (d : Dividend) : d.taxPayable ≤ d.tax := Nat.sub_le _ _

theorem no_partIV1 (d : Dividend) (h : d.partIV1 = false) : d.taxPayable = d.tax := by
  simp [Dividend.taxPayable, Dividend.reduction, h]

theorem shares_le (n m t : Nat) (h : m ≤ t) : memberShares n m t ≤ n := by
  unfold memberShares; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm t]; exact Nat.mul_le_mul_left n h)

def explain (ds : List Dividend) : Finding :=
  ⟨decide (0 < partIVTax ds),
    [⟨s!"Part IV tax: {formatCents (partIVTax ds)}.", "ITA 186(1), (1.1)"⟩], []⟩

end Canteen.ITA.PartIVRules
