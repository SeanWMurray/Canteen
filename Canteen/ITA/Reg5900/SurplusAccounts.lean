import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Regulation 5907(1): a foreign affiliate's exempt, taxable and hybrid surplus

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-5907-1-surplus.txt`):

**5907(1) "exempt earnings"** include an affiliate's net earnings from an active business carried on in Canada or a
designated treaty country while it is resident in a designated treaty country, and the non-taxable part of its capital
gains (those not in its hybrid surplus) less the tax on that part; **"exempt loss"** the mirror losses. **"taxable
earnings"** are its other active business net earnings, its net earnings in respect of foreign accrual property income
(including the taxable part of capital gains), net of the tax on them; **"net earnings"** are earnings less the income
or profits tax on them, and that tax is **"underlying foreign tax"**.

**"exempt surplus"** (and **"exempt deficit"**) is the running total of opening exempt surplus, exempt earnings and
exempt surplus dividends received from other affiliates, less exempt losses, tax on those dividends, and dividends paid
out of exempt surplus (5901(1)(a)); **"taxable surplus"** the same for taxable earnings, with its own underlying foreign
tax; hybrid surplus (gains on shares of other foreign affiliates that are excluded property) likewise.
**"underlying foreign tax applicable"** to a whole dividend is (a) the underlying foreign tax in the proportion the
dividend's taxable surplus part is of the taxable surplus, plus (b) any additional amount claimed, up to the lesser of
the taxable surplus part and the underlying foreign tax, each less (a).

Each year's earnings are given by category, with the tax on each (`AffiliateBusinessLocation` sorts active business
earnings by where they are carried on, under Regulations 5906, 5907(11) to (11.2) and 5910). The taxable half of a gain,
and proportions, are rounded down.
-/

namespace Canteen.ITA.SurplusAccounts

/-- One year of an affiliate's earnings (losses negative), each before the income or profits tax on it. -/
structure Year where
  /-- Resident in a designated treaty country throughout the year. -/
  residentInTreatyCountry : Bool
  /-- Earnings from active businesses carried on in Canada or a designated treaty country, and elsewhere. -/
  activeInTreatyCountries : Int := 0
  activeElsewhere : Int := 0
  /-- Earnings in respect of foreign accrual property income (other than capital gains). -/
  fapi : Int := 0
  /-- Capital gains (or losses) other than those in hybrid surplus: half taxable, half not. -/
  capitalGains : Int := 0
  /-- Capital gains (or losses) on shares of other foreign affiliates that are excluded property: hybrid surplus. -/
  hybridGains : Int := 0
  /-- The income or profits tax on the exempt, the taxable and the hybrid earnings. -/
  exemptTax : Cents := 0
  taxableTax : Cents := 0
  hybridTax : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- The active business earnings that are exempt: carried on in Canada or a designated treaty country, by an affiliate
resident in one. -/
def Year.activeExempt (y : Year) : Int := if y.residentInTreatyCountry then y.activeInTreatyCountries else 0

def Year.activeTaxable (y : Year) : Int :=
  (if y.residentInTreatyCountry then 0 else y.activeInTreatyCountries) + y.activeElsewhere

/-- The taxable half of the capital gains (rounded down), and the other half. -/
def Year.taxableGains (y : Year) : Int := y.capitalGains / 2
def Year.exemptGains (y : Year) : Int := y.capitalGains - y.taxableGains

/-- "exempt earnings" less "exempt loss", net of tax. -/
def Year.exemptNet (y : Year) : Int := y.activeExempt + y.exemptGains - y.exemptTax

/-- "taxable earnings" less "taxable loss", net of tax. -/
def Year.taxableNet (y : Year) : Int := y.activeTaxable + y.fapi + y.taxableGains - y.taxableTax

/-- Hybrid earnings less hybrid loss, net of tax. -/
def Year.hybridNet (y : Year) : Int := y.hybridGains - y.hybridTax

/-- The surplus accounts at a time (deficits negative), with the underlying foreign tax of the taxable and hybrid
accounts. -/
structure Accounts where
  exempt : Int := 0
  taxable : Int := 0
  hybrid : Int := 0
  taxableUft : Cents := 0
  hybridUft : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- Dividends received in the year from other affiliates, by the surplus they were paid out of, with the underlying foreign
tax applicable (taxable and hybrid) and any tax the recipient paid on them. -/
structure Received where
  exempt : Cents := 0
  taxable : Cents := 0
  hybrid : Cents := 0
  taxableUft : Cents := 0
  hybridUft : Cents := 0
  /-- Income or profits tax the recipient paid on the exempt, taxable and hybrid dividends. -/
  exemptTax : Cents := 0
  taxableTax : Cents := 0
  hybridTax : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- The portions of whole dividends paid out of each account (5901, `SurplusOrdering.parts`), with the underlying foreign
tax applicable to them. -/
structure Paid where
  exempt : Cents := 0
  taxable : Cents := 0
  hybrid : Cents := 0
  taxableUft : Cents := 0
  hybridUft : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- A year: its earnings, the dividends received and paid. -/
def roll (a : Accounts) (y : Year) (r : Received := {}) (p : Paid := {}) : Accounts :=
  { exempt := a.exempt + y.exemptNet + r.exempt - r.exemptTax - p.exempt
    taxable := a.taxable + y.taxableNet + r.taxable - r.taxableTax - p.taxable
    hybrid := a.hybrid + y.hybridNet + r.hybrid - r.hybridTax - p.hybrid
    taxableUft := a.taxableUft + y.taxableTax + r.taxableUft + r.taxableTax - p.taxableUft
    hybridUft := a.hybridUft + y.hybridTax + r.hybridUft + r.hybridTax - p.hybridUft }

/-- "underlying foreign tax applicable": (a) the proportion, and (b) the additional amount claimed, within its limit. -/
def uftApplicable (uft : Cents) (taxableSurplus : Int) (taxablePart : Cents) (claimed : Cents := 0) : Cents :=
  let a := if taxableSurplus ≤ 0 then 0 else min uft (uft * taxablePart / taxableSurplus.toNat)
  a + min claimed (min (taxablePart - a) (uft - a))

def explain (a : Accounts) : Finding :=
  ⟨0 < a.exempt + a.taxable + a.hybrid, [⟨s!"Exempt surplus {a.exempt}, taxable surplus {a.taxable} (underlying foreign tax " ++
    s!"{formatCents a.taxableUft}), hybrid surplus {a.hybrid} (cents).", "ITR 5907(1)"⟩], []⟩

/-! ## Truths -/

/-- Every cent of earnings, net of tax, lands in exactly one account. -/
theorem conserved (y : Year) :
    y.exemptNet + y.taxableNet + y.hybridNet =
      y.activeInTreatyCountries + y.activeElsewhere + y.fapi + y.capitalGains + y.hybridGains -
        (y.exemptTax + y.taxableTax + y.hybridTax) := by
  unfold Year.exemptNet Year.taxableNet Year.hybridNet Year.activeExempt Year.activeTaxable Year.exemptGains
  split <;> push_cast <;> omega

/-- An affiliate resident in a designated treaty country, earning only active business income there, adds nothing to its
taxable surplus. -/
theorem treaty_active (y : Year) (h : y.residentInTreatyCountry = true) (he : y.activeElsewhere = 0) (hf : y.fapi = 0)
    (hg : y.capitalGains = 0) (ht : y.taxableTax = 0) : y.taxableNet = 0 := by
  simp [Year.taxableNet, Year.activeTaxable, Year.taxableGains, h, he, hf, hg, ht]

/-- The same affiliate resident elsewhere: all of it is taxable surplus. -/
theorem non_treaty_active (y : Year) (h : y.residentInTreatyCountry = false) (hg : y.capitalGains = 0) : y.exemptNet = -y.exemptTax := by
  simp [Year.exemptNet, Year.activeExempt, Year.exemptGains, Year.taxableGains, h, hg]

/-- (a): a dividend wholly out of taxable surplus, equal to it, carries all the underlying foreign tax (no claim). -/
theorem uft_all (u : Cents) (s : Cents) (hs : 0 < s) : uftApplicable u s s = u := by
  have h1 : ¬ ((s : Int) ≤ 0) := Int.not_le.mpr (by exact_mod_cast hs)
  unfold uftApplicable
  simp only [h1, ite_false, Int.toNat_natCast, Nat.mul_div_cancel _ hs, Nat.min_self, Nat.min_def, Nat.zero_le, ite_true,
    Nat.add_zero]

private theorem cap (a u x y : Nat) (ha : a ≤ u) : a + min x (min y (u - a)) ≤ u := by omega

/-- Never more than the underlying foreign tax. -/
theorem uft_le (u : Cents) (s : Int) (t c : Cents) : uftApplicable u s t c ≤ u := by
  unfold uftApplicable; simp only
  split
  · exact cap _ _ _ _ (Nat.zero_le _)
  · exact cap _ _ _ _ (Nat.min_le_left _ _)

end Canteen.ITA.SurplusAccounts
