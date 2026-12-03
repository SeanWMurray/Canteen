import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Regulations 5900(1) and 5901: the surplus a foreign affiliate's dividend is paid from

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-5900-1-5901-1-2.1.txt`):

**5901(1)** A whole dividend paid by a foreign affiliate is deemed paid (a) first out of exempt surplus, to the extent it
exceeds the hybrid and taxable deficits; (a.1) then out of hybrid surplus, to the extent it exceeds the exempt deficit
and the taxable deficit (the taxable deficit only so far as exempt surplus has not absorbed it); (b) then out of taxable
surplus, likewise net of the exempt and hybrid deficits; and (c) the rest out of pre-acquisition surplus (a return of
capital, reducing the shares' adjusted cost base). **(1.1)** The corporation may elect to take taxable surplus before
hybrid surplus. **(2)(a)** The pre-acquisition portion of a dividend paid more than 90 days into the affiliate's year is
redetermined as if paid just after the year end (so that year's earnings can cover it); **(b)** the corporation (with
related corporations) may elect that a dividend be paid wholly out of pre-acquisition surplus.

**5900(1)** Each shareholder's dividend is paid from each surplus in the proportion its dividend bears to the whole
dividend on the class; the underlying foreign tax and hybrid underlying tax follow the same proportion.

Surplus balances are signed (a deficit negative). The 113(1) deductions themselves are in `ForeignAccrualPropertyIncome`.
-/

namespace Canteen.ITA.SurplusOrdering

/-- The affiliate's surplus balances in respect of the corporation at the time (a deficit negative). -/
structure Balances where
  exempt : Int := 0
  hybrid : Int := 0
  taxable : Int := 0
  deriving Repr, DecidableEq, Inhabited

def pos (x : Int) : Nat := x.toNat
def neg (x : Int) : Nat := (-x).toNat

/-- The parts of a whole dividend. -/
structure Parts where
  exempt : Cents
  hybrid : Cents
  taxable : Cents
  preAcquisition : Cents
  deriving Repr, DecidableEq, Inhabited

def Parts.total (p : Parts) : Cents := p.exempt + p.hybrid + p.taxable + p.preAcquisition

/-- The deficits to set against a surplus: both other deficits if both exist; otherwise the one deficit, less the
surplus the paragraph nets it against (`lessA` alone, `lessB` alone; nil where it is not netted). -/
def offset (deficitA deficitB lessA lessB : Nat) : Nat :=
  if 0 < deficitA && 0 < deficitB then deficitA + deficitB
  else if 0 < deficitA then deficitA - lessA
  else if 0 < deficitB then deficitB - lessB
  else 0

/-- 5901(1), or (1.1) if `taxableFirst`. -/
def parts (b : Balances) (dividend : Cents) (taxableFirst : Bool := false) : Parts :=
  let es := pos b.exempt
  let hs := pos b.hybrid
  let ts := pos b.taxable
  let ed := neg b.exempt
  let hd := neg b.hybrid
  let td := neg b.taxable
  let e := min dividend (es - (hd + td))
  if !taxableFirst then
    -- (a.1): hybrid, net of the exempt deficit, and the taxable deficit as exempt surplus has not absorbed it.
    let h := min (dividend - e) (hs - offset ed td 0 es)
    -- (b): taxable, net of the exempt deficit (less hybrid surplus) and the hybrid deficit (less exempt surplus).
    let t := min (dividend - e - h) (ts - offset ed hd hs es)
    ⟨e, h, t, dividend - e - h - t⟩
  else
    -- (1.1)(a.1): taxable, net of the exempt deficit and the hybrid deficit (less exempt surplus).
    let t := min (dividend - e) (ts - offset ed hd 0 es)
    -- (1.1)(b): hybrid, net of the exempt deficit (less taxable surplus) and the taxable deficit (less exempt surplus).
    let h := min (dividend - e - t) (hs - offset ed td ts es)
    ⟨e, h, t, dividend - e - h - t⟩

/-- 5901(2)(b): an election to treat the dividend as paid wholly out of pre-acquisition surplus. -/
def electPreAcquisition (dividend : Cents) : Parts := ⟨0, 0, 0, dividend⟩

/-- 5901(2)(a): a dividend paid more than 90 days into the year: its pre-acquisition portion is redetermined on the
balances just after the year end (`yearEnd`), the rest standing. -/
def latePaid (atPayment yearEnd : Balances) (dividend : Cents) (daysIntoYear : Nat) (taxableFirst : Bool := false) : Parts :=
  let p := parts atPayment dividend taxableFirst
  if daysIntoYear ≤ 90 then p else
  let q := parts yearEnd p.preAcquisition taxableFirst
  ⟨p.exempt + q.exempt, p.hybrid + q.hybrid, p.taxable + q.taxable, q.preAcquisition⟩

/-- 5900(1): a shareholder's share of each part (its dividend over the whole dividend). -/
def share (p : Parts) (received whole : Cents) : Parts :=
  if whole = 0 then ⟨0, 0, 0, 0⟩ else
  ⟨p.exempt * received / whole, p.hybrid * received / whole, p.taxable * received / whole, p.preAcquisition * received / whole⟩

def explain (b : Balances) (d : Cents) : Finding :=
  let c := formatCents
  let p := parts b d
  ⟨true, [⟨s!"A {c d} dividend: {c p.exempt} exempt, {c p.hybrid} hybrid, {c p.taxable} taxable, {c p.preAcquisition} " ++
    "pre-acquisition surplus.", "ITR 5901(1)"⟩], []⟩

/-! ## Truths -/

private theorem whole (d e h t : Nat) (he : e ≤ d) (hh : h ≤ d - e) (ht : t ≤ d - e - h) : e + h + t + (d - e - h - t) = d := by
  omega

private theorem whole' (d e h t : Nat) (he : e ≤ d) (ht : t ≤ d - e) (hh : h ≤ d - e - t) : e + h + t + (d - e - h - t) = d := by
  omega

/-- The parts always add up to the dividend. -/
theorem parts_total (b : Balances) (d : Cents) (tf : Bool) : (parts b d tf).total = d := by
  unfold parts Parts.total
  split
  · exact whole _ _ _ _ (Nat.min_le_left _ _) (Nat.min_le_left _ _) (Nat.min_le_left _ _)
  · exact whole' _ _ _ _ (Nat.min_le_left _ _) (Nat.min_le_left _ _) (Nat.min_le_left _ _)

/-- Never more out of exempt surplus than there is. -/
theorem exempt_le (b : Balances) (d : Cents) (tf : Bool) : (parts b d tf).exempt ≤ pos b.exempt := by
  unfold parts; split <;> exact Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _)

/-- With no deficits and enough exempt surplus, the whole dividend is from exempt surplus. -/
theorem all_exempt (b : Balances) (d : Cents) (tf : Bool) (hh : 0 ≤ b.hybrid) (ht : 0 ≤ b.taxable)
    (h : (d : Int) ≤ b.exempt) : (parts b d tf).exempt = d := by
  have h1 : neg b.hybrid = 0 := by unfold neg; omega
  have h2 : neg b.taxable = 0 := by unfold neg; omega
  have h3 : (d : Nat) ≤ pos b.exempt := by
    unfold pos; have := Int.toNat_of_nonneg (show 0 ≤ b.exempt by omega); exact Int.ofNat_le.mp (by omega)
  unfold parts; simp only [h1, h2, Nat.add_zero, Nat.sub_zero]
  split <;> exact Nat.min_eq_left h3

/-- 5901(2)(b): the election leaves nothing out of the surpluses. -/
theorem elect_all_pre (d : Cents) : (electPreAcquisition d).total = d ∧ (electPreAcquisition d).exempt = 0 := by
  simp [electPreAcquisition, Parts.total]

end Canteen.ITA.SurplusOrdering
