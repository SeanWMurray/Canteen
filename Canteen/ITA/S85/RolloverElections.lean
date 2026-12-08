import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 85 elections: the deadline, late and amended elections and their penalty; and non-residents stripping
# demutualization shares: 85(6) to (9), 212.2

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-85-6-9-212.2.txt`):

**85(6)** An 85(1) or (2) election is due by the earliest filing-due date of the electors for the year of the
transfer. **(7)** A late election within 3 years after is treated as on time if in prescribed form with an estimate of
the penalty paid; **(7.1)** later, or amended, only if the Minister finds it just and equitable (on the same terms), an
amended election replacing the original. **(8)** The penalty is the lesser of 1/4% of the excess of the property's
value over the elected amount per month or part month late, and $100 per such month up to $8,000. **(9)** The Minister
assesses it and the balance is payable at once.

**212.2(1), (2)** A non-resident disposing of a Canadian corporation's share (or property more than 10% of whose
value comes from such shares) to a resident, a partnership with a resident interest, or a buyer with a Canadian
permanent establishment, as part of an expected series (known to the buyer) including the issue after December 15,
1998 of a share on an insurer's demutualization and then its redemption, higher dividends, or acquisition by a
non-arm's length person: unless 212.1(1.1) applies, the buyer is deemed a Canadian corporation paying the seller a
taxable dividend of A − (A/B) × C: A the proceeds attributable to a class's shares, B their value, C their paid-up
capital.

Months late (counting part months) and the facts of the series are given.
-/

namespace Canteen.ITA.RolloverElections

open Canteen

/-! ## Late and amended elections, 85(6) to (9) -/

inductive Status where
  | onTime
  /-- (7): within 3 years after the deadline, with the penalty estimate paid. -/
  | late (estimatePaid : Bool)
  /-- (7.1): more than 3 years late, or amended, if the Minister finds it just and equitable. -/
  | justAndEquitable (accepted estimatePaid : Bool)
  | tooLate
  deriving Repr, DecidableEq, Inhabited

def Status.valid : Status → Bool
  | .onTime => true
  | .late p => p
  | .justAndEquitable a p => a && p
  | .tooLate => false

/-- (8): the penalty for an election `months` months (or parts) late. -/
def penalty (value elected : Cents) (months : Nat) : Cents :=
  min ((value - elected) * months / 400) (min (100_00 * months) 8000_00)

/-- (9): what is still owing once assessed. -/
def balanceOwing (assessed paid : Cents) : Cents := assessed - paid

/-! ## Demutualization share stripping, 212.2 -/

structure Disposition where
  sellerNonResident : Bool := true
  /-- (1)(a): to a resident, a partnership with a resident interest, or a buyer with a Canadian permanent
  establishment. -/
  canadianBuyer : Bool := true
  /-- (1)(b): 212.1(1.1) applies instead. -/
  under212_1 : Bool := false
  /-- (1)(d), (e): part of an expected series involving a post-December 15, 1998 demutualization share (its redemption,
  higher dividends, or acquisition by a non-arm's length person), known (or that ought to be known) to the buyer. -/
  demutualizationSeries : Bool := false
  /-- A: the proceeds attributable to the class's shares; B: their value; C: their paid-up capital. -/
  proceeds : Cents
  classValue : Cents
  classPuc : Cents
  deriving Repr, DecidableEq, Inhabited

def Disposition.applies (d : Disposition) : Bool :=
  d.sellerNonResident && d.canadianBuyer && !d.under212_1 && d.demutualizationSeries

/-- (2)(b): the deemed dividend, A − (A/B) × C. -/
def Disposition.dividend (d : Disposition) : Cents :=
  if !d.applies then 0
  else d.proceeds - (if d.classValue = 0 then 0 else d.proceeds * d.classPuc / d.classValue)

theorem penalty_cap (v e : Cents) (m : Nat) : penalty v e m ≤ 8000_00 :=
  Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _)

theorem on_time_penalty (v e : Cents) : penalty v e 0 = 0 := by simp [penalty]

theorem dividend_le (d : Disposition) : d.dividend ≤ d.proceeds := by
  unfold Disposition.dividend; split
  · exact Nat.zero_le _
  · exact Nat.sub_le _ _

def explain (value elected : Cents) (months : Nat) : Finding :=
  ⟨decide (0 < penalty value elected months),
    [⟨s!"Late-filing penalty: {formatCents (penalty value elected months)}.", "ITA 85(7), (8)"⟩], []⟩

end Canteen.ITA.RolloverElections
