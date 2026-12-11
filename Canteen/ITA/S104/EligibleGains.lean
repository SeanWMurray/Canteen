import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsection 104(21.2): a trust's gains that keep the capital gains deduction

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-104-21.2.txt`):

**104(21.2)** Where a personal trust (or a 7(2) trust) designates an amount for a beneficiary under
104(21) for a taxation year (the designation year), (a) the trust designates, in its return for that
year, its eligible taxable capital gains for the beneficiary equal to the amounts under (b)(i) and (ii);
and (b) for 120.4, and for 3, 74.3 and 111 as they apply for 110.6, the beneficiary is deemed (i) to
have disposed of the capital property in (ii)(A) or (B), and (ii) to have, for the beneficiary's year in
which the designation year ends, a taxable capital gain (A) from qualified farm or fishing property of
(A × B × C)/(D × E), and (B) from a qualified small business corporation share of (A × B × F)/(D × E),
where A is the lesser of (I) G − H, G the total the trust designates under 104(21) and H the total it
designates under 104(13.2), and (II) the trust's eligible taxable capital gains; B is the 104(21)
amount for the beneficiary over the 104(13.2) amount for the beneficiary; C and F are the trust's
3(b) amounts if its only properties were (C) qualified farm or fishing property and (F) qualified
small business corporation shares (other than farm or fishing property); D is the total of B for all
the beneficiaries; and E is C + F. For 110.6, the properties are deemed disposed of by the
beneficiary in that year.

So a trust that sells qualified small business corporation shares can pass the taxable capital gain
to its beneficiaries, and each can claim the capital gains deduction (110.6(2.1)) on it as if they
had sold the shares themselves.

The trust's eligible taxable capital gains (108(1): the lesser of its annual gains limit and its
cumulative gains limit less earlier 104(21.2) designations), the 104(13.2) amounts and the C and F
amounts are given. Amounts are in cents of taxable capital gain, and the formula rounds down.
-/

namespace Canteen.ITA.EligibleGains

structure Beneficiary where
  name : String
  /-- The trust's 104(21) designation for the beneficiary (a taxable capital gain, in cents). -/
  designated : Cents
  /-- The trust's 104(13.2) designation for the beneficiary. -/
  designated13_2 : Cents := 0
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- A personal trust, or a trust referred to in 7(2). -/
  personalTrust : Bool := true
  beneficiaries : List Beneficiary
  /-- 108(1): the trust's eligible taxable capital gains for the year. -/
  eligibleTaxableCapitalGains : Cents
  /-- C: the 3(b) amount from qualified farm or fishing property alone. -/
  farmOrFishing : Cents := 0
  /-- F: the 3(b) amount from qualified small business corporation shares alone (other than farm or fishing
  property). -/
  smallBusinessShares : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- G: the total designated under 104(21). -/
def amountG (f : Facts) : Cents := (f.beneficiaries.map (·.designated)).sum
/-- H: the total designated under 104(13.2). -/
def amountH (f : Facts) : Cents := (f.beneficiaries.map (·.designated13_2)).sum
/-- A: the lesser of G − H and the eligible taxable capital gains. -/
def amountA (f : Facts) : Cents := min (amountG f - amountH f) f.eligibleTaxableCapitalGains
/-- B, for one beneficiary. -/
def amountB (b : Beneficiary) : Cents := b.designated - b.designated13_2
/-- D: B for all the beneficiaries. -/
def amountD (f : Facts) : Cents := (f.beneficiaries.map amountB).sum
/-- E: C + F. -/
def amountE (f : Facts) : Cents := f.farmOrFishing + f.smallBusinessShares

/-- (A × B × x)/(D × E), for x = C or F; nothing if the trust is not a personal or 7(2) trust. -/
def portion (f : Facts) (b : Beneficiary) (x : Cents) : Cents :=
  if f.personalTrust && amountD f * amountE f != 0 then amountA f * amountB b * x / (amountD f * amountE f) else 0

/-- (b)(ii)(A): the beneficiary's taxable capital gain from qualified farm or fishing property. -/
def farmGain (f : Facts) (b : Beneficiary) : Cents := portion f b f.farmOrFishing

/-- (b)(ii)(B): the beneficiary's taxable capital gain from qualified small business corporation shares. -/
def sharesGain (f : Facts) (b : Beneficiary) : Cents := portion f b f.smallBusinessShares

/-- (a): the eligible taxable capital gains the trust designates for the beneficiary. -/
def designatedEligible (f : Facts) (b : Beneficiary) : Cents := farmGain f b + sharesGain f b

def explain (f : Facts) (b : Beneficiary) : Finding :=
  if !f.personalTrust then
    ⟨false, [⟨"The trust is not a personal trust or a 7(2) trust, so 104(21.2) does not apply.", "ITA 104(21.2)"⟩], []⟩
  else
    ⟨designatedEligible f b > 0, [
      ⟨s!"A = lesser of {formatCents (amountG f - amountH f)} designated under 104(21) (net of 104(13.2)) and " ++
        s!"{formatCents f.eligibleTaxableCapitalGains} of eligible taxable capital gains = " ++
        s!"{formatCents (amountA f)}; " ++
        s!"B for {b.name} = {formatCents (amountB b)} of D = {formatCents (amountD f)}.", "ITA 104(21.2)(b)(ii)"⟩,
      ⟨s!"{b.name} is deemed to have a taxable capital gain of {formatCents (sharesGain f b)} from qualified " ++
        s!"small business " ++
        s!"corporation shares and {formatCents (farmGain f b)} from qualified farm or fishing property, for 110.6.",
        "ITA 104(21.2)(b)(ii)(A), (B)"⟩], []⟩

/-! ## Truths -/

/-- Not for a trust that is not a personal or 7(2) trust. -/
theorem not_personal (f : Facts) (b : Beneficiary) (h : f.personalTrust = false) : designatedEligible f b = 0 := by
  simp [designatedEligible, farmGain, sharesGain, portion, h]

/-- A trust with no qualified small business corporation share gains passes none on. -/
theorem no_shares (f : Facts) (b : Beneficiary) (h : f.smallBusinessShares = 0) : sharesGain f b = 0 := by
  simp [sharesGain, portion, h]

/-- Where A is within D, a beneficiary's deemed share gain never exceeds what was designated for them. -/
theorem shares_le (f : Facts) (b : Beneficiary) (h : amountA f ≤ amountD f) : sharesGain f b ≤ amountB b := by
  unfold sharesGain portion
  split
  · apply Nat.div_le_of_le_mul
    have hF : f.smallBusinessShares ≤ amountE f := Nat.le_add_left _ _
    calc amountA f * amountB b * f.smallBusinessShares ≤ amountD f * amountB b * amountE f :=
          Nat.mul_le_mul (Nat.mul_le_mul_right _ h) hF
      _ = amountD f * amountE f * amountB b := Nat.mul_right_comm _ _ _
  · exact Nat.zero_le _

end Canteen.ITA.EligibleGains
