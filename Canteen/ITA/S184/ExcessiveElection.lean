import Canteen.ITA.S89.CapitalDividendAccount

/-!
# Subsections 184(2) to (5): Part III tax on an excessive capital dividend election

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-184-2-5.txt`):

**184(2)** Where a corporation elects under 83(2) on the full amount of a dividend, and it exceeds the part
deemed a capital dividend, the corporation pays tax of 3/5 of the excess at the time of the election.

**184(3)** Instead, if it elects within 90 days after the notice of assessment of that tax: (a) the part
that was a capital dividend is a separate dividend payable at the original time; (b) a part of the excess
it identifies is, for a new 83(2) election (and, if made, for all purposes), a separate dividend payable
immediately after; (c) the rest of the excess is a separate taxable dividend payable at the original
time; and (d) each shareholder of the class is deemed to have received not the original dividend, but its
proportion, by shares held, of each separate dividend.

**184(4)** The 184(3) election is valid only (a) with the concurrence of the corporation and all its
shareholders who received any of the dividend and whose addresses it knew, and (b) if made within 30
months after the dividend became payable, or with every such shareholder concurring (the shareholders'
years then reassessed). **184(5)** If every shareholder deemed to receive a dividend is exempt from Part I
tax, (4) does not apply, and the election is valid only within 30 months.

Amounts are in half-cents, as in `CapitalDividendAccount`; the tax is rounded down to the cent. The 90-day deadline, the
concurrences and the 30 months are facts. The identified part is treated as a capital dividend to the extent of the
account remaining after (a), if the corporation elects on it; the 130.1(4) election is not encoded, and the 131(1)
election is in `MutualFundCorporations`.
-/

namespace Canteen.ITA.ExcessiveElection

open CapitalGains (HalfCents formatHalfCents)

structure Election where
  /-- Made in prescribed manner within 90 days after the notice of assessment of the Part III tax. -/
  inTime : Bool := true
  /-- (4)(a): the corporation and all its shareholders who received any of the dividend, whose addresses it knew. -/
  concurrence : Bool := true
  /-- (4)(b)(i), (5)(b): made within 30 months after the dividend became payable. -/
  within30Months : Bool := true
  /-- (4)(b)(ii): every shareholder who received any of the dividend concurs. -/
  allShareholdersConcur : Bool := false
  /-- (5): every shareholder deemed to receive a dividend is exempt from Part I tax. -/
  allExempt : Bool := false
  /-- (b): the part of the excess identified, in cents, and whether a new 83(2) election is made on it. -/
  identified : Cents := 0
  reElected : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 184(4), (5). -/
def Election.valid (e : Election) : Bool :=
  e.inTime && (if e.allExempt then e.within30Months else e.concurrence && (e.within30Months || e.allShareholdersConcur))

structure Facts where
  cda : CapitalDividendAccount.Facts
  /-- The dividend elected on in full, in cents. -/
  dividend : Cents
  election : Option Election := none
  deriving Repr, Inhabited

def capitalPart (f : Facts) : HalfCents := CapitalDividendAccount.capitalDividend f.cda f.dividend
def excess (f : Facts) : HalfCents := CapitalDividendAccount.excessElection f.cda f.dividend

def elected (f : Facts) : Bool := match f.election with | some e => e.valid | none => false

/-- 184(2): the tax, in cents (3/5 of the excess). -/
def tax (f : Facts) : Cents := if elected f then 0 else 3 * excess f / 10

/-- 184(3)(b): the identified part, in half-cents (at most the excess). -/
def identifiedPart (f : Facts) : HalfCents := match f.election with
  | some e => if e.valid then min (2 * e.identified) (excess f) else 0
  | none => 0

/-- (b): the part of the identified dividend that a new 83(2) election makes a capital dividend: up to what is left
in the account. -/
def identifiedCapital (f : Facts) : HalfCents := match f.election with
  | some e => if e.valid && e.reElected then min (identifiedPart f) (CapitalDividendAccount.account f.cda - capitalPart f) else 0
  | none => 0

/-- (c): the separate taxable dividend (with the part of an identified dividend not covered by the account). -/
def taxablePart (f : Facts) : HalfCents := if elected f then excess f - identifiedPart f + (identifiedPart f - identifiedCapital f) else 0

/-- (d)(ii): a shareholder's portion of a separate dividend, by shares held. -/
def portion (amount : HalfCents) (held outstanding : Nat) : HalfCents := if outstanding = 0 then 0 else amount * held / outstanding

def explain (f : Facts) : Finding :=
  let h := formatHalfCents
  ⟨tax f > 0, [
    ⟨s!"Of the {formatCents f.dividend} elected on, {h (capitalPart f)} is a capital dividend and {h (excess f)} exceeds the account.",
      "ITA 83(2); 184(2)"⟩,
    if elected f then
      ⟨s!"The corporation elects under 184(3): no Part III tax; {h (capitalPart f)} is a separate capital dividend, {h (identifiedCapital f)} " ++
        s!"a further capital dividend on a new election, and {h (taxablePart f)} a separate taxable dividend.", "ITA 184(3), (4), (5)"⟩
    else ⟨s!"Part III tax at 3/5 of the excess: {formatCents (tax f)}.", "ITA 184(2)"⟩], []⟩

/-! ## Truths -/

/-- A valid 184(3) election removes the Part III tax. -/
theorem elected_no_tax (f : Facts) (h : elected f = true) : tax f = 0 := by simp [tax, h]

/-- Within the account, no tax. -/
theorem within_account (f : Facts) (h : 2 * f.dividend ≤ CapitalDividendAccount.account f.cda) : tax f = 0 := by
  have : excess f = 0 := by
    unfold excess CapitalDividendAccount.excessElection; split
    · exact Nat.sub_eq_zero_of_le h
    · rfl
  simp [tax, this]

private theorem split3 (e i c : Nat) (hi : i ≤ e) (hc : c ≤ i) : c + (e - i + (i - c)) = e := by omega

/-- 184(3): the separate dividends make up the excess: what is a capital dividend on the new election, and the
taxable rest. -/
theorem parts_sum (f : Facts) (h : elected f = true) : identifiedCapital f + taxablePart f = excess f := by
  have hi : identifiedPart f ≤ excess f := by
    unfold identifiedPart; split
    · split
      · exact Nat.min_le_right _ _
      · exact Nat.zero_le _
    · exact Nat.zero_le _
  have hc : identifiedCapital f ≤ identifiedPart f := by
    unfold identifiedCapital; split
    · split
      · exact Nat.min_le_left _ _
      · exact Nat.zero_le _
    · exact Nat.zero_le _
  simp only [taxablePart, h, ite_true]
  exact split3 _ _ _ hi hc

/-- 184(5): for exempt shareholders, only the 30 months matter. -/
theorem exempt_only_time (e : Election) (h : e.allExempt = true) : e.valid = (e.inTime && e.within30Months) := by
  simp [Election.valid, h]

end Canteen.ITA.ExcessiveElection
