import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Registered plans: prohibited and non-qualified investments and advantages (207.04 to 207.07)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-207.04-207.07.txt`):

**207.04(1)**, **(2)** The controlling individual of a registered plan (a TFSA, RRSP, RRIF, RESP, RDSP or FHSA) pays a
tax of 50% of the fair market value of each property the trust acquires that is a prohibited or non-qualified
investment. **(3)** Property that is both is a prohibited investment only. **(4)** If the trust disposes of the property,
the tax is refunded for the year of disposition, unless the controlling individual knew or ought to have known at
acquisition, or the property was not disposed of by the end of the year after the tax arose (or a later time the
Minister allows). **(5)** Several people entitled to one refund share it. **(6)** RDSP holders and RESP subscribers are
jointly liable. **207.05(1)**, **(2)** An advantage extended to the controlling individual, the trust or a non-arm's-length
person is taxed at its value: a benefit's fair market value, a loan's amount, or a registered plan strip's amount;
**(3)** paid by the controlling individuals jointly, or by the issuer, carrier or promoter if it (or a non-arm's-length
person) extended it. **207.06(1)**, **(3)** The Minister may waive TFSA excess or non-resident tax (207.02, 207.03) or FHSA
excess tax (207.021) arising from reasonable error if the excess and its income are distributed without delay; **(2)**
and 207.04 or 207.05 tax where just and equitable, having regard to reasonable error, other tax on the same
transactions, and payments from the plan. **207.061** A TFSA holder includes in income the income on an excess so
distributed. **207.07(1)** The return is filed and the tax less any allowable refund paid before July of the next year;
**(1.1)** a joint holder's payment and return discharge and count for the others; **(2)** a refund is made on assessment
if the return was filed within three years.

The classification of each property, knowledge, the advantage and its value, and the Minister's decisions are facts. The
securities lending exception (207.04(7)) and the 2013 transitional election (207.05(4)) are not encoded.
-/

namespace Canteen.ITA.PlanInvestments

open Canteen

inductive Plan where
  | tfsa | rrsp | rrif | resp | rdsp | fhsa
  deriving Repr, DecidableEq, Inhabited

/-- What a property is for the trust. -/
inductive Status where
  | qualified | nonQualified | prohibited
  deriving Repr, DecidableEq, Inhabited

/-- 207.04(3): both is prohibited. -/
def status (prohibited nonQualified : Bool) : Status :=
  if prohibited then .prohibited else if nonQualified then .nonQualified else .qualified

/-- One acquisition by the trust. -/
structure Acquisition where
  plan : Plan
  year : Nat
  fmv : Cents
  prohibited : Bool := false
  nonQualified : Bool := false
  /-- The controlling individual knew or ought to have known when it was acquired. -/
  knew : Bool := false
  /-- The calendar year the trust disposes of it, if it has. -/
  disposedIn : Option Nat := none
  /-- The Minister allows a disposition later than the end of the next year. -/
  extended : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 207.04(1), (2). -/
def tax (a : Acquisition) : Cents :=
  if status a.prohibited a.nonQualified = .qualified then 0 else a.fmv * 50 / 100

/-- 207.04(4): the refund, for the year of disposition. -/
def refund (a : Acquisition) : Cents :=
  match a.disposedIn with
  | none => 0
  | some d => if !a.knew && (decide (d ≤ a.year + 1) || a.extended) then tax a else 0

/-- 207.04(6), 207.05(3): who pays, when the plan has several holders or subscribers. -/
def jointlyLiable (p : Plan) : Bool := p = .rdsp || p = .resp

/-- An advantage. -/
inductive Advantage where
  | benefit (fmv : Cents)
  | loan (amount : Cents)
  | strip (amount : Cents)
  deriving Repr, DecidableEq, Inhabited

/-- 207.05(2). -/
def advantageTax : Advantage → Cents
  | .benefit v | .loan v | .strip v => v

inductive Payer where
  | controllingIndividuals | issuer
  deriving Repr, DecidableEq, Inhabited

/-- 207.05(3). -/
def advantagePayer (byIssuer : Bool) : Payer := if byIssuer then .issuer else .controllingIndividuals

/-- 207.06(1), (3): the TFSA and FHSA waiver may be granted on reasonable error and a prompt distribution of the excess and
its income. -/
def mayWaiveExcess (reasonableError : Bool) (distributed excess income : Cents) : Bool :=
  reasonableError && decide (excess + income ≤ distributed)

/-- 207.07(1)(b): the amount to pay with the return. -/
def balanceDue (taxes allowableRefund : Cents) : Cents := taxes - allowableRefund

/-- 207.07(1): the return and payment are due by June 30 of the next calendar year. -/
def dueYear (year : Nat) : Nat := year + 1

/-- 207.07(2): a refund on assessment needs a return filed within three years. -/
def refundable (year filedIn : Nat) : Bool := decide (filedIn ≤ year + 3)

def explain (a : Acquisition) : Finding :=
  let c := formatCents
  ⟨tax a > 0,
    [⟨s!"Status {repr (status a.prohibited a.nonQualified)}; tax {c (tax a)}.", "ITA 207.04(1) to (3)"⟩,
      ⟨s!"Refund on disposition {c (refund a)}.", "ITA 207.04(4)"⟩,
      ⟨s!"Return and balance due by June 30, {dueYear a.year}.", "ITA 207.07(1)"⟩],
    ["the property's status", "knowledge at acquisition", "the year of disposition"]⟩

/-! ## Truths -/

/-- A property both prohibited and non-qualified is prohibited. -/
theorem both_prohibited : status true true = .prohibited := rfl

/-- The tax is half the value, or nothing. -/
theorem tax_le (a : Acquisition) : tax a ≤ a.fmv := by
  have key : ∀ x : Nat, x * 50 / 100 ≤ x := by intro x; omega
  unfold tax; split
  · exact Nat.zero_le _
  · exact key _

/-- The refund never exceeds the tax. -/
theorem refund_le (a : Acquisition) : refund a ≤ tax a := by
  unfold refund; split
  · exact Nat.zero_le _
  · split
    · exact Nat.le_refl _
    · exact Nat.zero_le _

/-- Knowing at the start means no refund. -/
theorem knew_no_refund (a : Acquisition) (h : a.knew = true) : refund a = 0 := by
  unfold refund; split <;> simp [h]

/-- Holding on past the next year, without the Minister's leave, means no refund. -/
theorem late_no_refund (a : Acquisition) (d : Nat) (hd : a.disposedIn = some d) (h : a.year + 1 < d)
    (he : a.extended = false) : refund a = 0 := by
  simp [refund, hd, he, show ¬ d ≤ a.year + 1 by omega]

/-- An advantage extended by the issuer is the issuer's tax. -/
theorem issuer_pays : advantagePayer true = .issuer := rfl

/-- The balance due never exceeds the tax. -/
theorem balance_le (t r : Cents) : balanceDue t r ≤ t := Nat.sub_le _ _

/-- `explain` concludes a tax exactly when there is one. -/
theorem explain_sound (a : Acquisition) : (explain a).conclusion = decide (tax a > 0) := rfl

end Canteen.ITA.PlanInvestments
