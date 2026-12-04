import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 86.1: foreign spin-offs

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-86.1.txt`):

**86.1(1)** An eligible distribution received by a taxpayer is not included in income, and 52(2) does not apply to it.

**86.1(2)** A distribution by a corporation is an eligible distribution if (a) it is on all the taxpayer's common shares
of the corporation (the original shares); (b) it consists solely of common shares of another corporation that the
distributing corporation owned immediately before (the spin-off shares); (c) if not prescribed: (i) both corporations
are resident in the United States and were never resident in Canada, (ii) the original class is widely held and
(A) actively traded on a designated US stock exchange or (B) registered with the SEC as the Securities Exchange Act of
1934 requires, and (iii) US-resident shareholders are not taxable on it under the Internal Revenue Code; (d) if
prescribed: (i) both corporations are resident in the same treaty country other than the United States and were never
resident in Canada, (ii) the original class is widely held and actively traded on a designated stock exchange,
(iii) shareholders resident there are not taxable on it there, and (iv) it is prescribed, on terms; (e) within six months
after the first spin-off share is distributed, the distributing corporation gives the Minister satisfactory information
on (i) the class, (ii) non-residence, (iii) the date, (iv) the type and value of property distributed to Canadian
residents, (v) their names and addresses, (vi) or (vii) the foreign non-taxability, and (viii) prescribed matters; and
(f) the taxpayer elects in writing with its return for the year of the distribution, with information on (i) the number,
cost amount and value of the original shares before, (ii) the number and value of both after, (iii) (for an election
not filed with that return) the reporting and later dispositions, and (iv) prescribed matters.

**86.1(3)** The cost amount of each original share is reduced by A × B / C: A its cost amount immediately before the
distribution (or before its disposition, if disposed of before), B the spin-off share's value immediately after, and C
the original share's value plus B immediately after; (b) the spin-off share's cost is that reduction. **(4)** For inventory,
an eligible distribution of a spin-off share included in inventory is not an acquisition in the fiscal period, and the
share's value is included in the inventory at the end of it. **(5)** The Minister may assess at any time where the
foreign non-taxability in (c)(iii) or (d)(iii) is found not to be, or no longer to be, met.

Residence, wide holding, trading, registration, the foreign tax treatment, prescription, and the sufficiency of the
information are given; (2)(f)(iii) is not encoded as a separate condition (the election is taken as filed with the return
of the year). Cost is allocated share by share, the reduction rounded down.
-/

namespace Canteen.ITA.ForeignSpinOff

/-- The facts of a distribution. -/
structure Distribution where
  /-- (a): on all the taxpayer's common shares of the corporation. -/
  allCommonShares : Bool
  /-- (b): solely common shares of another corporation the distributor owned immediately before. -/
  solelyOwnedCommon : Bool
  /-- Whether the distribution is prescribed ((d) rather than (c)). -/
  prescribed : Bool := false
  /-- (c)(i) / (d)(i): both corporations resident in the United States (or, for (d), the same other treaty country). -/
  sameCountry : Bool
  /-- The country is the United States. -/
  unitedStates : Bool
  /-- (c)(i), (d)(i): neither was ever resident in Canada. -/
  neverCanadian : Bool
  widelyHeld : Bool
  /-- (c)(ii)(A), (d)(ii): actively traded on a designated stock exchange (for (c), one in the United States). -/
  traded : Bool
  /-- (c)(ii)(B): registered with the SEC as required. -/
  secRegistered : Bool := false
  /-- (c)(iii), (d)(iii): residents of that country are not taxable on it there. -/
  foreignTaxFree : Bool
  /-- Days from the first spin-off share's distribution to the (e) information (`none` if never given). -/
  infoAfter : Option Nat
  /-- (f): the taxpayer elects with its return, with the information. -/
  elected : Bool
  deriving Repr, DecidableEq

/-- (2)(c): the non-prescribed (US) conditions. -/
def Distribution.paraC (d : Distribution) : Bool :=
  d.sameCountry && d.unitedStates && d.neverCanadian && d.widelyHeld && (d.traded || d.secRegistered) && d.foreignTaxFree

/-- (2)(d): the prescribed conditions. -/
def Distribution.paraD (d : Distribution) : Bool :=
  d.sameCountry && !d.unitedStates && d.neverCanadian && d.widelyHeld && d.traded && d.foreignTaxFree

/-- (2)(e): within six months (taken as 183 days). -/
def Distribution.informed (d : Distribution) : Bool :=
  match d.infoAfter with
  | some n => n ≤ 183
  | none => false

/-- (2): an eligible distribution. -/
def Distribution.eligible (d : Distribution) : Bool :=
  d.allCommonShares && d.solelyOwnedCommon && (if d.prescribed then d.paraD else d.paraC) && d.informed && d.elected

/-- (1): the amount included in income (the spin-off shares' value, unless eligible). -/
def included (d : Distribution) (value : Cents) : Cents := if d.eligible then 0 else value

/-- (3)(a): the reduction of an original share's cost amount. -/
def reduction (costBefore originalAfter spinAfter : Cents) : Cents :=
  if originalAfter + spinAfter = 0 then 0 else costBefore * spinAfter / (originalAfter + spinAfter)

/-- (3): the original share's new cost amount and the spin-off share's cost. -/
def allocate (costBefore originalAfter spinAfter : Cents) : Cents × Cents :=
  let r := reduction costBefore originalAfter spinAfter
  (costBefore - r, r)

/-- (4): the inventory acquisitions counted for the fiscal period (an eligible spin-off share is not one). -/
def inventoryAcquisitions (purchases : Cents) (d : Distribution) (spinValue : Cents) : Cents :=
  if d.eligible then purchases else purchases + spinValue

/-- (5): whether the Minister may reassess outside the normal period. -/
def openReassessment (d : Distribution) (foreignTaxFreeNow : Bool) : Bool := d.eligible && !foreignTaxFreeNow

private theorem mulDivLe (a b c : Nat) (h : b ≤ c) : a * b / c ≤ a := by
  rcases Nat.eq_zero_or_pos c with hc | hc
  · subst hc; simp
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm c a]; exact Nat.mul_le_mul_left a h)

private theorem subAdd (a r : Nat) (h : r ≤ a) : a - r + r = a := by omega

/-- (3): the reduction never exceeds the cost. -/
theorem reduction_le (a o s : Cents) : reduction a o s ≤ a := by
  unfold reduction; split
  · exact Nat.zero_le _
  · exact mulDivLe _ _ _ (Nat.le_add_left _ _)

/-- (3): cost is conserved: the two costs add up to the original cost. -/
theorem cost_conserved (a o s : Cents) : (allocate a o s).1 + (allocate a o s).2 = a := by
  simp only [allocate]; exact subAdd a _ (reduction_le a o s)

/-- (1): an eligible distribution adds nothing to income. -/
theorem eligible_nil (d : Distribution) (v : Cents) (h : d.eligible = true) : included d v = 0 := by
  simp [included, h]

/-- (2)(c)(i): a distribution by a corporation that was once Canadian is never eligible. -/
theorem once_canadian (d : Distribution) (h : d.neverCanadian = false) : d.eligible = false := by
  simp [Distribution.eligible, Distribution.paraC, Distribution.paraD, h]

/-- (2)(f): without the election, never eligible. -/
theorem no_election (d : Distribution) (h : d.elected = false) : d.eligible = false := by
  simp [Distribution.eligible, h]

def explain (d : Distribution) (costBefore originalAfter spinAfter : Cents) : Finding :=
  ⟨d.eligible,
    [⟨s!"On all common shares, solely of owned common shares: {d.allCommonShares && d.solelyOwnedCommon}.",
      "ITA 86.1(2)(a), (b)"⟩,
     ⟨s!"Residence, trading and foreign tax-free conditions: {if d.prescribed then d.paraD else d.paraC}.",
      if d.prescribed then "ITA 86.1(2)(d)" else "ITA 86.1(2)(c)"⟩,
     ⟨s!"Information to the Minister within six months: {d.informed}; taxpayer's election: {d.elected}.",
      "ITA 86.1(2)(e), (f)"⟩,
     ⟨s!"Cost of the original share after: {(allocate costBefore originalAfter spinAfter).1}; of the spin-off share: {(allocate costBefore originalAfter spinAfter).2}.",
      "ITA 86.1(3)"⟩], []⟩

end Canteen.ITA.ForeignSpinOff
