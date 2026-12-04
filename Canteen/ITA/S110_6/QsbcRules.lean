import Canteen.Core.Date
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Rules for qualified small business corporation shares: 110.6(14) to (16)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-110.6-14-16.txt`):

**110.6(14)** For "qualified small business corporation share": (a) identical shares are disposed of in the order
acquired; (b) a purchase and sale agreement is not a 251(5)(b) right for small business corporation or CCPC status;
(c) a personal trust is related to its beneficiaries while they are beneficiaries, and to the person it acquired shares
from if all its beneficiaries are related to that person when it disposes of them; (d), (d.1) a partnership is related
to its members, members of member partnerships included; (e) a corporation acquiring shares for all or substantially
all its common shares is related to the transferor; (f) shares issued after June 13, 1988 are deemed owned immediately
before by an unrelated person, unless issued for other shares, in exchange for all or substantially all the assets of
an active business (or a partnership interest in one), or as a stock dividend; (g) on death, a share that would be a
qualified small business corporation share but for the holding test at the time of death qualifies if it was one at
any time in the 12 months before.

**(15)** For those definitions and "small business corporation": (a) a life insurance policy on a shareholder owned by
the corporation (or a connected corporation) is worth its cash surrender value before death, and its proceeds, to the
extent used within 24 months to redeem the deceased's shares, are deemed worth no more than that until the later of
the redemption and 60 days after payment; (b) shares or debt of a corporation connected with the holder only in the
qualified small business corporation share sense (not under 186(4)) are worth nil, in deciding the other corporation's
status. **(16)** An employee trust under 7(2) is a personal trust.
-/

namespace Canteen.ITA.QsbcRules

open Canteen

/-- A month count, for 24-month tests. -/
def monthIndex (d : Date) : Nat := d.year * 12 + d.month

/-- Held for the 24 months before `at`. -/
def held24 (acquired asOf : Date) : Bool := monthIndex acquired + 24 < monthIndex asOf ||
  (monthIndex acquired + 24 == monthIndex asOf && acquired.day ≤ asOf.day)

/-- (14)(a): lots of identical shares, oldest first: the lots (acquired, number) a disposition of `n` takes. -/
def fifo : List (Date × Nat) → Nat → List (Date × Nat)
  | [], _ => []
  | (d, q) :: rest, n => if n = 0 then [] else if n ≤ q then [(d, n)] else (d, q) :: fifo rest (n - q)

/-- How a share came to its holder. -/
inductive Issue where
  /-- Acquired from an existing holder. -/
  | transfer
  /-- (14)(f)(i): issued for other shares. -/
  | forShares
  /-- (14)(f)(ii): issued for all or substantially all the assets of an active business, or such a partnership
  interest. -/
  | forBusiness
  /-- (14)(f)(iii): a stock dividend. -/
  | stockDividend
  /-- Issued for other consideration (cash, say). -/
  | otherIssue
  deriving Repr, DecidableEq, Inhabited

/-- (14)(f): an issued share counts as owned by an unrelated person immediately before issue. -/
def deemedUnrelatedBefore (i : Issue) (afterJune1988 : Bool := true) : Bool := afterJune1988 && i == .otherIssue

/-- (b) of the definition, with (14)(f): owned only by the holder or related persons for the 24 months. -/
def holdingTest (acquired asOf : Date) (issue : Issue) (relatedBefore : Bool) : Bool :=
  if held24 acquired asOf then true
  else !deemedUnrelatedBefore issue && (issue != .transfer || relatedBefore)

/-- (14)(c), (d), (e): relatedness deemed for the definition. -/
structure Relation where
  beneficiary : Bool := false
  partner : Bool := false
  /-- (c)(ii): a trust disposing of shares all of whose beneficiaries are related to the person it acquired them
  from. -/
  trustBeneficiariesRelated : Bool := false
  /-- (e): a corporation acquiring shares for all or substantially all common shares. -/
  forCommonShares : Bool := false
  /-- Otherwise related under 251. -/
  related : Bool := false
  deriving Repr

def Relation.holds (r : Relation) : Bool :=
  r.related || r.beneficiary || r.partner || r.trustBeneficiariesRelated || r.forCommonShares

/-- (14)(g): on death, a qualified share at some time in the 12 months before counts. -/
def onDeath (qualifiedWithin12 failsOnlyOwnership : Bool) : Bool := failsOnlyOwnership && qualifiedWithin12

/-- (15)(a): a life insurance policy on a shareholder: before death, its cash surrender value; after, proceeds to be
used to redeem the deceased's shares count no more than that value until the later of redemption and 60 days after
payment. -/
def policyValue (beforeDeath : Bool) (value csv proceedsForRedemption otherProceeds : Cents) (withinPeriod : Bool) :
    Cents :=
  if beforeDeath then csv
  else if withinPeriod then min proceedsForRedemption csv + otherProceeds
  else value

/-- (15)(b): a holding of shares or debt of a connected corporation, valued at nil where the holder is connected with
it only in the qualified small business corporation share sense. -/
def connectedValue (value : Cents) (qsbcConnected connected186 : Bool) : Cents :=
  if qsbcConnected && !connected186 then 0 else value

/-- "All or substantially all" read as 90% or more, and "more than 50%". -/
def ninety (good total : Cents) : Bool := 10 * good ≥ 9 * total
def overHalf (good total : Cents) : Bool := 2 * good > total

/-! ## Results -/

theorem fifo_nil (n : Nat) : fifo [] n = [] := rfl

/-- The lots taken total no more than the disposition. -/
theorem fifo_total : ∀ (ls : List (Date × Nat)) (n : Nat), ((fifo ls n).map (·.2)).sum ≤ n
  | [], _ => Nat.zero_le _
  | (d, q) :: rest, n => by
    unfold fifo
    split
    · simp
    · split
      · simp
      · rename_i h0 hq
        simp only [List.map_cons, List.sum_cons]
        have := fifo_total rest (n - q)
        omega

theorem cash_issue_unrelated : deemedUnrelatedBefore .otherIssue = true := rfl

/-- Shares issued for other shares, for a business, or as a stock dividend keep the holding test. -/
theorem rollover_issue (a t : Date) (i : Issue) (h : i = .forShares ∨ i = .forBusiness ∨ i = .stockDividend) :
    holdingTest a t i false = true := by
  rcases h with h | h | h <;> simp [holdingTest, h, deemedUnrelatedBefore]

/-- A share issued for cash within 24 months fails. -/
theorem fresh_cash (a t : Date) (r : Bool) (h : held24 a t = false) : holdingTest a t .otherIssue r = false := by
  simp [holdingTest, h, deemedUnrelatedBefore]

theorem policy_before (v c p o : Cents) (w : Bool) : policyValue true v c p o w = c := rfl

theorem connected_nil (v : Cents) : connectedValue v true false = 0 := rfl

def explain (acquired asOf : Date) (issue : Issue) (relatedBefore : Bool) : Finding :=
  ⟨holdingTest acquired asOf issue relatedBefore,
    [⟨if held24 acquired asOf then "Held for the 24 months before." else "Held for less than 24 months.",
      "ITA 110.6(1) \"qualified small business corporation share\" (b)"⟩,
     ⟨if deemedUnrelatedBefore issue then "Issued for other consideration: deemed owned by an unrelated person before."
      else "Not deemed owned by an unrelated person.", "ITA 110.6(14)(f)"⟩], []⟩

end Canteen.ITA.QsbcRules
