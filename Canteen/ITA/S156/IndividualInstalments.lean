import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding

/-!
# Instalments by individuals: sole proprietors, farmers and fishers: 155, 156, 156.1

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-155-156-156.1.txt`):

**155** An individual whose chief source of income is farming or fishing pays by December 31 two-thirds of the
estimated tax for the year or of the preceding year's instalment base. **156(1)** Other individuals pay on March 15, June
15, September 15 and December 15 either (a) a quarter of the estimated tax or of the preceding year's instalment base,
or (b) a quarter of the second preceding year's base in March and June, and half of the preceding year's base less half
the second preceding year's base in September and December. **(2)** A mutual fund trust reduces each payment by a
quarter of its capital gains refund. **(3)** The *instalment base* is prescribed (Regulation 5300: net tax owing). **(4)**
Not SIFT trusts.

**156.1(1)** The *instalment threshold* is $3,000 ($1,800 in Quebec). *Net tax owing* is federal tax (Parts I, I.2, X.5,
XI.4) plus agreeing-province tax, less amounts withheld and the 120(2.2) credit (in Quebec, federal tax less federal
withholding, the 120(2) abatement and the 120(2.2) credit). **(1.1) to (1.3)** Taxes are before specified future tax
consequences and after credits (not those payable after the balance-due day or prescribed). **(2)** No instalments are
required if (a) a farmer or fisher's net tax owing for the year or either of the two before is within the threshold,
(b) anyone's net tax owing for the year, or for each of the two before, is within it, or (c) for a graduated rate estate.
**(3)** Nothing falls due on or after death. **(4)** The balance is due on the balance-due day.

The instalment bases and taxes are given.
-/

namespace Canteen.ITA.IndividualInstalments

open Canteen

/-! ## Net tax owing and the threshold, 156.1(1) -/

def threshold (quebec : Bool) : Cents := if quebec then 1800_00 else 3000_00

structure Taxes where
  /-- A: federal taxes; B: agreeing-province taxes. -/
  federal : Cents
  provincial : Cents := 0
  /-- C: federal withholding; E: provincial withholding. -/
  federalWithheld : Cents := 0
  provincialWithheld : Cents := 0
  /-- D: the 120(2) Quebec abatement; F: the 120(2.2) credit. -/
  abatement : Cents := 0
  credit120_2_2 : Cents := 0
  deriving Repr, DecidableEq, Inhabited

def Taxes.netTaxOwing (quebec : Bool) (t : Taxes) : Cents :=
  if quebec then t.federal - t.federalWithheld - t.abatement - t.credit120_2_2
  else t.federal + t.provincial - t.federalWithheld - t.provincialWithheld - t.credit120_2_2

/-! ## Who pays, 156.1(2), (3) -/

/-- (2): instalments are required unless the year, or (for a farmer or fisher) either of the two before, or (for
others) each of the two before, is within the threshold; never for a graduated rate estate. -/
def required (farmerOrFisher gre : Bool) (thresholdNow : Cents) (now prior second : Cents) : Bool :=
  !gre && decide (thresholdNow < now) &&
    (if farmerOrFisher then decide (thresholdNow < prior) && decide (thresholdNow < second)
     else decide (thresholdNow < prior) || decide (thresholdNow < second))

/-! ## The schedules, 155, 156(1), (2) -/

def quarterDays (year : Nat) : List Date := [⟨year, 3, 15⟩, ⟨year, 6, 15⟩, ⟨year, 9, 15⟩, ⟨year, 12, 15⟩]

inductive Method where
  | estimate (tax : Cents)
  | priorYear (base : Cents)
  /-- (1)(b): the no-calculation option, from the preceding and second preceding bases. -/
  | noCalculation (prior second : Cents)
  deriving Repr, DecidableEq, Inhabited

/-- 156(1): the four payments. -/
def Method.payments : Method → List Cents
  | .estimate t => List.replicate 4 (t / 4)
  | .priorYear b => List.replicate 4 (b / 4)
  | .noCalculation p s =>
    let late := (p - s / 2) / 2
    [s / 4, s / 4, late, late]

/-- 156(2): a mutual fund trust's payments, each reduced by a quarter of its capital gains refund. -/
def mftPayments (m : Method) (capitalGainsRefund : Cents) : List Cents := m.payments.map (· - capitalGainsRefund / 4)

/-- 155: a farmer or fisher's December 31 payment: 2/3 of the estimate or of the prior base. -/
def farmerPayment (estimateOrBase : Cents) : Cents := estimateOrBase * 2 / 3

/-- The least total of the methods (the one 161(4.01) measures interest against). -/
def leastTotal (estimate prior second : Cents) : Cents :=
  min (Method.estimate estimate).payments.sum (min (Method.priorYear prior).payments.sum
    (Method.noCalculation prior second).payments.sum)

/-! ## Death and the balance, 156.1(3), (4) -/

/-- (3): only instalments due before death. -/
def dueBeforeDeath (death : Date) (days : List Date) (payments : List Cents) : List Cents :=
  (days.zip payments).filterMap fun (d, p) => if d.before death then some p else none

/-- (4): the balance due: tax less withholding and other payments. -/
def balance (tax withheld paid : Cents) : Cents := tax - withheld - paid

theorem gre_exempt (f : Bool) (t n p s : Cents) : required f true t n p s = false := by simp [required]

theorem estimate_four (t : Cents) : (Method.estimate t).payments.length = 4 := rfl

def explain (farmerOrFisher : Bool) (thr now prior second : Cents) : Finding :=
  ⟨required farmerOrFisher false thr now prior second,
    [⟨if required farmerOrFisher false thr now prior second then "Instalments are required."
        else "No instalments are required.", "ITA 156.1(2)"⟩], []⟩

end Canteen.ITA.IndividualInstalments
