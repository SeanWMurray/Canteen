import Canteen.Core.Money
import Canteen.Core.Date
import Canteen.Core.Finding
import Canteen.ITA.Reg5900.SurplusAccounts

/-!
# Where a foreign affiliate carries on its active business, designated treaty countries, and deemed foreign oil and
# gas taxes: Regulations 5906, 5907(11) to (11.2) and 5910

*Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in `statute/ITR-5906-5907-11-11.2-5910.txt`):

**5906(1)** A foreign affiliate's active business is carried on (a) in a country other than Canada only to the extent it
is carried on through a permanent establishment there, and (b) in Canada only to the extent its income from it is
subject to Part I tax. **(2)(a)** A permanent establishment is, where a tax treaty with the country gives the expression
a meaning, that meaning; otherwise a fixed place of business (an office, branch, mine, oil well, farm, timberland,
factory, workshop or warehouse) or, with none, its principal place of business. **(3)** It has a fixed place of business
(a) where an employee or agent has general authority to contract for it or a stock of its merchandise from which orders
are regularly filled, (b) for an insurer, in each country where it is registered or licensed, and (c) where it uses
substantial machinery or equipment; but not merely because of (d) an independent agent or a purchasing office, or (e) a
subsidiary there.

**5907(11)** A jurisdiction is a designated treaty country for a taxation year of an affiliate if a comprehensive tax
treaty or comprehensive tax information exchange agreement with it is in force and has effect for that year (its
territories outside the agreement excluded). **(11.1)** A treaty that has entered into force is treated as in force and
effective for every taxation year of the affiliate any day of which falls between its signing and the end of the last
taxation year for which it is effective. **(11.2)** An affiliate is not resident in a treaty country unless it is a
resident for the treaty, would be if it were a body corporate there, would be but for a pre-1995 provision excluding it,
or would be if the treaty were in force.

**5910** An affiliate carrying on a foreign oil and gas business in a taxing country is deemed to have paid income tax
there on its earnings from the business of the lesser of (a) (P − Q) × its earnings less the income or profits tax
otherwise paid on them, P being the 38% of 123(1)(a) and Q the 13% general rate reduction, and (b) its production tax
amount (126(7)).

Together these decide which of an affiliate's active business earnings are exempt earnings and which are taxable
earnings (5907(1), `SurplusAccounts`), and the tax that reduces them.

Treaty dates, residence for treaty purposes, where each permanent establishment is and what it does, the earnings and
taxes of each business, and the production tax amount are given. Products are rounded down to the cent.
-/

namespace Canteen.ITA.AffiliateBusinessLocation

open Canteen

/-! ## Designated treaty countries, 5907(11), (11.1) -/

inductive AgreementKind where
  | treaty
  | informationExchange
  deriving Repr, DecidableEq, Inhabited

structure Agreement where
  kind : AgreementKind
  signed : Date
  /-- Whether it has entered into force, and the first and last days of the periods for which it has effect. -/
  inForce : Bool
  effectiveFrom : Date
  effectiveTo : Option Date := none
  deriving Repr, DecidableEq, Inhabited

/-- (11), (11.1): whether the agreement makes the jurisdiction a designated treaty country for the affiliate's year. -/
def Agreement.designates (a : Agreement) (yearStart yearEnd : Date) : Bool :=
  let ends := match a.effectiveTo with | none => true | some e => yearStart.toDays ≤ e.toDays
  a.inForce && ends &&
    match a.kind with
    | .treaty => a.signed.toDays ≤ yearEnd.toDays
    | .informationExchange => a.effectiveFrom.toDays ≤ yearEnd.toDays

/-- (11.2): residence in a treaty country. -/
structure Residence where
  treatyResident : Bool := true
  /-- (b): would be if treated as a body corporate there. -/
  ifBodyCorporate : Bool := false
  /-- (c): would be but for an unamended provision of a pre-1995 treaty excluding it. -/
  pre1995Exclusion : Bool := false
  /-- (d): would be if the treaty were in force. -/
  ifInForce : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Residence.resident (r : Residence) : Bool :=
  r.treatyResident || r.ifBodyCorporate || r.pre1995Exclusion || r.ifInForce

/-! ## Permanent establishments, 5906(2), (3) -/

