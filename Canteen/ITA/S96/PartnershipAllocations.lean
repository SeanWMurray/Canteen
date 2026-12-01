import Canteen.Core.Money
import Canteen.Core.Answer
import Canteen.Core.Finding

/-!
# Section 103 and subsections 96(1.1), (2.4), (2.5): partnership allocations, retired partners, limited partners

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-96-1.1-2.4-2.5-103.txt`):

**103(1)** Where members agree to share income, loss or another amount in a specified proportion, and the principal
reason for the agreement may reasonably be considered to be to reduce or postpone tax, each member's share is the
reasonable amount, having regard to all the circumstances (including how other profits and losses are shared).
**103(1.1)** Where members not dealing at arm's length agree to share, and a member's share is not reasonable having
regard to the capital invested, the work performed and other relevant factors, it is deemed the reasonable amount.

**96(1.1)** Where a partnership's principal activity is a business in Canada and its members agree to allocate a share
of income or loss to a former member (or the former member's spouse, estate or heirs), the person is deemed a member,
and the share is income for the year in which the fiscal period ends.

**96(2.4)** A member is a limited partner if its interest is not an exempt interest and, at the time or within three
years, (a) its liability is limited by law (other than a limited liability partnership's shield for others'
negligence), (b) it (or a non-arm's length person) is entitled to an amount or benefit protecting it against loss, (c)
one of the reasons for the member's existence is to limit liability (and not to let its owner carry on its own business
effectively), or (d) an arrangement to dispose of the interest has avoiding this as a main reason. **(2.5)** An exempt
interest: a prescribed interest, or one in a partnership active (or renting) continuously since before February 26,
1986 without a substantial new contribution or debt since.

Reasonable shares and the tests are facts or judgment calls.
-/

namespace Canteen.ITA.PartnershipAllocations

/-- A member's share of an amount. -/
structure Share where
  name : String
  /-- The share under the agreement. -/
  agreed : Cents
  /-- The reasonable share, having regard to capital, work and other factors. -/
  reasonable : Cents
  /-- 103(1.1): not at arm's length with another member who shares. -/
  nonArmsLength : Bool := false
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  shares : List Share
  /-- 103(1): the principal reason for the agreement is to reduce or postpone tax. Often a judgment call. -/
  taxMotivated : Answer := .fact false
  /-- 103(1.1): the non-arm's length members' shares are not reasonable. Often a judgment call. -/
  unreasonable : Answer := .fact false
  deriving Repr, Inhabited

/-- The share allocated to a member under 96(1) with 103. -/
def allocated (f : Facts) (s : Share) : Cents :=
  if f.taxMotivated.value || (s.nonArmsLength && f.unreasonable.value) then s.reasonable else s.agreed

/-- 96(1.1): a retired partner (or the estate, spouse or heirs) allocated a share is a member, and includes it in the
year the fiscal period ends. -/
def retiredInclusion (principalActivityCanadianBusiness : Bool) (share : Cents) : Cents :=
  if principalActivityCanadianBusiness then share else 0

/-- 96(2.4), (2.5): limited partner. -/
structure MemberFacts where
  /-- (2.5): an exempt interest. -/
  exempt : Bool := false
  /-- (a): liability limited by law (not only a limited liability partnership's negligence shield). -/
  limitedLiability : Bool := false
  /-- (b): entitled (or a non-arm's length person is) to an amount or benefit protecting against loss. -/
  protected_ : Bool := false
  /-- (c): the member exists to limit liability, not to carry on its owner's business effectively. Often a judgment call. -/
  liabilityShield : Answer := .fact false
  /-- (d): an arrangement to dispose of the interest, a main reason being to avoid (2.4). Often a judgment call. -/
  avoidance : Answer := .fact false
  deriving Repr, Inhabited

def MemberFacts.limitedPartner (m : MemberFacts) : Bool :=
  !m.exempt && (m.limitedLiability || m.protected_ || m.liabilityShield.value || m.avoidance.value)

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨f.taxMotivated.value || f.unreasonable.value, f.shares.map (fun s =>
      ⟨s!"{s.name}: {c (allocated f s)} (agreed {c s.agreed}).", if allocated f s = s.agreed then "ITA 96(1)" else "ITA 103"⟩),
    mergeIds f.taxMotivated.judgments f.unreasonable.judgments⟩

/-! ## Truths -/

/-- No tax motive and reasonable non-arm's length shares: the agreement stands. -/
theorem agreement_stands (f : Facts) (s : Share) (h1 : f.taxMotivated.value = false) (h2 : f.unreasonable.value = false) :
    allocated f s = s.agreed := by simp [allocated, h1, h2]

/-- 103(1): a tax-motivated agreement gives every member the reasonable share. -/
theorem tax_motivated (f : Facts) (s : Share) (h : f.taxMotivated.value = true) : allocated f s = s.reasonable := by
  simp [allocated, h]

/-- 103(1.1) reaches only non-arm's length members. -/
theorem arms_length_member (f : Facts) (s : Share) (h1 : f.taxMotivated.value = false) (h : s.nonArmsLength = false) :
    allocated f s = s.agreed := by simp [allocated, h1, h]

/-- 96(2.5): an exempt interest is never a limited partner's. -/
theorem exempt_not_limited (m : MemberFacts) (h : m.exempt = true) : m.limitedPartner = false := by
  simp [MemberFacts.limitedPartner, h]

end Canteen.ITA.PartnershipAllocations
