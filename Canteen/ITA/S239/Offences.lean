import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Offences: evasion, false refund claims, failure to file or comply, shelter numbers, confidentiality, and designated
# numbers: 237(1.1) to (3), 238, 239

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-237-1.1-3-238-239.txt`):

**237(1.1), (1.2)** Every person and partnership gives its *designated number* (an individual's SIN, a trust's account
number, otherwise the business number) in its returns and to anyone needing it for an information return. **(2)** That
filer makes a reasonable effort to get it and does not use or communicate it without consent except as the Act
requires; **(3)** but may give it to a related person who needs it for an information return.

**238(1)** Failing to file a return, or to comply with 116(3), 127(3.1), (3.2), 147.1(7), 153(1), 230 to 232, 244.7,
267 or a compliance order, is an offence: a fine of $1,000 to $25,000, or that fine and up to 12 months' imprisonment.
**(2)** The court may order compliance. **(3)** A person convicted is not liable for the 162 or 227 penalty for the same
failure unless assessed or demanded before the information was laid.

**239(1)** False statements, destroying records, false entries or omissions, wilful evasion, or conspiring to do so:
on summary conviction, a fine of 50% to 200% of the tax sought to be evaded, or that fine and up to 2 years. **(1.1)**
The same for obtaining or claiming a refund or credit not due, on the excess. **(2)** On indictment, at the Attorney
General's election: a fine of 100% to 200% and up to 5 years. **(2.1)** Wilfully giving a wrong tax shelter number:
100% to 200% of the investor's cost, up to 2 years, or both. **(2.2), (2.21), (2.3)** Breaching confidentiality, or
misusing a business number, SIN or trust account number: a fine up to $5,000, up to 12 months, or both. **(3)** A
person convicted is not liable for a 162, 163, 163.2 or 163.3 penalty for the same contravention unless assessed before
the information was laid. **(4)** The Minister may stay a Tax Court appeal on substantially the same facts pending the
prosecution. **(5)** The tax evaded is determined without 120(2.2).

The facts, the conviction and the tax sought to be evaded are given. Imprisonment is in months.
-/

namespace Canteen.ITA.Offences

open Canteen

/-! ## Designated numbers, 237(1.1) to (3) -/

inductive Holder where
  | individual | trust | other
  deriving Repr, DecidableEq, Inhabited

inductive Number where
  | socialInsurance | trustAccount | business
  deriving Repr, DecidableEq, Inhabited

/-- 237(1.2). -/
def designatedNumber : Holder → Number
  | .individual => .socialInsurance
  | .trust => .trustAccount
  | .other => .business

/-- 237(2)(b), (3): the filer may use or communicate the number. -/
def mayCommunicate (requiredByAct consent toRelatedFilerNeedingIt : Bool) : Bool :=
  requiredByAct || consent || toRelatedFilerNeedingIt

/-! ## Sentences, 238(1), 239(1) to (2.3) -/

inductive Offence where
  /-- 238(1): failure to file or comply. -/
  | failureToComply
  /-- 239(1): evasion, with the tax sought to be evaded (without 120(2.2), 239(5)). -/
  | evasion (taxSought : Cents)
  /-- 239(1.1): a refund or credit claimed and the amount due. -/
  | falseRefund (claimed entitled : Cents)
  /-- 239(2.1): a wrong shelter number, with the investor's cost of the interest. -/
  | shelterNumber (cost : Cents)
  /-- 239(2.2), (2.21), (2.3): confidentiality, and misuse of a designated number. -/
  | confidentiality
  deriving Repr, DecidableEq, Inhabited

inductive Procedure where
  | summary | indictment
  deriving Repr, DecidableEq, Inhabited

structure Sentence where
  fineMin : Cents
  fineMax : Cents
  /-- Whether a fine must be imposed (imprisonment only in addition), or may be replaced by imprisonment. -/
  fineMandatory : Bool
  maxPrisonMonths : Nat
  deriving Repr, DecidableEq, Inhabited

/-- The amount the percentages apply to. -/
def Offence.base : Offence → Cents
  | .evasion t => t
  | .falseRefund c e => c - e
  | .shelterNumber k => k
  | _ => 0

/-- The sentence range, or none where the offence cannot be prosecuted that way. -/
def sentence (o : Offence) : Procedure → Option Sentence
  | .summary => some <| match o with
    | .failureToComply => ⟨1000_00, 25000_00, true, 12⟩
    | .evasion _ | .falseRefund _ _ => ⟨o.base / 2, 2 * o.base, true, 24⟩
    | .shelterNumber _ => ⟨o.base, 2 * o.base, false, 24⟩
    | .confidentiality => ⟨0, 5000_00, false, 12⟩
  | .indictment => match o with
    | .evasion _ | .falseRefund _ _ => some ⟨o.base, 2 * o.base, true, 60⟩
    | _ => none

/-- 238(3), 239(3): a civil penalty for the same contravention survives a conviction only if assessed (or demanded)
before the information was laid. -/
def civilPenaltyStands (convicted assessedBeforeInformation : Bool) : Bool := !convicted || assessedBeforeInformation

/-- 239(4): the Tax Court appeal is stayed. -/
def appealStayed (sameFacts ministerFiles : Bool) : Bool := sameFacts && ministerFiles

private theorem half_le (b : Nat) : b / 2 ≤ 2 * b := Nat.le_trans (Nat.div_le_self _ _) (by omega)
private theorem le_two (b : Nat) : b ≤ 2 * b := by omega

theorem fine_range (o : Offence) (p : Procedure) (s : Sentence) (h : sentence o p = some s) :
    s.fineMin ≤ s.fineMax := by
  cases p <;> cases o <;> simp [sentence] at h <;> subst h <;> first
    | exact half_le _ | exact le_two _ | decide

theorem penalty_without_conviction (a : Bool) : civilPenaltyStands false a = true := rfl

def explain (o : Offence) (p : Procedure) : Finding :=
  match sentence o p with
  | some s =>
    ⟨true, [⟨s!"A fine of {formatCents s.fineMin} to {formatCents s.fineMax} and up to {s.maxPrisonMonths} months.",
      "ITA 238, 239"⟩], []⟩
  | none => ⟨false, [⟨"The offence is not prosecuted that way.", "ITA 239(2)"⟩], []⟩

end Canteen.ITA.Offences
