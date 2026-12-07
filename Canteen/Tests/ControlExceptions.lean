import Canteen.ITA.S256.ControlExceptions

/-!
# Tests: 256(1.6), (3) to (5), (5.11), (6) to (6.2), (8.1)

Constructed examples.
-/

namespace Canteen.Tests.ControlExceptions

open Canteen Canteen.ITA Canteen.ITA.ControlExceptions

-- (1.6): an investor's $500,000 specified-class preferred shares (PUC $500,000, redeemable at $520,000) drop out and are
-- a $520,000 liability; the common shares remain.
def shares : List Share :=
  [{ owner := 1, value := 100000_00 },
    { owner := 2, value := 500000_00, specified := true, paidUpCapital := 500000_00, redemptionAmount := 520000_00 }]
example : (counted shares).map (·.owner) = [1] ∧ deemedLiability shares = 520000_00 := by decide

-- (6), (3): a lender holding voting control of a borrower only as security, under an enforceable agreement returning
-- control to the arm's length founder on repayment: not control, and not associated (the Minister satisfied).
def security : Safeguard := ⟨true, true, true⟩
example : controls true security = false ∧ associatedThroughControl true true security = false := by decide
-- Without the agreement: control.
example : controls true { security with enforceableAgreement := false } = true := by decide

-- (4): one trust company the executor of two unrelated people's estates: not associated; of a husband's and wife's: yes.
example : executorAssociated true false true = false ∧ executorAssociated true true true = true := by decide
-- (5): a corporate trustee whose settlor controls it: associated; otherwise not.
example : trusteeAssociated true true = true ∧ trusteeAssociated true false = false := by decide

-- (5.11): no board rights, but the company depends economically on the person: influence.
example : influence false [false, true] = true ∧ influence false [] = false := by decide

-- (6.1)(a): Opco (3) is controlled by Holdco (2), controlled by Ms. A (1): both control Opco.
def parent : Nat → Option Nat
  | 3 => some 2
  | 2 => some 1
  | 5 => some 4
  | _ => none
example : controllers parent 5 3 = [2, 1] := by decide
-- (b): a group of Holdco (2) and Bco (5): also the groups {1, 5}, {2, 4} and {1, 4}.
example : groups parent [2, 5] = [[2, 5], [2, 4], [1, 5], [1, 4]] := by decide

-- (8.1): a co-operative's 300 members deemed to hold one share each.
example : (participantShares [(7, 1), (8, 1)]).length = 2 := by decide

example : (explain true security).conclusion = false := by decide

end Canteen.Tests.ControlExceptions