structure Place where
  country : String
  /-- (2)(a)(i): where a treaty with the country gives the expression a meaning, whether this place is one under it. -/
  treatyPE : Option Bool := none
  /-- (2)(a)(ii): an office, branch, mine, oil well, farm, timberland, factory, workshop or warehouse. -/
  fixedPlace : Bool := false
  /-- (3)(a): an employee or agent with general authority to contract, or a stock of merchandise filling orders. -/
  dependentAgent : Bool := false
  merchandiseStock : Bool := false
  /-- (3)(b): an insurer registered or licensed in the country. -/
  licensedInsurer : Bool := false
  /-- (3)(c): substantial machinery or equipment used there. -/
  substantialEquipment : Bool := false
  /-- (2)(a)(ii): with no fixed place of business anywhere, its principal place of business. -/
  principalPlace : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (2)(a), (3). An independent agent, a purchasing office or a subsidiary ((3)(d), (e)) are not flags: alone, they do
not make a fixed place of business. -/
def Place.permanentEstablishment (p : Place) : Bool :=
  match p.treatyPE with
  | some b => b
  | none => p.fixedPlace || p.dependentAgent || p.merchandiseStock || p.licensedInsurer || p.substantialEquipment ||
      p.principalPlace

/-! ## Classifying the earnings, 5906(1) -/

/-- The earnings (losses negative) of an active business attributable to one place, and the income or profits tax on
them. -/
structure Activity where
  place : Place
  /-- The place is in Canada; and the part of the income subject to Part I tax. -/
  canada : Bool := false
  subjectToPartI : Bool := false
  /-- The place is in a designated treaty country (and not in a territory outside its agreement). -/
  treatyCountry : Bool := false
  earnings : Int
  tax : Cents := 0
  /-- 5910: a foreign oil and gas business in a taxing country, and its production tax amount. -/
  oilAndGas : Bool := false
  productionTax : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- 5906(1): carried on in Canada or a designated treaty country. -/
def Activity.inTreatyCountry (a : Activity) : Bool :=
  if a.canada then a.subjectToPartI else a.treatyCountry && a.place.permanentEstablishment

/-- 5910(2): P − Q, in basis points. -/
def deemedRateBp : Nat := 3800 - 1300

/-- 5910(1): the tax deemed paid. -/
def Activity.deemedTax (a : Activity) : Cents :=
  if a.oilAndGas then min (deemedRateBp * a.earnings.toNat / 10000 - a.tax) a.productionTax else 0

def Activity.totalTax (a : Activity) : Cents := a.tax + a.deemedTax

structure Facts where
  residence : Residence
  /-- The agreement with its country of residence, if any, and the year. -/
  agreement : Option Agreement
  yearStart : Date
  yearEnd : Date
  activities : List Activity
  deriving Repr, DecidableEq, Inhabited

/-- 5907(1) "exempt earnings": resident (11.2) in a designated treaty country (11). -/
def Facts.residentInTreatyCountry (f : Facts) : Bool :=
  f.residence.resident && match f.agreement with
    | none => false
    | some a => a.designates f.yearStart f.yearEnd

/-- The surplus year's active business earnings and taxes. -/
def Facts.toYear (f : Facts) : SurplusAccounts.Year :=
  let inT := f.activities.filter (·.inTreatyCountry)
  let outT := f.activities.filter (fun a => !a.inTreatyCountry)
  let r := f.residentInTreatyCountry
  let exemptTax := if r then (inT.map (·.totalTax)).sum else 0
  let allTax := (f.activities.map (·.totalTax)).sum
  { residentInTreatyCountry := r
    activeInTreatyCountries := (inT.map (·.earnings)).sum
    activeElsewhere := (outT.map (·.earnings)).sum
    exemptTax := exemptTax
    taxableTax := allTax - exemptTax }

/-! ## Truths -/

theorem deemed_le_production (a : Activity) : a.deemedTax ≤ a.productionTax := by
  unfold Activity.deemedTax; split
  · exact Nat.min_le_right _ _
  · exact Nat.zero_le _

theorem no_pe_abroad (a : Activity) (hc : a.canada = false) (hp : a.place.permanentEstablishment = false) :
    a.inTreatyCountry = false := by
  simp [Activity.inTreatyCountry, hc, hp]

theorem subsidiary_alone (c : String) : ({ country := c } : Place).permanentEstablishment = false := rfl

theorem no_agreement (f : Facts) (h : f.agreement = none) : f.residentInTreatyCountry = false := by
  simp [Facts.residentInTreatyCountry, h]

def explain (f : Facts) : Finding :=
  let y := f.toYear
  ⟨f.residentInTreatyCountry,
    [⟨s!"Active business earnings of {y.activeInTreatyCountries / 100} in Canada or designated treaty countries and " ++
      s!"{y.activeElsewhere / 100} elsewhere; resident in a designated treaty country: {f.residentInTreatyCountry}.",
      "ITR 5906; 5907(11) to (11.2); 5910"⟩], []⟩

end Canteen.ITA.AffiliateBusinessLocation
