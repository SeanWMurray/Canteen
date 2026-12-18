import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The TFSA: contribution room, the excess TFSA amount and its tax (146.2, 207.01 to 207.03)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-146.2-207.01-207.03.txt`):

**207.01(1) "TFSA dollar limit"** for a calendar year: $5,000 for 2009 to 2012, $5,500 for 2013 and 2014, $10,000 for
2015, and for each later year $5,000 indexed under section 117.1, rounded to the nearest multiple of $500 (an amount
halfway between two multiples rounds up).

**"unused TFSA contribution room"** at the end of a calendar year: nil before 2009 (or the amount the Minister fixes
under 207.06); otherwise the positive or negative amount A + B + C − D, A the room at the end of the preceding year, B
the distributions in the preceding year (other than qualifying transfers and specified distributions), C the dollar
limit if at any time in the year the individual is 18 or older and resident in Canada (nil otherwise), and D the
contributions in the year (other than qualifying transfers and exempt contributions).

**"excess TFSA amount"** at a particular time in a calendar year: A − B − C − D − E, A the contributions in the year up
to that time (other than qualifying transfers and exempt contributions), B the room at the end of the preceding year, C
the preceding year's distributions (as in B above), D the dollar limit if resident in Canada at any time in the year,
and E the qualifying portions of the year's distributions up to that time, each the lesser of the distribution and the
excess TFSA amount there would be if the distribution were nil (nil for qualifying transfers and specified
distributions).

**207.02** In respect of each calendar month in which an individual has an excess TFSA amount, a tax of 1% of the highest
such amount in the month. **207.03** A non-resident's contribution (other than a qualifying transfer or exempt
contribution) is taxed at 1% for each month that ends before it is matched by designated distributions or the
individual becomes resident.

**146.2(6)** A trust governed by a TFSA pays no Part I tax, except on the taxable income it would have from the
businesses it carries on and the non-qualified investments it holds, with dividends under section 83 included,
capital gains and losses counted in full, and no 104(6) deduction.

**146.2(9)(b)** After the holder's death, a payment out of the trust (up to the end of the first calendar year after the
death) is income of the recipient to the extent of A − B − C, B the part designated as an exempt contribution and C the
part the trust designates, at most the payment net of B and the fair market value at death not yet designated.

The indexed amount for each year after 2015, residence, age, and which contributions and distributions are qualifying
transfers, exempt contributions or specified distributions are given. A year's contributions and distributions are
listed in order, each with its month (1 to 12). The waiver and qualifying arrangement rules, 146.2(1) to (5), (7), (8)
and (10) to (13), and the other Part XI.01 taxes (207.04 to 207.07) are not encoded.
-/

namespace Canteen.ITA.TaxFreeSavings

open Canteen

/-- Rounded to the nearest multiple of $500, halfway rounding up. -/
def round500 (x : Cents) : Cents := (x + 25000) / 50000 * 50000

/-- 207.01(1) "TFSA dollar limit"; `indexed` is $5,000 indexed under 117.1 for the year (used after 2015). -/
def dollarLimit (year : Nat) (indexed : Cents) : Cents :=
  if year < 2009 then 0
  else if year ≤ 2012 then 500000
  else if year ≤ 2014 then 550000
  else if year = 2015 then 1000000
  else round500 indexed

/-- A contribution (other than a qualifying transfer or exempt contribution) or a distribution (other than a qualifying
transfer or specified distribution). -/
inductive Event where
  | contribution (amount : Cents)
  | distribution (amount : Cents)
  deriving Repr, DecidableEq, Inhabited

/-- A calendar year. -/
structure Year where
  year : Nat
  /-- $5,000 indexed under 117.1 for the year (years after 2015). -/
  indexedLimit : Cents := 0
  /-- Resident in Canada at any time in the year. -/
  resident : Bool := true
  /-- 18 or older at any time in the year. -/
  adult : Bool := true
  /-- In order, each with its month (1 to 12). -/
  events : List (Nat × Event) := []
  deriving Repr, DecidableEq, Inhabited

def Event.contributed : Event → Cents
  | .contribution a => a
  | .distribution _ => 0

def Event.distributed : Event → Cents
  | .contribution _ => 0
  | .distribution a => a

def Year.contributions (y : Year) : Cents := (y.events.map (·.2.contributed)).sum
def Year.distributions (y : Year) : Cents := (y.events.map (·.2.distributed)).sum

/-- C of "unused TFSA contribution room": the dollar limit if 18 or older and resident. -/
def Year.roomAddition (y : Year) : Cents :=
  if y.adult && y.resident then dollarLimit y.year y.indexedLimit else 0

/-- D of "excess TFSA amount": the dollar limit if resident (whatever the age). -/
def Year.excessAllowance (y : Year) : Cents :=
  if y.resident then dollarLimit y.year y.indexedLimit else 0

/-- What the preceding year leaves: its room at the end and its distributions. -/
structure Carry where
  room : Int := 0
  distributions : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- "unused TFSA contribution room" at the end of the year: A + B + C − D. -/
def roomAtEnd (c : Carry) (y : Year) : Int :=
  if y.year < 2009 then 0 else c.room + c.distributions + y.roomAddition - y.contributions

def next (c : Carry) (y : Year) : Carry := ⟨roomAtEnd c y, y.distributions⟩

/-- The room at the end of each year of a run. -/
def rooms : Carry → List Year → List Int
  | _, [] => []
  | c, y :: ys => roomAtEnd c y :: rooms (next c y) ys

/-! ## The excess TFSA amount and the 207.02 tax -/

/-- Running totals within a year: A (contributions so far) and E (qualifying portions so far). -/
structure Running where
  contributed : Cents := 0
  qualifying : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- B + C + D: how far the year's contributions may go before there is an excess. -/
def allowance (c : Carry) (y : Year) : Int := c.room + c.distributions + y.excessAllowance

/-- "excess TFSA amount": A − B − C − D − E, if positive. -/
def excess (c : Carry) (y : Year) (r : Running) : Cents :=
  ((r.contributed : Int) - allowance c y - r.qualifying).toNat

/-- After an event: a distribution's qualifying portion is the lesser of it and the excess just before it. -/
def apply (c : Carry) (y : Year) (r : Running) : Event → Running
  | .contribution a => { r with contributed := r.contributed + a }
  | .distribution a => { r with qualifying := r.qualifying + min a (excess c y r) }

/-- A month's events: the totals after them and the highest excess in the month. -/
def month (c : Carry) (y : Year) (r : Running) (m : Nat) : Running × Cents :=
  (y.events.filter (·.1 == m)).foldl
    (fun acc e => let r' := apply c y acc.1 e.2; (r', max acc.2 (excess c y r'))) (r, excess c y r)

/-- The highest excess TFSA amount in each month, January to December. -/
def monthlyExcess (c : Carry) (y : Year) : List Cents :=
  ((List.range 12).foldl (fun acc i => let p := month c y acc.1 (i + 1); (p.1, acc.2 ++ [p.2]))
    (({} : Running), ([] : List Cents))).2

/-- 207.02: 1% of the highest excess in each month. -/
def tax (c : Carry) (y : Year) : Cents := ((monthlyExcess c y).map (· / 100)).sum

/-- 207.03: 1% of a non-resident's contribution for each month that ends before it is withdrawn (by designated
distributions) or the individual becomes resident. -/
def nonResidentTax (contribution months : Cents) : Cents := contribution / 100 * months

/-! ## The trust (146.2(6)) and payments after death (146.2(9)(b)) -/

/-- A TFSA trust's year: only business and non-qualified investment amounts are taxable. -/
structure TrustYear where
  /-- Income from businesses it carries on. -/
  businessIncome : Int := 0
  /-- Income (section 83 dividends included) from non-qualified investments. -/
  nonQualifiedIncome : Int := 0
  /-- Capital gains less capital losses on non-qualified investments, counted in full. -/
  nonQualifiedGains : Int := 0
  /-- All other income and gains: exempt. -/
  otherIncome : Int := 0
  deriving Repr, DecidableEq, Inhabited

/-- 146.2(6): the amount taxable under Part I. -/
def TrustYear.taxable (t : TrustYear) : Int := t.businessIncome + t.nonQualifiedIncome + t.nonQualifiedGains

/-- A payment out of the trust after the holder's death, with the part designated as an exempt contribution (B). -/
structure Payment where
  amount : Cents
  exempt : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 146.2(9)(b): each payment's income inclusion, with the trust designating C as fully as it may. -/
def afterDeath : Cents → List Payment → List Cents
  | _, [] => []
  | left, p :: ps => let cc := min (p.amount - p.exempt) left; (p.amount - p.exempt - cc) :: afterDeath (left - cc) ps

def explain (c : Carry) (y : Year) : Finding :=
  let fc := formatCents
  ⟨tax c y = 0,
    [⟨s!"Unused TFSA contribution room at the end of {y.year}: {(roomAtEnd c y)}¢ (A + B + C − D).",
        "ITA 207.01(1) \"unused TFSA contribution room\""⟩,
      ⟨s!"Tax on excess contributions for the year: {fc (tax c y)}.",
        "ITA 207.01(1) \"excess TFSA amount\"; 207.02"⟩],
    ["the indexed dollar limit", "residence and age", "which contributions and distributions qualify"]⟩

/-! ## Truths -/

/-- The fixed dollar limits. -/
theorem limit_2009 (i : Cents) : dollarLimit 2009 i = 500000 := rfl
theorem limit_2013 (i : Cents) : dollarLimit 2013 i = 550000 := rfl
theorem limit_2015 (i : Cents) : dollarLimit 2015 i = 1000000 := rfl

/-- Halfway between two multiples of $500 rounds up: $6,750 becomes $7,000; $6,749.99 becomes $6,500. -/
theorem round_halfway : round500 675000 = 700000 ∧ round500 674999 = 650000 := by decide

/-- Before 2009 there is no room. -/
theorem no_room_before (c : Carry) (y : Year) (h : y.year < 2009) : roomAtEnd c y = 0 := by
  simp [roomAtEnd, h]

/-- A year's distributions come back as room in the next year. -/
theorem distributions_restored (c : Carry) (y y' : Year) (h : ¬ y'.year < 2009) :
    roomAtEnd (next c y) y' = roomAtEnd c y + y.distributions + y'.roomAddition - y'.contributions := by
  simp [roomAtEnd, next, h]

/-- A non-resident gets no new room, but keeps what was there. -/
theorem nonresident_no_new_room (y : Year) (h : y.resident = false) : y.roomAddition = 0 := by
  simp [Year.roomAddition, h]

/-- Contributions within B + C + D give no excess. -/
theorem within_allowance (c : Carry) (y : Year) (r : Running) (h : (r.contributed : Int) ≤ allowance c y) :
    excess c y r = 0 := by
  unfold excess; rw [Int.toNat_eq_zero]; omega

/-- A distribution at least as large as the excess clears it. -/
theorem distribution_clears (c : Carry) (y : Year) (r : Running) (a : Cents) (h : excess c y r ≤ a) :
    excess c y (apply c y r (.distribution a)) = 0 := by
  simp only [apply, excess] at *
  rw [Nat.min_eq_right h, Int.toNat_eq_zero]
  have := Int.self_le_toNat ((r.contributed : Int) - allowance c y - r.qualifying)
  push_cast; omega

/-- A distribution never increases the excess. -/
theorem distribution_reduces (c : Carry) (y : Year) (r : Running) (a : Cents) :
    excess c y (apply c y r (.distribution a)) ≤ excess c y r := by
  simp only [apply, excess]
  apply Int.toNat_le_toNat
  push_cast; omega

/-- A TFSA trust with no business and no non-qualified investments has nothing taxable. -/
theorem trust_exempt (o : Int) : ({ otherIncome := o } : TrustYear).taxable = 0 := by
  simp [TrustYear.taxable]

/-- A single payment no larger than the value at death (net of exempt contributions) is not income. -/
theorem within_value_at_death (fmv : Cents) (p : Payment) (h : p.amount - p.exempt ≤ fmv) :
    afterDeath fmv [p] = [0] := by
  simp [afterDeath, Nat.min_eq_left h]

/-- `explain` concludes there is no tax exactly when there is none. -/
theorem explain_sound (c : Carry) (y : Year) : (explain c y).conclusion = decide (tax c y = 0) := rfl

end Canteen.ITA.TaxFreeSavings
