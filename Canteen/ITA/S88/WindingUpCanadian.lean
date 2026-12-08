import Canteen.ITA.S89.CapitalDividendAccount

/-!
# Subsection 88(2): winding up a Canadian corporation

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-88-2-2.1.txt`):

**88(2)** Where a Canadian corporation (other than a subsidiary wound up under 88(1)) is wound up and, at a
particular time, all or substantially all its property is distributed to its shareholders: (a) for its
capital dividend account (and the other accounts) immediately before then, (iv) its taxation year is
deemed to end and a new one to begin, and (v) each property so distributed is deemed disposed of
immediately before the end of that year for its fair market value; (b) where 84(2) deems it to pay a
winding-up dividend: (i) the portion not exceeding the capital dividend account immediately before is,
for an 83(2) election and, if elected, for all purposes, a separate dividend; (ii) the portion equal to the
lesser of its pre-1972 capital surplus on hand and the excess of the dividend over the elected portion is
not a dividend; (iii) the rest is a separate taxable dividend; and (iv) each holder receives its proportion
of each separate dividend, by shares held.

**88(2.1)** "pre-1972 capital surplus on hand" (gains accrued before 1972 on property held then, and the like) is given.
The 84(2) dividend is given (`WindingUpDividend.dividendPaid`). The capital dividend account is computed with the
distributed properties' deemed dispositions at fair market value added ((a)(v)). Amounts are in half-cents, as in
`CapitalDividendAccount`. The capital gains dividend accounts of (a)(i.1), (ii) and 133(7.1), and (c), are not encoded
(131(1) itself is in `MutualFundCorporations`).
-/

namespace Canteen.ITA.WindingUpCanadian

open Canteen.ITA.CapitalDividendAccount (account)
open CapitalGains (HalfCents Disposition formatHalfCents)

structure Facts where
  /-- A Canadian corporation, not a subsidiary wound up under 88(1). -/
  canadianNot88_1 : Bool := true
  /-- All or substantially all its property distributed at the particular time. -/
  substantiallyAll : Answer := .fact true
  /-- The capital dividend account facts before (a)(v). -/
  cda : CapitalDividendAccount.Facts
  /-- (a)(v): the properties distributed, deemed disposed of at fair market value. -/
  distributed : List Disposition := []
  /-- The 84(2) winding-up dividend, in cents. -/
  dividend : Cents
  /-- (b)(i): an 83(2) election is made on the capital dividend portion. -/
  elected : Bool := true
  /-- (b)(ii): the pre-1972 capital surplus on hand immediately before, in cents. -/
  pre1972 : Cents := 0
  deriving Repr, Inhabited

def applies (f : Facts) : Bool := f.canadianNot88_1 && f.substantiallyAll.value

/-- (a): the account immediately before, with the deemed dispositions. -/
def accountBefore (f : Facts) : HalfCents := account { f.cda with dispositions := f.cda.dispositions ++ f.distributed }

/-- (b)(i): the capital dividend, where elected. -/
def capitalPart (f : Facts) : HalfCents :=
  if applies f && f.elected && f.cda.privateCorporation then min (2 * f.dividend) (accountBefore f) else 0

/-- (b)(ii): not a dividend. -/
def notDividend (f : Facts) : HalfCents := if applies f then min (2 * f.pre1972) (2 * f.dividend - capitalPart f) else 0

/-- (b)(iii): the separate taxable dividend. -/
def taxablePart (f : Facts) : HalfCents := 2 * f.dividend - capitalPart f - notDividend f

/-- (b)(iv): a holder's portion of a separate dividend. -/
def portion (amount : HalfCents) (held outstanding : Nat) : HalfCents := if outstanding = 0 then 0 else amount * held / outstanding

def explain (f : Facts) : Finding :=
  let h := formatHalfCents
  if !applies f then ⟨false, [⟨"Not all or substantially all the property was distributed (or 88(1) applies): 88(2) does not.", "ITA 88(2)"⟩],
    f.substantiallyAll.judgments⟩
  else
    ⟨true, [
      ⟨s!"The capital dividend account immediately before, with the property distributed deemed sold at value: {h (accountBefore f)}.",
        "ITA 88(2)(a)(iv), (v)"⟩,
      ⟨s!"Of the {formatCents f.dividend} winding-up dividend, {h (capitalPart f)} is a separate capital dividend" ++
        (if f.elected then " (elected under 83(2))" else " (none, without an election)") ++ s!", {h (notDividend f)} is not a dividend " ++
        s!"(pre-1972 capital surplus), and {h (taxablePart f)} is a separate taxable dividend.", "ITA 88(2)(b)(i) to (iii)"⟩],
      f.substantiallyAll.judgments⟩

/-! ## Truths -/

private theorem parts (d c n : Nat) (hc : c ≤ d) (hn : n ≤ d - c) : c + n + (d - c - n) = d := by omega

/-- (b): the three portions make up the winding-up dividend. -/
theorem parts_sum (f : Facts) : capitalPart f + notDividend f + taxablePart f = 2 * f.dividend := by
  have hc : capitalPart f ≤ 2 * f.dividend := by
    unfold capitalPart; split
    · exact Nat.min_le_left _ _
    · exact Nat.zero_le _
  have hn : notDividend f ≤ 2 * f.dividend - capitalPart f := by
    unfold notDividend; split
    · exact Nat.min_le_right _ _
    · exact Nat.zero_le _
  exact parts _ _ _ hc hn

/-- (b)(i): never more capital dividend than the account. -/
theorem capital_le_account (f : Facts) : capitalPart f ≤ accountBefore f := by
  unfold capitalPart; split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

/-- (b)(i): without an election, nothing is a capital dividend. -/
theorem no_election (f : Facts) (h : f.elected = false) : capitalPart f = 0 := by simp [capitalPart, h]

end Canteen.ITA.WindingUpCanadian
