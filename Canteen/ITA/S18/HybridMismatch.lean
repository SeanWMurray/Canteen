import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 18.4 and subsection 12.7(3): hybrid mismatch arrangements

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18.4-12.7.txt`):

**18.4(2)** Read consistently with the OECD's BEPS Action 2 report. **(6)** A payment gives rise to a
deduction/non-inclusion mismatch if (a) A, what would be deductible in Canada for it, exceeds B, what is (and was
expected to be) foreign ordinary income for it within about a year; or (b) C, what is or would be deductible abroad
(ignoring foreign hybrid rules), exceeds D, the Canadian ordinary income for it. **(7)** The mismatch is A (or C) less B
(or D), but B (or D) counts as nil if it is 10% or less of A (or C). **(10)**, **(12)** A payment arises under a hybrid
financial instrument (or hybrid transfer) arrangement where it arises under a financial instrument (or transfer
arrangement), the payer and recipient are not at arm's length (or specified entities) or it is part of a structured
arrangement, it gives rise to a mismatch, and the mismatch arises because of a difference in the instrument's tax
treatment between countries (or the transfer's characterization); **(11)**, **(13)** the hybrid mismatch amount is the
part of the mismatch that arises for that reason.

**18.4(3), (4)** The primary rule: a deduction that is the deduction component of a hybrid mismatch arrangement is
denied to the extent of the hybrid mismatch amount. **12.7(2), (3)** The secondary rule: a Canadian recipient of a payment
whose arrangement has a foreign deduction component includes the hybrid mismatch amount in income from the same source.
**18.4(5)** Neither applies to a structured arrangement the taxpayer (and non-arm's length and specified entities) could
not reasonably have known of, and shared no benefit from, where without it there would be no hybrid mismatch.

The amounts deductible and included in each country (`HybridDefinitions` computes the Canadian and foreign ordinary
income), and the part of the mismatch arising from the hybrid difference (often a judgment call), are given.
-/

namespace Canteen.ITA.HybridMismatch

structure Payment where
  /-- (6)(a) A, B: deductible in Canada; foreign ordinary income. -/
  canadianDeduction : Cents := 0
  foreignIncome : Cents := 0
  /-- (6)(b) C, D: deductible abroad; Canadian ordinary income. -/
  foreignDeduction : Cents := 0
  canadianIncome : Cents := 0
  /-- (10)(a), (12)(a): under a financial instrument or a transfer arrangement. -/
  instrument : Bool := true
  /-- (10)(b), (12)(b): not at arm's length (or specified entities), or a structured arrangement. -/
  relatedOrStructured : Bool := true
  /-- (10)(d), (12)(d): the part of the mismatch (basis points) arising from the hybrid difference. Often a judgment
  call; given as a share. -/
  hybridShareBp : Nat := 10000
  hybridCause : Answer := .fact true
  /-- 18.4(5): the structured arrangement exception. -/
  structuredException : Bool := false
  deriving Repr, Inhabited

/-- (7)(c) B: what offsets the deduction, nil if 10% or less of it. -/
def offset (deduction inclusion : Cents) : Cents := if 10 * inclusion ≤ deduction then 0 else inclusion

/-- 18.4(6)(a), (7): the mismatch on a Canadian deduction. -/
def canadianMismatch (p : Payment) : Cents :=
  if p.foreignIncome < p.canadianDeduction then p.canadianDeduction - offset p.canadianDeduction p.foreignIncome else 0

/-- 18.4(6)(b), (7): the mismatch on a foreign deduction. -/
def foreignMismatch (p : Payment) : Cents :=
  if p.canadianIncome < p.foreignDeduction then p.foreignDeduction - offset p.foreignDeduction p.canadianIncome else 0

/-- (10), (12): a hybrid mismatch arrangement. -/
def hybrid (p : Payment) : Bool := p.instrument && p.relatedOrStructured && p.hybridCause.value && !p.structuredException

/-- (11), (13): the hybrid mismatch amount, of a mismatch. -/
def hybridAmount (p : Payment) (mismatch : Cents) : Cents :=
  if hybrid p then mismatch * min p.hybridShareBp 10000 / 10000 else 0

/-- 18.4(4): the deduction denied (the primary rule). -/
def denied (p : Payment) : Cents := hybridAmount p (canadianMismatch p)

/-- The deduction allowed. -/
def allowed (p : Payment) : Cents := p.canadianDeduction - denied p

/-- 12.7(3): the amount included by a Canadian recipient (the secondary rule). -/
def included (p : Payment) : Cents := hybridAmount p (foreignMismatch p)

def explain (p : Payment) : Finding :=
  let c := formatCents
  ⟨denied p + included p > 0, [
    ⟨s!"Deductible in Canada {c p.canadianDeduction}, included abroad {c p.foreignIncome}: a mismatch of {c (canadianMismatch p)}; " ++
      s!"{c (denied p)} denied.", "ITA 18.4(4), (6)(a), (7)"⟩,
    ⟨s!"Deductible abroad {c p.foreignDeduction}, included in Canada {c p.canadianIncome}: {c (included p)} included.",
      "ITA 12.7(3); 18.4(6)(b), (7)"⟩], p.hybridCause.judgments⟩

/-! ## Truths -/

/-- (7): an inclusion of 10% or less of the deduction is ignored: the whole deduction is mismatched. -/
theorem de_minimis (p : Payment) (h : 10 * p.foreignIncome ≤ p.canadianDeduction) (hp : p.foreignIncome < p.canadianDeduction) :
    canadianMismatch p = p.canadianDeduction := by
  simp [canadianMismatch, offset, hp, h]

/-- (6)(a): fully included abroad, no mismatch. -/
theorem matched (p : Payment) (h : p.canadianDeduction ≤ p.foreignIncome) : canadianMismatch p = 0 := by
  simp [canadianMismatch, Nat.not_lt.mpr h]

/-- 18.4(4): never more denied than the deduction. -/
theorem denied_le (p : Payment) : denied p ≤ p.canadianDeduction := by
  unfold denied hybridAmount canadianMismatch
  split
  · split
    · exact Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul (Nat.sub_le _ _) (Nat.min_le_right _ _)) (Nat.le_of_eq (Nat.mul_comm _ _)))
    · simp
  · exact Nat.zero_le _

/-- 18.4(5): the structured arrangement exception turns both rules off. -/
theorem excepted (p : Payment) (h : p.structuredException = true) : denied p = 0 ∧ included p = 0 := by
  simp [denied, included, hybridAmount, hybrid, h]

end Canteen.ITA.HybridMismatch
