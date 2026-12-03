import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Sections 233.3 and 233.4; subsections 162(7), (10), (10.1), (10.2): foreign property and foreign affiliate reporting

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-233.3-233.4-162-7-10.2.txt`):

**233.3(1) "specified foreign property"** (a) funds or intangible property held outside Canada, (b) tangible property
outside Canada, (c) shares of a non-resident corporation, (d) an interest in a non-resident trust, (e) an interest in a
partnership holding specified foreign property, (f) an interest in a non-resident entity, (g) debt of a non-resident,
(h) rights to such property and (i) property convertible into it; but not (j) property used or held exclusively in an
active business, (k), (l) shares, debt or interests of a foreign affiliate, (m) an interest in a non-resident trust not
acquired for consideration, (n) an exempt trust, (o) an interest in a partnership that is a specified Canadian entity,
(o.1) a Canadian branch obligation of an authorized foreign bank, (p) personal-use property, or (q) a right to any of
these. **"specified Canadian entity"** (a) a resident taxpayer, other than a mutual fund corporation or trust,
non-resident-owned investment corporation, tax-exempt person or trust, or registered investment, or (b) a partnership
less than 90% of whose income or loss goes to non-residents and such entities (a partnership with nil income is deemed
to have $1 million). **"reporting entity"** One whose specified foreign property cost more than $100,000 in total at any
time in the year while resident. **(3)** It files a return by its filing-due date.

**233.4(1), (4)** A resident taxpayer (not wholly tax-exempt) or a partnership meeting the 90% test, of which a
non-resident corporation or trust is a foreign affiliate at any time in the year, files a return for each affiliate
within 10 months after the year end.

**162(7)** Failing to file an information return: the greater of $100 and $25 a day, up to 100 days. **(10)** Knowingly or
with gross negligence: $500 a month, up to 24 (doubled after a demand), less the (7) penalty. **(10.1)** After 24 months,
5% of the greatest total cost of the specified foreign property in the year (or of the affiliate's shares and debt),
less the (7) and (10) penalties. **(10.2)** Shares or debt held by a controlled foreign affiliate count at 20% of their cost
to it.

Holdings carry the days they were held; the year's peak is the greatest total over its days.
-/

namespace Canteen.ITA.ForeignReporting

/-! ## Specified foreign property, 233.3(1) -/

structure Holding where
  cost : Cents
  /-- Held from `start` to `stop` (inclusive). -/
  start : Nat
  stop : Nat
  /-- Paragraphs (a) to (i): foreign property of one of the kinds listed. -/
  foreign : Bool := true
  /-- (j): used or held exclusively in an active business. -/
  activeBusiness : Bool := false
  /-- (k), (l): shares, debt or an interest of a foreign affiliate. -/
  affiliate : Bool := false
  /-- (m) to (p): a gratuitous trust interest, exempt trust, specified Canadian entity partnership, foreign bank
  branch obligation, or personal-use property (and (q), a right to such property). -/
  otherExclusion : Bool := false
  deriving Repr

def Holding.specified (h : Holding) : Bool := h.foreign && !h.activeBusiness && !h.affiliate && !h.otherExclusion

def Holding.heldOn (h : Holding) (day : Nat) : Bool := decide (h.start ≤ day ∧ day ≤ h.stop)

/-- The total cost of the specified foreign property held on a day. -/
def totalOn (hs : List Holding) (day : Nat) : Cents :=
  ((hs.filter fun h => h.specified && h.heldOn day).map Holding.cost).sum

/-- The greatest total on any day of the year from `first` to `last`. -/
def peak (hs : List Holding) (first last : Nat) : Cents :=
  ((List.range (last + 1 - first)).map fun i => totalOn hs (first + i)).foldl max 0

/-- "specified Canadian entity" (a): a resident taxpayer not of the excluded kinds. -/
def specifiedTaxpayer (resident excludedKind : Bool) : Bool := resident && !excludedKind

/-- "specified Canadian entity" (b), 233.4(1)(c)(i): less than 90% of the partnership's income or loss to
non-residents and excluded members (nil income deemed $1 million). -/
def partnershipTest (excludedShare income : Cents) : Bool :=
  let base := if income = 0 then 100000000 else income
  decide (10 * excludedShare < 9 * base)

/-- 233.3(1) "reporting entity": more than $100,000 of specified foreign property at some time in the year. -/
def reportingEntity (specified : Bool) (hs : List Holding) (first last : Nat) : Bool :=
  specified && decide (peak hs first last > 10000000)

/-- 233.4(1), (4): the number of returns, one for each foreign affiliate, due within 10 months after the year end. -/
def affiliateReturns (resident exempt : Bool) (affiliates : Nat) : Nat :=
  if resident && !exempt then affiliates else 0

/-! ## Penalties, 162(7), (10), (10.1), (10.2) -/

/-- 162(7): the greater of $100 and $25 a day, up to 100 days. -/
def dailyPenalty (days : Nat) : Cents := max 10000 (2500 * min days 100)

/-- 162(10): knowingly or with gross negligence, $500 a month up to 24, doubled after a demand, less the (7) penalty. -/
def grossPenalty (months : Nat) (demand : Bool) (p7 : Cents) : Cents :=
  50000 * min months 24 * (if demand then 2 else 1) - p7

/-- 162(10.2): shares or debt held by a controlled foreign affiliate count at 20% of their cost to it. -/
def affiliateCost (direct heldByCfa : Cents) : Cents := direct + heldByCfa / 5

/-- 162(10.1): after 24 months, 5% of the greatest cost, less the (7) and (10) penalties. -/
def extendedPenalty (months : Nat) (greatestCost p7 p10 : Cents) : Cents :=
  if months > 24 then greatestCost / 20 - (p7 + p10) else 0

/-- All three for one return. -/
def penalties (days months : Nat) (knowing demand : Bool) (greatestCost : Cents) : Cents :=
  let p7 := dailyPenalty days
  let p10 := if knowing then grossPenalty months demand p7 else 0
  let p101 := if knowing then extendedPenalty months greatestCost p7 p10 else 0
  p7 + p10 + p101

/-! ## Results -/

private theorem le_foldl_max : ∀ (l : List Nat) (a : Nat), a ≤ l.foldl max a
  | [], _ => Nat.le_refl _
  | x :: xs, a => Nat.le_trans (Nat.le_max_left a x) (le_foldl_max xs (max a x))

private theorem mem_le_foldl_max : ∀ (l : List Nat) (a x : Nat), x ∈ l → x ≤ l.foldl max a
  | [], _, _, h => absurd h List.not_mem_nil
  | y :: ys, a, x, h => by
    simp only [List.foldl_cons]
    cases List.mem_cons.mp h with
    | inl e => subst e; exact Nat.le_trans (Nat.le_max_right a _) (le_foldl_max ys _)
    | inr m => exact mem_le_foldl_max ys _ x m

/-- The peak is at least the total on every day of the year. -/
theorem total_le_peak (hs : List Holding) (first last day : Nat) (h1 : first ≤ day) (h2 : day ≤ last) :
    totalOn hs day ≤ peak hs first last := by
  unfold peak
  apply mem_le_foldl_max
  simp only [List.mem_map, List.mem_range]
  exact ⟨day - first, by omega, by rw [Nat.add_sub_cancel' h1]⟩

/-- So more than $100,000 on any one day makes a specified Canadian entity a reporting entity. -/
theorem one_day (hs : List Holding) (first last day : Nat) (h1 : first ≤ day) (h2 : day ≤ last)
    (h : totalOn hs day > 10000000) : reportingEntity true hs first last = true := by
  have := total_le_peak hs first last day h1 h2
  simp only [reportingEntity, Bool.true_and, decide_eq_true_eq]
  exact Nat.lt_of_lt_of_le h this

/-- Property used exclusively in an active business never counts. -/
theorem active_excluded (h : Holding) (ha : h.activeBusiness = true) : h.specified = false := by
  simp [Holding.specified, ha]

/-- A partnership with nil income is a specified Canadian entity. -/
theorem nil_income : partnershipTest 0 0 = true := by decide

/-- 162(7): between $100 and $2,500. -/
theorem daily_bounds (d : Nat) : 10000 ≤ dailyPenalty d ∧ dailyPenalty d ≤ 250000 := by
  unfold dailyPenalty
  exact ⟨Nat.le_max_left _ _, Nat.max_le.mpr ⟨by decide,
    Nat.le_trans (Nat.mul_le_mul_left _ (Nat.min_le_right _ _)) (by decide)⟩⟩

private theorem stack (a b c : Nat) : a + (b - a) + (c - (a + (b - a))) = max (max a b) c := by
  simp only [Nat.max_def]; split <;> split <;> omega

/-- 162(7), (10), (10.1) stack: knowingly failing to file for more than 24 months costs the greatest of the daily
penalty, the monthly penalty and 5% of the cost, not their sum. -/
theorem greatest (days months : Nat) (demand : Bool) (cost : Cents) (h : months > 24) :
    penalties days months true demand cost =
      max (max (dailyPenalty days) (50000 * min months 24 * (if demand then 2 else 1))) (cost / 20) := by
  simp only [penalties, ite_true, grossPenalty, extendedPenalty, h]
  exact stack _ _ _

/-- Without knowledge or gross negligence, only 162(7). -/
theorem innocent (days months : Nat) (demand : Bool) (cost : Cents) :
    penalties days months false demand cost = dailyPenalty days := by
  simp [penalties]

def explain (hs : List Holding) (first last : Nat) : Finding :=
  let p := peak hs first last
  ⟨decide (p > 10000000), [⟨s!"Greatest cost of specified foreign property in the year: {formatCents p}.",
    "ITA 233.3(1), (3)"⟩], []⟩

end Canteen.ITA.ForeignReporting
