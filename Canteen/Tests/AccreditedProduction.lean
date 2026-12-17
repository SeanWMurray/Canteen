import Canteen.ITA.S125_5.AccreditedProduction

/-!
# Tests: accredited productions (Regulation 9300)

Constructed examples.
-/

namespace Canteen.Tests.AccreditedProduction

open Canteen Canteen.ITA Canteen.ITA.AccreditedProduction

-- A feature film: filming begins 15 March 2025; $900,000 before filming, $400,000 on 15 March 2027 (the last day of
-- the 24 months) and $500,000 on 16 March 2027 (outside): $1,300,000 in the period, more than $1,000,000.
def feature : Production :=
  { filmingBegan := ⟨2025, 3, 15⟩,
    expenditures := [⟨90000000, ⟨2025, 1, 10⟩⟩, ⟨40000000, ⟨2027, 3, 15⟩⟩, ⟨50000000, ⟨2027, 3, 16⟩⟩] }
example : feature.windowEnd = ⟨2027, 3, 15⟩ := by decide
example : feature.spent = 130000000 := by decide
example : feature.accredited = true := by decide
-- The same film with only $1,000,000 in the period: exactly $1,000,000 is not more than $1,000,000.
def atMillion : Production :=
  { feature with expenditures := [⟨100000000, ⟨2025, 6, 1⟩⟩, ⟨50000000, ⟨2027, 3, 16⟩⟩] }
example : atMillion.accredited = false := by decide
-- A film with 2020 labour: 36 months, so the $500,000 a day past 24 months counts.
def covid (labour : Cents) : Production :=
  { feature with filmingBegan := ⟨2020, 3, 15⟩, labour2020or2021 := labour,
                 expenditures := [⟨60000000, ⟨2020, 4, 1⟩⟩, ⟨50000000, ⟨2022, 3, 16⟩⟩] }
example : (covid 1000000).accredited = true := by decide
example : (covid 0).accredited = false := by decide

-- Episodes: a 22-minute episode of a 10-episode series at $150,000 is above its $100,000 floor; a 44-minute episode at
-- $150,000 is below its $200,000 floor; a 44-minute pilot at $250,000 qualifies.
def episode (m n : Nat) (amt : Cents) : Production :=
  { format := .episode m n, filmingBegan := ⟨2025, 9, 1⟩, expenditures := [⟨amt, ⟨2025, 10, 1⟩⟩] }
example : (episode 22 10 15000000).accredited = true := by decide
example : (episode 44 10 15000000).accredited = false := by decide
example : (episode 30 10 15000000).accredited = false := by decide
example : (episode 22 1 15000000).accredited = false := by decide
example : ({ episode 44 1 25000000 with format := .pilot 44 } : Production).accredited = true := by decide

-- Excluded genres: a reality series and a corporate training film spending $5,000,000 are not accredited.
example : ({ feature with genre := .reality } : Production).accredited = false := by decide
example : ({ feature with genre := .corporate } : Production).accredited = false := by decide
example : ({ feature with genre := .documentary } : Production).accredited = true := by decide

-- The credit: $2,000,000 of qualified Canadian labour gives $320,000 (16%) for the feature, nothing for a talk show.
def services : FilmCredits.Services := { canadianLabour := 200000000 }
example : credit feature services = 32000000 := by decide
example : credit { feature with genre := .talkShow } services = 0 := by decide

#guard (explain feature).conclusion
#guard !(explain { feature with genre := .news }).conclusion

end Canteen.Tests.AccreditedProduction
