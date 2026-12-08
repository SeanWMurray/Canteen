import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Non-resident trusts: what counts as a contribution, by whom, and for how much: 94(2)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-94-2.txt`):

**94(2)** For 94 and 94.2: (a), (b) a non-arm's length transfer or loan that raises the value of the trust's property,
or lowers its liabilities, is a transfer to the trust of that increase or decrease; (c), (c.1) a transfer of restricted
property, or a non-arm's length loan, to an intermediary from whose property the trust's property derives value, one
reason being to avoid tax, is a transfer to the trust at its value; (d), (e) a guarantee or other financial assistance
is a transfer of the amount of the debt; (f), (h) a service (other than an exempt one) is a transfer of its value;
(g) issuing a share, a trust or partnership interest, a debt or a right is a transfer by the issuer; (i) an obligation
to transfer is a transfer; (j) property passing on a resident's death is transferred just before death.

(k) A transfer at the direction or with the acquiescence of another person, to avoid 94, is made jointly with that
person; (k.1) so is one providing benefits for an employee's services, with the employer; (l) so is a transfer by a
corporation (a controlled foreign affiliate, or in contemplation of becoming one) at the direction of a person not at a
non-resident time; (m) a share exchanged for a share of the same corporation is transferred to it; (n), (o) a trust's
or partnership's contribution is made jointly with its contributors or members.

(p) A contribution's amount is its fair market value; (q) buying a fixed interest from someone other than the trust
is a contribution of its value; (r) and a fixed interest sold at arm's length terms is no longer the seller's
contribution; (s) a manager or promoter's required units of a would-be exempt foreign trust (for up to 24 months) are
not a contribution; (t) nor is a Canadian corporation's share or debt issuance once the trust has sold all of its
interest in the corporation to an arm's length buyer at arm's length terms; (u) (pre-October 11, 2002 transfers
identified by 2003) is transitional; (v) an arm's length loan by a specified financial institution in the ordinary
course is not a contribution.

Values, purposes, relationships and the arm's length terms are given.
-/

namespace Canteen.ITA.DeemedContributions

open Canteen

/-- A transaction that may be a contribution to a non-resident trust. -/
inductive Transaction where
  /-- (a), (b): a non-arm's length transfer or loan to someone else that changes the trust's values by `shift`. -/
  | valueShift (shift : Cents)
  /-- (c), (c.1): restricted property, or a non-arm's length loan, to an intermediary the trust derives value from. -/
  | intermediary (value : Cents) (trustDerivesValue avoidancePurpose : Bool)
  /-- (d), (e): a guarantee or other financial assistance for a debt of `debt`. -/
  | guarantee (debt : Cents)
  /-- (f), (h): a service worth `value`, `exempt` if an exempt service. -/
  | service (value : Cents) (exempt : Bool)
  /-- (g), (p): a direct transfer or loan of property, including an issuance of shares, interests, debt or rights. -/
  | direct (value : Cents)
  /-- (q): a fixed interest bought from someone other than the trust. -/
  | fixedInterestPurchase (value : Cents)
  /-- (v): a loan by a specified financial institution, in the ordinary course and on arm's length terms. -/
  | sfiLoan (value : Cents)
  /-- (s): units a manager or promoter must take of a would-be exempt foreign trust, within the window. -/
  | promoterUnits (value : Cents) (inWindow : Bool)
  deriving Repr, DecidableEq, Inhabited

/-- (p) and the rest: the amount of the contribution, nil if none. -/
def Transaction.amount : Transaction → Cents
  | .valueShift s => s
  | .intermediary v d a => if d && a then v else 0
  | .guarantee d => d
  | .service v e => if e then 0 else v
  | .direct v | .fixedInterestPurchase v => v
  | .sfiLoan _ => 0
  | .promoterUnits v w => if w then 0 else v

/-- Why a transfer by one person is also another's. -/
inductive Joint where
  /-- (k): at the other's direction or with its acquiescence, to avoid 94. -/
  | directed (avoidancePurpose : Bool)
  /-- (k.1): to provide benefits for an employee's services, with the employer. -/
  | employeeBenefits
  /-- (l): by a corporation that is (or is meant to become) a controlled foreign affiliate of the person directing it,
  at a time that is not a non-resident time of that person. -/
  | foreignAffiliate (controlledForeignAffiliate notNonResidentTime : Bool)
  /-- (n), (o): by a trust or partnership, with its contributors or members. -/
  | throughEntity
  deriving Repr, DecidableEq, Inhabited

def Joint.applies : Joint → Bool
  | .directed a => a
  | .employeeBenefits | .throughEntity => true
  | .foreignAffiliate c n => c && n

/-- The contributors of a transaction: the transferor, and those it is made jointly with. -/
def contributors (transferor : String) (others : List (String × Joint)) : List String :=
  transferor :: (others.filter (fun o => o.2.applies)).map Prod.fst

/-! ## Sales that end a contribution, 94(2)(r), (t) -/

/-- (r): a fixed interest sold on arm's length terms is no longer the seller's contribution; (t): nor is a Canadian
corporation's issuance once the trust has sold out of it to an arm's length buyer on arm's length terms. -/
def stillContribution (soldAtArmsLengthTerms buyerArmsLength : Bool) : Bool := !(soldAtArmsLengthTerms && buyerArmsLength)

/-- A contributor's total. -/
def total (ts : List Transaction) : Cents := ts.foldl (fun a t => a + t.amount) 0

theorem exempt_service (v : Cents) : (Transaction.service v true).amount = 0 := rfl
theorem sfi_loan (v : Cents) : (Transaction.sfiLoan v).amount = 0 := rfl
theorem transferor_first (t : String) (o : List (String × Joint)) : (contributors t o).head? = some t := rfl
theorem undirected (t p : String) : contributors t [(p, .directed false)] = [t] := rfl

def explain (t : Transaction) : Finding :=
  ⟨decide (0 < t.amount), [⟨s!"A contribution of {formatCents t.amount}.", "ITA 94(2)"⟩], []⟩

end Canteen.ITA.DeemedContributions
