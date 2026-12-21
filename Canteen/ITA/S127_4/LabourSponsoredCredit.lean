import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# The labour-sponsored funds tax credit (127.4)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-127.4.txt`):

**127.4(1)** An *approved share* is a share of a prescribed labour-sponsored venture capital corporation (not one
issued after its venture capital business was discontinued, nor, for a corporation not federally registered, one no
province assists). *Net cost* is the price less government assistance other than tax credits. The *original
acquisition* is the first acquisition or irrevocable subscription by the first registered holder, ignoring brokers. A
*qualifying trust* is the individual's own RRSP, a spousal RRSP if only one spouse claims, or their TFSA. **(1.1)**
Amalgamated or merged corporations continue. **(2)** An individual deducts from tax up to their credit limit. **(5)**
The limit for a year is the lesser of $750 and the credits for original acquisitions in the year or the first 60 days
of the next, less the part claimed in the previous year. **(5.1)** The Minister may treat a late acquisition as made at
the start of the year. **(6)** The credit is 15% of net cost for a provincially prescribed corporation; for a
corporation prescribed only because it is federally registered, 5% if claimed for 2016 and nil after; nil without the
required information return, if the individual died before the acquisition, if a 211.9 payment was made, or for a
share issued in exchange for another.

The kind of corporation, net cost, dates, earlier claims and the other facts are given.
-/

namespace Canteen.ITA.LabourSponsoredCredit

open Canteen

/-- One original acquisition of an approved share. -/
structure Acquisition where
  netCost : Cents
  /-- Prescribed because of provincial registration (true) or only because federally registered (false). -/
  provincial : Bool
  /-- The taxation year for which the credit is claimed. -/
  claimYear : Nat
  infoReturnFiled : Bool := true
  diedBefore : Bool := false
  section2119Payment : Bool := false
  exchanged : Bool := false
  deriving Repr, DecidableEq

/-- (6): the credit for one acquisition. -/
def credit (a : Acquisition) : Cents :=
  if a.diedBefore || a.section2119Payment || a.exchanged then 0
  else if a.provincial then a.netCost * 15 / 100
  else if !a.infoReturnFiled then 0
  else if a.claimYear = 2016 then a.netCost * 5 / 100
  else if a.claimYear > 2016 then 0
  else a.netCost * 15 / 100

/-- (5): the limit, given the acquisitions in the year and the first 60 days after, and the part of their credits
    already claimed for the previous year. -/
def limit (as : List Acquisition) (claimedPrior : Cents) : Cents := min 75000 ((as.map credit).sum - claimedPrior)

def explain (as : List Acquisition) (claimedPrior : Cents) : Finding :=
  let c := formatCents
  ⟨limit as claimedPrior > 0,
    [⟨s!"Credits on the year's acquisitions total {c (as.map credit).sum}.", "ITA 127.4(6)"⟩,
     ⟨s!"Less {c claimedPrior} claimed last year, capped at $750: {c (limit as claimedPrior)}.", "ITA 127.4(2), (5)"⟩],
    ["the kind of corporation", "net cost", "dates and earlier claims"]⟩

/-! ## Truths -/

/-- The annual limit never exceeds $750. -/
theorem limit_le (as : List Acquisition) (p : Cents) : limit as p ≤ 75000 := Nat.min_le_left _ _

/-- Federally registered funds give no credit for years after 2016. -/
theorem federal_after_2016 (a : Acquisition) (h1 : a.provincial = false) (h2 : 2016 < a.claimYear) :
    credit a = 0 := by
  have h3 : a.claimYear ≠ 2016 := Nat.ne_of_gt h2
  simp [credit, h1, h2, h3]

/-- A credit never exceeds 15% of net cost. -/
theorem credit_le (a : Acquisition) : credit a ≤ a.netCost * 15 / 100 := by
  have h5 : a.netCost * 5 / 100 ≤ a.netCost * 15 / 100 :=
    Nat.div_le_div_right (Nat.mul_le_mul_left _ (by decide))
  unfold credit
  repeat' split
  all_goals first | exact Nat.zero_le _ | exact Nat.le_refl _ | exact h5

/-- `explain` concludes a credit exactly when the limit is positive. -/
theorem explain_sound (as : List Acquisition) (p : Cents) :
    (explain as p).conclusion = decide (limit as p > 0) := rfl

end Canteen.ITA.LabourSponsoredCredit
