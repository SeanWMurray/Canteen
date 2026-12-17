import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Lenders' reserves and bad debts: 20(1)(l)(ii), (l.1), (p)(ii), 12(1)(d.1), and 20(2.3), (2.4), (27) and (30)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-20-1-l-l.1-p-2.3-2.4-27-30.txt`):

**20(1)(l)(ii)** A financial institution (142.2(1)) or a taxpayer whose ordinary business includes lending money may
deduct a reserve for properties (not mark-to-market properties) that are (A) impaired loans or lending assets that are
its specified debt obligations, or (B) impaired loans or lending assets made or acquired in the ordinary course of its
business of insurance or lending, of (C) the percentage (up to 100%) it claims of its prescribed reserve amount, plus
(D) for impaired loans not covered by (C), its specified percentage of the lesser of (I) the reasonable reserves (not
sectoral) for them in respect of their amortized cost at the end of the year and (II) 0.9M − N: M its reserve or
allowance for impairment for all loans under GAAP (not sectoral), N its specified reserve adjustments for the year and
earlier years (not income bonds or debentures). **(2.3)** A sectoral reserve is one determined by sector (geographic,
industrial or other) and not property by property. **(2.4)** The specified percentage is the percentage of the prescribed
reserve amount claimed under (C) where there is one, otherwise 100%. **(30)** A loan's specified reserve adjustment is
0.1 × A × B × C / 365: A its carrying amount for GAAP interest income, B its GAAP effective interest rate, C the days in the
year it is impaired.

**20(1)(l.1)** An insurer or lender may deduct a reserve for credit risks under guarantees, letters of credit,
acceptances, swaps and similar instruments given at arm's length in the ordinary course, of the lesser of (i) a
reasonable reserve for losses expected after the year and (ii) 90% of its GAAP reserve for them, or less if it claims
less; **12(1)(d.1)** last year's is included this year. **20(1)(p)(ii)** The part of the amortized cost at the end of the year
of a loan or lending asset (not mark-to-market) established in the year to be uncollectible is deducted, if (A) for an
insurer or lender, it was made or acquired in the ordinary course of that business, or (B) for a financial
institution, it is a specified debt obligation.

**20(27)** For (l), (l.1) and (p), an insurer's or lender's loan, asset or instrument acquired at fair market value from a
non-arm's length person is deemed acquired in its ordinary course if that person carried on the business and made or
acquired it in the ordinary course of it.

The prescribed reserve amount (Regulation 8000, computed in `DesignatedCountryReserve`), impairment, GAAP amounts,
reasonable reserves, sectoral portions (excluded from the amounts given), and uncollectibility are given. Rates are
in basis points; percentages in whole percent; results are rounded down.
-/

namespace Canteen.ITA.LendingReserves

/-- The taxpayer. -/
structure Lender where
  /-- A financial institution (142.2(1)) in the year. -/
  financialInstitution : Bool
  /-- Its ordinary business includes lending money (or it is an insurer, for (l.1), (p)(ii)(A) and (27)). -/
  lendingBusiness : Bool
  deriving Repr, DecidableEq

def Lender.qualifies (l : Lender) : Bool := l.financialInstitution || l.lendingBusiness

/-- A loan or lending asset. -/
structure Loan where
  amortizedCost : Cents
  markToMarket : Bool := false
  specifiedDebtObligation : Bool := false
  /-- Made or acquired in the ordinary course of the taxpayer's business of insurance or lending. -/
  ordinaryCourse : Bool := true
  /-- (27): acquired at fair market value from a non-arm's length person who carried on that business and made or
  acquired it in the ordinary course. -/
  fromRelatedLender : Bool := false
  impaired : Bool := false
  /-- (D)(I): a reasonable reserve for it (not sectoral) in respect of its amortized cost. -/
  reasonableReserve : Cents := 0
  /-- (30) A: the GAAP carrying amount. -/
  carryingAmount : Cents := 0
  /-- (30) B: the GAAP effective interest rate, in basis points. -/
  effectiveRateBp : Nat := 0
  /-- (30) C: days in the year it is impaired. -/
  daysImpaired : Nat := 0
  incomeBond : Bool := false
  /-- (p)(ii): the part established in the year to be uncollectible. -/
  uncollectible : Cents := 0
  deriving Repr, DecidableEq

/-- Ordinary course, with (27). -/
def Loan.inOrdinaryCourse (x : Loan) : Bool := x.ordinaryCourse || x.fromRelatedLender

/-- (l)(ii)(A), (B) and (p)(ii)(A), (B): whether the loan is one of the taxpayer's that the lenders' rules reach. -/
def eligible (l : Lender) (x : Loan) : Bool :=
  !x.markToMarket && ((l.financialInstitution && x.specifiedDebtObligation) || (l.lendingBusiness && x.inOrdinaryCourse))

/-- (30): the specified reserve adjustment for a loan for the year (nil for income bonds and debentures, which N
leaves out). -/
def Loan.adjustment (x : Loan) : Cents :=
  if x.incomeBond then 0 else x.carryingAmount * x.effectiveRateBp * x.daysImpaired / (10 * 10000 * 365)

