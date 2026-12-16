import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 16.1: electing to treat a lease as a purchase financed by the lessor

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-16.1.txt`):

**16.1(1)** A lessee of tangible property (not prescribed) that would be depreciable property if it owned it, leased for
more than a year from an arm's length owner who is taxable in Canada on the lease, may elect jointly with the lessor.
Then for the lessee (a) the lease is not a lease; (b) it acquired the property when the lease began, at its fair market
value; (c) it borrowed that value from the lessor; (d) interest accrues on the outstanding principal, compounded
semi-annually, at the prescribed rate when the lease began (or, for a floating-rate lease if it elects, the rate for
each period); (e) its lease payments are blended payments, applied first to interest on principal, then to interest on
unpaid interest, then to principal, any excess being interest; and (f) when the lease ends, is assigned or the property
is subleased, it disposes of the property for the borrowed amount plus what it receives on the cancellation or
assignment, less the principal repaid and what it pays on the cancellation or assignment.

**(2)** On an assignment or sublease the election stops for the lessee and, if they jointly elect, applies to the
assignee as a new lease. **(3)** A non-arm's length assignee continues the lessee, its cost being the lessee's proceeds
without the cancellation amounts. **(4)** So does the new corporation on an amalgamation or the parent on an 88(1)
winding-up. **(5)** A replacement property at the same rent is the same property. **(6)** An addition or alteration that
raises the rent is a separate elected lease of the additional property, for the excess, at the original rate. **(7)** A
bona fide renegotiation that changes the rent ends the lease and begins a new one.

Which property is prescribed (Regulation 8200) is decided in `ExemptLeasingProperty`.
-/

namespace Canteen.ITA.LeaseElection

structure Lease where
  tangible : Bool
  prescribed : Bool := false
  /-- The property would be depreciable property of the lessee. -/
  depreciable : Bool
  /-- The lessor owns it, deals at arm's length, and is taxable on the lease (resident, not exempt, or a non-resident
  holding it through a Canadian permanent establishment). -/
  lessorOwns : Bool
  armsLength : Bool
  lessorTaxable : Bool
  termDays : Nat
  jointElection : Bool
  fairMarketValue : Cents
  /-- The prescribed rate, in basis points a year. -/
  rateBp : Nat
  deriving Repr

def Lease.eligible (l : Lease) : Bool :=
  l.tangible && !l.prescribed && l.depreciable && l.lessorOwns && l.armsLength && l.lessorTaxable &&
    decide (365 < l.termDays) && l.jointElection

/-! ## The deemed loan: 16.1(1)(c) to (e) -/

structure Balance where
  principal : Cents
  /-- Interest accrued and not yet paid. -/
  unpaidInterest : Cents := 0
  deriving Repr, DecidableEq

structure Applied where
  /-- Deemed interest paid: on principal, on unpaid interest, and any excess. -/
  interest : Cents
  principal : Cents
  deriving Repr, DecidableEq

/-- One half-year: interest accrues at half the annual rate on the principal and on the unpaid interest; the payment
goes to interest on principal, then interest on interest, then principal, the excess being interest. -/
def period (rateBp : Nat) (b : Balance) (payment : Cents) : Balance × Applied :=
  let onPrincipal := b.unpaidInterest + b.principal * rateBp / 20000
  let onInterest := b.unpaidInterest * rateBp / 20000
  let a1 := min payment onPrincipal
  let a2 := min (payment - a1) onInterest
  let a3 := min (payment - a1 - a2) b.principal
  let excess := payment - a1 - a2 - a3
  (⟨b.principal - a3, (onPrincipal - a1) + (onInterest - a2)⟩, ⟨a1 + a2 + excess, a3⟩)

def schedule (rateBp : Nat) (b : Balance) : List Cents → Balance × List Applied
  | [] => (b, [])
  | p :: ps =>
    let now := period rateBp b p
    let rest := schedule rateBp now.1 ps
    (rest.1, now.2 :: rest.2)

def principalRepaid (as : List Applied) : Cents := (as.map (·.principal)).sum

def interestPaid (as : List Applied) : Cents := (as.map (·.interest)).sum

/-! ## The end of the lease: 16.1(1)(f), (3), (6) -/

/-- (f): the lessee's proceeds when the lease expires, is cancelled or assigned, or the property is subleased. -/
def proceeds (fmv received repaid paid : Cents) : Cents := (fmv + received) - (repaid + paid)

/-- (3): a non-arm's length assignee's cost. -/
def assigneeCost (fmv repaid : Cents) : Cents := fmv - repaid

/-- (6)(i): the rent for additional property. -/
def additionalRent (newRent oldRent : Cents) : Cents := newRent - oldRent

/-! ## Results -/

private theorem pieces (pay a b c : Nat) :
    min pay a + min (pay - min pay a) b + (pay - min pay a - min (pay - min pay a) b -
      min (pay - min pay a - min (pay - min pay a) b) c) + min (pay - min pay a - min (pay - min pay a) b) c = pay := by
  omega

/-- Each payment is wholly interest or principal. -/
theorem split (r : Nat) (b : Balance) (p : Cents) :
    (period r b p).2.interest + (period r b p).2.principal = p := by
  simp only [period]
  exact pieces _ _ _ _

theorem repaid_le (r : Nat) (b : Balance) (p : Cents) : (period r b p).2.principal ≤ b.principal := by
  simp only [period]
  exact Nat.min_le_right _ _

private theorem tele (x y a p : Nat) (h : a ≤ p) (ih : x + y = p - a) : x + (a + y) = p := by omega

private theorem back (x y p : Nat) (h : x + y = p) : (p + 0) - (y + 0) = x := by omega

/-- The principal outstanding plus the principal repaid is the amount borrowed. -/
theorem principal_conserved (r : Nat) (b : Balance) (ps : List Cents) :
    (schedule r b ps).1.principal + principalRepaid (schedule r b ps).2 = b.principal := by
  induction ps generalizing b with
  | nil => simp [schedule, principalRepaid]
  | cons p ps ih =>
    show (schedule r (period r b p).1 ps).1.principal +
      ((period r b p).2.principal + principalRepaid (schedule r (period r b p).1 ps).2) = b.principal
    exact tele _ _ _ _ (repaid_le r b p) (by rw [ih]; rfl)

/-- The proceeds on expiry, without cancellation amounts, are the principal still outstanding. -/
theorem proceeds_outstanding (r : Nat) (b : Balance) (ps : List Cents) :
    proceeds b.principal 0 (principalRepaid (schedule r b ps).2) 0 = (schedule r b ps).1.principal := by
  exact back _ _ _ (principal_conserved r b ps)

theorem eligible_term (l : Lease) (h : l.termDays ≤ 365) : l.eligible = false := by
  simp [Lease.eligible, Nat.not_lt.mpr h]

def explain (l : Lease) : Finding :=
  ⟨l.eligible, [⟨if l.eligible then s!"The lessee is treated as having bought the property for {formatCents l.fairMarketValue} with a loan from the lessor."
    else "The lease cannot be treated as a purchase.", "ITA 16.1(1)"⟩], []⟩

end Canteen.ITA.LeaseElection
