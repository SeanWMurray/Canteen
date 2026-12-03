import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsection 138(9); Regulations 2400(1), 2401(2) to (4), 2411(1) to (3), (6) and 2412: a multinational insurer's
# Canadian investment income

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-138-9-ITR-2400-2401-2411-2412.txt`):

**138(9)** An insurer carrying on insurance business in Canada and elsewhere (other than a resident insurer without
life insurance business) includes in its Canadian business income (a) its gross investment revenue from its *designated
insurance property* and (b) the prescribed amount.

**Reg. 2412(1)** The *mean Canadian investment fund*: half the fund at the end of the year and the preceding one, plus
**(2)** the cash-flow adjustment: 50% × (A − B/C), A the monthly amounts, B each × (1 + 2 × the months before it), C the
months (nil for a year under two months). **2400(1) "mean Canadian reserve liabilities"**: half the year's and the
preceding year's.

**Reg. 2401(2) to (4)** The insurer designates investment property with a value equal to its mean Canadian reserve
liabilities for each line of business, and the excess of its mean Canadian investment fund over them; in order: (a)
Canadian property designated the year before (real and depreciable property, then mortgages, then other), (b) other
property designated the year before, (c) other Canadian property (in the same order), (d) other investment property;
portions as needed; Canadian equity property only up to the equity limit.

**Reg. 2411(3)** The attributed income: the yield on all Canadian non-equity investment property times the value of such
property designated, plus the yield on Canadian equity property times that designated, plus the yield on foreign
investment property times that designated; (a) by election, if the foreign property designated is no more than 5% of
the mean Canadian investment fund, it earns the Canadian yield. **(1), (2)** The prescribed amount: that, less the actual
income from designated property (B, B.1) and the amount claimed from the cumulative excess account (C); not below nil.
**(6)** That account: the excesses of actual over attributed income of the seven preceding years, less what was claimed
from them, oldest first.

Values and income amounts are given; yields are applied as income × designated value / total value, rounded down.
-/

namespace Canteen.ITA.DesignatedInsuranceProperty

/-! ## The mean fund, 2412 -/

/-- 2400(1), 2412(1)(a): the mean of the year end and the preceding year end. -/
def mean (atEnd atPriorEnd : Int) : Int := (atEnd + atPriorEnd) / 2

/-- 2412(2): the cash-flow adjustment, from the amounts of each month (or qualifying part) in order. -/
def cashFlowAdjustment (monthly : List Int) : Int :=
  let c : Int := monthly.length
  if monthly.length < 2 then 0 else
  let a := monthly.sum
  let b := ((List.range monthly.length).zip monthly).foldl (fun acc (e, d) => acc + d * (1 + 2 * (e : Int))) 0
  (a * c - b) / (2 * c)

/-- 2412(1): the mean Canadian investment fund. -/
def meanFund (atEnd atPriorEnd : Int) (monthly : List Int) : Int := mean atEnd atPriorEnd + cashFlowAdjustment monthly

/-! ## Designation, 2401 -/

inductive Category | real | mortgage | otherCanadian | foreign
  deriving DecidableEq, Repr

structure Property where
  value : Cents
  category : Category
  designatedLastYear : Bool := false
  /-- Canadian equity property. -/
  equity : Bool := false
  deriving Repr

/-- 2401(3): the order of designation. -/
def Property.rank (p : Property) : Nat :=
  let within := match p.category with | .real => 0 | .mortgage => 1 | .otherCanadian => 2 | .foreign => 0
  match p.category, p.designatedLastYear with
  | .foreign, true => 3
  | .foreign, false => 7
  | _, true => within
  | _, false => 4 + within

/-- The properties in the order of 2401(3) (stable within a rank). -/
def ordered (ps : List Property) : List Property := (List.range 8).flatMap fun r => ps.filter (·.rank == r)

/-- 2401(2)(a) to (d): the value to designate: the mean reserve liabilities of each line, and the excess of the mean
fund over them. -/
def required (lines : List Cents) (meanCanadianFund : Cents) : Cents :=
  lines.sum + (meanCanadianFund - lines.sum)

/-- 2401(2)(f), (4): the value designated of each property, in order, with what remains to designate and the room left
under the equity limit. -/
def designateFrom : Cents → Cents → List Property → List (Property × Cents)
  | _, _, [] => []
  | rem, room, p :: ps =>
    let amt := if p.equity then min (min p.value rem) room else min p.value rem
    (p, amt) :: designateFrom (rem - amt) (if p.equity then room - amt else room) ps

def designate (requiredValue equityLimit : Cents) (ps : List Property) : List (Property × Cents) :=
  designateFrom requiredValue equityLimit (ordered ps)

def designatedTotal (ds : List (Property × Cents)) : Cents := (ds.map (·.2)).sum
def designatedEquity (ds : List (Property × Cents)) : Cents := ((ds.filter (·.1.equity)).map (·.2)).sum

/-! ## The prescribed amount, 2411 -/

/-- The insurer's income and values for all its investment property of each kind (2411(3) A + A.1 and B, D and E,
G + G.1 and H). -/
structure Yields where
  canadianIncome : Int
  canadianValue : Int
  equityIncome : Int := 0
  equityValue : Int := 0
  foreignIncome : Int := 0
  foreignValue : Int := 0
  deriving Repr

/-- 2411(3): the attributed income on the designated values (C, F, J). -/
def attributed (y : Yields) (c f j : Int) (smallForeignElection : Bool) (meanCanadianFund : Int) : Int :=
  if smallForeignElection && decide (20 * j ≤ meanCanadianFund) then
    y.canadianIncome * (c + j) / y.canadianValue + y.equityIncome * f / y.equityValue
  else
    y.canadianIncome * c / y.canadianValue + y.equityIncome * f / y.equityValue + y.foreignIncome * j / y.foreignValue

/-- 2411(6): the cumulative excess account: the excesses of the seven preceding years (actual over attributed), less
what was claimed. -/
def excessAccount (excesses : List Int) (claimed : Cents) : Cents :=
  ((excesses.take 7).map Int.toNat).sum - claimed

/-- 2411(1), (2): the prescribed amount, with the claim from the account limited to what it holds. -/
def prescribed (attributedIncome actualIncome : Int) (claim balance : Cents) : Cents :=
  (attributedIncome - (actualIncome + (min claim balance : Nat))).toNat

/-- 138(9): the inclusion: the gross investment revenue from designated property and the prescribed amount. -/
def inclusion (grossDesignatedRevenue : Int) (prescribedAmount : Cents) : Int := grossDesignatedRevenue + prescribedAmount

/-! ## Results -/

private theorem req (s m : Nat) : s ≤ s + (m - s) ∧ m ≤ s + (m - s) := by omega

theorem required_ge (lines : List Cents) (m : Cents) : lines.sum ≤ required lines m ∧ m ≤ required lines m :=
  req _ _

private theorem take_le (rem room v : Nat) (e : Bool) :
    (if e then min (min v rem) room else min v rem) ≤ rem := by
  cases e <;> simp <;> omega

private theorem fold (a r t : Nat) (h1 : a ≤ r) (h2 : t ≤ r - a) : a + t ≤ r := by omega

/-- 2401(2)(e): never more than required in total. -/
theorem designated_le : ∀ (rem room : Cents) (ps : List Property), designatedTotal (designateFrom rem room ps) ≤ rem
  | _, _, [] => Nat.zero_le _
  | rem, room, p :: ps => by
    simp only [designateFrom, designatedTotal, List.map_cons, List.sum_cons]
    exact fold _ _ _ (take_le rem room p.value p.equity) (designated_le _ _ ps)

private theorem room_le (rem room v : Nat) : min (min v rem) room ≤ room := Nat.min_le_right _ _

/-- 2401(4): Canadian equity property never beyond the equity limit. -/
theorem equity_le : ∀ (rem room : Cents) (ps : List Property), designatedEquity (designateFrom rem room ps) ≤ room
  | _, _, [] => Nat.zero_le _
  | rem, room, p :: ps => by
    unfold designatedEquity at *
    simp only [designateFrom, List.filter_cons]
    cases he : p.equity
    · simp only [Bool.false_eq_true, ite_false]; exact equity_le _ _ ps
    · simp only [ite_true, List.map_cons, List.sum_cons]
      exact fold _ _ _ (room_le rem room p.value) (equity_le _ _ ps)

/-- Each property is designated at most at its value. -/
theorem each_le : ∀ (rem room : Cents) (ps : List Property), ∀ d ∈ designateFrom rem room ps, d.2 ≤ d.1.value
  | _, _, [], _, h => absurd h List.not_mem_nil
  | rem, room, p :: ps, d, h => by
    simp only [designateFrom, List.mem_cons] at h
    rcases h with rfl | h
    · dsimp only
      split
      · exact Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_left _ _)
      · exact Nat.min_le_left _ _
    · exact each_le _ _ ps d h

/-- 2411(2): when designated property earns at least its attributed income, nothing more is included. -/
theorem no_shortfall (a b : Int) (claim balance : Cents) (h : a ≤ b) : prescribed a b claim balance = 0 := by
  unfold prescribed
  apply Int.toNat_eq_zero.mpr
  have := Int.natCast_nonneg (min claim balance)
  omega

/-- A claim from the cumulative excess account can only reduce the prescribed amount. -/
theorem claim_reduces (a b : Int) (claim balance : Cents) : prescribed a b claim balance ≤ prescribed a b 0 balance := by
  unfold prescribed
  apply Int.toNat_le_toNat
  have := Int.natCast_nonneg (min claim balance)
  simp only [Nat.zero_min, Int.natCast_zero, Int.add_zero]
  omega

def explain (gross : Int) (p : Cents) : Finding :=
  ⟨true, [⟨s!"138(9): designated insurance property revenue {gross} and the prescribed amount {formatCents p} (cents).",
    "ITA 138(9); ITR 2411"⟩], []⟩

end Canteen.ITA.DesignatedInsuranceProperty
