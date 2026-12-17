import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S12.Inducements

/-!
# Amounts prescribed out of 12(1)(x): Regulation 7300

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-7300.txt`):

**7300** For 12(1)(x), a prescribed amount is (a) an amount paid to a corporation by the Native Economic Development
Board under the Native Economic Development Program, or under the Aboriginal Capital Corporation Program, where all its
shares are owned by (or held in trust exclusively for) aboriginal individuals, by a corporation so owned, or by a
combination of these, and its purpose is to provide loans, loan guarantees, bridge financing, venture capital, lease
financing, surety bonding or similar financing to aboriginal enterprises; (b) prescribed assistance under Regulation
6702 (provincial venture capital and labour-sponsored share credits); (c) the forgiven portion of a student loan under
section 9.2 of the *Canada Student Financial Assistance Act* or 11.1 of the *Canada Student Loans Act*, and (c.1) under a
provincial program that would qualify if those sections applied to it; (d) an emissions allowance issued to the taxpayer
under the laws of Canada or a province; and (e) a non-repayable contribution for battery cell or module production in
Canada paid under the special contribution agreements of May 5, 2023 with 1000511515 Ontario Inc. or of July 5, 2023 with
NextStar Energy Inc.

The program, ownership, purpose and agreement are given.
-/

namespace Canteen.ITA.PrescribedInducements

open Canteen

/-- Who owns all the shares of a corporation receiving (a) funding. -/
inductive Owners where
  /-- Aboriginal individuals, trusts exclusively for them, corporations so owned, or a combination. -/
  | aboriginal
  | other
  deriving Repr, DecidableEq, Inhabited

inductive Kind where
  /-- (a): from the Native Economic Development Board or the Aboriginal Capital Corporation Program, to a corporation
  with these owners, whose purpose is financing aboriginal enterprises. -/
  | aboriginalCapital (owners : Owners) (financingPurpose : Bool)
  /-- (b): Regulation 6702 prescribed assistance. -/
  | ventureCapitalAssistance
  /-- (c), (c.1): forgiven student loan, federal or a matching provincial program. -/
  | studentLoanForgiveness (federalOrMatching : Bool)
  /-- (d): an emissions allowance issued under federal or provincial law. -/
  | emissionsAllowance
  /-- (e): a battery production contribution under one of the two 2023 special contribution agreements. -/
  | batteryContribution (namedAgreement : Bool)
  | other
  deriving Repr, DecidableEq, Inhabited

def Kind.prescribed : Kind → Bool
  | .aboriginalCapital o p => o == .aboriginal && p
  | .ventureCapitalAssistance | .emissionsAllowance => true
  | .studentLoanForgiveness m | .batteryContribution m => m
  | .other => false

/-- The 12(1)(x) facts with a prescribed amount excluded. -/
def withPrescribed (f : Inducements.Facts) (k : Kind) : Inducements.Facts :=
  if k.prescribed then { f with excluded := f.amount } else f

def explain (k : Kind) : Finding :=
  ⟨k.prescribed,
    [⟨if k.prescribed then "A prescribed amount: not included under 12(1)(x)." else "Not a prescribed amount.",
      "ITR 7300"⟩],
    ["the program", "the ownership", "the purpose", "the agreement"]⟩

/-! ## Truths -/

/-- A prescribed amount is never included under 12(1)(x). -/
theorem prescribed_excluded (f : Inducements.Facts) (k : Kind) (h : k.prescribed = true) :
    Inducements.inclusion (withPrescribed f k) = 0 := by
  simp only [withPrescribed, h, ite_true, Inducements.inclusion]
  split
  · exact Nat.sub_eq_zero_of_le (Nat.le_add_right _ _)
  · rfl

/-- Aboriginal capital corporation funding is prescribed only for an aboriginal-owned financing corporation. -/
theorem other_owners (p : Bool) : (Kind.aboriginalCapital .other p).prescribed = false := rfl

/-- Without a prescribed kind the facts are unchanged. -/
theorem other_unchanged (f : Inducements.Facts) : withPrescribed f .other = f := rfl

/-- `explain` concludes whether the amount is prescribed. -/
theorem explain_sound (k : Kind) : (explain k).conclusion = k.prescribed := rfl

end Canteen.ITA.PrescribedInducements
