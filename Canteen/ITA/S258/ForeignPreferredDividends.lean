import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 258: dividends on term preferred and guaranteed shares of non-residents treated as interest, and income bonds
# issued before November 17, 1978: 258(2) to (6)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-258-2-6.txt`):

**258(2)** Despite 15(3), interest (or an amount in lieu) on an income bond or debenture issued before November 17, 1978,
or a dividend on a share that is not a term preferred share only because it was issued before then, is for 112(2.1) and
138(6) a dividend on a term preferred share.

**258(3)** For 12(1)(c), (k), 113 and 126, a dividend from a non-resident corporation received (a) by a Canadian
specified financial institution on a term preferred share, or (b) by a corporation on a grandfathered share or a share
issued before June 18, 1987 (8 p.m. EDT), that would have been denied the 112 deduction by 112(2.2) as it read on June
17, 1987, had the payer been a taxable Canadian corporation, is interest, not a dividend; **(4)** not for (a) if the
share was not acquired in the ordinary course of business, or to the extent the dividend would reduce the adjusted cost
base under 53(2)(b)(ii) were the payer not a foreign affiliate. **(5)** So is a dividend received after June 18, 1987
from a non-resident corporation in which the recipient has no 191 substantial interest, that 112(2.2) or (2.4) would
deny were the payer a taxable Canadian corporation; **(6)** not to the extent it would be a 53(2)(b)(ii) return of
capital.

Whether 112(2.2) or (2.4) would apply, substantial interest, ordinary course and the return-of-capital part are given.
-/

namespace Canteen.ITA.ForeignPreferredDividends

open Canteen

/-! ## Pre-1978 income bonds and shares, 258(2) -/

/-- (2): treated as a dividend on a term preferred share for 112(2.1) and 138(6). -/
def termPreferredDividend (issuedBeforeNov1978 incomeBondOrGrandfatheredShare : Bool) : Bool :=
  issuedBeforeNov1978 && incomeBondOrGrandfatheredShare

/-! ## Foreign dividends treated as interest, 258(3) to (6) -/

inductive Route where
  /-- (3)(a): a specified financial institution's term preferred share. -/
  | sfiTermPreferred (ordinaryCourse : Bool)
  /-- (3)(b): a grandfathered or pre-June 18, 1987 share, denied under the old 112(2.2). -/
  | grandfathered
  /-- (5): any other share, denied under 112(2.2) or (2.4), without a substantial interest. -/
  | guaranteed (substantialInterest : Bool)
  | none
  deriving Repr, DecidableEq, Inhabited

structure Dividend where
  amount : Cents
  route : Route
  /-- (4)(b), (6): the part that would be a 53(2)(b)(ii) return of capital were the payer not a foreign affiliate. -/
  returnOfCapital : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- The part treated as interest (not a dividend) for 12(1)(c), (k), 113 and 126. -/
def Dividend.interest (d : Dividend) : Cents :=
  match d.route with
  | .sfiTermPreferred oc => if oc then d.amount - d.returnOfCapital else 0
  | .grandfathered => d.amount
  | .guaranteed si => if si then 0 else d.amount - d.returnOfCapital
  | .none => 0

/-- The part still a dividend. -/
def Dividend.dividend (d : Dividend) : Cents := d.amount - d.interest

theorem interest_le (d : Dividend) : d.interest ≤ d.amount := by
  unfold Dividend.interest
  split
  · split
    · exact Nat.sub_le _ _
    · exact Nat.zero_le _
  · exact Nat.le_refl _
  · split
    · exact Nat.zero_le _
    · exact Nat.sub_le _ _
  · exact Nat.zero_le _

theorem substantial_out (a r : Cents) : ({ amount := a, route := .guaranteed true, returnOfCapital := r } : Dividend).interest = 0 := rfl

def explain (d : Dividend) : Finding :=
  ⟨decide (0 < d.interest),
    [⟨s!"Treated as interest: {formatCents d.interest}; still a dividend: {formatCents d.dividend}.", "ITA 258(3) to (6)"⟩],
    []⟩

end Canteen.ITA.ForeignPreferredDividends
