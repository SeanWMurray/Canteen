import Canteen.ITA.S80.DebtForgiveness

/-!
# Section 80.02: distress preferred shares

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-80.02.txt`):

**80(1) "distress preferred share"** A share that would be a term preferred share because of paragraph (e) of that
definition (a share issued in financial difficulty, in place of debt). It is a *commercial obligation*, so section 80
applies when it is settled.

**80.02(2)** For the issuer, (a) the share's principal amount is the amount for which it was issued, and (b) that amount
is what it was issued for, plus later increases in its paid-up capital, less amounts paid on reductions of its paid-up
capital (other than as deemed dividends); (c) it is settled when redeemed, acquired or cancelled, and (d) a payment on a
paid-up capital reduction is paid on its principal to the extent it would be proceeds of disposition.

**(3)** Settling a commercial debt in part for a distress preferred share pays the debt to the lesser of its principal
and the share's paid-up capital increase, which is the share's issue amount. **(4)** Settling the share for a commercial
debt pays it to the debt's principal (the debt being issued for its principal). **(5)** Settling it for another
distress preferred share pays it to that share's paid-up capital increase (its issue amount). **(6)** Settling it for
another share or a non-commercial obligation pays it to that property's value. **(7)** When it stops being a distress
preferred share, it is settled for its value.
-/

namespace Canteen.ITA.DistressPreferredShares

open Canteen.ITA

structure Share where
  /-- (2)(b)(i): the amount for which it was issued (from (3)(b) or (5)(b) where it settled a debt or share). -/
  issuedFor : Cents
  /-- (2)(b)(ii), (iii): later paid-up capital increases, and the amounts paid on paid-up capital reductions that
  were not deemed dividends. -/
  pucIncreases : Cents := 0
  pucReturned : Cents := 0
  deriving Repr

/-- (2)(a), (b): its principal amount, and the amount for which it is deemed issued. -/
def Share.amount (s : Share) : Cents := (s.issuedFor + s.pucIncreases) - s.pucReturned

inductive Consideration where
  /-- (4): a commercial debt obligation of the issuer, by principal. -/
  | debt (principal : Cents)
  /-- (5): another distress preferred share, by its paid-up capital increase. -/
  | distressShare (pucIncrease : Cents)
  /-- (6): another share or non-commercial obligation, at its value. -/
  | other (value : Cents)
  /-- (2)(d): money paid on a paid-up capital reduction, to the extent it is proceeds of disposition. -/
  | money (proceeds : Cents)
  deriving Repr

def Consideration.paid : Consideration → Cents
  | .debt p => p
  | .distressShare i => i
  | .other v => v
  | .money m => m

/-- The section 80 facts for settling the share: its amount is both its issue amount and its principal. -/
def settlement (s : Share) (cs : List Consideration) : DebtForgiveness.Facts :=
  { issuedFor := s.amount, principal := s.amount, paid := (cs.map (·.paid)).sum }

/-- (3): settling a commercial debt in part with a distress preferred share: the amount paid by the share, which is
also the share's issue amount. -/
def paidByShare (debtPrincipal pucIncrease : Cents) : Cents := min debtPrincipal pucIncrease

/-- (3): the section 80 facts for settling the debt with the share and other consideration. -/
def debtSettlement (issuedFor principal pucIncrease otherPaid : Cents) : DebtForgiveness.Facts :=
  { issuedFor := issuedFor, principal := principal, paid := paidByShare principal pucIncrease + otherPaid }

/-- (7): the share stops being a distress preferred share. -/
def ceases (s : Share) (value : Cents) : DebtForgiveness.Facts := settlement s [.other value]

/-! ## Results -/

theorem forgiven_le (s : Share) (cs : List Consideration) :
    DebtForgiveness.forgiven (settlement s cs) ≤ s.amount := by
  unfold DebtForgiveness.forgiven settlement
  split
  · exact Nat.zero_le _
  · exact Nat.le_trans (Nat.sub_le _ _) (Nat.min_le_left _ _)

private theorem nil_sub (a b : Nat) (h : a ≤ b) : min a a - (b + 0) = 0 := by omega

/-- (3): exchanging a debt for a distress preferred share with paid-up capital of at least the principal forgives
nothing. -/
theorem debt_for_share (i p u : Cents) (h : p ≤ u) (hi : i = p) :
    DebtForgiveness.forgiven (debtSettlement i p u 0) = 0 := by
  subst hi
  simp only [DebtForgiveness.forgiven, debtSettlement, paidByShare, Nat.min_eq_left h, Nat.add_zero]
  split
  · rfl
  · simp

/-- (4), (5): settling the share for a debt or another share carrying its full amount forgives nothing. -/
theorem full_exchange (s : Share) (c : Consideration) (h : s.amount ≤ c.paid) :
    DebtForgiveness.forgiven (settlement s [c]) = 0 := by
  simp only [DebtForgiveness.forgiven, settlement, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  split
  · rfl
  · show min s.amount s.amount - (c.paid + 0 + 0) = 0
    rw [Nat.add_zero]
    exact nil_sub _ _ h

/-- (7): a share worth its amount when it ceases forgives nothing. -/
theorem ceases_at_value (s : Share) (v : Cents) (h : s.amount ≤ v) : DebtForgiveness.forgiven (ceases s v) = 0 :=
  full_exchange s (.other v) h

/-- (2)(b): returning paid-up capital reduces the share's amount, and so what a later settlement can forgive. -/
theorem returned_reduces (s : Share) (r : Cents) : ({ s with pucReturned := s.pucReturned + r } : Share).amount ≤ s.amount := by
  unfold Share.amount
  exact Nat.sub_le_sub_left (Nat.le_add_right _ _) _

def explain (s : Share) (cs : List Consideration) : Finding :=
  let f := DebtForgiveness.forgiven (settlement s cs)
  ⟨f > 0, [⟨s!"Settling a distress preferred share of {formatCents s.amount}: forgiven amount {formatCents f}.",
    "ITA 80.02(2), (4)-(6); 80(1)"⟩], []⟩

end Canteen.ITA.DistressPreferredShares
