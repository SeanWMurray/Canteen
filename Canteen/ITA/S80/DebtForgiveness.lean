import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 80: the settlement of commercial debt obligations (debt forgiveness)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-80.txt`):

**80(1) "forgiven amount"** A − B: A the lesser of the amount for which a commercial obligation was issued and its
principal; B the total of (a) the amount paid in satisfaction of its principal, (b) amounts included under 6(1)(a) or
15(1) because of the settlement, (c) to (h) amounts otherwise accounted for (18(9.3)(f), 39(3) gains, 66(10) renunciations,
section 79, earlier 80.01(8), (9) settlements, 80.4), (i) the whole principal if the debtor is bankrupt, (j) the
principal of an excluded obligation, (k) for a partnership, principal always owed to an active member, and (l) what the
debtor gave another for assuming the obligation. **"commercial obligation"** a debt on which interest is paid or
payable (and deductible, or would be), or a distress preferred share. **"relevant loss balance"** the loss that would
be deductible in the year, with sufficient income, ignoring (3) and (4) and the loss restriction event rules, but nil
for a year before a loss restriction event unless the obligation was issued before and not in contemplation of it.

**80(2)** (c) subsections (3) to (5) and (8) to (13) apply in numerical order; (d), (e) the applicable fraction for a
loss year is that year's section 38 fraction, and the part of the forgiven amount used to reduce a loss by an amount is
that amount divided by the fraction; (g) a share issued in settlement (other than an excluded security) pays its fair
market value; (g.1) an increase in the value of the creditor's shares is a payment; (h) a new debt issued in settlement
pays its principal, and is issued for its principal less any excess of it over the old debt's issue price; (i) debts
settled together are settled in the order the debtor (or the Minister) designates; (m) no reduction exceeds what it
reduces.

**80(3)** The forgiven amount reduces, in order, (a) the debtor's non-capital losses (the ordinary part: without
allowable business investment losses), (b) farm losses and (c) restricted farm losses, of years before the settlement.
**80(4)** The applicable fraction of what remains reduces (a) the business investment loss part of non-capital losses
and (b) net capital losses. **80(5), (6)** What remains reduces, as the debtor designates, capital cost and
undepreciated capital cost of depreciable property (within the UCC, or for a non-class property its capital cost less
allowances). **80(8)** Then, as designated, resource pools. **80(9)** Then, once (5) and (8) are used to the maximum,
as designated, the adjusted cost base of capital properties other than shares and debts of corporations of which the
debtor is a specified shareholder, related partnership interests, non-class depreciable property, personal-use and
excluded property. **80(10)** Then, once (9) is used to the maximum too, shares and debts of such corporations that are
not related. **80(11)** Then, once (10) is too, other shares, debts and related partnership interests. **80(12)** Once
(5), (8) and (9) are used to the maximum, a debtor other than a partnership has a capital gain equal to the lesser of
what remains and the excess of the year's capital losses (and twice the 88(1.2) net capital loss deduction) over its
capital gains and earlier (12) gains. **80(13)** The debtor includes in income from the source (A + B − C − D) × E: A
what remains; B the lesser of the (11) designations and the residual balance (80(14): the gross tax attributes of
directed persons less what was already used); C amounts transferred under 80.04; D, once (5) to (10) are used to the
maximum, the unrecognized losses (40(2)(g)(ii) losses on debts) less twice the earlier D reductions; E 1 for a
partnership, otherwise 1/2.

The debtor's balances (the relevant loss balances by year, oldest first; the room under (5), (6), (8), (9), (10) and
(11)), the designations (none given: the maximum), the B amounts, and the residual balance are given. Losses are
reduced oldest year first, and the applicable fraction is 1/2. 80(14) to (16) and (18) are in
`ForgivenessRemnants`, 80.01 to 80.04 in their own modules, and 61.2 to 61.4 in `DebtForgivenessRelief`. Amounts
are rounded down to the cent.
-/

namespace Canteen.ITA.DebtForgiveness

structure Facts where
  /-- "commercial obligation": interest paid or payable and deductible (or would be), or a distress preferred share. -/
  commercial : Bool := true
  /-- A: the amount for which the obligation was issued, and its principal. -/
  issuedFor : Cents
  principal : Cents
  /-- B (a): paid in satisfaction of the principal (with 80(2)(g) shares at value, (g.1) increases in the creditor's
  shares, and (h) the principal of a new debt). -/
  paid : Cents := 0
  /-- B (b) to (h), (j) to (l): the other amounts. -/
  otherB : Cents := 0
  /-- B (i): the debtor is bankrupt. -/
  bankrupt : Bool := false
  /-- The debtor is a partnership. -/
  partnership : Bool := false
  /-- 80(3)(a): ordinary non-capital losses (without ABILs), by year, oldest first; (b), (c) farm and restricted farm. -/
  nonCapital : List Cents := []
  farm : List Cents := []
  restrictedFarm : List Cents := []
  /-- 80(4)(a): the ABIL part of non-capital losses; (b) net capital losses; by year, oldest first. -/
  abil : List Cents := []
  netCapital : List Cents := []
  /-- 80(5), (6): the capital cost and UCC that may be reduced. -/
  depreciableRoom : Cents := 0
  designated5 : Option Cents := none
  /-- 80(8): the resource pools that may be reduced. -/
  resourceRoom : Cents := 0
  designated8 : Option Cents := none
  /-- 80(9): the adjusted cost bases of capital properties (other than specified-shareholder shares and debts,
  related partnership interests, non-class depreciable, personal-use and excluded property). -/
  room9 : Cents := 0
  designated9 : Option Cents := none
  /-- 80(10): shares and debts of corporations of which the debtor is a specified shareholder, not related. -/
  room10 : Cents := 0
  designated10 : Option Cents := none
  /-- 80(11): other shares and debts, and related partnership interests. -/
  room11 : Cents := 0
  designated11 : Option Cents := none
  /-- 80(12): the year's capital losses and gains (not listed personal or excluded property), twice the 88(1.2)
  deduction, and earlier (12) gains in the year. -/
  capitalLosses : Cents := 0
  capitalGains : Cents := 0
  twice88_1_2 : Cents := 0
  priorDeemedGains : Cents := 0
  /-- 80(13) B: the residual balance (80(14)); C: amounts transferred under 80.04; D: unrecognized losses and twice
  the earlier D reductions. -/
  residualBalance : Cents := 0
  transferred : Cents := 0
  unrecognizedLosses : Cents := 0
  priorDReductions : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- "forgiven amount": A − B (B (i): all of it for a bankrupt). -/
def forgiven (f : Facts) : Cents :=
  if !f.commercial || f.bankrupt then 0 else min f.issuedFor f.principal - (f.paid + f.otherB)

/-- Losses by year, reduced oldest first by `amount`: what is left of each. -/
def reduceOldest : Cents → List Cents → List Cents
  | _, [] => []
  | a, l :: ls => (l - a) :: reduceOldest (a - l) ls

/-- A designated reduction: the designation, within the room and what remains. -/
def stage (remaining room : Cents) (designated : Option Cents) : Cents := min (min remaining room) (designated.getD room)

/-- The amounts applied at each step, in the order of 80(2)(c). -/
structure Result where
  forgiven : Cents
  /-- 80(3). -/
  s3 : Cents
  /-- 80(4): the reduction of the losses (using twice as much of the forgiven amount). -/
  s4 : Cents
  s5 : Cents
  s8 : Cents
  s9 : Cents
  s10 : Cents
  s11 : Cents
  /-- 80(12): the deemed capital gain. -/
  s12 : Cents
  /-- 80(13) A: what remains. -/
  remaining : Cents
  /-- Whether (5), (8), (9) and (10) were used to the maximum, in turn. -/
  maxed9 : Bool
  maxed10 : Bool
  deriving Repr, DecidableEq, Inhabited

def run (f : Facts) : Result :=
  let fa := forgiven f
  let s3 := min fa (f.nonCapital.sum + f.farm.sum + f.restrictedFarm.sum)
  let r3 := fa - s3
  let s4 := min (r3 / 2) (f.abil.sum + f.netCapital.sum)
  let r4 := r3 - 2 * s4
  let s5 := stage r4 f.depreciableRoom f.designated5
  let r5 := r4 - s5
  let s8 := stage r5 f.resourceRoom f.designated8
  let r8 := r5 - s8
  let m8 := s5 == min r4 f.depreciableRoom && s8 == min r5 f.resourceRoom
  let s9 := if m8 then stage r8 f.room9 f.designated9 else 0
  let r9 := r8 - s9
  let m9 := m8 && s9 == min r8 f.room9
  let s10 := if m9 then stage r9 f.room10 f.designated10 else 0
  let r10 := r9 - s10
  let m10 := m9 && s10 == min r9 f.room10
  let s11 := if m10 then stage r10 f.room11 f.designated11 else 0
  let r11 := r10 - s11
  let s12 := if m9 && !f.partnership then
      min r11 (f.capitalLosses + f.twice88_1_2 - (f.capitalGains + f.priorDeemedGains)) else 0
  ⟨fa, s3, s4, s5, s8, s9, s10, s11, s12, r11 - s12, m9, m10⟩

/-- 80(3): the losses left, by year. -/
def nonCapitalLeft (f : Facts) : List Cents := reduceOldest (forgiven f) f.nonCapital

/-- 80(13): the income inclusion. -/
def inclusion (f : Facts) : Cents :=
  let r := run f
  let b := min r.s11 f.residualBalance
  let d := if r.maxed10 then f.unrecognizedLosses - 2 * f.priorDReductions else 0
  let total := r.remaining + b - f.transferred - d
  if f.partnership then total else total / 2

def explain (f : Facts) : Finding :=
  let c := formatCents
  let r := run f
  ⟨inclusion f > 0 || r.s12 > 0, [
    ⟨s!"The forgiven amount is {c r.forgiven}.", "ITA 80(1) \"forgiven amount\""⟩,
    ⟨s!"It reduces non-capital, farm and restricted farm losses by {c r.s3}, then the business investment loss part of " ++
      s!"non-capital losses and net capital losses by {c r.s4} (using {c (2 * r.s4)}).", "ITA 80(3), (4)"⟩,
    ⟨s!"Then depreciable property by {c r.s5}, resource pools by {c r.s8}, and adjusted cost bases by {c r.s9}, {c r.s10} and " ++
      s!"{c r.s11}.", "ITA 80(5), (8)–(11)"⟩,
    ⟨s!"A capital gain of {c r.s12} offsets the year's capital losses; {c r.remaining} remains, and {c (inclusion f)} is " ++
      "included in income.", "ITA 80(12), (13)"⟩], []⟩

/-! ## Truths -/

private theorem chain (fa s3 s4 s5 s8 s9 s10 s11 s12 : Nat) (h3 : s3 ≤ fa) (h4 : 2 * s4 ≤ fa - s3)
    (h5 : s5 ≤ fa - s3 - 2 * s4) (h8 : s8 ≤ fa - s3 - 2 * s4 - s5) (h9 : s9 ≤ fa - s3 - 2 * s4 - s5 - s8)
    (h10 : s10 ≤ fa - s3 - 2 * s4 - s5 - s8 - s9) (h11 : s11 ≤ fa - s3 - 2 * s4 - s5 - s8 - s9 - s10)
    (h12 : s12 ≤ fa - s3 - 2 * s4 - s5 - s8 - s9 - s10 - s11) :
    s3 + 2 * s4 + s5 + s8 + s9 + s10 + s11 + s12 + (fa - s3 - 2 * s4 - s5 - s8 - s9 - s10 - s11 - s12) = fa := by
  omega

private theorem stage_le (r room : Nat) (d : Option Nat) : stage r room d ≤ r :=
  Nat.le_trans (Nat.min_le_left _ _) (Nat.min_le_left _ _)

private theorem ite_le (c : Bool) (x r : Nat) (h : x ≤ r) : (if c then x else 0) ≤ r := by
  cases c
  · exact Nat.zero_le _
  · exact h

private theorem half_le (r a : Nat) : 2 * min (r / 2) a ≤ r := by
  have := Nat.min_le_left (r / 2) a; omega

/-- **Nothing is lost or counted twice.** The amounts applied at each step (the 80(4) reduction twice over, 80(2)(e)),
the deemed gain and what remains add up to the forgiven amount. -/
theorem conserved (f : Facts) :
    let r := run f
    r.s3 + 2 * r.s4 + r.s5 + r.s8 + r.s9 + r.s10 + r.s11 + r.s12 + r.remaining = r.forgiven := by
  simp only [run]
  apply chain
  · exact Nat.min_le_left _ _
  · exact half_le _ _
  · exact stage_le _ _ _
  · exact stage_le _ _ _
  · exact ite_le _ _ _ (stage_le _ _ _)
  · exact ite_le _ _ _ (stage_le _ _ _)
  · exact ite_le _ _ _ (stage_le _ _ _)
  · exact ite_le _ _ _ (Nat.min_le_left _ _)

/-- 80(3): a debt forgiven within the debtor's ordinary non-capital losses leaves nothing to include. -/
theorem within_losses (f : Facts) (h : forgiven f ≤ f.nonCapital.sum) (hp : f.partnership = false) :
    inclusion f = 0 := by
  have h3 : min (forgiven f) (f.nonCapital.sum + f.farm.sum + f.restrictedFarm.sum) = forgiven f :=
    Nat.min_eq_left (Nat.le_trans h (Nat.le_trans (Nat.le_add_right _ _) (Nat.le_add_right _ _)))
  simp [inclusion, run, h3, stage, hp]

/-- 80(13): a corporation includes at most half of what remains plus the (11) designations. -/
theorem inclusion_le (f : Facts) (hp : f.partnership = false) : inclusion f ≤ ((run f).remaining + (run f).s11) / 2 := by
  simp only [inclusion, hp, Bool.false_eq_true, ite_false]
  exact Nat.div_le_div_right (Nat.le_trans (Nat.sub_le _ _) (Nat.le_trans (Nat.sub_le _ _)
    (Nat.add_le_add_left (Nat.min_le_left _ _) _)))

/-- A bankrupt's debts are forgiven in nothing (B (i)). -/
theorem bankrupt_nil (f : Facts) (h : f.bankrupt = true) : forgiven f = 0 := by simp [forgiven, h]

end Canteen.ITA.DebtForgiveness
