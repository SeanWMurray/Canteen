import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Dispositions of foreign resource property, through partnerships, and the income inclusions of negative resource pools:
# 59(1), (1.1), (3.2), (5), (6)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-59.txt`):

**59(1)** On disposing of a foreign resource property, the taxpayer includes the proceeds receivable in the year less its
otherwise non-deductible outlays and expenses of disposing of it and, for a property in respect of a country, the amount
it designates (in prescribed form) for the disposition. **(1.1)** A partner's share of what (1) would include for the
partnership (without designation, and without 96(1)(d)) is proceeds receivable by the partner at the end of the fiscal
period from its own disposition, so the partner may designate against it. **(3.2)** Included in income: (a) 66(12.4)(b)
amounts, (b) the negative cumulative Canadian exploration expense (66.1(1)), (c) the negative cumulative Canadian
development expense (66.2(1)), (c.1) negative cumulative foreign resource expense (66.21(3)), and (d), (e) the
66(10.4)(b)(ii) and (c) amounts. **(5)** Proceeds of disposition as in 54. **(6)** Resource terms as in the Regulation
1200s. (59(2) and (3.3) to (3.5), on 1972 reserves and pre-1990 depletion, are not encoded.)

Amounts are given; the designation is limited (by 66.21(4) and 66.7) to the pool it reduces.
-/

namespace Canteen.ITA.ResourceDisposals

open Canteen

/-- (1): the income from a foreign resource property disposition for the year. -/
def inclusion (proceedsReceivable disposalCosts designated : Cents) : Cents :=
  proceedsReceivable - (disposalCosts + designated)

/-- (1.1): the partner's deemed proceeds: its share of the partnership's (1) amount, without designation. -/
def partnerProceeds (partnershipProceeds partnershipCosts : Cents) (shareBp : Nat) : Cents :=
  inclusion partnershipProceeds partnershipCosts 0 * shareBp / 10000

/-- (1), (1.1): the partner's own inclusion, after designating against its deemed proceeds. -/
def partnerInclusion (partnershipProceeds partnershipCosts : Cents) (shareBp : Nat) (designated : Cents) : Cents :=
  inclusion (partnerProceeds partnershipProceeds partnershipCosts shareBp) 0 designated

/-- (3.2): the negative pool amounts included: (a) 66(12.4)(b), (b) CCEE, (c) CCDE, (c.1) CFRE, (d), (e) 66(10.4). -/
structure Negative where
  a : Cents := 0
  ccee : Cents := 0
  ccde : Cents := 0
  cfre : Cents := 0
  d : Cents := 0
  e : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Negative.total (n : Negative) : Cents := n.a + n.ccee + n.ccde + n.cfre + n.d + n.e

theorem designation_reduces (p c d : Cents) : inclusion p c d ≤ inclusion p c 0 := by
  unfold inclusion; exact Nat.sub_le_sub_left (Nat.le_add_right _ _) _

theorem inclusion_le (p c d : Cents) : inclusion p c d ≤ p := Nat.sub_le _ _

def explain (proceeds costs designated : Cents) : Finding :=
  ⟨decide (0 < inclusion proceeds costs designated),
    [⟨s!"The disposition of the foreign resource property adds {formatCents (inclusion proceeds costs designated)} to income.",
      "ITA 59(1)"⟩], []⟩

end Canteen.ITA.ResourceDisposals
