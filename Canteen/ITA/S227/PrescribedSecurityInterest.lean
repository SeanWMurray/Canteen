import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.S227.WithholdingTrust

/-!
# Mortgages that rank ahead of the deemed trust for source deductions: 227(4.2), (4.3) and Regulation 2201

*Income Tax Act*, as consolidated to 2026-10-29, and *Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in
`statute/ITA-227-4.2-4.3-ITR-2201.txt`):

**227(4.2)** For 227(4) and (4.1), a security interest does not include a prescribed security interest. **(4.3)** The
Crown in right of Canada or a province is bound when it is a secured creditor.

**ITR 2201(1)** A prescribed security interest, in relation to an amount deemed held in trust by 227(4), is the part of
a mortgage securing an obligation of the person that encumbers land or a building, if the mortgage was registered under
the land registration system before the amount was deemed held in trust. **(2)** If the person fails, after 1999, to pay
an amount deemed held in trust, the prescribed security interest is deemed not to exceed the obligation then
outstanding minus (a) the value at the time of the failure (having regard to the deemed trust) of all the secured
creditor's other rights securing the obligation, whether granted by the person or not, including guarantees and rights
of set-off but not the mortgage, and (b) all amounts applied on the obligation after the failure while any amount deemed
held in trust under an enactment the Minister administers (other than the Excise Tax Act) remains unpaid. **(3)** It
includes insurance or expropriation proceeds of the mortgaged land or building, adjusted under (2), but not a lien,
priority or other security interest created by statute, an assignment or hypothec of rents or leases, or a mortgage
interest in equipment or fixtures that may be removed or disposed of separately from the land or building.

Values, amounts and dates are given.
-/

namespace Canteen.ITA.PrescribedSecurityInterest

open Canteen

/-- What the security interest charges. -/
inductive Charge where
  /-- Land or a building, or (2201(3)) insurance or expropriation proceeds of them. -/
  | landOrBuilding
  /-- Equipment or fixtures removable or disposable separately from the land or building. -/
  | removableEquipment
  /-- An assignment or hypothec of rents or leases. -/
  | rents
  /-- A lien, priority or other security interest created by statute. -/
  | statutory
  /-- Any other property (inventory, receivables, general security). -/
  | other
  deriving Repr, DecidableEq, Inhabited

structure Mortgage where
  charge : Charge := .landOrBuilding
  /-- Registered under the land registration system, and when. -/
  registered : Option Date
  /-- When the unremitted amount was deemed held in trust. -/
  trustArose : Date
  /-- 2201(2): the obligation outstanding at the time of the failure to remit. -/
  outstanding : Cents
  /-- (2)(a): the value of the creditor's other security (guarantees, set-off), having regard to the deemed trust. -/
  otherRights : Cents := 0
  /-- (2)(b): amounts applied on the obligation after the failure while deemed trust amounts remain unpaid. -/
  appliedAfter : Cents := 0
  /-- (2): the failure was after 1999. -/
  failureAfter1999 : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 2201(1), (3): a charge that can be a prescribed security interest, registered before the trust arose. -/
def Mortgage.qualifies (m : Mortgage) : Bool :=
  m.charge == .landOrBuilding && match m.registered with
    | some d => d.before m.trustArose
    | none => false

/-- 2201(1), (2): the amount of the prescribed security interest. -/
def Mortgage.prescribed (m : Mortgage) : Cents :=
  if !m.qualifies then 0
  else if m.failureAfter1999 then m.outstanding - (m.otherRights + m.appliedAfter)
  else m.outstanding

/-- 227(4.1), (4.2): the proceeds of the mortgaged property: the prescribed security interest first, then the Crown's
deemed trust, then the rest of the creditor's claim: (mortgagee ahead of the Crown, Crown, mortgagee after the Crown,
left over). -/
def distribute (unremitted proceeds : Cents) (m : Mortgage) : Cents × Cents × Cents × Cents :=
  let prior := min m.prescribed proceeds
  let r := WithholdingTrust.distribute unremitted (proceeds - prior) (m.outstanding - prior)
  (prior, r.1, r.2.1, r.2.2)

def explain (unremitted proceeds : Cents) (m : Mortgage) : Finding :=
  let c := formatCents
  let (prior, crown, secured, _) := distribute unremitted proceeds m
  ⟨decide (0 < m.prescribed), [
    ⟨s!"Prescribed security interest: {c m.prescribed} of the {c m.outstanding} outstanding.", "ITR 2201(1) to (3)"⟩,
    ⟨s!"Of {c proceeds}: {c prior} to the mortgagee first, {c crown} to the Receiver General, then {c secured} to the mortgagee.",
      "ITA 227(4.1), (4.2)"⟩], []⟩

/-! ## Truths -/

/-- A mortgage registered on or after the day the trust arose never ranks ahead of it. -/
theorem late_registration (m : Mortgage) (d : Date) (hr : m.registered = some d) (h : !d.before m.trustArose) :
    m.prescribed = 0 := by
  simp_all [Mortgage.prescribed, Mortgage.qualifies]

/-- Statutory liens, assignments of rents and removable equipment are never prescribed security interests. -/
theorem not_land (m : Mortgage) (h : m.charge ≠ .landOrBuilding) : m.prescribed = 0 := by
  simp [Mortgage.prescribed, Mortgage.qualifies, h]

/-- The prescribed security interest never exceeds the obligation outstanding. -/
theorem prescribed_le (m : Mortgage) : m.prescribed ≤ m.outstanding := by
  unfold Mortgage.prescribed; split
  · exact Nat.zero_le _
  · split
    · exact Nat.sub_le _ _
    · exact Nat.le_refl _

private theorem sum_split (p a b c d : Nat) (h : a ≤ p) (h2 : b + c + d = p - a) : a + b + c + d = p := by omega

/-- Every dollar of the proceeds goes somewhere: ahead of the Crown, to the Crown, after it, or left over. -/
theorem distribute_sums (u p : Cents) (m : Mortgage) :
    (distribute u p m).1 + (distribute u p m).2.1 + (distribute u p m).2.2.1 + (distribute u p m).2.2.2 = p :=
  sum_split _ _ _ _ _ (Nat.min_le_right _ _) (WithholdingTrust.distribute_sums _ _ _)

/-- `explain` concludes whether any part of the mortgage ranks ahead of the deemed trust. -/
theorem explain_sound (u p : Cents) (m : Mortgage) : (explain u p m).conclusion = decide (0 < m.prescribed) := rfl

end Canteen.ITA.PrescribedSecurityInterest
