import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Sections 125.4 and 125.5: the Canadian film or video production and production services tax credits

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-125.4-125.5.txt`):

**125.4(3)** A qualified corporation filing the certificate and forms, the principal filming having begun, is deemed to
have paid on account of its tax 25% of its *qualified labour expenditure* for the year on the production: the lesser of
(a) its labour expenditure for the year plus the excess of earlier years' labour expenditure over earlier qualified
labour expenditure (less amounts a parent assigns to its wholly-owned subsidiary), and (b) 60% of the production's cost
less assistance, less the qualified labour expenditure of earlier years. So the credit is at most 15% of the net cost.
**(5)** The credit is government assistance for the rest of the Act (it reduces the production's capital cost), though
not for computing the credit itself.

**125.5(3)** An eligible production corporation with an accredited production is deemed to have paid 16% of its
*qualified Canadian labour expenditure*: its Canadian labour expenditure for the year and earlier years less related
assistance, less earlier years' qualified amounts (and a parent's amounts assigned to its subsidiary).

The expenditures, costs and assistance are given. Percentages are rounded down to the cent.

Whether a production is a Canadian film or video production (Regulation 1106) is decided in `CanadianProduction`.
-/

namespace Canteen.ITA.FilmCredits

/-! ## 125.4 -/

structure Production where
  /-- The certificate and forms filed, and principal filming begun before the end of the year. -/
  certified : Bool := true
  /-- (a): the year's labour expenditure, earlier years' labour expenditure and qualified labour expenditure, and amounts
  assigned to a wholly-owned subsidiary. -/
  labour : Cents
  earlierLabour : Cents := 0
  earlierQualified : Cents := 0
  assignedToSubsidiary : Cents := 0
  /-- (b): the production's cost at year end, and assistance (not the credit itself) not repaid. -/
  cost : Cents
  assistance : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (a) of "qualified labour expenditure". -/
def Production.paraA (p : Production) : Cents :=
  (p.labour + (p.earlierLabour - p.earlierQualified)) - p.assignedToSubsidiary

/-- (b): 60% of the cost less assistance, less earlier qualified labour expenditure. -/
def Production.paraB (p : Production) : Cents := 60 * (p.cost - p.assistance) / 100 - p.earlierQualified

/-- "qualified labour expenditure". -/
def Production.qualified (p : Production) : Cents := min p.paraA p.paraB

/-- 125.4(3): the credit. -/
def Production.credit (p : Production) : Cents := if p.certified then 25 * p.qualified / 100 else 0

/-- 125.4(5): the production's cost for capital cost allowance, the credit being assistance. -/
def Production.costAfterCredit (p : Production) : Cents := p.cost - (p.assistance + p.credit)

/-! ## 125.5 -/

structure Services where
  /-- (3): the forms and the accreditation certificate filed, and principal filming begun. -/
  accredited : Bool := true
  /-- (a): Canadian labour expenditure for the year and earlier years. -/
  canadianLabour : Cents
  /-- (b), (c), (d). -/
  assistance : Cents := 0
  earlierQualified : Cents := 0
  assignedToSubsidiary : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- "qualified Canadian labour expenditure". -/
def Services.qualified (s : Services) : Cents :=
  s.canadianLabour - (s.assistance + s.earlierQualified + s.assignedToSubsidiary)

/-- 125.5(3): the credit. -/
def Services.credit (s : Services) : Cents := if s.accredited then 16 * s.qualified / 100 else 0

def explain (p : Production) : Finding :=
  let c := formatCents
  ⟨p.credit > 0, [⟨s!"Labour {c p.paraA}, capped at 60% of the net cost ({c p.paraB}): qualified {c p.qualified}; 25% is {c p.credit}.",
    "ITA 125.4(1) \"qualified labour expenditure\", (3)"⟩], []⟩

/-! ## Truths -/

private theorem sixty (x : Nat) : 25 * (60 * x / 100) ≤ 15 * x := by omega

/-- 125.4: never more than 15% of the cost less assistance. -/
theorem fifteen_percent (p : Production) (h : p.earlierQualified = 0) : p.credit ≤ 15 * (p.cost - p.assistance) / 100 := by
  unfold Production.credit; split
  · have hb : p.qualified ≤ 60 * (p.cost - p.assistance) / 100 := by
      unfold Production.qualified Production.paraB; rw [h, Nat.sub_zero]; exact Nat.min_le_right _ _
    exact Nat.le_trans (Nat.div_le_div_right (Nat.mul_le_mul_left _ hb)) (Nat.div_le_div_right (sixty _))
  · exact Nat.zero_le _

/-- Without the certificate (or before filming begins), no credit. -/
theorem uncertified (p : Production) (h : p.certified = false) : p.credit = 0 := by simp [Production.credit, h]

/-- 125.5: never more than 16% of the Canadian labour expenditure. -/
theorem services_le (s : Services) : s.credit ≤ 16 * s.canadianLabour / 100 := by
  unfold Services.credit Services.qualified; split
  · exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.sub_le _ _))
  · exact Nat.zero_le _

end Canteen.ITA.FilmCredits