/-- The year's figures. -/
structure Year where
  lender : Lender
  loans : List Loan
  /-- The Regulation 8000 prescribed reserve amount, if any. -/
  prescribedReserve : Option Cents := none
  /-- (C): the percentage of it claimed. -/
  claimedPct : Nat := 100
  /-- M: the GAAP allowance for impairment for all loans, without sectoral reserves. -/
  gaapAllowance : Cents
  /-- N, earlier years' part: specified reserve adjustments for preceding years. -/
  priorAdjustments : Cents := 0
  deriving Repr, DecidableEq

/-- (2.4): the specified percentage. -/
def Year.specifiedPct (y : Year) : Nat := match y.prescribedReserve with
  | some _ => min y.claimedPct 100
  | none => 100

/-- (C). -/
def Year.paraC (y : Year) : Cents := match y.prescribedReserve with
  | some p => p * min y.claimedPct 100 / 100
  | none => 0

/-- The impaired eligible loans. -/
def Year.impaired (y : Year) : List Loan := y.loans.filter fun x => eligible y.lender x && x.impaired

/-- N: the specified reserve adjustments for the year and preceding years. -/
def Year.n (y : Year) : Cents := y.priorAdjustments + (y.loans.map (·.adjustment)).sum

/-- (D)(II): 0.9M − N. -/
def Year.capII (y : Year) : Cents := y.gaapAllowance * 9 / 10 - y.n

/-- (D). -/
def Year.paraD (y : Year) : Cents :=
  y.specifiedPct * min ((y.impaired.map (·.reasonableReserve)).sum) y.capII / 100

/-- 20(1)(l)(ii): the lenders' reserve. -/
def Year.reserve (y : Year) : Cents := if y.lender.qualifies then y.paraC + y.paraD else 0

/-- 20(1)(p)(ii): the uncollectible parts deducted, never more than the amortized cost. -/
def Year.uncollectible (y : Year) : Cents :=
  ((y.loans.filter (eligible y.lender)).map fun x => min x.uncollectible x.amortizedCost).sum

/-- 20(1)(l.1): the credit risk reserve: the lesser of a reasonable amount and 90% of GAAP, or less if claimed. -/
def creditRisk (qualifies : Bool) (reasonable gaap : Cents) (claim : Option Cents) : Cents :=
  if !qualifies then 0 else
  let cap := min reasonable (gaap * 9 / 10)
  match claim with
  | some c => min c cap
  | none => cap

/-- 12(1)(d.1): last year's (l.1) reserve comes back in. -/
def reversal (lastYear : Cents) : Cents := lastYear

/-- (D) never exceeds 90% of the GAAP allowance. -/
theorem paraD_le (y : Year) : y.paraD ≤ y.gaapAllowance * 9 / 10 := by
  unfold Year.paraD Year.capII
  have h1 : y.specifiedPct ≤ 100 := by
    unfold Year.specifiedPct; split
    · exact Nat.min_le_right _ _
    · exact Nat.le_refl _
  have h2 := Nat.min_le_right ((y.impaired.map (·.reasonableReserve)).sum) (y.gaapAllowance * 9 / 10 - y.n)
  have h3 : y.specifiedPct * min ((y.impaired.map (·.reasonableReserve)).sum) (y.gaapAllowance * 9 / 10 - y.n)
      ≤ 100 * (y.gaapAllowance * 9 / 10) :=
    Nat.mul_le_mul h1 (Nat.le_trans h2 (Nat.sub_le _ _))
  exact Nat.div_le_of_le_mul h3

/-- A mark-to-market property is never eligible. -/
theorem mtm_out (l : Lender) (x : Loan) (h : x.markToMarket = true) : eligible l x = false := by
  simp [eligible, h]

/-- (l.1) never exceeds 90% of the GAAP reserve. -/
theorem creditRisk_le (q : Bool) (r g : Cents) (c : Option Cents) : creditRisk q r g c ≤ g * 9 / 10 := by
  unfold creditRisk
  cases q
  · simp
  · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    split
    · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _)
    · exact Nat.min_le_right _ _

/-- A taxpayer that is neither a financial institution nor a lender has no (l)(ii) reserve. -/
theorem nonlender_nil (y : Year) (h : y.lender.qualifies = false) : y.reserve = 0 := by
  simp [Year.reserve, h]

def explain (y : Year) : Finding :=
  ⟨y.lender.qualifies,
    [⟨s!"(C): {y.claimedPct}% of the prescribed reserve amount: {y.paraC}.", "ITA 20(1)(l)(ii)(C)"⟩,
     ⟨s!"Reasonable reserves for impaired loans: {(y.impaired.map (·.reasonableReserve)).sum}.", "ITA 20(1)(l)(ii)(D)(I)"⟩,
     ⟨s!"0.9M − N: {y.capII} (N = {y.n}).", "ITA 20(1)(l)(ii)(D)(II), 20(30)"⟩,
     ⟨s!"(D) at the specified percentage {y.specifiedPct}%: {y.paraD}.", "ITA 20(1)(l)(ii)(D), 20(2.4)"⟩,
     ⟨s!"Reserve: {y.reserve}.", "ITA 20(1)(l)(ii)"⟩], []⟩

end Canteen.ITA.LendingReserves
