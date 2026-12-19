import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Testamentary and inter vivos trusts, and a trust's eligible taxable capital gains (108(1))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-108-1-testamentary-trust.txt`):

**108(1) "testamentary trust"** in a year is a trust that arose on and as a consequence of an individual's death
(including a 248(9.1) trust), other than (a) one created by someone else; (b) one created after November 12, 1981 to
which, before the end of the year, property was contributed other than by an individual on or after and as a consequence
of the death; (c) one created before November 13, 1981 to which such property was contributed after June 28, 1982, or
whose property from such contributions (and substitutes), valued when acquired, exceeds its property contributed on the
death; or (d) one that after December 20, 2002 and before the end of the year incurs a debt owed to, or guaranteed by, a
beneficiary or another person not dealing at arm's length with a beneficiary, other than (i) to satisfy that party's
right to income, gains or capital, (ii) for services the party rendered, (iii) for a payment the party made for the
trust, repaid within 12 months by a transfer of property worth at least the principal, if the party would reasonably
have paid at arm's length (a condition that does not apply to an estate's payments in the first 12 months after the
death), or (iv) incurred before October 24, 2012 and settled by such a transfer within the transition period. **"inter
vivos trust"** is any other trust. **"eligible taxable capital gains"** of a trust for a year are the lesser of (a) its
annual gains limit (110.6(1)) and (b) its cumulative gains limit at the year end less its 104(21.2) designations for
earlier years.

Facts about the trust's creation, contributions and debts are given.
-/

namespace Canteen.ITA.TestamentaryTrust

open Canteen

inductive DebtKind where
  /-- (d)(i): to satisfy the party's right to income, gains or capital. -/
  | entitlement
  /-- (d)(ii): for services the party rendered. -/
  | services
  /-- (d)(iii): for a payment the party made for the trust; `repaid` by a transfer of property worth at least the
  principal within 12 months; `armsLength` the party would reasonably have paid at arm's length; `estateEarly` the trust
  is the estate and the payment was in the first 12 months after the death. -/
  | payment (repaid armsLength estateEarly : Bool)
  /-- (d)(iv): incurred before October 24, 2012 and settled by a transfer of property within the transition period. -/
  | settledTransitional
  /-- Any other debt, such as a loan. -/
  | other
  deriving Repr, DecidableEq, Inhabited

structure Debt where
  kind : DebtKind
  /-- Owed to or guaranteed by a beneficiary or a person not dealing at arm's length with a beneficiary. -/
  nonArmsLength : Bool
  deriving Repr, DecidableEq, Inhabited

/-- (d): the debt taints the trust. -/
def taints (d : Debt) : Bool :=
  d.nonArmsLength &&
    match d.kind with
    | .entitlement | .services | .settledTransitional => false
    | .payment r a e => !(r && (a || e))
    | .other => true

structure Trust where
  /-- Arose on and as a consequence of an individual's death. -/
  onDeath : Bool
  /-- (a): created by a person other than the individual. -/
  createdByOther : Bool := false
  /-- Created before November 13, 1981. -/
  pre1981 : Bool := false
  /-- (b), (c)(i): property contributed other than on and as a consequence of the death (for a pre-1981 trust, after
  June 28, 1982). -/
  otherContributions : Bool := false
  /-- (c)(ii): for a pre-1981 trust, value of property from other contributions and substitutes, at acquisition. -/
  otherValue : Cents := 0
  /-- (c)(ii): value of property contributed on the death and substitutes, at acquisition. -/
  deathValue : Cents := 0
  debts : List Debt := []
  deriving Repr, DecidableEq, Inhabited

/-- 108(1) "testamentary trust". -/
def testamentary (t : Trust) : Bool :=
  t.onDeath && !t.createdByOther && !t.otherContributions &&
    (!t.pre1981 || decide (t.otherValue ≤ t.deathValue)) && !(t.debts.any taints)

/-- 108(1) "inter vivos trust". -/
def interVivos (t : Trust) : Bool := !testamentary t

/-- 108(1) "eligible taxable capital gains". -/
def eligibleGains (annualLimit cumulativeLimit earlierDesignations : Cents) : Cents :=
  min annualLimit (cumulativeLimit - earlierDesignations)

def explain (t : Trust) : Finding :=
  ⟨testamentary t,
    [⟨if t.onDeath then "The trust arose on and as a consequence of a death." else "The trust did not arise on a death.",
      "ITA 108(1) testamentary trust"⟩,
     ⟨if t.createdByOther || t.otherContributions then "Someone other than the deceased created it or contributed to it."
      else "Only the deceased's property, on the death, went into it.", "ITA 108(1) testamentary trust (a) to (c)"⟩,
     ⟨if t.debts.any taints then "It owes or had guaranteed a non-excepted debt to a non-arm's length party."
      else "It has no tainting debt.", "ITA 108(1) testamentary trust (d)"⟩],
    ["how the trust was created", "every contribution", "every debt and guarantee"]⟩

/-! ## Truths -/

/-- A trust not arising on a death is always inter vivos. -/
theorem not_on_death (t : Trust) (h : t.onDeath = false) : interVivos t = true := by
  simp [interVivos, testamentary, h]

/-- A loan from a beneficiary taints the trust. -/
theorem beneficiary_loan (t : Trust) (h : ⟨.other, true⟩ ∈ t.debts) : testamentary t = false := by
  have : t.debts.any taints = true := List.any_eq_true.mpr ⟨_, h, rfl⟩
  simp [testamentary, this]

/-- Arm's length debts never taint. -/
theorem arms_length (d : Debt) (h : d.nonArmsLength = false) : taints d = false := by simp [taints, h]

/-- Distributions owed to beneficiaries never taint. -/
theorem entitlement_ok (b : Bool) : taints ⟨.entitlement, b⟩ = false := by simp [taints]

/-- A trust's eligible taxable capital gains never exceed its annual gains limit. -/
theorem gains_le (a c e : Cents) : eligibleGains a c e ≤ a := Nat.min_le_left _ _

/-- `explain` concludes testamentary exactly when the trust is. -/
theorem explain_sound (t : Trust) : (explain t).conclusion = testamentary t := rfl

end Canteen.ITA.TestamentaryTrust
