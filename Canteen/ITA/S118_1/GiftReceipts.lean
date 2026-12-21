import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Gifts: receipts and certificates, the order of carried-forward gifts, reassessment, and the 2025 extension (118.1(2),
(2.1), (28), (29))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118.1-2-2.1-28-29.txt`):

**118.1(2)** A gift counts only if a receipt with prescribed information is filed, plus the 33(1) Cultural Property
Export and Import Act certificate for a cultural gift, or both certificates for an ecological gift. **(2.1)** Gifts of
earlier years are claimed before those of later years. **(28)** If (26) applies to a returned gift, any person's return
may be reassessed as far as it relates to the transfer. **(29)** A cash, cheque, card, money order or electronic gift
made from the end of a taxation year that ended after November 14, 2024 and before 2025 until the end of February 2025
is deemed made in that year (not 2025) if it would have been creditable then and is claimed for that year, unless it
was made by payroll deduction or by the will of an individual who died after 2024.

Dates are YYYYMMDD numbers; the receipts, certificates, form of payment and claims are given.
-/

namespace Canteen.ITA.GiftReceipts

open Canteen

inductive Kind where
  | charitable | cultural | ecological
  deriving Repr, DecidableEq

/-- (2): the evidence filed. -/
structure Evidence where
  receipt : Bool
  culturalCertificate : Bool := false
  ecologicalCertificates : Nat := 0
  deriving Repr, DecidableEq

def counts (k : Kind) (e : Evidence) : Bool :=
  e.receipt && match k with
    | .charitable => true
    | .cultural => e.culturalCertificate
    | .ecological => decide (2 ≤ e.ecologicalCertificates)

/-- (2.1): apply a claim to gifts carried from earlier years, oldest first. -/
def applyOldestFirst : List Cents → Cents → List Cents
  | [], _ => []
  | g :: gs, r => min g r :: applyOldestFirst gs (r - min g r)

/-- (28): whether a return may be reassessed. -/
def reassessable (subsection26Applies relatesToTransfer : Bool) : Bool := subsection26Applies && relatesToTransfer

inductive Payment where
  | cash | cheque | creditCard | moneyOrder | electronic | securities | other
  deriving Repr, DecidableEq

def cashLike : Payment → Bool
  | .securities | .other => false
  | _ => true

/-- (29): a gift made in the extension window. -/
structure LateGift where
  /-- The date the gift was made (YYYYMMDD). -/
  date : Nat
  /-- The end of the individual's taxation year (YYYYMMDD) that ended after November 14, 2024 and before 2025. -/
  yearEnd : Nat
  wouldBeCreditable : Bool
  claimedForThatYear : Bool
  payment : Payment
  payroll : Bool := false
  byWillAfter2024Death : Bool := false
  deriving Repr, DecidableEq

def LateGift.inWindow (g : LateGift) : Bool :=
  decide (20241114 < g.yearEnd) && decide (g.yearEnd < 20250101) && decide (g.yearEnd < g.date) &&
    decide (g.date < 20250301)

def LateGift.deemedEarlier (g : LateGift) : Bool :=
  g.inWindow && g.wouldBeCreditable && g.claimedForThatYear && cashLike g.payment && !g.payroll &&
    !g.byWillAfter2024Death

def explain (g : LateGift) : Finding :=
  ⟨g.deemedEarlier,
    [⟨if g.inWindow then "The gift was made after the year end and before March 2025."
        else "The gift was not made in the extension window.", "ITA 118.1(29)"⟩,
     ⟨if cashLike g.payment then "It was given in cash or an equivalent." else "It was not given in cash.",
        "ITA 118.1(29)(c)"⟩,
     ⟨if g.claimedForThatYear then "It is claimed for the earlier year." else "It is not claimed for that year.",
        "ITA 118.1(29)(b)"⟩,
     ⟨if g.payroll || g.byWillAfter2024Death then "It was made by payroll deduction or by will."
        else "It was not made by payroll deduction or by will.", "ITA 118.1(29)(d)"⟩],
    ["the gift's date, form and claim"]⟩

/-! ## Truths -/

/-- Without a receipt nothing counts. -/
theorem no_receipt (k : Kind) (e : Evidence) (h : e.receipt = false) : counts k e = false := by
  simp [counts, h]

/-- The claims applied to carried-forward gifts never exceed the claim. -/
theorem applied_le (gs : List Cents) (r : Cents) : (applyOldestFirst gs r).sum ≤ r := by
  induction gs generalizing r with
  | nil => simp [applyOldestFirst]
  | cons g gs ih =>
    simp only [applyOldestFirst, List.sum_cons]
    have h := ih (r - min g r)
    have key : ∀ a b c : Nat, c ≤ b - min a b → min a b + c ≤ b := by intro a b c h; omega
    exact key _ _ _ h

/-- A gift of shares is never moved back to 2024. -/
theorem securities_not (g : LateGift) (h : g.payment = .securities) : g.deemedEarlier = false := by
  simp [LateGift.deemedEarlier, cashLike, h]

/-- `explain` concludes the gift is moved exactly when it is. -/
theorem explain_sound (g : LateGift) : (explain g).conclusion = g.deemedEarlier := rfl

end Canteen.ITA.GiftReceipts
