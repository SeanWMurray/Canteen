import Canteen.ITA.S18.ThinCapitalization

/-!
# Thin capitalization dividends: which interest payments are dividends, 214(16)(b) and 214(17)(b)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-214-16-17.txt`):

**214(16)(b)** To the extent 214(16)(a) deems amounts paid or credited as interest to a non-resident person in the year
to have been paid by a corporation as dividends, the corporation may designate in its Part I return for the year which
of the amounts paid or credited as interest to that person in the year are the dividends. **214(17)(a)** Interest
payable for the year and not paid or credited in it (other than interest on interest) is deemed paid immediately before
the year's end; **(b)** where 214(6) or (7) deems interest paid to a non-resident on the assignment or transfer of a
debt of the corporation, the interest payable on the debt at that time and not paid or credited is deemed paid by the
corporation to the non-resident immediately before it.

Each payment (paid, payable at the year's end, or payable when the debt was assigned) carries its Part XIII rate as
interest, and the dividend rate is the treaty rate for dividends. The deemed dividend is given, or taken from
`ThinCapitalization.deemedDividend`. A designation names the dividend part of each payment; one that is not complete
(a part over its payment, or parts that do not add up to the deemed dividend) is not used, and the dividend is then
spread over the payments in proportion to their amounts (the Act sets no rule without a designation). Amounts are
rounded down.
-/

namespace Canteen.ITA.InterestDividendDesignation

open Canteen Canteen.ITA

inductive Status where
  | paid
  /-- 214(17)(a): payable for the year and not paid or credited. -/
  | payableAtYearEnd
  /-- 214(17)(b): payable when the debt was assigned or transferred, 214(6) or (7) applying. -/
  | payableAtAssignment
  deriving Repr, DecidableEq, Inhabited

structure Payment where
  amount : Cents
  /-- The Part XIII rate on it as interest (0 where 212(1)(b) exempts it). -/
  interestRate : Nat
  status : Status := .paid
  /-- Interest payable on an amount of interest: excluded from 214(17)(a). -/
  onInterest : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- Whether the payment counts among the year's payments to the non-resident. -/
def Payment.counts (p : Payment) : Bool :=
  match p.status with
  | .paid => true
  | .payableAtYearEnd => !p.onInterest
  | .payableAtAssignment => true

structure Facts where
  payments : List Payment
  /-- 214(16)(a): the interest deemed paid as a dividend. -/
  deemed : Cents
  dividendRate : Nat := 25
  /-- 214(16)(b): the dividend part designated for each payment, in order. -/
  designation : Option (List Cents) := none
  deriving Repr, Inhabited

/-- The payments that count, 214(17). -/
def counted (f : Facts) : List Payment := f.payments.filter (·.counts)

def totalInterest (f : Facts) : Cents := ((counted f).map (·.amount)).sum

/-- The dividend, at most the interest. -/
def dividend (f : Facts) : Cents := min f.deemed (totalInterest f)

/-- The designation is complete: one part per payment, none over it, adding up to the dividend. -/
def validDesignation (f : Facts) (d : List Cents) : Bool :=
  d.length == (counted f).length && ((counted f).zip d).all (fun (p, x) => x ≤ p.amount) && d.sum == dividend f

/-- The dividend part of each payment. -/
def parts (f : Facts) : List Cents :=
  match f.designation with
  | some d => if validDesignation f d then d else (counted f).map (fun p => p.amount * dividend f / totalInterest f)
  | none => (counted f).map (fun p => p.amount * dividend f / totalInterest f)

/-- Part XIII on each payment: its dividend part at the dividend rate and the rest at its interest rate. -/
def tax (f : Facts) : Cents :=
  (((counted f).zip (parts f)).map
    (fun (p, x) => x * f.dividendRate / 100 + (p.amount - x) * p.interestRate / 100)).sum

/-- The deemed dividend taken from the thin capitalization computation. -/
def ofThinCap (t : ThinCapitalization.Facts) (payments : List Payment) (designation : Option (List Cents) := none) :
    Facts :=
  { payments, deemed := ThinCapitalization.deemedDividend t, dividendRate := t.dividendRate, designation }

def explain (f : Facts) : Finding :=
  let c := formatCents
  let used := match f.designation with
    | some d => validDesignation f d
    | none => false
  ⟨used, [
    ⟨s!"{(counted f).length} payments of interest totalling {c (totalInterest f)}; {c (dividend f)} is a dividend.",
      "ITA 214(16)(a), (17)"⟩,
    ⟨(if used then "As designated, " else "Spread in proportion (no complete designation), ") ++
      s!"Part XIII is {c (tax f)}.", "ITA 214(16)(b); 212(1)(b), (2)"⟩], []⟩

/-! ## Truths -/

theorem dividend_le_deemed (f : Facts) : dividend f ≤ f.deemed := Nat.min_le_left _ _

theorem dividend_le_interest (f : Facts) : dividend f ≤ totalInterest f := Nat.min_le_right _ _

/-- Spread in proportion, no payment's dividend part exceeds it. -/
theorem prorated_le (p : Payment) (f : Facts) : p.amount * dividend f / totalInterest f ≤ p.amount := by
  by_cases h : totalInterest f = 0
  · rw [h, Nat.div_zero]; exact Nat.zero_le _
  · apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm (totalInterest f)]
    exact Nat.mul_le_mul_left _ (dividend_le_interest f)

/-- Interest on interest payable at the year's end is not deemed paid. -/
theorem on_interest_excluded (p : Payment) (h1 : p.status = .payableAtYearEnd) (h2 : p.onInterest = true) :
    p.counts = false := by
  simp [Payment.counts, h1, h2]

end Canteen.ITA.InterestDividendDesignation
