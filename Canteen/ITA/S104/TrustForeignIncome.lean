import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Flowing a trust's foreign income and tax to beneficiaries (104(22) to (22.4))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-104-22-22.4.txt`):

**104(22)** For section 126, an amount of a trust's income for a year from a foreign source is deemed to be income of a
beneficiary from that source, for the beneficiary's year in which the trust's year ends, if (a) the trust designates it
in its return and it can reasonably be considered part of what was included in the beneficiary's income under 104(13)(a)
or (14), (b) the taxpayer is a beneficiary in the year, (c) the trust is resident in Canada throughout the year, and
(d) the designations for the source do not exceed the trust's income from it. **(22.1)** The beneficiary is deemed to
have paid foreign tax for the source of A × B / C: A the trust's foreign tax for the source (before (22.3)), B the
income designated to the beneficiary, C the trust's income from the source. **(22.2)**, **(22.3)** The trust deducts the
designated income from its income from the source, and the tax flowed out from its foreign tax. **(22.4)** Business- and
non-business-income tax have their 126(7) meanings.

One source at a time; designations, inclusions and residence are facts.
-/

namespace Canteen.ITA.TrustForeignIncome

open Canteen

/-- The trust's year, for one foreign source. -/
structure Source where
  /-- The trust's income from the source. -/
  income : Cents
  /-- Its foreign tax on the source. -/
  tax : Cents
  /-- Resident in Canada throughout the year. -/
  resident : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- One designation. -/
structure Designation where
  beneficiary : String
  amount : Cents
  /-- Can reasonably be considered part of the beneficiary's 104(13)(a) or (14) inclusion. -/
  included : Bool := true
  /-- A beneficiary in the year. -/
  isBeneficiary : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 104(22)(d): the designations do not exceed the income from the source. -/
def withinIncome (s : Source) (ds : List Designation) : Bool := decide ((ds.map Designation.amount).sum ≤ s.income)

/-- 104(22): the income deemed the beneficiary's from the source. -/
def flowedIncome (s : Source) (ds : List Designation) (d : Designation) : Cents :=
  if s.resident && withinIncome s ds && d.included && d.isBeneficiary then d.amount else 0

/-- 104(22.1): the foreign tax deemed paid by the beneficiary, A × B / C. -/
def flowedTax (s : Source) (ds : List Designation) (d : Designation) : Cents :=
  if s.income = 0 then 0 else s.tax * flowedIncome s ds d / s.income

/-- 104(22.2): the trust's remaining income from the source. -/
def trustIncome (s : Source) (ds : List Designation) : Cents := s.income - (ds.map (flowedIncome s ds)).sum

/-- 104(22.3): the trust's remaining foreign tax. -/
def trustTax (s : Source) (ds : List Designation) : Cents := s.tax - (ds.map (flowedTax s ds)).sum

def explain (s : Source) (ds : List Designation) : Finding :=
  let c := formatCents
  ⟨withinIncome s ds && s.resident,
    [⟨s!"Designated {c ((ds.map Designation.amount).sum)} of {c s.income}.", "ITA 104(22)"⟩,
      ⟨s!"Tax flowed out {c ((ds.map (flowedTax s ds)).sum)}; the trust keeps {c (trustIncome s ds)} and {c (trustTax s ds)}.",
        "ITA 104(22.1) to (22.3)"⟩],
    ["the trust's income and foreign tax from the source", "the designations", "the beneficiaries' inclusions"]⟩

/-! ## Truths -/

/-- A non-resident trust flows nothing. -/
theorem non_resident (s : Source) (ds : List Designation) (d : Designation) (h : s.resident = false) :
    flowedIncome s ds d = 0 := by
  simp [flowedIncome, h]

/-- Over-designating flows nothing. -/
theorem over_designated (s : Source) (ds : List Designation) (d : Designation) (h : withinIncome s ds = false) :
    flowedIncome s ds d = 0 := by
  simp [flowedIncome, h]

/-- Each beneficiary's tax is at most the trust's tax when the designation is within the income. -/
theorem tax_le (s : Source) (ds : List Designation) (d : Designation) (h : flowedIncome s ds d ≤ s.income) :
    flowedTax s ds d ≤ s.tax := by
  unfold flowedTax; split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm]; exact Nat.mul_le_mul_right _ h)

/-- With one beneficiary taking all of the income, all of the tax goes with it. -/
theorem all_to_one (s : Source) (d : Designation) (h : d.amount = s.income) (hr : s.resident = true)
    (hi : d.included = true) (hb : d.isBeneficiary = true) (hpos : 0 < s.income) :
    flowedTax s [d] d = s.tax := by
  have hw : withinIncome s [d] = true := by simp [withinIncome, h]
  simp [flowedTax, flowedIncome, hr, hw, hi, hb, h, Nat.pos_iff_ne_zero.mp hpos, Nat.mul_div_cancel _ hpos]

/-- `explain` concludes the designations are valid exactly when they are. -/
theorem explain_sound (s : Source) (ds : List Designation) :
    (explain s ds).conclusion = (withinIncome s ds && s.resident) := rfl

end Canteen.ITA.TrustForeignIncome
