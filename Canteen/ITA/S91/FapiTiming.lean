import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# 91(1.1) to (1.4), (2), (3), (4.1) to (4.7), (6) and (7): stub periods, blocked currency, foreign tax credit
generators and carried-over cost adjustments

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-91-1.1-7.txt`):

**91(1.1), (1.2)** A foreign affiliate's taxation year is deemed to end immediately before a particular time (the
stub-period end time), and a new one to begin, for the taxpayer and its connected persons and partnerships, if (a) the
taxpayer would have a 91(1) inclusion from it were its year to end then, and (b) immediately after there is (i) an
acquisition of control of the taxpayer, (c) where 95(2)(f.1) excludes accrued FAPI from another taxpayer of which the
taxpayer was a designated acquired corporation, or (ii) a triggering event changing the taxpayer's aggregate
participating percentage, (d) other than a decrease matched by related Canadian taxpayers' increases (on an 88(1)
winding-up or otherwise). Transactions at the particular time happen at the stub-period end time. **(1.3)**
Definitions: aggregate participating percentage, connected person (non-arm's-length, or arm's-length whose own
percentage rose), connected partnership. **(1.4)** Otherwise, the taxpayer and its non-arm's-length Canadian
corporations with the affiliate may jointly elect the stub period on a disposition of the affiliate's (or an upper-tier
affiliate's) shares by the taxpayer or a controlled foreign affiliate.

**(2), (3)** Where monetary or exchange restrictions abroad make the whole inclusion an undue hardship, the Minister may
allow a reasonable reserve, included again the next year.

**(4.1) to (4.7)** Foreign accrual tax excludes tax on FAPI where, in the affiliate's year, a specified owner (the
taxpayer, its partnerships, foreign affiliates and their partnerships, and those of a related person that funded the
affiliate other than by arm's-length debt or shares) is considered under foreign law to own less than all the shares
of, or a lesser share of the income of, a pertinent person or partnership (the affiliate, affiliates above or below it,
their partnerships, and the funding chain), or where the taxpayer is a partnership whose resident members' shares are
lower under foreign law: the foreign tax credit generator rule. A difference only because an entity is not treated as a
corporation, or (for partnerships) in computing or allocating its income or treating it as a corporation, does not
count; shares whose dividends are deductible abroad (treated as interest) do.

**(6), (7)** On acquiring a foreign affiliate share from a non-arm's-length Canadian corporation, or from a partnership
of which the taxpayer (or such a corporation) was a member, the transferor's section 92 additions and deductions (the
member's share of the partnership's) count as the taxpayer's for 91(5).

Facts about events, foreign law treatment, relationships and amounts are given.
-/

namespace Canteen.ITA.FapiTiming

/-! ## Stub periods, (1.1) to (1.4) -/

inductive Event where
  /-- (1.1)(b)(i), (c): an acquisition of control, with 95(2)(f.1) excluding accrued FAPI from another taxpayer. -/
  | acquisitionOfControl (f1Exclusion : Bool)
  /-- (1.1)(b)(ii), (d): a triggering event changing the aggregate participating percentage; `matched` if a decrease
  matched by related Canadian taxpayers' increases. -/
  | percentageChange (matched : Bool)
  /-- (1.4): a disposition of shares by the taxpayer or a controlled foreign affiliate, `elected` jointly. -/
  | disposition (elected : Bool)
  | other
  deriving Repr, DecidableEq

/-- (1.1), (1.4): whether the affiliate's year ends at the stub-period end time. -/
def stubPeriod (wouldInclude : Bool) (e : Event) : Bool :=
  wouldInclude && match e with
    | .acquisitionOfControl f => f
    | .percentageChange m => !m
    | .disposition el => el
    | .other => false

theorem needs_inclusion (e : Event) : stubPeriod false e = false := by simp [stubPeriod]

structure Years where
  stubEnd : Nat
  nextStart : Nat
  deriving Repr, DecidableEq

/-- (1.2)(a), (b): the year ends immediately before the time; the next begins immediately after (times in ticks). -/
def years (t : Nat) (stillAffiliate : Bool) : Years := ⟨t - 1, if stillAffiliate then t + 1 else 0⟩

/-- (1.3) "aggregate participating percentage": the total of participating percentages (basis points) of the shares
owned at year-end. -/
def aggregatePercentage (shares : List Nat) : Nat := shares.sum

/-- (1.3) "connected person". -/
def connected (resident nonArmsLength affiliateOfIt percentageRose : Bool) : Bool :=
  resident && (nonArmsLength || (affiliateOfIt && percentageRose))

/-! ## Blocked currency, (2), (3) -/

/-- (2): the reserve, no more than the inclusion. -/
def reserve (inclusion allowed : Cents) : Cents := min inclusion allowed

/-- (3): the year's inclusion, with last year's reserve added back and this year's deducted. -/
def netInclusion (inclusion lastReserve allowed : Cents) : Cents := inclusion + lastReserve - reserve inclusion allowed

theorem reserve_le (i a : Cents) : reserve i a ≤ i := Nat.min_le_left _ _

/-! ## Foreign tax credit generators, (4.1) to (4.7) -/

structure Holding where
  /-- (4.1)(a)(i): considered under foreign law to own less than all the shares. -/
  ownsLessAbroad : Bool := false
  /-- (4.5): solely because the owner or the corporation is not treated as a corporation abroad. -/
  onlyEntityClassification : Bool := false
  /-- (4.7): dividends on the shares are deductible abroad (interest or the like). -/
  dividendsDeductible : Bool := false
  /-- (4.1)(a)(ii), (b): a lesser share of a partnership's income abroad. -/
  lesserPartnershipShare : Bool := false
  /-- (4.6): solely because of computing or allocating its income, or entity classification. -/
  onlyPartnershipDifferences : Bool := false
  deriving Repr, DecidableEq

/-- Whether a specified owner's holding in a pertinent person or partnership is a mismatch. -/
def Holding.mismatch (h : Holding) : Bool :=
  h.dividendsDeductible || (h.ownsLessAbroad && !h.onlyEntityClassification) ||
  (h.lesserPartnershipShare && !h.onlyPartnershipDifferences)

/-- (4.1): the foreign accrual tax applicable, nil where any holding in the chain is a mismatch. -/
def foreignAccrualTax (fat : Cents) (chain : List Holding) : Cents := if chain.any (·.mismatch) then 0 else fat

theorem no_mismatch (fat : Cents) (chain : List Holding) (h : chain.any (·.mismatch) = false) :
    foreignAccrualTax fat chain = fat := by simp [foreignAccrualTax, h]

/-! ## Carried-over adjustments, (6), (7) -/

/-- (6): the transferor's section 92 additions less deductions count as the taxpayer's. -/
def inherited (own transferorAdditions transferorDeductions : Cents) : Cents :=
  own + (transferorAdditions - transferorDeductions)

/-- (7): from a partnership, the portions of its additions and deductions matching the member's 96(1) share. -/
def fromPartnership (own memberAdditions memberDeductions : Cents) : Cents := own + memberAdditions - memberDeductions

def explain (wouldInclude : Bool) (e : Event) : Finding :=
  ⟨stubPeriod wouldInclude e, [⟨s!"Inclusion if the year ended: {wouldInclude}; event: {repr e}.", "ITA 91(1.1), (1.4)"⟩], []⟩

end Canteen.ITA.FapiTiming
