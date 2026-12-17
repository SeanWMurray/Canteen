import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 159(1) to (3.1): a legal representative's liability, and the clearance certificate

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-159-1-3.1.txt`):

**159(1)** A legal representative of a taxpayer (a liquidator, receiver, executor, administrator or the like; 248(1))
is (a) jointly and severally, or solidarily, liable with the taxpayer (i) to pay each amount payable by the taxpayer
at or before that time that remains unpaid, to the extent of the taxpayer's property it then has in its possession or
control as legal representative, and (ii) to perform the taxpayer's outstanding obligations so far as they relate to
its responsibilities in that capacity; and (b) the Minister may take any action in respect of the taxpayer in the
legal representative's name, with the same effect, as if the taxpayer continued to exist.

**159(2)** A legal representative (other than a trustee in bankruptcy) must, before distributing any property in its
control, obtain a certificate from the Minister that all amounts (a) the taxpayer is or can reasonably be expected to
become liable for at or before the distribution, and (b) the legal representative is or can reasonably be expected to
become liable for in that capacity, have been paid or secured. **159(3)** One that distributes without the
certificate (a) is personally liable for those amounts to the extent of the value of the property distributed, (b) may
be assessed at any time, and (c) the assessment is treated as one under section 152. **159(3.1)** Appropriating the
property to itself is a distribution.

So the liquidator of a wound-up corporation who pays out the shareholders before getting a clearance certificate
answers for the corporation's unpaid tax up to what was paid out, in addition to the 160 liability of the shareholders
who received it (`TransfereeLiability`).

Whether a person is a legal representative, the amounts owing (including those reasonably expected), the property
held and distributed, and whether a certificate was obtained are given.
-/

namespace Canteen.ITA.LegalRepresentatives

structure Facts where
  /-- Amounts the taxpayer owes, or can reasonably be expected to owe, at the time (159(2)(a)), unpaid and unsecured. -/
  taxpayerOwes : Cents
  /-- Amounts the legal representative owes, or can reasonably be expected to owe, in that capacity (159(2)(b)). -/
  representativeOwes : Cents := 0
  /-- 159(1)(a)(i): the value of the taxpayer's property in its possession or control as legal representative. -/
  holds : Cents
  /-- The value of property distributed (or appropriated, 159(3.1)) to any person, including itself. -/
  distributed : Cents := 0
  /-- 159(2): a clearance certificate was obtained before the distribution. -/
  certificate : Bool := false
  /-- A trustee in bankruptcy (exempt from 159(2) and (3)). -/
  trusteeInBankruptcy : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 159(2): the amounts the certificate must cover. -/
def certifiedAmounts (f : Facts) : Cents := f.taxpayerOwes + f.representativeOwes

/-- 159(1)(a)(i): the legal representative's joint liability for the taxpayer's unpaid amounts, to the extent of the
property it holds. -/
def jointLiability (f : Facts) : Cents := min f.taxpayerOwes f.holds

/-- 159(2): a certificate is required before distributing. -/
def certificateRequired (f : Facts) : Bool := !f.trusteeInBankruptcy && f.distributed > 0

/-- 159(3)(a): personal liability for distributing without a certificate, to the extent of the value distributed. -/
def personalLiability (f : Facts) : Cents :=
  if certificateRequired f && !f.certificate then min (certifiedAmounts f) f.distributed else 0

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨personalLiability f > 0, [
    ⟨s!"As legal representative it is jointly liable for the taxpayer's {c f.taxpayerOwes} unpaid, to the extent of the " ++
      s!"{c f.holds} of property it holds: {c (jointLiability f)}.", "ITA 159(1)(a)(i)"⟩,
    if personalLiability f > 0 then
      ⟨s!"It distributed {c f.distributed} without a clearance certificate: it is personally liable for " ++
        s!"{c (personalLiability f)}.", "ITA 159(2), (3)(a)"⟩
    else if f.trusteeInBankruptcy then
      ⟨"A trustee in bankruptcy needs no clearance certificate.", "ITA 159(2), (3)"⟩
    else ⟨"No personal liability under 159(3): a certificate was obtained, or nothing was distributed.", "ITA 159(2), (3)"⟩],
    []⟩

/-! ## Truths -/

/-- 159(3): with a certificate, no personal liability. -/
theorem certified_free (f : Facts) (h : f.certificate = true) : personalLiability f = 0 := by
  simp [personalLiability, h]

/-- 159(3)(a): never more than was distributed, nor more than the amounts owing. -/
theorem personal_le (f : Facts) : personalLiability f ≤ f.distributed ∧ personalLiability f ≤ certifiedAmounts f := by
  unfold personalLiability; split
  · exact ⟨Nat.min_le_right _ _, Nat.min_le_left _ _⟩
  · exact ⟨Nat.zero_le _, Nat.zero_le _⟩

/-- A trustee in bankruptcy is outside 159(2) and (3). -/
theorem trustee_exempt (f : Facts) (h : f.trusteeInBankruptcy = true) : personalLiability f = 0 := by
  simp [personalLiability, certificateRequired, h]

/-- 159(1)(a)(i): the joint liability never exceeds the property held. -/
theorem joint_le (f : Facts) : jointLiability f ≤ f.holds := Nat.min_le_right _ _

end Canteen.ITA.LegalRepresentatives
