import Canteen.ITA.S127_44.CarbonCapture

/-!
# Section 127.44, the rest: the development and refurbishment credits, revised plans, qualified expenditures,
designated storage jurisdictions, partnerships, shelters and late filing

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.44-3-17.txt`):

**127.44(3)** The credit is deducted for 12(1)(t), 13(7.1), UCC, 53(2), the other clean credits, 129 and Part XII.7.
**(4)** The *cumulative CCUS development tax credit* is the specified percentage of qualified expenditures incurred
before commercial operations, plus partnership amounts under (11). **(5)** The *CCUS refurbishment tax credit* for a
year is the same for expenditures in the year during the project review period. **(6), (7)** Before commercial
operations, a revised plan is due within 90 days of a ministerial request after a material change, or of a fall of more
than five points in a period's projected eligible use percentage; **(9)(g)** until it is filed, the projected percentage
is nil. **(8)** Project groupings and documents.

**(9)(a)** The capital cost of Class 57 or 58 or dual-use property ignores 13(7.1) and (7.4) and is reduced only by
non-government assistance. **(b)** A qualified expenditure excludes amounts (i) incurred before 2022 or after 2040,
(ii) for used property, already credited under this section (other than repair or replacement), credited under another
investment or clean economy credit, or for a natural gas energy system with a clean electricity credit, (iii)
preliminary work, (iv) section 21 interest, (v) after commercial operations, beyond 10% of those before, and (vi) for
property disposed of or exported in the year acquired. **(c)** Property acquired abroad is acquired when imported.
**(e)** An expenditure and its property are in the later of their years. **(h)** Expenditures before plans were accepted
count once the project qualifies. **(10)** Non-government assistance repaid is added to cost then. **(11)** A member
adds its share of a partnership's credit.

**(13)** The Minister of the Environment designates jurisdictions with sufficient storage law (British Columbia,
Saskatchewan and Alberta are deemed designated), from a time that may precede the designation; **(14)** a revocation is
effective no sooner than 30 days after it is made. **(14.1)** A storage formation in a jurisdiction no longer designated
or not authorized when an expenditure is incurred is treated as designated and authorized if it was so at an earlier
qualified expenditure on the project; otherwise storage there is not counted for that expenditure's eligible use
percentage and storage property supporting it is not a qualified storage expenditure. **(16)** No credit if any project
property or interest is a tax shelter investment. **(17)** A late form is accepted until the later of December 31,
2026 and a year after the filing-due date, the payment arising on filing.

Expenditures, dates (as years or day numbers) and the facts are given.
-/

namespace Canteen.ITA.CcusRules

open CarbonCapture

/-! ## Qualified expenditures, (9) -/

structure Spend where
  kind : Kind
  /-- The year incurred. -/
  incurred : Nat
  /-- The year the property is acquired (or imported, (9)(c)). -/
  acquired : Nat
  amount : Cents
  /-- (9)(b)(ii): used property, already credited (not repair), another credit, or a credited gas system. -/
  tainted : Bool := false
  /-- (9)(b)(iii), (iv): preliminary work or section 21 interest. -/
  preliminary : Bool := false
  /-- (9)(b)(vi): disposed of or exported in the year acquired. -/
  flipped : Bool := false
  /-- On or after the first day of commercial operations. -/
  postCommercial : Bool := false
  /-- (9)(a): non-government assistance for the property. -/
  assistance : Cents := 0
  deriving Repr, DecidableEq

/-- (9)(c), (e): the year the expenditure is treated as incurred. -/
def Spend.year (s : Spend) : Nat := max s.incurred s.acquired

/-- (9)(b)(i) to (iv), (vi), (a): the amount, before the (v) cap. -/
def Spend.qualified (s : Spend) : Cents :=
  if s.year < 2022 || 2040 < s.year || s.tainted || s.preliminary || s.flipped then 0 else s.amount - s.assistance

/-- (9)(b)(v): post-commercial expenditures count up to 10% of pre-commercial ones. -/
def postCommercialAllowed (xs : List Spend) : Cents :=
  let pre := ((xs.filter (!·.postCommercial)).map (·.qualified)).sum
  let post := ((xs.filter (·.postCommercial)).map (·.qualified)).sum
  min post (pre / 10)

theorem post_capped (xs : List Spend) :
    postCommercialAllowed xs ≤ ((xs.filter (!·.postCommercial)).map (·.qualified)).sum / 10 :=
  Nat.min_le_right _ _

/-! ## The development and refurbishment credits, (4), (5), (11) -/

def Spend.asExpenditure (s : Spend) : Expenditure := ⟨s.kind, s.year, s.qualified⟩

/-- (4): the cumulative development credit at the projected eligible use percentage (basis points), with partnership
amounts. -/
def development (useBp : Nat) (xs : List Spend) (partnership : Cents := 0) : Cents :=
  credit useBp ((xs.filter (!·.postCommercial)).map (·.asExpenditure)) + partnership

/-- (5): the refurbishment credit for a year: post-commercial expenditures in it, within the 10% cap overall. -/
def refurbishment (useBp : Nat) (xs : List Spend) (year : Nat) : Cents :=
  min (credit useBp (((xs.filter (·.postCommercial)).filter (·.year == year)).map (·.asExpenditure)))
      (credit useBp ((xs.filter (!·.postCommercial)).map (·.asExpenditure)) / 10)

/-! ## Revised plans, (6), (9)(g) -/

/-- (6): a revised plan is required. -/
def revisionRequired (ministerRequest : Bool) (previousBp newBp : Nat) : Bool :=
  ministerRequest || decide (newBp + 500 < previousBp)

/-- (9)(g): the projected percentage while a required plan is overdue. -/
def projected (bp : Nat) (overdue : Bool) : Nat := if overdue then 0 else bp

theorem overdue_no_credit (xs : List Spend) : development (projected 9000 true) xs = 0 := by
  simp only [development, projected, ↓reduceIte, Nat.add_zero]; exact no_use _

/-! ## Storage jurisdictions, (13), (14), (14.1) -/

inductive Jurisdiction where
  | britishColumbia | saskatchewan | alberta
  /-- Another province, state or territory, designated from `since` (and revoked from `revoked`, if any). -/
  | other (since : Option Nat) (revoked : Option Nat)
  deriving Repr, DecidableEq

/-- (13), (14): designated at time `t`. -/
def Jurisdiction.designated (j : Jurisdiction) (t : Nat) : Bool :=
  match j with
  | .britishColumbia | .saskatchewan | .alberta => true
  | .other since revoked => (since.map (fun s => decide (s ≤ t))).getD false && (revoked.map (fun r => decide (t < r))).getD true

/-- (14)(b): a revocation's effective time. -/
def revocationEffective (made proposed : Nat) : Nat := max proposed (made + 30)

/-- (14.1)(a): storage counts for an expenditure if the formation is designated and authorized now, or was at an
earlier qualified expenditure on the project. -/
def storageCounts (designatedNow authorizedNow designatedEarlier authorizedEarlier : Bool) : Bool :=
  (designatedNow || designatedEarlier) && (authorizedNow || authorizedEarlier)

/-! ## Assistance, shelters, late filing, (10), (11), (16), (17) -/

/-- (11): a member's share of a partnership's credit. -/
def memberShare (amount share total : Cents) : Cents :=
  if total = 0 then 0 else amount * min share total / total

def creditAllowed (taxShelter : Bool) (c : Cents) : Cents := if taxShelter then 0 else c

def formAccepted (filed filingDue dec2026 : Nat) : Bool := decide (filed ≤ max dec2026 (filingDue + 365))

def explain (useBp : Nat) (xs : List Spend) : Finding :=
  ⟨decide (0 < development useBp xs),
    [⟨s!"Development credit: {formatCents (development useBp xs)}; post-commercial allowed {formatCents (postCommercialAllowed xs)}.",
      "ITA 127.44(4), (9)(b)(v)"⟩], []⟩

end Canteen.ITA.CcusRules
