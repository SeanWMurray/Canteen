import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Taxable income earned in a province: ITA 124 and Regulations 400 to 413

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-124-ITR-400-413.txt`):

**ITA 124(1), (4)** A corporation deducts 10% of its taxable income earned in the year in a province, determined under
prescribed rules.

**Reg. 400(2)** A "permanent establishment" is a fixed place of business (office, branch, mine, oil well, farm,
timberland, factory, workshop, warehouse), or failing one the principal place of business; including a place where an
agent with general authority to contract or a stock of merchandise acts, land owned in a province, a place where
substantial machinery or equipment is used, and failing all else the head or registered office; not a commission agent,
broker or independent agent, a purchasing office, or a subsidiary. (`PermanentEstablishment` decides which places
are establishments, under 400(2) and Regulation 8201.)

**Reg. 402** (1) With a permanent establishment only in one province, all the taxable income is earned there; (2) with
none in a province, none there; (3) otherwise, half the total of the income in proportion to the gross revenue
attributable to the province's establishment and in proportion to the salaries and wages paid to its employees (only
the one if the other total is nil). (4) Revenue from selling merchandise goes to the establishment in the destination
province or country; where there is none there, to the establishment the person negotiating the sale is attached to,
except that goods shipped abroad where there is no establishment go to the province where they were made (in proportion
to wages if made in several); services go to where they are rendered, or failing an establishment there, to the
negotiator's. (5) Gross revenue excludes interest, dividends, and rents and royalties from property not used in the
principal business. (6) A partnership's revenue and wages count in proportion to the corporation's share of its income.
(7) Fees for services normally done by employees are salaries.

**Reg. 403 to 411** Insurers: net premiums on property in, and contracts with residents of, the province. Banks: 1/3 of
the wages proportion plus 2/3 of the loans and deposits proportion. Trust and loan corporations: gross revenue.
Railways: half equated track miles, half gross ton miles. Airlines: 1/4 of the fixed assets (other than aircraft)
proportion plus 3/4 of the revenue plane miles proportion. Bus and truck: half kilometres driven, half wages. Pipelines:
half miles of pipeline, half wages.

**Reg. 413** For a non-resident, taxable income means taxable income earned in Canada, and wages and gross revenue of
establishments outside Canada are left out.
-/

namespace Canteen.ITA.ProvincialAllocation

/-- The proportion of `ti` that `num` is of `den` (nil when `den` is nil). -/
def share (ti num den : Cents) : Cents := if den = 0 then 0 else ti * num / den

structure Establishment where
  /-- A province (or, outside Canada, a country), by number. -/
  place : Nat
  canadian : Bool := true
  /-- Gross revenue attributable to it (after (4) and (5)) and salaries and wages of its employees (with (7) fees). -/
  revenue : Cents
  wages : Cents
  deriving Repr

def totalRevenue (es : List Establishment) : Cents := (es.map (·.revenue)).sum
def totalWages (es : List Establishment) : Cents := (es.map (·.wages)).sum

/-- Reg. 402(1) to (3): the taxable income earned in place `p`. -/
def allocate (ti : Cents) (es : List Establishment) (p : Nat) : Cents :=
  let here := es.filter (·.place = p)
  if here.isEmpty then 0
  else if es.all (·.place = p) then ti
  else
    let r := share ti (totalRevenue here) (totalRevenue es)
    let w := share ti (totalWages here) (totalWages es)
    if totalRevenue es = 0 then w else if totalWages es = 0 then r else (r + w) / 2

/-- ITA 124(1): the abatement, on the income earned in the provinces where it has Canadian establishments. -/
def abatement (ti : Cents) (es : List Establishment) : Cents :=
  ((es.filter (·.canadian)).map (·.place)).eraseDups.map (allocate ti es) |>.sum |> fun t => t / 10

/-! ## Attributing gross revenue, Reg. 402(4) -/

structure Sale where
  amount : Cents
  /-- Where the goods are shipped (or the customer's negotiating office is, for a drop shipment), or the services are
  rendered. -/
  destination : Nat
  destinationForeign : Bool := false
  /-- The establishment the person negotiating it is attached to. -/
  negotiator : Nat
  /-- (c), (f): the provinces where the goods were made, with the wages paid there for it; empty for services. -/
  madeIn : List (Nat × Cents) := []
  deriving Repr

/-- Reg. 402(4): the place(s) a sale's revenue is attributed to, given the places with establishments. -/
def attributeSale (pes : List Nat) (s : Sale) : List (Nat × Cents) :=
  if pes.contains s.destination then [(s.destination, s.amount)]
  else if s.destinationForeign && !s.madeIn.isEmpty then
    let total := (s.madeIn.map (·.2)).sum
    s.madeIn.map fun (p, w) => (p, share s.amount w total)
  else [(s.negotiator, s.amount)]

/-- Reg. 402(6): a partnership's revenue or wages, in proportion to the corporation's share of its income. -/
def partnershipShare (amount ownIncome totalIncome : Cents) : Cents := share amount ownIncome totalIncome

/-! ## Industry formulas, Reg. 403 to 411 -/

/-- 403: insurers. -/
def insurer (ti premiumsHere premiums : Cents) : Cents := share ti premiumsHere premiums

/-- 404: banks. -/
def bank (ti wagesHere wages loansHere loans : Cents) : Cents :=
  (share ti wagesHere wages + 2 * share ti loansHere loans) / 3

/-- 406, 409, 411: railways, buses and trucks, pipelines: half each of two proportions. -/
def halves (ti a aTotal b bTotal : Cents) : Cents := (share ti a aTotal + share ti b bTotal) / 2

/-- 407: airlines. -/
def airline (ti assetsHere assets milesHere miles : Cents) : Cents :=
  (share ti assetsHere assets + 3 * share ti milesHere miles) / 4

/-! ## Results -/

theorem share_le (ti n d : Cents) (h : n ≤ d) : share ti n d ≤ ti := by
  unfold share
  split
  · exact Nat.zero_le _
  · exact Nat.div_le_of_le_mul (Nat.mul_comm d ti ▸ Nat.mul_le_mul_left ti h)

/-- (2): no establishment in the province, no income there. -/
theorem none_here (ti : Cents) (es : List Establishment) (p : Nat) (h : ∀ e ∈ es, e.place ≠ p) :
    allocate ti es p = 0 := by
  have : (es.filter (·.place = p)).isEmpty = true := by
    rw [List.isEmpty_iff, List.filter_eq_nil_iff]
    intro e he; simpa using h e he
  simp [allocate, this]

/-- (1): establishments only in the province: all of it. -/
theorem only_here (ti : Cents) (e : Establishment) (es : List Establishment) (h : ∀ x ∈ e :: es, x.place = e.place) :
    allocate ti (e :: es) e.place = ti := by
  have h1 : ((e :: es).filter (·.place = e.place)).isEmpty = false := by simp
  have h2 : (e :: es).all (·.place = e.place) = true := by simpa using h
  simp only [allocate, h1, h2]
  rfl

private theorem filter_sum_le (es : List Establishment) (f : Establishment → Nat) (q : Establishment → Bool) :
    ((es.filter q).map f).sum ≤ (es.map f).sum := by
  induction es with
  | nil => exact Nat.le_refl _
  | cons e es ih =>
    simp only [List.filter_cons, List.map_cons, List.sum_cons]
    split
    · simp only [List.map_cons, List.sum_cons]; exact Nat.add_le_add_left ih _
    · exact Nat.le_trans ih (Nat.le_add_left _ _)

private theorem half (a b t : Nat) (ha : a ≤ t) (hb : b ≤ t) : (a + b) / 2 ≤ t := by omega

/-- (3): a province never gets more than the whole taxable income. -/
theorem allocate_le (ti : Cents) (es : List Establishment) (p : Nat) : allocate ti es p ≤ ti := by
  have hr := share_le ti _ _ (filter_sum_le es (·.revenue) (·.place = p))
  have hw := share_le ti _ _ (filter_sum_le es (·.wages) (·.place = p))
  unfold allocate
  simp only []
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.le_refl _
    · split
      · exact hw
      · split
        · exact hr
        · exact half _ _ _ hr hw

private theorem third (x y t : Nat) (hx : x ≤ t) (hy : y ≤ t) : (x + 2 * y) / 3 ≤ t := by omega
private theorem quarter (x y t : Nat) (hx : x ≤ t) (hy : y ≤ t) : (x + 3 * y) / 4 ≤ t := by omega

theorem bank_le (ti a b c d : Cents) (h1 : a ≤ b) (h2 : c ≤ d) : bank ti a b c d ≤ ti :=
  third _ _ _ (share_le ti a b h1) (share_le ti c d h2)

theorem airline_le (ti a b c d : Cents) (h1 : a ≤ b) (h2 : c ≤ d) : airline ti a b c d ≤ ti :=
  quarter _ _ _ (share_le ti a b h1) (share_le ti c d h2)

def explain (ti : Cents) (es : List Establishment) (p : Nat) : Finding :=
  ⟨allocate ti es p > 0, [⟨s!"Taxable income earned in province {p}: {formatCents (allocate ti es p)}.", "ITR 402(3)"⟩], []⟩

end Canteen.ITA.ProvincialAllocation
