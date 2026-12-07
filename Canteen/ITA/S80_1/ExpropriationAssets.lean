import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Expropriation assets: foreign government bonds received for a business or affiliate taken abroad: 80.1

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-80.1.txt`):

**80.1(1)** A resident that receives bonds or similar obligations of a foreign government (or guaranteed by it) as
compensation for shares of a foreign affiliate carrying on business there, or for substantially all its business
property there, taken by the issuer under that country's law (or sold under compulsion or threat) may elect for all of
them: each asset's principal amount, or a lower designated amount, is its cost and the amount received for the foreign
property, but the designations may not bring the proceeds below the property's cost amount. **(2)** On a further
election for all interest on the assets from an issuer: the ACB is increased by the lesser of the foreign tax on each
interest amount and that tax times the ACB over the interest net of the tax, and reduced by interest and principal
received; on each interest receipt the taxpayer deducts the lesser of the interest and that increase plus the greater of
the ACB and the adjusted principal amount; a capital receipt above that greater amount is income; principal receipts are
not partial dispositions; and the tax added to cost is not non-business-income tax. **(3)** Interest received with a
capital amount comes first. **(4)** Assets the taxpayer receives from a foreign affiliate (that could itself have
elected) as a dividend in kind or a 15(1) benefit: on election, the principal (or designated lower) amount is their cost
and the dividend; a benefit may be designated a dividend on a class; the dividend net of 91 and 113 deductions is
deductible, reducing the ACB of that class's shares per share; and later capital losses on the affiliate's shares are
nil; (2) may apply. **(5)** Assets received in settlement of a debt the affiliate owed: the debt's proceeds are the
cost; any excess over the debt may be a dividend; gains and losses on the debt are nil. **(6)** Assets received on the
affiliate's wind-up or a share redemption may be treated under (1) or (2) as consideration for its shares. **(7), (8)**
The *adjusted principal amount* is the principal plus the tax additions less interest and principal received, in the
asset's currency. **(9)** Assets issued at once or for the same property may be elected to be one.

Amounts are given; the interest rules run receipt by receipt.
-/

namespace Canteen.ITA.ExpropriationAssets

open Canteen

/-! ## The cost election, 80.1(1), (9) -/

structure Asset where
  principal : Cents
  /-- (1)(d): an amount designated below the principal. -/
  designated : Option Cents := none
  deriving Repr, DecidableEq, Inhabited

/-- (1)(c), (d): the asset's cost (a designation is effective only below the principal). -/
def Asset.cost (a : Asset) : Cents :=
  match a.designated with
  | some d => min d a.principal
  | none => a.principal

/-- (1)(f): the proceeds for the foreign property taken or sold. -/
def proceeds (assets : List Asset) : Cents := (assets.map (·.cost)).sum

/-- (1), closing words: the designations may not bring the proceeds below the property's cost amount. -/
def validDesignations (assets : List Asset) (costAmount : Cents) : Bool := decide (costAmount ≤ proceeds assets)

/-- (9): assets elected to be one. -/
def consolidate (assets : List Asset) : Asset :=
  ⟨(assets.map (·.principal)).sum, some (proceeds assets)⟩

/-! ## The interest election, 80.1(2), (3), (7) -/

/-- An asset's running position: its ACB and adjusted principal amount. -/
structure Position where
  acb : Cents
  adjustedPrincipal : Cents
  deriving Repr, DecidableEq, Inhabited

/-- A receipt at one time: interest, the foreign income tax on it, and a capital amount (proceeds or principal). -/
structure Receipt where
  interest : Cents := 0
  foreignTax : Cents := 0
  capital : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (2)(b)(i), (ii): the ACB addition for an interest amount: the lesser of the tax and the tax times the ACB over the
interest net of the tax (the whole tax where nothing is left net of it). -/
def taxAddition (acb interest tax : Cents) : Cents :=
  if interest ≤ tax then tax else min tax (tax * acb / (interest - tax))

/-- (2)(a)(i), (ii): the deduction for an interest amount. -/
def interestDeduction (p : Position) (interest tax : Cents) : Cents :=
  min interest (taxAddition p.acb interest tax + max p.acb p.adjustedPrincipal)

/-- The position after interest: the addition in and the interest out, (2)(b), (7). -/
def Position.afterInterest (p : Position) (interest tax : Cents) : Position :=
  let add := taxAddition p.acb interest tax
  ⟨p.acb + add - interest, p.adjustedPrincipal + add - interest⟩

/-- (2)(a)(iii), (iv): the income on a capital amount: its excess over the greater of the ACB and the adjusted
principal amount. -/
def capitalIncome (p : Position) (capital : Cents) : Cents := capital - max p.acb p.adjustedPrincipal

/-- (2)(b)(iv), (c): the position after a capital amount (no partial disposition). -/
def Position.afterCapital (p : Position) (capital : Cents) : Position :=
  ⟨p.acb - capital, p.adjustedPrincipal - capital⟩

/-- One receipt, interest first, (3): the deduction, the income inclusion, and the new position. -/
def Position.receive (p : Position) (r : Receipt) : Cents × Cents × Position :=
  let d := interestDeduction p r.interest r.foreignTax
  let q := p.afterInterest r.interest r.foreignTax
  (d, capitalIncome q r.capital, q.afterCapital r.capital)

/-- A sequence of receipts: the total deductions, the total inclusions, and the final position. -/
def Position.run : Position → List Receipt → Cents × Cents × Position
  | p, [] => (0, 0, p)
  | p, r :: rs =>
    let (d, i, q) := p.receive r
    let (d', i', q') := q.run rs
    (d + d', i + i', q')

/-- (2)(d): the foreign tax that is non-business-income tax for 126: the part not added to the ACB. -/
def creditableTax (acb interest tax : Cents) : Cents := tax - taxAddition acb interest tax

/-! ## Assets from a foreign affiliate, 80.1(4) to (6) -/

/-- (4)(c): the deduction: the dividend in excess of the 91 and 113 deductions for it. -/
def affiliateDeduction (dividend deducted91and113 : Cents) : Cents := dividend - deducted91and113

/-- (4)(d): the reduction of the ACB of each share of the class. -/
def perShareReduction (deduction : Cents) (shares : Nat) : Cents := if shares = 0 then 0 else deduction / shares

/-- (4)(e), (5)(b)(ii), (c): the later capital loss on the affiliate's shares, or the gain or loss on a settled debt:
nil. -/
def nilAfterElection (elected : Bool) (amount : Cents) : Cents := if elected then 0 else amount

/-- (5)(b)(i): the dividend on a settlement: the assets' cost over the debt settled, if a class is designated. -/
def settlementDividend (classDesignated : Bool) (cost debt : Cents) : Cents :=
  if classDesignated then cost - debt else 0

theorem addition_le_tax (acb i t : Cents) : taxAddition acb i t ≤ t := by
  unfold taxAddition; split
  · exact Nat.le_refl t
  · exact Nat.min_le_left _ _

theorem deduction_le (p : Position) (i t : Cents) : interestDeduction p i t ≤ i := Nat.min_le_left _ _

theorem cost_le (a : Asset) : a.cost ≤ a.principal := by
  unfold Asset.cost; split
  · exact Nat.min_le_right _ _
  · exact Nat.le_refl _

def explain (assets : List Asset) (costAmount : Cents) : Finding :=
  ⟨validDesignations assets costAmount,
    [⟨s!"The proceeds for the foreign property are {formatCents (proceeds assets)}.", "ITA 80.1(1)"⟩], []⟩

end Canteen.ITA.ExpropriationAssets
