import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Part XIII tax on rents, royalties and similar payments, and its exemptions: 212(1)(d), (16)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-212-1-d-16.txt`):

**212(1)(d)** A non-resident pays 25% on a rent, royalty or similar payment, including one (i) for the use of, or the
right to use, in Canada any property, invention, trade name, patent, trademark, design, model, plan, secret formula,
process or other thing; (ii) for information on industrial, commercial or scientific experience, where the
consideration depends on its use or benefit, on production or sales, or on profits; (iii) for industrial, commercial
or scientific services by the non-resident, on the same dependence (not services in connection with selling property
or negotiating a contract); (iv) for agreeing not to use (or let others use) such a thing or information; or (v)
dependent on the use of, or production from, property in Canada (other than an instalment on agricultural land's sale
price). It excludes (vi) a copyright royalty on producing or reproducing a literary, dramatic, musical or artistic
work; (vii) a railway's or common carrier's payment for railway rolling stock used no more than 90 days in 12 months,
or under a written agreement before November 19, 1974; (viii) a payment under a bona fide cost-sharing arrangement
for research and development; (ix) rent for tangible property used outside Canada; (x) an arm's length payment
deductible from a business carried on outside Canada; (xi) an arm's length payment for aircraft, its fittings, spare
parts or air navigation equipment; and (xii) an amount 212(5) would reach if it applied without its use limitation.

**212(16)** (vii)(A) applies to a payment to a resident of another country only if that country grants substantially
similar relief for the year.

The character of the payment, its exclusion facts and the treaty rate (default 25%) are given; tax is rounded down to
the cent.
-/

namespace Canteen.ITA.RoyaltyWithholding

open Canteen

inductive Kind where
  /-- (i): for the use of property or rights in Canada. -/
  | useInCanada
  /-- (ii): know-how, with contingent consideration. -/
  | knowHow (contingent : Bool)
  /-- (iii): services, with contingent consideration; (selling) for services in connection with a sale or contract. -/
  | services (contingent selling : Bool)
  /-- (iv): agreeing not to use. -/
  | nonUse
  /-- (v): dependent on use of or production from property in Canada. -/
  | production (agriculturalLandInstalment : Bool)
  | otherRentOrRoyalty
  | notRentOrRoyalty
  deriving Repr, DecidableEq, Inhabited

inductive Exclusion where
  | culturalCopyright
  /-- (vii): short-term (90 days in 12 months) or pre-November 19, 1974 rolling stock; (reciprocal) for 212(16). -/
  | railwayRollingStock (shortTerm reciprocal preNovember1974 : Bool)
  | researchCostSharing
  | tangibleOutsideCanada
  | deductibleForeignBusinessArmsLength
  | aircraftArmsLength
  | filmUnder212_5
  deriving Repr, DecidableEq, Inhabited

/-- 212(1)(d)(i) to (v), and the general words. -/
def Kind.within : Kind → Bool
  | .useInCanada => true
  | .knowHow c => c
  | .services c s => c && !s
  | .nonUse => true
  | .production a => !a
  | .otherRentOrRoyalty => true
  | .notRentOrRoyalty => false

/-- (vi) to (xii), with 212(16) for (vii)(A). -/
def Exclusion.applies : Exclusion → Bool
  | .railwayRollingStock shortTerm reciprocal pre1974 => (shortTerm && reciprocal) || pre1974
  | _ => true

def taxable (k : Kind) (exclusions : List Exclusion) : Bool := k.within && !(exclusions.any (·.applies))

/-- The Part XIII tax at the rate (25%, or the treaty rate), in whole percent. -/
def tax (k : Kind) (exclusions : List Exclusion) (amount : Cents) (ratePercent : Nat := 25) : Cents :=
  if taxable k exclusions then amount * ratePercent / 100 else 0

theorem excluded_nil (k : Kind) (a : Cents) : tax k [.culturalCopyright] a = 0 := by
  simp [tax, taxable, Exclusion.applies]

theorem tax_le (k : Kind) (e : List Exclusion) (a : Cents) : tax k e a ≤ a := by
  unfold tax
  split
  · exact Nat.div_le_of_le_mul (by rw [Nat.mul_comm 100 a]; exact Nat.mul_le_mul_left a (by decide))
  · exact Nat.zero_le _

theorem not_reciprocal (a : Cents) :
    tax .useInCanada [.railwayRollingStock true false false] a = a * 25 / 100 := by
  simp [tax, taxable, Exclusion.applies, Kind.within]

def explain (k : Kind) (e : List Exclusion) (a : Cents) : Finding :=
  ⟨taxable k e,
    [⟨if taxable k e then s!"Part XIII tax on the rent or royalty: {formatCents (tax k e a)}."
      else "Not subject to Part XIII tax under 212(1)(d).", "ITA 212(1)(d), (16)"⟩], []⟩

end Canteen.ITA.RoyaltyWithholding
