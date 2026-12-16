import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Sales of a business to an employee ownership trust or a worker cooperative: 110.61, 110.62, 40(1.3), (1.4), and
# 248(1) "employee ownership trust", "qualifying business", "qualifying business transfer", "worker cooperative",
# "qualifying cooperative business", "qualifying cooperative conversion", "qualifying cooperative worker"

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-110.61-110.62-40-1.3-1.4-248-1-eot.txt`):

**248(1) "qualifying business transfer"** A disposition of shares of a corporation to a trust (or a Canadian-controlled
private corporation it wholly owns) where (a) all or substantially all of the corporation's value is from assets used
principally in an active business (of it or a wholly-owned subsidiary), (b) the seller deals at arm's length with the
trust and purchaser, the trust acquires control and is an employee ownership trust whose beneficiaries work in the
business, and (c) afterwards the seller stays at arm's length and keeps no right or influence that could give control.
**"qualifying cooperative conversion"** is the same with a worker cooperative as purchaser. **"employee ownership
trust"** An irrevocable Canadian trust (a) for the benefit of all employees of the qualifying businesses it controls
(after a probation of up to 12 months, and if it permits, former employees), (b) none holding 10% of a class (or, with
related or affiliated persons, 50%), none a 50% owner before the transfer or an individual (or relative of one) who
claimed under 110.61, (c) with interests set in the same way by hours, pay (capped at twice the 117(2)(e) amount a year)
and service, (d) no favouring of beneficiaries, (e), (f) trustees with equal votes that are trust companies or
individuals, (g) at least a third of them employee beneficiaries, (h) 60% at arm's length with the sellers if not
elected by the employees within five years, (i) employee approval of losing a quarter of the beneficiaries or of a
winding-up, amalgamation or merger, and (j) all or substantially all its value from controlled qualifying businesses
carrying on an active business. **"qualifying business"** A Canadian-controlled private corporation controlled by the
trust, no more than 40% of whose directors were 50% owners before, at arm's length with and not affiliated with its
former 50% owners. **"worker cooperative"** A Canadian cooperative corporation established to employ its members,
controlled by its qualifying cooperative workers as a group, with at least 75% of its employees members, nominal initial
shares offered to all after probation, a third of its directors qualifying workers, no more than 40% former 50% owners,
and at least half of its surplus earnings shared by remuneration or labour. **"qualifying cooperative worker"** A member
and employee, not with related persons over half the members, not a 50% owner before, not (or related to) a 110.62
claimant.

**110.61(1), 110.62(1)** An individual (not a trust) disposing of shares after 2023 under such a transfer qualifies if
(a) no one has claimed before for the same business, (b) for 24 months the shares were held only by the individual or
related persons and more than half their value was from active business assets, (c) no corporation in the group is a
professional corporation (and the buyer does not already control, or employ as members, the employees), (d) the
individual is at least 18 and they or their spouse was actively engaged in the business for 24 months, and at least 75%
of the beneficiaries (or workers and employee members) are resident in Canada, and (e) the parties jointly elect an
amount of gains of up to $10,000,000, assign percentages totalling no more than 100% among the individuals, and file by
the trust's (or the earlier of the individual's and the cooperative's) filing-due date. **(2)** The deduction is at most
the least of (a) A × B × C − D: the elected amount, the individual's percentage (one if alone, nil if not assigned), the
inclusion rate, less earlier claims adjusted to this year's rate, and (b) G − H: the lesser of the year's net taxable
capital gains and those on the subject shares alone, less allowable business investment losses, the net investment
expense and net capital losses deducted beyond the gains other than G. **(2.1)** The individual orders several claims.

**(3), (4)** A disqualifying event (the trust ceases to be an employee ownership trust or the cooperative a worker
cooperative, or under half of a qualifying business's value is from active business assets) within 24 months undoes the
deduction; within the next eight years the trust (or cooperative) has a capital gain of the elected amount. **(5)** None
where a purpose is to let another person acquire the shares or their risk and reward through the trust, or to claim for
more than one transfer of a business; **(6)** none for a gain knowingly or by gross negligence not filed within a year
or not reported; **(7)** none in a series with a dividend saved from 55(2) only by 55(3)(b), or with property acquired
by a corporation or partnership for significantly less than its value; **(8), (9)** none where dividends withheld or
below 90% of the share's expected return make up a significant part of the gain; **(10)** none on a disproportionate
allocation of gains from a partnership or trust. **(11)** Identical shares are disposed of in the order acquired, and
related-person deeming rules like those of 110.6(14) apply.

**40(1.3), (1.4)** On a qualifying business transfer or qualifying cooperative conversion, the reserve for proceeds not
due is over ten years instead of five.

The tests are given as facts. The inclusion rate is a fraction; percentages are in parts per million. Amounts are
rounded down to the cent.
-/

namespace Canteen.ITA.EmployeeOwnershipExemption

open Canteen

def ppm : Nat := 1000000
def limit : Cents := 10000000_00

/-! ## The purchasers -/

/-- 248(1) "employee ownership trust", by paragraph. -/
structure Trust where
  irrevocable : Bool := true
  resident : Bool := true
  /-- (b): exclusively for the qualifying employees (and permitted former employees), none a 10% holder, 50% holder
  with related persons, 50% owner before the transfer, or a 110.61 claimant or relative of one. -/
  beneficiariesQualify : Bool := true
  /-- (c), (d): interests set in the same manner by hours, capped pay and service; no favouring. -/
  sameManner : Bool := true
  payCapped : Bool := true
  noFavouring : Bool := true
  /-- (e), (f): trustees are trust companies or individuals, with equal votes. -/
  trusteesEligible : Bool := true
  equalVotes : Bool := true
  trustees : Nat
  employeeTrustees : Nat
  /-- (h): trustees appointed other than by the employees' election within five years, and how many of all trustees
  deal at arm's length with the sellers. -/
  appointedTrustees : Bool := false
  armsLengthTrustees : Nat := 0
  /-- (i), (j). -/
  approvals : Bool := true
  allValueFromQualifyingBusinesses : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Trust.trusteesOk (t : Trust) : Bool :=
  0 < t.trustees && decide (t.trustees ≤ 3 * t.employeeTrustees) &&
    (!t.appointedTrustees || decide (6 * t.trustees ≤ 10 * t.armsLengthTrustees))

def Trust.qualifies (t : Trust) : Bool :=
  t.irrevocable && t.resident && t.beneficiariesQualify && t.sameManner && t.payCapped && t.noFavouring &&
    t.trusteesEligible && t.equalVotes && t.trusteesOk && t.approvals && t.allValueFromQualifyingBusinesses

/-- 248(1) "worker cooperative". -/
structure Cooperative where
  resident : Bool := true
  cooperativeLaw : Bool := true
  toEmployMembers : Bool := true
  /-- (d): the qualifying cooperative workers' shares, held by one person, would control it. -/
  workersControl : Bool := true
  employees : Nat
  memberEmployees : Nat
  /-- (f): nominal initial shares, offered to every employee after probation. -/
  nominalShares : Bool := true
  directors : Nat
  workerDirectors : Nat
  formerOwnerDirectors : Nat := 0
  /-- (i): the share of surplus earnings paid by remuneration or labour, parts per million. -/
  surplusByLabour : Nat := ppm
  deriving Repr, DecidableEq, Inhabited

def Cooperative.qualifies (c : Cooperative) : Bool :=
  c.resident && c.cooperativeLaw && c.toEmployMembers && c.workersControl &&
    decide (3 * c.employees ≤ 4 * c.memberEmployees) && c.nominalShares &&
    0 < c.directors && decide (c.directors ≤ 3 * c.workerDirectors) &&
    decide (10 * c.formerOwnerDirectors ≤ 4 * c.directors) && decide (ppm ≤ 2 * c.surplusByLabour)

/-- 248(1) "qualifying business" or "qualifying cooperative business": a CCPC controlled by the buyer, no more than 40%
of whose directors were 50% owners, at arm's length with its former 50% owners. -/
structure Business where
  ccpc : Bool := true
  directors : Nat
  formerOwnerDirectors : Nat := 0
  armsLengthWithFormerOwners : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Business.qualifies (b : Business) : Bool :=
  b.ccpc && 0 < b.directors && decide (10 * b.formerOwnerDirectors ≤ 4 * b.directors) && b.armsLengthWithFormerOwners

inductive Buyer where
  | trust (t : Trust)
  | cooperative (c : Cooperative)
  deriving Repr, DecidableEq, Inhabited

def Buyer.qualifies : Buyer → Bool
  | .trust t => t.qualifies
  | .cooperative c => c.qualifies

/-! ## The transfer -/

structure Transfer where
  buyer : Buyer
  business : Business
  /-- (a): all or substantially all of the value from active business assets (not partnership interests). -/
  activeAssetsPpm : Nat
  /-- (b), (c). -/
  armsLengthAtTime : Bool := true
  acquiresControl : Bool := true
  beneficiariesInBusiness : Bool := true
  armsLengthAfter : Bool := true
  retainsControlRight : Bool := false
  year : Nat
  deriving Repr, DecidableEq, Inhabited

/-- "All or substantially all": 90%. -/
def Transfer.qualifies (t : Transfer) : Bool :=
  decide (900000 ≤ t.activeAssetsPpm) && t.armsLengthAtTime && t.acquiresControl && t.beneficiariesInBusiness &&
    t.buyer.qualifies && t.business.qualifies && t.armsLengthAfter && !t.retainsControlRight

/-- 40(1.3), (1.4): the reserve runs over ten years. -/
def Transfer.tenYearReserve (t : Transfer) : Bool := t.qualifies

/-! ## The individual, 110.61(1), 110.62(1) -/

structure Seller where
  isTrust : Bool := false
  /-- (a) to (d). -/
  earlierClaimForBusiness : Bool := false
  heldByRelated24Months : Bool := true
  activeOver50Pct24Months : Bool := true
  professionalCorporation : Bool := false
  /-- (c)(ii): the trust already controls a corporation whose employees are its beneficiaries, or the cooperative
  was established to employ members who are already its employees (or those of a corporation it controls). -/
  buyerAlreadyEmployer : Bool := false
  age : Nat
  activelyEngaged24Months : Bool := true
  residentBeneficiariesPpm : Nat := ppm
  deriving Repr, DecidableEq, Inhabited

structure Election where
  elected : Cents
  /-- (e)(ii)(B): the individuals' percentages, if more than one. -/
  percentages : List Nat := []
  filedOnTime : Bool := true
  deriving Repr, DecidableEq, Inhabited

def Election.valid (e : Election) : Bool :=
  decide (e.elected ≤ limit) && decide (e.percentages.sum ≤ ppm) && e.filedOnTime

def eligible (t : Transfer) (s : Seller) (e : Election) : Bool :=
  t.qualifies && decide (2024 ≤ t.year) && !s.isTrust && !s.earlierClaimForBusiness && s.heldByRelated24Months &&
    s.activeOver50Pct24Months && !s.professionalCorporation && !s.buyerAlreadyEmployer && decide (18 ≤ s.age) &&
    s.activelyEngaged24Months && decide (3 * ppm ≤ 4 * s.residentBeneficiariesPpm) && e.valid

/-! ## The deduction, 110.61(2), 110.62(2) -/

/-- (5) to (10): the denials. -/
structure Denials where
  purposeAccommodation : Bool := false
  multipleTransfers : Bool := false
  grossNegligence : Bool := false
  dividendSeries : Bool := false
  undervalueAcquisition : Bool := false
  dividendStarved : Bool := false
  disproportionateAllocation : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Denials.any (d : Denials) : Bool :=
  d.purposeAccommodation || d.multipleTransfers || d.grossNegligence || d.dividendSeries || d.undervalueAcquisition ||
    d.dividendStarved || d.disproportionateAllocation

structure Year where
  /-- B: the individual's assigned percentage (none if not assigned); `alone` if the only individual. -/
  alone : Bool := true
  share : Option Nat := none
  /-- C, E, F: the inclusion rate (as a fraction), and the rates of earlier years' claims. -/
  rateNum : Nat := 1
  rateDen : Nat := 2
  /-- D: earlier claims, each with the rate of its year. -/
  priorClaims : List (Cents × Nat × Nat) := []
  /-- G: the year's net taxable capital gains under 3(b), and those on the subject shares alone. -/
  taxableGains : Cents
  subjectTaxableGains : Cents
  /-- H. -/
  abils : Cents := 0
  netInvestmentExpense : Cents := 0
  netCapitalLossesDeducted : Cents := 0
  claimed : Option Cents := none
  deriving Repr, DecidableEq, Inhabited

def Year.b (y : Year) : Nat := if y.alone then ppm else y.share.getD 0

def Year.d (y : Year) : Cents :=
  (y.priorClaims.map (fun (c, n, d) => if n = 0 then 0 else c * y.rateNum * d / (y.rateDen * n))).sum

/-- (a): A × B × C − D. -/
def Year.capA (y : Year) (elected : Cents) : Cents :=
  (if y.rateDen = 0 then 0 else elected * y.b / ppm * y.rateNum / y.rateDen) - y.d

def Year.g (y : Year) : Cents := min y.taxableGains y.subjectTaxableGains

/-- (b): G − H. -/
def Year.capB (y : Year) : Cents :=
  y.g - (y.abils + y.netInvestmentExpense + (y.netCapitalLossesDeducted - (y.taxableGains - y.g)))

def deduction (t : Transfer) (s : Seller) (e : Election) (d : Denials) (y : Year) : Cents :=
  if !eligible t s e || d.any then 0
  else
    let cap := min (y.capA e.elected) y.capB
    match y.claimed with
    | some c => min c cap
    | none => cap

/-! ## Disqualifying events, (3), (4) -/

inductive Consequence where
  | none
  | deductionUndone
  | buyerGain (amount : Cents)
  deriving Repr, DecidableEq, Inhabited

/-- (4): by the months from the disposition to the disqualifying event. -/
def consequence (monthsAfter : Option Nat) (elected : Cents) : Consequence :=
  match monthsAfter with
  | none => .none
  | some m => if m ≤ 24 then .deductionUndone else if m ≤ 24 + 96 then .buyerGain elected else .none

/-! ## Truths -/

theorem deduction_le_capB (t : Transfer) (s : Seller) (e : Election) (d : Denials) (y : Year) :
    deduction t s e d y ≤ y.capB := by
  unfold deduction; split
  · exact Nat.zero_le _
  · split
    · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.min_le_right _ _)
    · exact Nat.min_le_right _ _

theorem denied_nil (t : Transfer) (s : Seller) (e : Election) (d : Denials) (y : Year) (h : d.any = true) :
    deduction t s e d y = 0 := by
  simp [deduction, h]

theorem over_limit_invalid (e : Election) (h : limit < e.elected) : e.valid = false := by
  simp [Election.valid, Nat.not_le.mpr h]

theorem late_event_nothing (m : Nat) (x : Cents) (h : 120 < m) : consequence (some m) x = .none := by
  have h1 : ¬ m ≤ 24 := by omega
  have h2 : ¬ m ≤ 24 + 96 := by omega
  simp [consequence, h1, h2]

def explain (t : Transfer) (s : Seller) (e : Election) (d : Denials) (y : Year) : Finding :=
  ⟨decide (0 < deduction t s e d y),
    [⟨s!"Qualifying transfer: {t.qualifies}; eligible: {eligible t s e}; " ++
      s!"deduction {formatCents (deduction t s e d y)}.",
      "ITA 110.61, 110.62; 248(1)"⟩], []⟩

end Canteen.ITA.EmployeeOwnershipExemption
