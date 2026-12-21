import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# RRSPs: registration, the plan trust's tax, and amended plans (146(2) to (4), (10.1), (12) to (15))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-146-registration.txt`):

**146(2)** The Minister registers a retirement savings plan only if (a) before maturity it pays only refunds of premiums
and amounts to the annuitant; (b) after maturity only retirement income, commutations and required commutations; (b.1)
retirement income is paid in equal annual or more frequent payments; (b.2) payments after the first annuitant's death do
not exceed those before; (b.3) no premium is paid after maturity; (b.4) it matures by the end of the year the annuitant
turns 71; (c) retirement income cannot be assigned; (c.1) it permits payments to reduce Part X.1 tax; (c.2) it commutes
annuities that would go to someone other than an annuitant; (c.3) a depositary has no right of offset and the property
cannot be pledged; and (d) the regulations are met. **(3)** It may still provide for dividends, reductions on a spouse's
death or for OAS, variable, interest-linked, CPI-indexed or up to 4% indexed annuities, amounts on death, and an
adjoined contract. **(4)** The plan trust pays no Part I tax, except on all its taxable income if it has borrowed (other
than for a business) and not repaid, on business income not from qualified investments, and on all its income for years
after the year following the last annuitant's death. **(10.1)** It also pays tax on income and full gains from
non-qualified investments. **(12)** If a registered plan is amended or replaced so that it no longer qualifies, it is
deregistered and the annuitant includes the fair market value of its property; **(13)** releasing rights in exchange, or
a loan on the security of a right under the plan, is a substituted plan. **(14)** A premium paid in a year to a plan
registered at the end of the year is an RRSP premium. **(15)** A prescribed part of benefits from a plan not registered
at the end of the year it was entered into is not an RRSP benefit.

The plan's terms, the trust's borrowing, businesses and investments, and values are given.
-/

namespace Canteen.ITA.RrspRegistration

open Canteen

structure Terms where
  preMaturityPaymentsLimited : Bool
  postMaturityPaymentsLimited : Bool
  equalPeriodicPayments : Bool
  noIncreaseAfterDeath : Bool
  noPremiumsAfterMaturity : Bool
  maturityAge : Nat
  nonAssignable : Bool
  permitsPartX1Refunds : Bool
  commutesForOthers : Bool
  noOffsetOrPledge : Bool
  meetsRegulations : Bool
  /-- (3)(b)(iv)(B): the fixed annual indexing rate of an annuity, in basis points, if any. -/
  indexingBp : Nat := 0
  deriving Repr, DecidableEq

def conditions (t : Terms) : List (Bool × String) :=
  [(t.preMaturityPaymentsLimited, "ITA 146(2)(a)"),
   (t.postMaturityPaymentsLimited, "ITA 146(2)(b)"),
   (t.equalPeriodicPayments, "ITA 146(2)(b.1)"),
   (t.noIncreaseAfterDeath, "ITA 146(2)(b.2)"),
   (t.noPremiumsAfterMaturity, "ITA 146(2)(b.3)"),
   (decide (t.maturityAge ≤ 71), "ITA 146(2)(b.4)"),
   (t.nonAssignable, "ITA 146(2)(c)"),
   (t.permitsPartX1Refunds, "ITA 146(2)(c.1)"),
   (t.commutesForOthers, "ITA 146(2)(c.2)"),
   (t.noOffsetOrPledge, "ITA 146(2)(c.3)"),
   (t.meetsRegulations, "ITA 146(2)(d)"),
   (decide (t.indexingBp ≤ 400), "ITA 146(3)(b)(iv)(B)")]

def registrable (t : Terms) : Bool := (conditions t).all Prod.fst

/-- The plan trust's year. -/
structure TrustYear where
  taxableIncome : Cents
  /-- Borrowed (other than for a business) in the year, or earlier and not repaid. -/
  borrowed : Bool
  /-- Taxable income from businesses alone, and the part of it from qualified investments. -/
  businessIncome : Cents
  businessFromQualified : Cents
  /-- Years since the year the last annuitant died, if they have. -/
  yearsAfterDeath : Option Nat
  /-- Income and gains (in full) from non-qualified investments. -/
  nonQualifiedIncome : Cents
  deriving Repr, DecidableEq

/-- (4), (10.1): the trust's taxable amount. -/
def trustTaxable (y : TrustYear) : Cents :=
  let afterDeath := match y.yearsAfterDeath with
    | some n => decide (2 ≤ n)
    | none => false
  if y.borrowed || afterDeath then y.taxableIncome
  else (y.businessIncome - y.businessFromQualified) + y.nonQualifiedIncome

/-- (12), (13): the annuitant's inclusion when the plan is amended or a new plan is substituted for it. Under (13) a
loan on the security of a right under the plan is a substituted plan; its terms, including any pledge, are given. -/
def amendmentInclusion (amended : Terms) (fmv : Cents) : Cents :=
  if registrable amended then 0 else fmv

/-- (14): a premium is an RRSP premium if the plan is registered at the end of the year it is paid. -/
def rrspPremium (registeredAtYearEnd : Bool) (amount : Cents) : Cents := if registeredAtYearEnd then amount else 0

def explain (t : Terms) : Finding :=
  ⟨registrable t,
    (conditions t).map (fun c => ⟨if c.1 then "The plan meets this condition." else "The plan fails this condition.",
      c.2⟩),
    ["the plan's terms"]⟩

/-! ## Truths -/

/-- A registrable plan matures by 71. -/
theorem matures_by_71 (t : Terms) (h : registrable t = true) : t.maturityAge ≤ 71 := by
  simp [registrable, conditions] at h
  exact h.2.2.2.2.2.1

/-- A trust that has borrowed pays tax on all its taxable income. -/
theorem borrowed_all (y : TrustYear) (h : y.borrowed = true) : trustTaxable y = y.taxableIncome := by
  simp [trustTaxable, h]

/-- A substituted plan whose property is pledged (failing (2)(c.3)) puts the full value in income. -/
theorem pledge_included (t : Terms) (v : Cents) (h : t.noOffsetOrPledge = false) : amendmentInclusion t v = v := by
  simp [amendmentInclusion, registrable, conditions, h]

/-- `explain` concludes registrable exactly when the plan is. -/
theorem explain_sound (t : Terms) : (explain t).conclusion = registrable t := rfl

end Canteen.ITA.RrspRegistration
