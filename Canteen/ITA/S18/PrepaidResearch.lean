import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Prepaid scientific research: arm's length contract payments, and deferral to the year the work relates to: 18(9)(d),
# (e)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-18-9-d-e.txt`):

**18(9)(d)** For 18(9)(a), an outlay does not include a 37(1)(a)(ii) or (iii) payment (to a corporation, approved
association, university or the like for scientific research) made to an arm's length person or partnership, unless it
is a 37(1)(a)(i) expenditure; such a prepayment is not deferred. **(e)** For section 37 and "qualified expenditure" in
127(9), the part of an expenditure in a year that would have been deductible under section 37 but for 18(9)(a) is made
in the later year to which it reasonably relates, not in the year paid.

Each payment's character, the payee's relationship and its allocation over years are given. 18(9)(c) (for the repealed
section 37.1) is not encoded.
-/

namespace Canteen.ITA.PrepaidResearch

open Canteen

inductive Payee where
  | armsLength
  | nonArmsLength
  deriving Repr, DecidableEq, Inhabited

structure Payment where
  /-- A 37(1)(a)(ii) or (iii) payment. -/
  contractPayment : Bool
  /-- Also a 37(1)(a)(i) expenditure (on research carried on by or for the taxpayer). -/
  directExpenditure : Bool := false
  payee : Payee
  /-- The amounts relating to this year and to each later year, in order. -/
  thisYear : Cents
  laterYears : List Cents
  deriving Repr, DecidableEq, Inhabited

/-- 18(9)(d): whether 18(9)(a) defers the prepayment. -/
def Payment.deferred (p : Payment) : Bool :=
  !(p.contractPayment && p.payee == .armsLength && !p.directExpenditure)

/-- What is made in the year paid, for section 37 and 127(9). -/
def Payment.madeNow (p : Payment) : Cents := if p.deferred then p.thisYear else p.thisYear + p.laterYears.sum

/-- 18(9)(e): what is made in each later year. -/
def Payment.madeLater (p : Payment) : List Cents := if p.deferred then p.laterYears else p.laterYears.map (fun _ => 0)

theorem arms_length_contract_now (p : Payment) (h : p.contractPayment = true) (hp : p.payee = .armsLength)
    (hd : p.directExpenditure = false) : p.madeNow = p.thisYear + p.laterYears.sum := by
  simp [Payment.madeNow, Payment.deferred, h, hp, hd]

theorem total_kept (p : Payment) : p.madeNow + (p.madeLater).sum = p.thisYear + p.laterYears.sum := by
  unfold Payment.madeNow Payment.madeLater
  split
  · rfl
  · have h0 : ∀ l : List Cents, (l.map (fun _ => (0 : Cents))).sum = 0 := by
      intro l; induction l with
      | nil => rfl
      | cons x xs ih => simp [ih]
    rw [h0]; rfl

def explain (p : Payment) : Finding :=
  ⟨p.deferred,
    [⟨if p.deferred then s!"Prepaid research: {formatCents p.thisYear} now, the rest in the years it relates to."
      else "An arm's length contract payment: not deferred.", "ITA 18(9)(d), (e)"⟩], []⟩

end Canteen.ITA.PrepaidResearch
