import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S152.Reassessment
import Canteen.ITA.S142.FinancialInstitutionDebt

/-!
# Regulations 9200 to 9204: spreading a financial institution's gain or loss on a specified debt obligation

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-9200-9204-residual-portion.txt`):

142.4(4) of the Act recognizes a financial institution's gain or loss on disposing of a specified debt obligation
now only to the extent of its current amount, and spreads the *residual portion* over later years "in accordance with
prescribed rules" (`FinancialInstitutionDebt`). Part XCII is those rules.

**9200(1)** *Gain*, *loss* and *residual portion* are those of 142.4(6) and (8). **9200(2)** The *amortization date*
is (a) the later of the day of disposition and the day the debtor must make the final payment (ignoring unexercised
options); (b) the day of disposition if there is no such day; (c) for a floating-rate obligation (stipulated interest,
a rate not fixed at issue, reasonably expected to track a market rate), the first day after the disposition on which
the rate could change; and (d) above all, the last day of the period over which the institution's financial statements
amortize the gain or loss.

**9201** The *transition amount* is nil, unless the obligation was acquired before the year that includes 23 February
1994 and Regulation 7000(2)(a) and (b) never applied to it: then a discount that was put into profit faster than into
income (A − B) adds to it, and a premium that was deducted from profit faster than from income (A − B) is negative.

**9202(1)** An election under (3) or (4) is in writing, names its first year, and is received within six months after
that year ends (or accepted late); it then applies to that year and later ones until a revocation the Minister approves.
**(2)** An obligation whose amortization date is within two years after the end of the year of disposition is
*prescribed* for 142.4(5)(a)(ii), so the whole gain or loss is recognized at once, **(3)** unless GAAP requires the
institution to amortize gains and losses on the class and it elected out. **(4)** By election, so is an obligation
whose transaction's residual gains less residual losses are, in absolute value, at most the lesser of $5,000 and the
amount the election specifies. **(5)** So is one extinguished (other than by the debtor buying it in the open market),
or one that the holder could require, or the debtor could make, to be settled at any time.

**9203(1)** The residual portion is allocated by a method that complies with (or is substantially similar to one that
complies with) (2), or, if the institution amortizes such gains and losses in its financial statements, by that method.
**(2)** Each year gets A × B/C: the days of the year in the period from the disposition to the earlier of the
amortization date and 20 years later, over that period's days. **(3)** If at least 50 obligations to which 142.4(4)
applies are disposed of at the same time in one transaction and the institution elects in its return, the period ends on
their **(4)** weighted average amortization date: the day after the disposition that is the total, over the obligations,
of the days to each amortization date times its residual portion over all their residual portions (or a reasonable
estimate of that day).

**9204(1)** These rules apply for 142.4(4)(c)(ii) and (d)(ii). **(2)** On a winding-up under 88(1), the subsidiary's
year is taken to end when it distributes its assets, nothing is allocated to its later years, and the parent's year is
taken to begin then; **(4)** the same on a partnership continued under 98(6); **(3)** and nothing is allocated to an
insurer's years after it ceased its insurance business, if 138(11.5) or (11.94) applied to the transfer and 138(11.5)(k)
makes the transferee the same person. **(5.1)** A non-resident ceases its business, for the acceleration in (5), if it
ceases all or substantially all of the part of the business carried on in Canada.

The periods count both their first and last days. Allocations are cumulative proportions less the proportion to the
year before (`FinancialInstitutionDebt.allocate.go`), so they add up to the residual portion exactly.
-/

namespace Canteen.ITA.ResidualAmortization

open Canteen

/-! ## The amortization date, 9200(2) -/

/-- An obligation disposed of by a financial institution, with what 9200(2) needs to know. -/
structure Obligation where
  /-- The day of disposition. -/
  disposed : Date
  /-- (a), (b): the day the debtor must make the final payment, ignoring options not exercised before the
  disposition; `none` if it is not determinable. -/
  finalPayment : Option Date
  /-- (c)(i) to (iii): stipulated interest; a rate for some later period not fixed at issue; reasonably expected at
  issue to equal or approximate a market rate. -/
  stipulatedInterest : Bool
  rateNotFixed : Bool
  marketRateExpected : Bool
  /-- (c): the first day after the disposition on which the rate could change, if any. -/
  nextReset : Option Date
  /-- (d): the last day of the amortization period, if the financial statements amortize the gain or loss to
  profit. -/
  bookPeriodEnd : Option Date
  deriving Repr, DecidableEq

/-- The later of two dates. -/
def later (a b : Date) : Date := if a.toDays < b.toDays then b else a

/-- The earlier of two dates. -/
def earlier (a b : Date) : Date := if b.toDays < a.toDays then b else a

/-- 9200(2)(c): a floating-rate obligation. -/
def Obligation.floating (o : Obligation) : Bool := o.stipulatedInterest && o.rateNotFixed && o.marketRateExpected

/-- 9200(2): the amortization date, (d) first, then (c), then (b), then (a). -/
def Obligation.amortizationDate (o : Obligation) : Date :=
  match o.bookPeriodEnd with
  | some e => e
  | none =>
    match (if o.floating then o.nextReset else none) with
    | some r => r
    | none =>
      match o.finalPayment with
      | some f => later o.disposed f
      | none => o.disposed

/-! ## The transition amount, 9201 -/

/-- 9201: an obligation held from before 1994, and the discount or premium amounts put into profit (A) and into
income (B) for taxation years that ended before 23 February 1994. -/
structure Legacy where
  /-- (b)(i): acquired before the taxation year that includes 23 February 1994. -/
  acquiredBefore : Bool
  /-- (b)(ii): Regulation 7000(2)(a) or (b) applied to it. -/
  rule7000Applied : Bool
  principal : Cents
  cost : Cents
  /-- A: the discount included in, or premium deducted from, profit. -/
  inProfit : Cents
  /-- B: the discount included in, or premium deducted from, income. -/
  inIncome : Cents
  deriving Repr, DecidableEq

/-- 9201(a) to (c): the transition amount (negative for a premium). -/
def Legacy.transition (l : Legacy) : Int :=
  if l.acquiredBefore && !l.rule7000Applied then
    if l.cost < l.principal then (l.inProfit : Int) - l.inIncome
    else if l.principal < l.cost then -((l.inProfit : Int) - l.inIncome)
    else 0
  else 0

/-! ## Prescribed obligations, 9202 -/

/-- 9202(1): an election under (3) or (4). -/
structure Election where
  inWriting : Bool
  /-- (a)(ii): the first taxation year it applies to, and the day that year ends. -/
  initialYear : Nat
  initialYearEnd : Date
  /-- (a)(iii): the day the Minister received it, and whether the Minister accepted a late filing. -/
  received : Date
  lateAccepted : Bool
  /-- (c): the first taxation year from which a revocation the Minister approved applies, if any. -/
  revokedFrom : Option Nat
  deriving Repr, DecidableEq

/-- 9202(1)(a)(iii): received within six months after the end of the initial year. -/
def Election.onTime (e : Election) : Bool := !(Reassessment.addMonths e.initialYearEnd 6).before e.received

/-- 9202(1): the election applies to dispositions in the year. -/
def Election.applies (e : Election) (year : Nat) : Bool :=
  e.inWriting && (e.onTime || e.lateAccepted) && e.initialYear ≤ year &&
    match e.revokedFrom with
    | some r => year < r
    | none => true

/-- The institution's taxation year of disposition and its elections. -/
structure Year where
  number : Nat
  yearEnd : Date
  /-- 9202(3)(a): GAAP requires gains and losses on the class to be amortized in its financial statements. -/
  gaapAmortizes : Bool
  /-- 9202(3)(b): an election not to have (2) apply. -/
  optOut : Option Election
  /-- 9202(4)(a): an election to have (4) apply, and the amount it specifies, if any. -/
  deMinimis : Option Election
  specified : Option Cents
  deriving Repr, DecidableEq

/-- A disposition, and what 9202(4) and (5) look at. -/
structure Disposition where
  obligation : Obligation
  /-- (5)(a): the disposition extinguished the obligation, and whether that was the debtor buying it in the open
  market. -/
  extinguished : Bool
  openMarketPurchase : Bool
  /-- (5)(b), (c): the holder could require, or the debtor could make, settlement at any time. -/
  holderCanCall : Bool
  debtorCanSettle : Bool
  /-- (4)(c): A and B, the residual portions of the gains and of the losses on all the obligations disposed of in the
  same transaction. -/
  transactionGains : Cents
  transactionLosses : Cents
  deriving Repr, DecidableEq

/-- 9202(2): the amortization date is not more than two years after the end of the year. -/
def Disposition.shortTerm (y : Year) (d : Disposition) : Bool :=
  !(Reassessment.addYears y.yearEnd 2).before d.obligation.amortizationDate

/-- 9202(3): (2) does not apply. -/
def Year.optedOut (y : Year) : Bool :=
  y.gaapAmortizes &&
    match y.optOut with
    | some e => e.applies y.number
    | none => false

/-- 9202(4)(c): the lesser of $5,000 and the amount specified. -/
def Year.threshold (y : Year) : Cents :=
  match y.specified with
  | some s => min 500000 s
  | none => 500000

/-- 9202(4): the transaction's net residual is small enough, under an election that applies. -/
def Disposition.deMinimis (y : Year) (d : Disposition) : Bool :=
  (match y.deMinimis with
    | some e => e.applies y.number
    | none => false) &&
  decide (d.transactionGains - d.transactionLosses ≤ y.threshold ∧
    d.transactionLosses - d.transactionGains ≤ y.threshold)

/-- 9202(5): extinguished (not by an open-market purchase), or settleable at any time. -/
def Disposition.settleable (d : Disposition) : Bool :=
  (d.extinguished && !d.openMarketPurchase) || d.holderCanCall || d.debtorCanSettle

/-- 9202(2) to (5): the obligation is prescribed for 142.4(5)(a)(ii), so the whole gain or loss is recognized at
once. -/
def Disposition.prescribed (y : Year) (d : Disposition) : Bool :=
  (d.shortTerm y && !y.optedOut) || d.deMinimis y || d.settleable

/-! ## The allocation, 9203 -/

/-- 9203(1): the method the institution uses. -/
inductive Method where
  /-- (a): one that complies with (2). -/
  | prorated
  /-- (a): one substantially similar to that. -/
  | substantiallySimilar
  /-- (b): the method used for its financial statements. -/
  | financialStatements
  deriving Repr, DecidableEq

/-- 9203(1): the method is allowed. -/
def Method.allowed (booksAmortize : Bool) : Method → Bool
  | .prorated | .substantiallySimilar => true
  | .financialStatements => booksAmortize

/-- 9203(2)(b): the period's last day, the earlier of the amortization date and 20 years after the disposition. -/
def Obligation.periodEnd (o : Obligation) : Date := earlier o.amortizationDate (Reassessment.addYears o.disposed 20)

/-- 9203(2) C: the days in the period, both ends included. -/
def Obligation.periodDays (o : Obligation) : Nat := o.periodEnd.toDays + 1 - o.disposed.toDays

/-- 9203(3), (4): a batch of identical obligations disposed of together: how many, the days from the disposition to
each one's amortization date, and each one's residual portion (gain or loss, in absolute value). -/
structure Batch where
  number : Nat
  days : Nat
  residual : Cents
  deriving Repr, DecidableEq

/-- 9203(3): obligations disposed of in one transaction, to which 142.4(4) applies. -/
structure Group where
  /-- (a): the election in the return for the year. -/
  elected : Bool
  /-- (b): all disposed of at the same time. -/
  sameTime : Bool
  batches : List Batch
  /-- 9203(4)(b): a reasonable estimate of the days to the weighted average amortization date, if used. -/
  estimate : Option Nat
  deriving Repr, DecidableEq

/-- 9203(3)(c): how many obligations. -/
def Group.count (g : Group) : Nat := (g.batches.map (·.number)).sum

/-- 9203(3): the period may end on the weighted average amortization date. -/
def Group.qualifies (g : Group) : Bool := g.elected && g.sameTime && 50 ≤ g.count

/-- 9203(4)(a): the days after the disposition to the weighted average amortization date, the total of A × B/C
(rounded down once, at the end); or (b) the estimate. -/
def Group.weightedDays (g : Group) : Nat :=
  match g.estimate with
  | some n => n
  | none =>
    let c := (g.batches.map fun b => b.number * b.residual).sum
    (g.batches.map fun b => b.number * b.days * b.residual).sum / c

/-- 9203(2), (3): the days in the period over which the residual portion is spread. -/
def periodDays (o : Obligation) (g : Option Group) : Nat :=
  match g with
  | some g => if g.qualifies then g.weightedDays + 1 else o.periodDays
  | none => o.periodDays

/-- The days of each taxation year (given by its last day, in order) that fall in the period of days numbered from
`cur` to before `stop`. -/
def daysIn (cur stop : Nat) : List Date → List Nat
  | [] => []
  | e :: es =>
    let hi := max cur (min (e.toDays + 1) stop)
    (hi - cur) :: daysIn hi stop es

/-- 9203(2): A × B/C for each year, as cumulative proportions. -/
def spread (residual : Int) (c : Nat) (yearDays : List Nat) : List Int :=
  FinancialInstitutionDebt.allocate.go residual c 0 yearDays

/-- 9203: the residual portion allocated to each taxation year from the year of disposition, given each year's last
day. -/
def schedule (residual : Int) (o : Obligation) (g : Option Group) (yearEnds : List Date) : List Int :=
  let c := periodDays o g
  spread residual c (daysIn o.disposed.toDays (o.disposed.toDays + c) yearEnds)

/-! ## Reorganizations and cessation, 9204 -/

/-- 9204(2) to (4): how the business, or the institution, passed to a successor. -/
inductive Succession where
  /-- (2): a winding-up under 88(1); the assets were distributed to the parent. -/
  | windingUp
  /-- (4): a partnership continued under 98(6); the property was transferred to the new partnership. -/
  | partnershipContinued
  /-- (3): an insurance business transferred under 138(11.5) or (11.94), the transferee being the same person under
  138(11.5)(k). -/
  | insuranceTransfer
  deriving Repr, DecidableEq

/-- 9204(2)(a), (c) and (4)(a), (c): the predecessor's year is taken to end, and the successor's to begin, at the
transfer: the year ends over which the residual portion is spread are the predecessor's before the transfer, the
transfer day, then the successor's after it. -/
def successionYearEnds (predecessor : List Date) (transfer : Date) (successor : List Date) : List Date :=
  predecessor.filter (fun e => e.toDays < transfer.toDays) ++ [transfer] ++
    successor.filter (fun e => transfer.toDays < e.toDays)

/-- 9204(2)(b), (3), (4)(b): the allocations split between the predecessor (its years up to the transfer, nothing
after) and the successor. -/
def split (predecessor : List Date) (transfer : Date) (allocations : List Int) : List Int × List Int :=
  let n := (predecessor.filter (fun e => e.toDays < transfer.toDays)).length + 1
  (allocations.take n, allocations.drop n)

/-- 9204(5) and (5.1): how the institution stopped carrying on the business. -/
inductive Cessation where
  /-- An amalgamation under 87(2), a winding-up under 88(1), or a transfer under 98(6), 138(11.5) or (11.94). -/
  | reorganization
  /-- It ceased to carry on all or substantially all of the business. -/
  | ceased
  /-- (5.1): a non-resident ceased to carry on, or to carry on in Canada, all or substantially all of the part of the
  business carried on in Canada. -/
  | ceasedInCanada
  deriving Repr, DecidableEq

/-- 9204(5), (5.1): the rest of the residual portion is allocated to the year of cessation, if the obligation was used
in the business and disposed of before. -/
def Cessation.accelerates (nonResident usedInBusiness disposedBefore : Bool) : Cessation → Bool
  | .reorganization => false
  | .ceased => usedInBusiness && disposedBefore
  | .ceasedInCanada => nonResident && usedInBusiness && disposedBefore

def explain (y : Year) (d : Disposition) : Finding :=
  if d.prescribed y then
    ⟨true, [⟨"A prescribed specified debt obligation: the whole gain or loss is recognized in the year of disposition.",
      "ITA 142.4(5)(a)(ii); ITR 9202"⟩], []⟩
  else
    ⟨true, [⟨s!"The residual portion is spread to {d.obligation.amortizationDate}, at most 20 years.",
      "ITA 142.4(4); ITR 9200(2), 9203"⟩], []⟩

/-! ## Properties -/

/-- 9200(2)(d): the financial statements' period governs. -/
theorem book_governs (o : Obligation) (e : Date) (h : o.bookPeriodEnd = some e) : o.amortizationDate = e := by
  simp [Obligation.amortizationDate, h]

/-- 9202(5): an obligation the debtor can settle at any time is always prescribed. -/
theorem settleable_prescribed (y : Year) (d : Disposition) (h : d.debtorCanSettle = true) : d.prescribed y = true := by
  simp [Disposition.prescribed, Disposition.settleable, h]

/-- 9201: bought at par, there is no transition amount. -/
theorem par_no_transition (l : Legacy) (h : l.cost = l.principal) : l.transition = 0 := by
  simp [Legacy.transition, h]

/-- 9203(2): over years that cover the whole period, the residual portion is allocated exactly. -/
theorem spread_sum (r : Int) (c : Nat) (ds : List Nat) (hc : 0 < c) (hcov : c ≤ ds.sum) : (spread r c ds).sum = r := by
  unfold spread
  rw [FinancialInstitutionDebt.allocate_go_sum r c 0 ds (Nat.zero_le _) (by omega)]
  have h : (c : Int) ≠ 0 := by exact_mod_cast Nat.pos_iff_ne_zero.mp hc
  simp [Int.mul_ediv_cancel _ h]

/-- 9204(2), (4): splitting between predecessor and successor loses nothing. -/
theorem split_total (p : List Date) (t : Date) (as : List Int) :
    (split p t as).1.sum + (split p t as).2.sum = as.sum := by
  simp only [split]
  rw [← List.sum_append, List.take_append_drop]

/-- 9204(5): a reorganization never accelerates. -/
theorem reorganization_spreads (n u b : Bool) : Cessation.reorganization.accelerates n u b = false := rfl

end Canteen.ITA.ResidualAmortization
