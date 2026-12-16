import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Flow-through shares: subsections 66(12.6) to (12.73) and Part XII.6

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-66-12.6-12.73-211.91.txt`):

**66(12.6)** A corporation that issued a flow-through share under an agreement, and incurred Canadian exploration
expenses within 24 months after the end of the month of the agreement, may (before March of the next year) renounce to
the investor the expenses incurred by the effective date (the specified expenses) less (a) assistance related to them,
(b) prescribed overhead, (b.1) acquired seismic data, (b.2) expenses qualifying only under the broader definitions, and
(c) what was already renounced in respect of them; but at most (d) the consideration for the share less other amounts
renounced for it, and (e) its cumulative Canadian exploration expense on the effective date (before that day's
renunciations) less what was renounced for other shares that day or earlier. **(12.62)** Likewise for Canadian
development expenses, against its cumulative Canadian development expense. **(12.61)** The investor is deemed to incur
the renounced expenses on the effective date, and the corporation never to have incurred them. **(12.67)** Expenses
renounced to it by an unrelated corporation may not be renounced again. **(12.71)** Only expenses the corporation could
deduct but for the renunciation.

**66(12.66)** The look-back: where the agreement was made in the preceding year, the investor paid the consideration in
money before its end, they deal at arm's length throughout the year, the expenses are of the listed kinds, and the
corporation renounces in January to March effective the last day of the preceding year, it is deemed to have incurred
the expenses on that day. **(12.73)** An amount renounced beyond what may be is reduced, by the corporation's statement
or by the Minister, except for Part XII.6.

**211.91(1)** For each month but January, a corporation pays (A + B/2 − C − D/2) × (E/12 + F/10): A the look-back
renunciations of the year (B those in a province with a similar tax), C and D the look-back expenses incurred by the
end of the month for each, E the 164(3) prescribed rate, and F one for December, otherwise nil. **(2)** Return and
payment before March of the next year.

The expenses, assistance and other reductions, and each month's spending and rate, are given; whether a share is a
flow-through share (66(15)) and whether an expense is of the listed kinds are the caller's. The tax is computed exactly
for each month and rounded down to the cent.

Whether a share is a flow-through share at all (66(15), Regulation 6202.1) is decided in
`FlowThroughShareDefinition`.
-/

namespace Canteen.ITA.FlowThroughShares

/-! ## Renunciation, 66(12.6), (12.62), (12.73) -/

structure Renunciation where
  /-- The expenses incurred in the 24-month period by the effective date. -/
  specified : Cents
  /-- (a) to (b.2): assistance, overhead, seismic data and the broader expenses. -/
  excluded : Cents := 0
  /-- (c): already renounced in respect of those expenses. -/
  alreadyRenounced : Cents := 0
  /-- (d): the consideration for the share, and other amounts renounced for it. -/
  consideration : Cents
  otherForShare : Cents := 0
  /-- (e): the corporation's cumulative pool on the effective date (before that day's renunciations), and what was
  renounced for other shares that day or effective earlier. -/
  pool : Cents
  otherShares : Cents := 0
  /-- (12.67), (12.71): the expenses may not be renounced (renounced to it by an unrelated corporation, or not
  deductible by it). -/
  barred : Bool := false
  /-- The amount the corporation purports to renounce. -/
  purported : Cents
  deriving Repr, DecidableEq, Inhabited

/-- 66(12.6), (12.62): the most that may be renounced. -/
def Renunciation.cap (r : Renunciation) : Cents :=
  if r.barred then 0
  else min (r.specified - (r.excluded + r.alreadyRenounced)) (min (r.consideration - r.otherForShare) (r.pool - r.otherShares))

/-- (12.73): the amount renounced, reduced to what may be. -/
def Renunciation.renounced (r : Renunciation) : Cents := min r.purported r.cap

/-- (12.73): the excess the corporation's statement (or the Minister) takes off. -/
def Renunciation.excess (r : Renunciation) : Cents := r.purported - r.cap

/-- (12.61)(a): the investor's Canadian exploration (or development) expense. -/
def Renunciation.investorExpense (r : Renunciation) : Cents := r.renounced

/-- (12.61)(b): the corporation's pool after the renunciation. -/
def Renunciation.poolAfter (r : Renunciation) : Cents := r.pool - r.renounced

/-! ## The look-back, 66(12.66) -/

structure LookBack where
  /-- (a.1): the agreement made in the preceding calendar year. -/
  agreementPriorYear : Bool := true
  /-- (b): the expenses are of the listed kinds (grass-roots exploration; development of the listed kinds). -/
  qualifyingKind : Bool := true
  /-- (c): the consideration paid in money before the end of the preceding year. -/
  paidInMoney : Bool := true
  /-- (d): at arm's length throughout the year. -/
  armsLength : Bool := true
  /-- (e): renounced in January to March, effective the last day of the preceding year. -/
  renouncedJanToMar : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- 66(12.66): the expenses are deemed incurred on the last day of the preceding year. -/
def LookBack.applies (l : LookBack) : Bool :=
  l.agreementPriorYear && l.qualifyingKind && l.paidInMoney && l.armsLength && l.renouncedJanToMar

/-! ## Part XII.6, 211.91 -/

/-- A month, February to December: the look-back expenses incurred by its end (C, for A; D, for B), and the 164(3)
rate, in basis points. -/
structure Month where
  spentA : Cents
  spentB : Cents := 0
  rateBp : Nat
  december : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- 211.91(1): the month's tax: (A + B/2 − C − D/2) × (E/12 + F/10), computed as twice the base times
(E + 12,000 F) ÷ 240,000. -/
def monthTax (a b : Cents) (m : Month) : Cents :=
  ((2 * a + b) - (2 * m.spentA + m.spentB)) * (m.rateBp + (if m.december then 12000 else 0)) / 240000

/-- The year's Part XII.6 tax. -/
def tax (a b : Cents) (months : List Month) : Cents := (months.map (monthTax a b)).sum

def explain (r : Renunciation) : Finding :=
  let c := formatCents
  ⟨r.renounced > 0, [
    ⟨s!"Of {c r.purported} purported, at most {c r.cap} may be renounced: the expenses less exclusions, the consideration " ++
      s!"{c r.consideration}, and the pool {c r.pool}.", "ITA 66(12.6), (12.62)"⟩,
    ⟨s!"The investor incurs {c r.investorExpense}; the corporation's pool falls to {c r.poolAfter}; {c r.excess} is reduced.",
      "ITA 66(12.61), (12.73)"⟩], []⟩

/-! ## Truths -/

/-- (d): never more than the consideration for the share. -/
theorem renounced_le_consideration (r : Renunciation) : r.renounced ≤ r.consideration := by
  unfold Renunciation.renounced Renunciation.cap
  split
  · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.zero_le _)
  · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.le_trans (Nat.min_le_right _ _)
      (Nat.le_trans (Nat.min_le_left _ _) (Nat.sub_le _ _)))

/-- (12.61): what the investor gains, the corporation loses. -/
theorem conserved (r : Renunciation) : r.poolAfter + r.investorExpense = r.pool := by
  have h : r.renounced ≤ r.pool := by
    unfold Renunciation.renounced Renunciation.cap
    split
    · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.zero_le _)
    · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.le_trans (Nat.min_le_right _ _)
        (Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _)))
  exact Nat.sub_add_cancel h

/-- (12.73): what is renounced and the excess add up to what was purported. -/
theorem excess_add (r : Renunciation) : r.renounced + r.excess = r.purported := by
  unfold Renunciation.renounced Renunciation.excess
  rcases Nat.le_total r.purported r.cap with h | h
  · rw [Nat.min_eq_left h, Nat.sub_eq_zero_of_le h, Nat.add_zero]
  · rw [Nat.min_eq_right h, Nat.add_sub_cancel' h]

/-- 211.91: once the renounced amounts are spent, no tax for the month. -/
theorem spent_no_tax (a b : Cents) (m : Month) (ha : a ≤ m.spentA) (hb : b ≤ m.spentB) : monthTax a b m = 0 := by
  have : (2 * a + b) - (2 * m.spentA + m.spentB) = 0 :=
    Nat.sub_eq_zero_of_le (Nat.add_le_add (Nat.mul_le_mul_left _ ha) hb)
  simp [monthTax, this]

end Canteen.ITA.FlowThroughShares
