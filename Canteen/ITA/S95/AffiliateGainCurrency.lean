import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Paragraphs 95(2)(f), (f.1), (f.12) to (f.15) and (i): computing a foreign affiliate's gains, and in what currency

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-95-2-f-i.txt`):

**95(2)(f)** A foreign affiliate's capital gains and losses, and its income from property and from non-active
businesses, are computed as if it were resident in Canada; **(f.1)** without what accrued before any specified person
held the property or carried on the business (who is a specified person or partnership is decided in
`SpecifiedPersons`).

**(f.12)** Its gains on excluded property, and its active business income, are computed in its *calculating currency*
(normally its functional currency); **(f.13)** for foreign accrual property income, a gain on excluded property is then
converted to Canadian dollars at the rate on the day of the disposition. **(f.14)** Everything else (gains on property
that is not excluded, property income) is computed in Canadian dollars: costs at the rate when incurred, proceeds at
the rate when received, so currency movements on the cost are part of the gain. **(f.15)** Gains and losses on debts
described in (i), and their hedges, are measured against the calculating currency.

**(i)** The affiliate's gain or loss on settling a debt whose proceeds were used (all or substantially all) to buy excluded
property or in an active business, a refinancing of such a debt, or a hedge of either, is a gain or loss on excluded
property: not foreign accrual property income.

Amounts are in cents of the currency named; exchange rates are Canadian cents per unit times one million. Conversions
are rounded toward zero.
-/

namespace Canteen.ITA.AffiliateGainCurrency

inductive Currency where
  | calculating
  | canadian
  deriving Repr, DecidableEq, Inhabited

/-- What is being computed. -/
inductive Item where
  /-- A capital gain or loss on excluded property. -/
  | excludedGain
  /-- Income or loss from an active business, or included in it by 95(2)(a). -/
  | activeBusiness
  /-- A gain or loss on a debt described in (i), or its hedge. -/
  | qualifyingDebt
  /-- Anything else: gains on other property, property income, non-active business income. -/
  | other
  deriving Repr, DecidableEq, Inhabited

/-- (f.12), (f.14), (f.15): the currency an item is computed in. -/
def Item.currency : Item → Currency
  | .excludedGain => .calculating
  | .activeBusiness => .calculating
  | .qualifyingDebt => .calculating
  | .other => .canadian

/-- Converting an amount at a rate (Canadian cents per unit, times one million). -/
def convert (amount : Int) (rate : Nat) : Int := amount * rate / 1000000

/-- (f.14): a gain computed in Canadian dollars: the proceeds at the rate when disposed of, less the cost at the rate when
acquired. -/
def canadianGain (proceeds cost : Int) (rateAtDisposition rateAtAcquisition : Nat) : Int :=
  convert proceeds rateAtDisposition - convert cost rateAtAcquisition

/-- (f.12), (f.13): a gain computed in the calculating currency, converted at the rate on the day of disposition. -/
def calculatingGain (proceeds cost : Int) (rateAtDisposition : Nat) : Int := convert (proceeds - cost) rateAtDisposition

/-- (f.1): the part of a gain that accrued while a specified person held it: the gain less what had accrued (value over
cost) when the first specified person acquired it. -/
def specifiedAccrual (gain valueOverCostThen : Int) : Int :=
  if gain ≤ 0 then gain else gain - min gain (max 0 valueOverCostThen)

/-- (i): a debt (or a refinancing or hedge of one) whose proceeds were used, all or substantially all (90%), to buy
excluded property or in an active business. -/
def qualifyingDebt (useBp : Nat) (refinancing hedge : Bool) : Bool := decide (9000 ≤ useBp) || refinancing || hedge

/-- (i): a gain on settling the debt is foreign accrual property income only if the debt does not qualify. -/
def fapiFromDebt (gain : Int) (useBp : Nat) (refinancing hedge : Bool) : Int :=
  if qualifyingDebt useBp refinancing hedge then 0 else gain

def explain (item : Item) : Finding :=
  ⟨item.currency == .calculating, [⟨match item.currency with
      | .calculating => "Computed in the calculating currency."
      | .canadian => "Computed in Canadian dollars.", "ITA 95(2)(f.12)-(f.15)"⟩], []⟩

/-! ## Truths -/

/-- At a rate of one, the two measures agree. -/
theorem same_rate (p c : Int) : calculatingGain p c 1000000 = canadianGain p c 1000000 1000000 := by
  simp [calculatingGain, canadianGain, convert]

/-- (f.14): property bought for 100 units at 70 cents and sold for 100 units at 80 cents: a $10 Canadian gain, and none
in the calculating currency. -/
theorem currency_gain : canadianGain 10000 10000 800000 700000 = 1000 ∧ calculatingGain 10000 10000 800000 = 0 := by
  decide

/-- (f.1): never more than the gain. -/
theorem accrual_le (g v : Int) : specifiedAccrual g v ≤ g := by
  unfold specifiedAccrual; split
  · exact Int.le_refl _
  · have := Int.le_min.mpr ⟨Int.le_refl 0, Int.le_max_left 0 v⟩
    omega

/-- (i): a debt used wholly in an active business gives no foreign accrual property income. -/
theorem active_debt (g : Int) (r h : Bool) : fapiFromDebt g 10000 r h = 0 := by
  simp [fapiFromDebt, qualifyingDebt]

end Canteen.ITA.AffiliateGainCurrency
