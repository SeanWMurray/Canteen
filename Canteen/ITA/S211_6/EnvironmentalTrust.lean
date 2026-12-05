import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Date

/-!
# Qualifying environmental trusts: 211.6 (Part XII.4), 107.3, 127.41, 12(1)(z.1), (z.2), 20(1)(ss), (tt)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-211.6-107.3-127.41.txt`):

**211.6(1)** A *qualifying environmental trust* has only Crown or licensed Canadian trust-company trustees, is
maintained solely to fund the reclamation of a *qualifying site* (a mine, a clay, peat, sand, shale or aggregate pit,
a waste deposit, or, for a trust created after 2011, a pipeline) and is or may become required by a *qualifying
contract* or *qualifying law* (entered into or enacted by the later of January 1, 1996 and a year after the trust's
creation; for a trust created after 2011, also a tribunal's order within that year), and is not an *excluded trust*:
one that relates to a well, does not secure its beneficiaries' reclamation obligations, borrows, acquires property
outside 204 qualified investment (a), (b) and (f) (or, if created after 2011 or electing, (a) to (d) and (f), or
holds a *prohibited investment*: (c), (c.1) or (d) property issued by a contributor, beneficiary, a related or
affiliated person, or an entity in which one holds a significant interest), opted out, or was once not a qualifying
environmental trust. The *QET income tax rate* is the 123(1)(a) rate less the general rate reduction and the 124(1)
abatement. **(2)** A qualifying environmental trust (other than a 149(1)(z.1) or (z.2) trust) pays that rate on its
income (without 104(4) to (31) and 105 to 107). **(3), (4)** It files and pays by its filing-due and balance-due days.

**107.3(1)** A beneficiary includes its reasonable share of the trust's income or loss by source, a non-resident's
being attributed to a Canadian business in the site's province. **(2)** Property distributed to a beneficiary passes at
value. **(3)** A trust ceasing to qualify: each beneficiary is deemed to receive its share of the property's value,
which is the cost of its new interest. **(4)** 104(13) and 105 to 107 do not apply.

**12(1)(z.1), (z.2)** Amounts received from the trust, and consideration for disposing of an interest (other than the
assumption of a reclamation obligation), are income; **20(1)(ss), (tt)** contributions, and consideration for
acquiring an interest, are deductible.

**127.41(1)** The *Part XII.4 tax credit* is the trust's tax times the beneficiary's net 107.3(1) inclusion over the
trust's income, plus partnership shares. **(2)** It is deducted from Part I tax as claimed, and **(3)** the excess is
deemed paid on the balance-due day (refundable), except for an exempt taxpayer.

Shares, values and incomes are given.
-/

namespace Canteen.ITA.EnvironmentalTrust

open Canteen

/-! ## Qualifying environmental trusts, 211.6(1) -/

inductive Site where
  | mine | extraction | waste | pipeline | well | other
  deriving Repr, DecidableEq, Inhabited

/-- 211.6(1) "qualifying site". -/
def Site.qualifying (createdAfter2011 : Bool) : Site → Bool
  | .mine | .extraction | .waste => true
  | .pipeline => createdAfter2011
  | _ => false

/-- A property held or acquired, by its 204 "qualified investment" paragraph (none: not a qualified investment). -/
structure Holding where
  paragraph : Option String
  /-- "prohibited investment" (b): issued by a contributor or beneficiary, a related or affiliated person, or an
  entity in which one holds a significant interest. -/
  connectedIssuer : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- "prohibited investment". -/
def Holding.prohibited (h : Holding) : Bool :=
  h.connectedIssuer && match h.paragraph with
    | some p => p == "c" || p == "c.1" || p == "d"
    | none => false

def Holding.allowed (newRules : Bool) (h : Holding) : Bool :=
  match h.paragraph with
  | some p => if newRules then ["a", "b", "c", "c.1", "d", "f"].contains p else ["a", "b", "f"].contains p
  | none => false

structure Trust where
  created : Date
  /-- (a): every trustee is the Crown or a licensed trust company resident in Canada. -/
  trusteesQualify : Bool := true
  site : Site := .mine
  /-- (b): maintained solely to fund the site's reclamation. -/
  solePurpose : Bool := true
  /-- (c): required under a contract with the Crown or a law (or, after 2011, a tribunal's order), and its date. -/
  requiredBy : Option Date := none
  /-- "excluded trust" (b), (c). -/
  securesBeneficiaries : Bool := true
  borrows : Bool := false
  /-- (e): a pre-2012 trust that elected the newer investment rules. -/
  electedNewRules : Bool := false
  holdings : List Holding := []
  /-- (f), (g). -/
  optedOut : Bool := false
  previouslyNotQualifying : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Trust.createdAfter2011 (t : Trust) : Bool := decide (2011 < t.created.year)

def Trust.newRules (t : Trust) : Bool := t.createdAfter2011 || t.electedNewRules

/-- "qualifying contract", "qualifying law": on or before the later of January 1, 1996 and a year after creation. -/
def Trust.timelyRequirement (t : Trust) : Bool :=
  match t.requiredBy with
  | some d =>
    let yearAfter : Date := ⟨t.created.year + 1, t.created.month, min t.created.day (Date.daysInMonth (t.created.year + 1) t.created.month)⟩
    let limit := if (⟨1996, 1, 1⟩ : Date).toDays ≤ yearAfter.toDays then yearAfter else ⟨1996, 1, 1⟩
    decide (d.toDays ≤ limit.toDays)
  | none => false

/-- "excluded trust". -/
def Trust.excluded (t : Trust) : Bool :=
  t.site == .well || !t.securesBeneficiaries || t.borrows
    || t.holdings.any (!·.allowed t.newRules) || (t.newRules && t.holdings.any (·.prohibited))
    || t.optedOut || t.previouslyNotQualifying

/-- "qualifying environmental trust". -/
def Trust.qualifies (t : Trust) : Bool :=
  t.trusteesQualify && t.site.qualifying t.createdAfter2011 && t.solePurpose && t.timelyRequirement && !t.excluded

/-! ## Part XII.4 tax, 211.6(2) -/

/-- "QET income tax rate", in basis points: 123(1)(a) less the general rate reduction and the abatement. -/
def qetRateBp (baseBp generalReductionBp abatementBp : Nat) : Nat := baseBp - (generalReductionBp + abatementBp)

/-- The current rate: 38% less 13% and 10%, 15%. -/
def currentRateBp : Nat := qetRateBp 3800 1300 1000

/-- 211.6(2): the tax for the year. -/
def tax (qualifiesAtYearEnd exempt149 : Bool) (income : Cents) (rateBp : Nat := currentRateBp) : Cents :=
  if qualifiesAtYearEnd && !exempt149 then income * rateBp / 10000 else 0

/-! ## Beneficiaries, 107.3 -/

/-- 107.3(1)(a): a beneficiary's reasonable share of the trust's income (by weight; the last takes the remainder). -/
def shares (income : Cents) (weights : List Nat) : List Cents :=
  let total := weights.sum
  let s := weights.map fun w => if total = 0 then 0 else income * w / total
  match s.reverse with
  | [] => []
  | _ :: rest => rest.reverse ++ [income - rest.sum]

/-- 107.3(1)(b): a non-resident's share is attributed to a business carried on in the site's province. -/
def attributedToProvince (nonResident otherwiseExcluded : Bool) : Bool := nonResident && otherwiseExcluded

/-- 107.3(2): a distribution in kind: the trust's gain and the beneficiary's cost. -/
def distribute (cost value : Cents) : Cents × Cents := (value - cost, value)

/-- 107.3(3)(b), (c): on ceasing to qualify, a beneficiary's deemed receipt (its percentage, in basis points, of the
property's value), which is the cost of its new interest. -/
def ceaseReceipt (valueAfter shareBp : Nat) : Cents := valueAfter * min shareBp 10000 / 10000

/-- 107.3(4): 104(13) and 105 to 107 apply only to a trust not qualifying in the year. -/
def flowThroughRulesApply (qualifiesInYear : Bool) : Bool := !qualifiesInYear

/-! ## A beneficiary's income, 12(1)(z.1), (z.2), 20(1)(ss), (tt) -/

structure Beneficiary where
  /-- 107.3(1): its share of the trust's income (and of its losses). -/
  share : Cents := 0
  lossShare : Cents := 0
  /-- 12(1)(z.1): amounts received from the trust. -/
  received : Cents := 0
  /-- 12(1)(z.2): consideration for disposing of an interest, and the part that is an assumed reclamation obligation. -/
  disposalConsideration : Cents := 0
  assumedObligation : Cents := 0
  /-- 20(1)(ss): contributions. -/
  contributions : Cents := 0
  /-- 20(1)(tt): consideration for acquiring an interest, and the part that is an assumed reclamation obligation. -/
  acquisitionConsideration : Cents := 0
  acquisitionAssumed : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Beneficiary.inclusions (b : Beneficiary) : Cents :=
  b.share + b.received + (b.disposalConsideration - b.assumedObligation)

def Beneficiary.deductions (b : Beneficiary) : Cents :=
  b.lossShare + b.contributions + (b.acquisitionConsideration - b.acquisitionAssumed)

/-! ## The Part XII.4 tax credit, 127.41 -/

/-- 127.41(1)(a): one trust's contribution, A × B / C, B (the net 107.3(1) inclusion) not exceeding C. -/
def creditFrom (trustTax netInclusion trustIncome : Cents) : Cents :=
  if trustIncome = 0 then 0 else trustTax * min netInclusion trustIncome / trustIncome

/-- 127.41(1): the credit, from trusts (tax, net inclusion, trust income) and partnership shares. -/
def credit (trusts : List (Cents × Cents × Cents)) (partnershipShares : List Cents) : Cents :=
  (trusts.map fun (t, b, c) => creditFrom t b c).sum + partnershipShares.sum

/-- 127.41(2): the deduction from Part I tax, as claimed (not over the tax). -/
def deduction (credit claimed taxOtherwise : Cents) : Cents := min (min credit claimed) taxOtherwise

/-- 127.41(3): the refundable remainder, as claimed, for a taxpayer not exempt. -/
def refund (exempt : Bool) (credit deducted claimed : Cents) : Cents :=
  if exempt then 0 else min claimed (credit - deducted)

theorem creditFrom_le (t b c : Cents) : creditFrom t b c ≤ t := by
  unfold creditFrom
  split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm c t]; exact Nat.mul_le_mul_left t (Nat.min_le_right b c))

private theorem nat_use (cr d r : Nat) (hd : d ≤ cr) (hr : r ≤ cr - d) : d + r ≤ cr := by omega

/-- The credit is used once: deducted and refunded together never exceed it. -/
theorem used_once (exempt : Bool) (cr claimed1 taxOtherwise claimed2 : Cents) :
    deduction cr claimed1 taxOtherwise + refund exempt cr (deduction cr claimed1 taxOtherwise) claimed2 ≤ cr := by
  apply nat_use
  · exact Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_left _ _)
  · unfold refund; split
    · exact Nat.zero_le _
    · exact Nat.min_le_right _ _

def explain (t : Trust) (income : Cents) : Finding :=
  ⟨t.qualifies,
    [⟨if t.qualifies then s!"A qualifying environmental trust: Part XII.4 tax {formatCents (tax true false income)}."
      else "Not a qualifying environmental trust.", "ITA 211.6(1), (2)"⟩], []⟩

end Canteen.ITA.EnvironmentalTrust
