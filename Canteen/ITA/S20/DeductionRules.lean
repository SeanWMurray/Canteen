import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The rest of section 20: special bad debts, vendor take-back mortgages on land, the 20(1)(cc) spread, conventions,
foreign taxes, accrued interest on transferred debt, terminal loss limits, life insurance, assumed undertakings, and
buildings not yet in use

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-20-4.1-28.txt`):

**20(4.1)** An amount owing for proceeds of a timber resource property that becomes a bad debt is deductible.
**(4.11)** For a zero-emission passenger vehicle under 13(7)(i), the lesser of (a) the 13(7)(i)(ii) amount computed with
the amount owing as A and (b) the vehicle's capital cost less the 13(7)(i)(ii) amount computed with the proceeds
realized as A. (13(7)(i)(ii) is A × B / C, B the capital cost for an arm's length disposition, otherwise C.)

**20(5)** Where depreciable property (not timber resource property) is sold at arm's length for proceeds including an
agreement for sale of, or mortgage on, land, and the taxpayer later sells that agreement or mortgage at arm's length,
it deducts in the later year the lesser of (a) its principal outstanding less the consideration received, and (b) (a)
less the excess of the depreciable property's proceeds over its capital cost. **(5.1)** For timber resource property,
(a) alone.

**20(9)** Instead of a 20(1)(cc) deduction, a taxpayer may elect to deduct 1/10 of it in the year and in each of the next
9 years. **(10)** Despite 18(1)(b), expenses paid in the year to attend, in connection with the business, no more than two
conventions held in the year by a business or professional organization, at a location consistent with its territorial
scope, are deductible.

**20(12)** A Canadian resident may deduct from business or property income an amount claimed up to the foreign
non-business-income tax paid for the year on that income (126(7), without its (c) and (e)), except taxes a corporation
paid reasonably in respect of income from a share of a foreign affiliate. **(12.1)** A business may deduct up to the lesser
of (a) 126(4.1) foreign tax for the year on property used in the business or a related transaction that 126(4.1) keeps out
of business- and non-business-income tax (for a corporation, not in respect of foreign affiliate share income) and
(b) the income from the business attributable to that property or transaction.

**20(14.2)** For 20(14), on a transfer of a Regulation 7000(1)(d) debt obligation, the price less the excess of its issue
price over the principal repaid is accrued interest. **(16.1)** 20(16) terminal losses do not apply (a) to passenger
vehicles costing more than $20,000 or the prescribed amount; (b) to former 13(4.3) property where the taxpayer or a
non-arm's length person acquires similar property for the same fixed place within 24 months and owns it at the year
end; or (c) to Class 14.1 unless the business has ceased. **(16.2)** For an individual's business with a non-calendar fiscal
period, "year" in (16) and (16.1) is the fiscal period, **(16.3)** except for prescribed-class property disposed of after the
business ceased and not used for another purpose.

**20(20)** On disposing of an interest in a life insurance policy (not an annuity contract, nor on death) or a
non-prescribed annuity contract, the lesser of (a) the amounts included in income for it under 12.2 (or 56(1)(d.1) of
the 1952 Act) and (b) its adjusted cost basis less the proceeds. **(24)** Where 12(1)(a) included an amount for an
undertaking and the taxpayer pays a reasonable amount to another to assume the obligations, on a joint election
(a) the payment is deductible and no 20(1)(m) or (m.1) reserve is allowed for the undertaking, and (b) the recipient,
if receiving it in the course of business, has a 12(1)(a) amount; **(25)** the election is made in writing by the earlier
of the two filing-due dates. **(28)** For years ending before a building acquired after 1989 is available for use, the
excess of the lesser of (a) the capital cost allowance without 13(26) and (b) the rental income from it before CCA,
over (c) the capital cost allowance with 13(26), is deductible, as capital cost allowance.

The foreign tax amounts, the 13(7)(i)(ii) C, the prescribed passenger vehicle amount, similarity, the reasonableness of
the payment, and the CCA figures are given. (1.1), (1.2), (13), (19) and (27.1) are recorded in the doc only.
-/

namespace Canteen.ITA.DeductionRules

/-- (4.1): the bad debt deduction for proceeds of a timber resource property. -/
def timberBadDebt (owing : Cents) (bad : Bool) : Cents := if bad then owing else 0

/-- 13(7)(i)(ii): A × B / C; B is the capital cost for an arm's length disposition, otherwise C. -/
def zevProceeds (a capitalCost c : Cents) (armsLength : Bool) : Cents :=
  if c = 0 then 0 else a * (if armsLength then capitalCost else c) / c

/-- (4.11): the bad debt deduction for a zero-emission passenger vehicle. -/
def zevBadDebt (owing realized capitalCost c : Cents) (armsLength : Bool) : Cents :=
  min (zevProceeds owing capitalCost c armsLength) (capitalCost - zevProceeds realized capitalCost c armsLength)

/-- (5), (5.1): a land mortgage taken as proceeds of depreciable property, later sold at arm's length. -/
structure Mortgage where
  principalOutstanding : Cents
  consideration : Cents
  /-- The depreciable property's proceeds and capital cost. -/
  proceeds : Cents
  capitalCost : Cents
  timber : Bool := false
  /-- Both the original sale and the later sale of the mortgage were at arm's length. -/
  armsLength : Bool := true
  deriving Repr, DecidableEq

/-- (5)(a). -/
def Mortgage.shortfall (m : Mortgage) : Cents := m.principalOutstanding - m.consideration

/-- (5), (5.1): the deduction in the year the mortgage is sold. -/
def Mortgage.deduction (m : Mortgage) : Cents :=
  if !m.armsLength then 0
  else if m.timber then m.shortfall
  else min m.shortfall (m.shortfall - (m.proceeds - m.capitalCost))

/-- (9): the deduction in year `k` (0 the year of the expense) of a 20(1)(cc) amount spread by election. -/
def spread (amount : Cents) (k : Nat) : Cents := if k < 10 then amount / 10 else 0

/-- (10): a convention attended. -/
structure Convention where
  cost : Cents
  /-- Held by a business or professional organization, at a location consistent with its territorial scope, and
  attended in connection with the business. -/
  qualifies : Bool
  deriving Repr, DecidableEq

private def insertDesc (x : Cents) : List Cents → List Cents
  | [] => [x]
  | y :: ys => if y ≤ x then x :: y :: ys else y :: insertDesc x ys

/-- (10): the deduction, for the two dearest qualifying conventions in the year. -/
def conventions (cs : List Convention) : Cents :=
  (((cs.filter (·.qualifies)).map (·.cost)).foldr insertDesc []).take 2 |>.sum

/-- (12): the deduction for foreign non-business-income tax, as claimed and capped. -/
def foreignTax12 (claim nbit faPortion : Cents) : Cents := min claim (nbit - faPortion)

/-- (12.1): the deduction for 126(4.1) foreign tax on business property. -/
def foreignTax12_1 (claim foreignTax attributableIncome : Cents) : Cents := min claim (min foreignTax attributableIncome)

/-- (14.2): accrued interest on a transferred 7000(1)(d) obligation: the price less (issue price − principal repaid). -/
def accruedOnTransfer (price issuePrice repaid : Cents) : Cents := price - (issuePrice - repaid)

/-- (16.1): why a terminal loss may be barred. -/
structure TerminalFacts where
  passengerVehicleOverLimit : Bool := false
  /-- (b): former 13(4.3) property replaced by similar property for the same fixed place within 24 months, still held. -/
  replaced : Bool := false
  class14_1 : Bool := false
  businessCeased : Bool := false
  deriving Repr, DecidableEq

/-- (16.1): whether 20(16) is available. -/
def TerminalFacts.allowed (t : TerminalFacts) : Bool :=
  !t.passengerVehicleOverLimit && !t.replaced && (!t.class14_1 || t.businessCeased)

/-- (16.2), (16.3): whether "year" is read as the fiscal period. -/
def fiscalPeriodBasis (individual nonCalendar ceasedAndPrescribed : Bool) : Bool :=
  individual && nonCalendar && !ceasedAndPrescribed

/-- (20): the deduction on disposing of a life insurance or annuity interest. -/
def lifePolicyLoss (included acb proceeds : Cents) : Cents := min included (acb - proceeds)

/-- (24), (25): an assumption of an undertaking. -/
structure Assumption where
  payment : Cents
  reasonable : Bool
  electedOn : Nat
  payerDue : Nat
  payeeDue : Nat
  deriving Repr, DecidableEq

/-- (25): the election is made in time. -/
def Assumption.valid (a : Assumption) : Bool := a.reasonable && a.electedOn ≤ min a.payerDue a.payeeDue

/-- (24)(a): the payer's deduction. -/
def Assumption.deduction (a : Assumption) : Cents := if a.valid then a.payment else 0

/-- (24)(a): whether a 20(1)(m) or (m.1) reserve remains possible. -/
def Assumption.reserveAllowed (a : Assumption) : Bool := !a.valid

/-- (28): the extra capital cost allowance for a building not yet available for use. -/
def buildingCca (withoutRule rentalIncome withRule : Cents) : Cents := min withoutRule rentalIncome - withRule

/-- (4.11): never more than the vehicle's capital cost. -/
theorem zev_le (o r k c : Cents) (al : Bool) : zevBadDebt o r k c al ≤ k := by
  unfold zevBadDebt; exact Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _)

/-- (5): never more than the shortfall. -/
theorem mortgage_le (m : Mortgage) : m.deduction ≤ m.shortfall := by
  unfold Mortgage.deduction; split
  · exact Nat.zero_le _
  · split
    · exact Nat.le_refl _
    · exact Nat.min_le_left _ _

/-- (9): nothing after the tenth year. -/
theorem spread_ends (a : Cents) (k : Nat) (h : 10 ≤ k) : spread a k = 0 := by
  have : ¬ k < 10 := by omega
  simp [spread, this]

/-- (16.1)(a): an expensive car never has a terminal loss. -/
theorem car_no_loss (t : TerminalFacts) (h : t.passengerVehicleOverLimit = true) : t.allowed = false := by
  simp [TerminalFacts.allowed, h]

/-- (24): with a valid election, no reserve. -/
theorem elected_no_reserve (a : Assumption) (h : a.valid = true) : a.reserveAllowed = false := by
  simp [Assumption.reserveAllowed, h]

/-- (28): never more than the rental income. -/
theorem building_le (w r c : Cents) : buildingCca w r c ≤ r :=
  Nat.le_trans (Nat.sub_le _ _) (Nat.min_le_right _ _)

def explain (m : Mortgage) : Finding :=
  ⟨m.deduction > 0,
    [⟨s!"Principal outstanding less consideration: {m.shortfall}.", "ITA 20(5)(a)"⟩,
     ⟨s!"Less the depreciable property's gain over capital cost: {m.proceeds - m.capitalCost}.", "ITA 20(5)(b)"⟩,
     ⟨s!"Deduction: {m.deduction}.", if m.timber then "ITA 20(5.1)" else "ITA 20(5)"⟩], []⟩

end Canteen.ITA.DeductionRules
