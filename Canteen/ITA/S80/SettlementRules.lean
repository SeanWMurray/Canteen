import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Paragraphs 80(2)(a), (k), (l) and (n) to (p): when a debt is settled, and whose debt it is

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-80-2-a-k-l-n-p.txt`):

**80(2)(a)** An obligation is settled when it is settled or extinguished, except by a bequest or inheritance or as
consideration for the issue of a share described in (b) of "excluded security" (a share issued under an agreement made
before 1994 to convert the debt).

**(k)** For an obligation in a foreign currency, the forgiven amount is determined at the exchange rate when the
obligation was issued (so the currency movement after issue is not forgiven; it is a 39(2) gain or loss instead).

**(l)** Where an amount paid on the principal of a commercial obligation leaves the debtor legally obliged to pay it to
another person (a guarantor who paid, say), that obligation is deemed a commercial obligation issued at the same time and
in the same circumstances as the original.

**(n)** Where a commercial debt obligation of a debtor who is a member of a partnership was treated, under its terms,
just before the settlement, as a debt owed by the partnership, it is considered issued by the partnership, not the
debtor. **(o)** Despite (n), where a person liable jointly with others is released but not all the others are, the part
that can reasonably be considered its share is considered issued by it and settled then, and not later.

**(p)** An individual's commercial debt obligation outstanding at death and settled later is deemed issued by the estate
(at the same time and in the same circumstances) if the estate was liable for it just before the settlement.

Exchange rates are given in basis points (Canadian dollars per 10,000 units of the currency), and amounts in the currency
in hundredths; whether the terms treat a debt as the partnership's, and a joint debtor's reasonable share, are facts.
-/

namespace Canteen.ITA.SettlementRules

open Canteen

/-! ## When an obligation is settled, (a) -/

inductive Ending where
  /-- Paid, forgiven, or otherwise settled or extinguished. -/
  | extinguished
  /-- By way of a bequest or inheritance. -/
  | bequest
  /-- As consideration for the issue of a share described in (b) of "excluded security". -/
  | convertedToExcludedShare
  /-- Still outstanding. -/
  | outstanding
  deriving Repr, DecidableEq, Inhabited

/-- (a): whether the obligation is settled. -/
def Ending.settled : Ending → Bool
  | .extinguished => true
  | _ => false

/-! ## Foreign currency obligations, (k) -/

structure ForeignObligation where
  /-- The lesser of the amount for which it was issued and its principal (A of "forgiven amount"), in the currency. -/
  principal : Nat
  /-- Paid in satisfaction of the principal (B), in the currency. -/
  paid : Nat
  /-- Exchange rates, in basis points, when the obligation was issued and when it was settled. -/
  issueRate : Nat
  settlementRate : Nat
  deriving Repr, DecidableEq, Inhabited

/-- (k): the forgiven amount in Canadian cents, at the rate on issue. -/
def ForeignObligation.forgiven (o : ForeignObligation) : Cents := (o.principal - o.paid) * o.issueRate / 10000

/-- What the forgiven amount would be at the settlement rate (which (k) rules out). -/
def ForeignObligation.atSettlementRate (o : ForeignObligation) : Cents := (o.principal - o.paid) * o.settlementRate / 10000

/-! ## A payment that creates a new obligation, (l) -/

structure Obligation where
  /-- When it was issued (a day number) and the circumstances, as a description. -/
  issuedOn : Nat
  circumstances : String
  principal : Cents
  commercial : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- (l): the obligation to repay the person who paid (a guarantor, say), if the debtor is legally obliged to. -/
def reimbursement (o : Obligation) (paid : Cents) (legallyObliged : Bool) : Option Obligation :=
  if o.commercial && legallyObliged then some { o with principal := paid } else none

/-! ## Whose obligation is settled, (n) to (p) -/

structure Facts where
  ending : Ending
  /-- (p): the debtor is an individual who died with the obligation outstanding, and the estate was liable for it just
  before the settlement. -/
  estateLiable : Bool := false
  /-- (n)(ii): the debtor (or the estate) is a member of a partnership at the settlement. -/
  member : Bool := false
  /-- (n)(iii): under the agreement, the obligation was treated just before the settlement as the partnership's debt. -/
  partnershipDebt : Bool := false
  /-- (o): the debtor is liable with others, and is released but not all of them are. -/
  releasedAlone : Bool := false
  deriving Repr, DecidableEq, Inhabited

inductive Issuer where
  | debtor
  | estate
  | partnership
  deriving Repr, DecidableEq, Inhabited

/-- (p): the person who issued it, before (n) and (o). -/
def person (f : Facts) : Issuer := if f.estateLiable then .estate else .debtor

/-- (n), (o): who is considered to have issued the settled obligation. -/
def issuer (f : Facts) : Issuer :=
  if f.member && f.partnershipDebt && !f.releasedAlone then .partnership else person f

/-- (o): the part settled now (its reasonable share), and the part left for the others (never settled for it later). -/
def settledNow (f : Facts) (principal share : Cents) : Cents := if f.releasedAlone then min share principal else principal

def leftForOthers (f : Facts) (principal share : Cents) : Cents := principal - settledNow f principal share

def explain (f : Facts) : Finding :=
  ⟨f.ending.settled, [
    if f.ending.settled then ⟨"The obligation is settled or extinguished, not by a bequest or inheritance or for an excluded security share.", "ITA 80(2)(a)"⟩
    else ⟨"The obligation is not settled: it is outstanding, or passes by a bequest or inheritance, or is converted into an excluded security share.", "ITA 80(2)(a)"⟩,
    match issuer f with
    | .partnership => ⟨"The debtor is a partner and the terms treated the debt as the partnership's: the partnership is considered the issuer.", "ITA 80(2)(n)"⟩
    | .estate => ⟨"The individual died with the debt outstanding and the estate was liable: the estate is deemed the issuer.", "ITA 80(2)(p)"⟩
    | .debtor =>
      if f.releasedAlone then ⟨"The debtor was released but not all its co-debtors: its share is its own obligation, settled now.", "ITA 80(2)(o)"⟩
      else ⟨"The debtor is the issuer.", "ITA 80(2)(n)"⟩], []⟩

/-! ## Truths -/

/-- (a): a debt that passes by bequest or inheritance is not settled. -/
theorem bequest_not_settled : Ending.bequest.settled = false := rfl

/-- (k): the rate at settlement does not change the forgiven amount. -/
theorem rate_at_issue (o : ForeignObligation) (r : Nat) :
    ({ o with settlementRate := r } : ForeignObligation).forgiven = o.forgiven := rfl

/-- (l): the new obligation keeps the original's issue time and circumstances. -/
theorem reimbursement_same_issue (o : Obligation) (p : Cents) :
    (reimbursement o p true).map (fun n => (n.issuedOn, n.circumstances)) =
      if o.commercial then some (o.issuedOn, o.circumstances) else none := by
  unfold reimbursement; cases o.commercial <;> rfl

/-- (n): a partner's debt treated as the partnership's is the partnership's, unless (o) applies. -/
theorem partnership_issues (f : Facts) (hm : f.member = true) (hp : f.partnershipDebt = true)
    (ho : f.releasedAlone = false) : issuer f = .partnership := by
  simp [issuer, hm, hp, ho]

/-- (o): a co-debtor released alone is never treated as releasing the partnership. -/
theorem released_alone_own (f : Facts) (h : f.releasedAlone = true) : issuer f ≠ .partnership := by
  unfold issuer person; simp [h]; split <;> simp

/-- (o): the part settled now and the part left for the others make up the obligation. -/
theorem split_whole (f : Facts) (principal share : Cents) :
    settledNow f principal share + leftForOthers f principal share = principal := by
  have h : settledNow f principal share ≤ principal := by
    unfold settledNow; split
    · exact Nat.min_le_right _ _
    · exact Nat.le_refl _
  exact Nat.add_sub_of_le h

/-- `explain` concludes what (a) decides. -/
theorem explain_sound (f : Facts) : (explain f).conclusion = f.ending.settled := rfl

end Canteen.ITA.SettlementRules
