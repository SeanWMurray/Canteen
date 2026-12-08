import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Part XIII on timber royalties, patronage dividends and restrictive covenant amounts: 212(1)(e), (g), (i)

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-212-1-e-g-i.txt`):

**212(1)** A non-resident pays 25% on what a resident pays or credits to it as (e) a timber royalty for a timber
resource property or timber limit in Canada, which includes consideration for a right to cut or take timber to the
extent it depends on, or is computed by reference to, the timber cut or taken; (g) a patronage dividend: a payment
under an allocation in proportion to patronage (section 135), or an amount 135(7) would include if it were resident;
or (i) an amount 56(1)(m) or 56.4(2) would include in its income if it were resident (a restrictive covenant amount),
except an amount 214(15) deems interest.

A treaty may reduce the rate (given as a percentage). Whether consideration depends on timber cut, whether a payment is
an allocation in proportion to patronage, and whether 214(15) deems an amount interest, are given. A timber royalty
also allows the 216(1) election (`RentalElection`, `CorporateRentalElection`); 56.4 is in `RestrictiveCovenants`, and
the other 212(1) payments are in `Withholding` and `RoyaltyWithholding`.
-/

namespace Canteen.ITA.OtherBusinessWithholding

open Canteen

inductive Payment
  /-- (e): consideration for timber rights, and whether it depends on the timber cut or taken. -/
  | timber (amount : Cents) (dependsOnCut : Bool)
  /-- (g): a patronage dividend or a 135(7) amount. -/
  | patronage (amount : Cents)
  /-- (i): a 56(1)(m) or 56.4(2) amount, and whether 214(15) deems it interest. -/
  | covenant (amount : Cents) (deemedInterest : Bool)
  deriving Repr, DecidableEq, Inhabited

def Payment.amount : Payment → Cents
  | .timber a _ => a
  | .patronage a => a
  | .covenant a _ => a

/-- Whether 212(1)(e), (g) or (i) reaches the payment. -/
def Payment.taxable : Payment → Bool
  | .timber _ d => d
  | .patronage _ => true
  | .covenant _ i => !i

/-- 212(1): 25%, or a lower treaty rate, rounded down to the cent. -/
def Payment.tax (p : Payment) (rate : Nat := 25) : Cents := if p.taxable then p.amount * min 25 rate / 100 else 0

def explain (p : Payment) (rate : Nat := 25) : Finding :=
  let c := formatCents
  ⟨p.tax rate > 0, [
    match p with
    | .timber a d => if d then ⟨s!"A timber royalty of {c a}, computed by the timber cut: {c (p.tax rate)}.",
        "ITA 212(1)(e)"⟩
      else ⟨s!"Consideration of {c a} for timber rights that does not depend on the timber cut: not a timber royalty.",
        "ITA 212(1)(e)"⟩
    | .patronage a => ⟨s!"A patronage dividend of {c a}: {c (p.tax rate)}.", "ITA 212(1)(g)"⟩
    | .covenant a i => if i then ⟨s!"{c a} deemed interest by 214(15): left to 212(1)(b).", "ITA 212(1)(i)"⟩
      else ⟨s!"A restrictive covenant amount of {c a}: {c (p.tax rate)}.", "ITA 212(1)(i)"⟩], []⟩

/-! ## Truths -/

theorem tax_le (p : Payment) (r : Nat) : p.tax r ≤ p.amount * 25 / 100 := by
  unfold Payment.tax; split
  · exact Nat.div_le_div_right (Nat.mul_le_mul_left _ (Nat.min_le_left _ _))
  · exact Nat.zero_le _

/-- A lump sum for timber rights, not computed by the timber cut, is not a timber royalty. -/
theorem lump_sum_timber (a : Cents) (r : Nat) : (Payment.timber a false).tax r = 0 := by
  simp [Payment.tax, Payment.taxable]

/-- 214(15) interest is not taxed again under (i). -/
theorem deemed_interest (a : Cents) (r : Nat) : (Payment.covenant a true).tax r = 0 := by
  simp [Payment.tax, Payment.taxable]

end Canteen.ITA.OtherBusinessWithholding
