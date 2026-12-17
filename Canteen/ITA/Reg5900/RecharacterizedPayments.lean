import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S95.AffiliateIncomeCharacter

/-!
# Recharacterized payments between affiliates, 95(2)(d.1) dispositions, and converting gains into the calculating
# currency: Regulations 5907(2.7), (5.01) and (9.1)

*Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in `statute/ITR-5907-2.7-5.01-9.1.txt`):

**5907(2.7)** Despite the rest of Part LIX, where an amount (the inclusion amount) is included in a foreign affiliate's
income from an active business under 95(2)(a)(i) or (ii) of the Act in respect of a particular amount paid or payable,
(a) if 95(2)(a)(ii)(D) applies, by the second affiliate referred to there: the particular amount is deducted in
computing the second affiliate's income or loss from an active business carried on in its country of residence for
its earliest year in which it was paid or payable, the second affiliate is deemed to have carried on an active business
there in that year, and it is deducted for no other year or source; and (b) otherwise, by the other affiliate (or its
partnership): unless already deducted under 5907(2)(j), it is deducted in computing the payer's earnings or loss from
the active business for its earliest year in which it was paid or payable, and for no other year.

**5907(5.01)** For 5907(6), a capital gain or loss (or taxable capital gain or allowable capital loss) under 5907(5),
or a capital loss in the "hybrid surplus" definition, that must be computed in Canadian currency is converted into the
affiliate's calculating currency at the exchange rate on the date of disposition.

**5907(9.1)** Despite the rest of Part LIX, an affiliate's active business earnings or loss from a disposition to which
95(2)(d.1) applies are determined under that paragraph, and so is the cost of property it acquired in such a
transaction.

The years an amount was paid and became payable, the 95(2)(d.1) amounts and the exchange rate (in millionths) are
given. Amounts are rounded down to the cent.
-/

namespace Canteen.ITA.RecharacterizedPayments

open Canteen Canteen.ITA

/-- A payment between affiliates whose receipt is recharacterized as active business income. -/
structure Payment where
  amount : Cents
  /-- The payer's taxation years in which it became payable and in which it was paid. -/
  payableYear : Nat
  paidYear : Nat
  /-- (a): 95(2)(a)(ii)(D) applies (a second affiliate paying on money borrowed to buy the first's shares). -/
  clauseD : Bool := false
  /-- (b): already deducted under 5907(2)(j) in computing the payer's earnings. -/
  deducted2j : Bool := false
  deriving Repr, DecidableEq

/-- The payer's earliest year in which the amount was paid or payable. -/
def Payment.earliest (p : Payment) : Nat := min p.payableYear p.paidYear

/-- (2.7)(a)(i), (b)(i), (ii): the deduction in the payer's year `y`. -/
def Payment.deductionIn (p : Payment) (y : Nat) : Cents :=
  if y = p.earliest && (p.clauseD || !p.deducted2j) then p.amount else 0

/-- (2.7)(a)(ii): under clause (D), the payer is deemed to carry on an active business in its country in that year. -/
def Payment.deemedActive (p : Payment) (y : Nat) : Bool := p.clauseD && y == p.earliest

/-- The total deducted over the given years. -/
def Payment.totalOver (p : Payment) (ys : List Nat) : Cents := (ys.map p.deductionIn).sum

/-- The recipient's side: the active part of its income from property (95(2)(a)), for the inclusion amount. -/
def inclusion (i : AffiliateIncomeCharacter.Item) : Cents := i.active

/-- (5.01): a Canadian-currency gain or loss in the calculating currency, at the rate (calculating-currency
millionths per dollar) on the date of disposition. -/
def convert (cad : Cents) (rateMillionths : Nat) : Cents := cad * rateMillionths / 1000000

/-- (9.1): the earnings or loss from a disposition, and the cost of property acquired: under 95(2)(d.1) where it
applies, otherwise as Part LIX would compute them. -/
def underD1 (d1Applies : Bool) (byD1 otherwise : Cents) : Cents := if d1Applies then byD1 else otherwise

def explain (p : Payment) : Finding :=
  let c := formatCents
  ⟨decide (p.deductionIn p.earliest > 0), [
    ⟨s!"{c (p.deductionIn p.earliest)} deducted by the payer in its year {p.earliest}, and in no other year.",
      "ITR 5907(2.7)"⟩], []⟩

/-! ## Truths -/

/-- The amount is deducted in no year but the earliest. -/
theorem only_earliest (p : Payment) (y : Nat) (h : y ≠ p.earliest) : p.deductionIn y = 0 := by
  simp [Payment.deductionIn, h]

/-- Never deducted before it is paid or payable. -/
theorem not_early (p : Payment) (y : Nat) (h : y < p.payableYear) (h2 : y < p.paidYear) : p.deductionIn y = 0 := by
  apply only_earliest
  intro e; unfold Payment.earliest at e; omega

/-- An amount already deducted under 5907(2)(j) is not deducted again (outside clause (D)). -/
theorem no_double (p : Payment) (y : Nat) (h : p.deducted2j = true) (hd : p.clauseD = false) : p.deductionIn y = 0 := by
  simp [Payment.deductionIn, h, hd]

/-- Over years including the earliest once, exactly the amount is deducted. -/
theorem once (p : Payment) (h : p.deducted2j = false) :
    p.totalOver [p.earliest] = p.amount := by
  simp [Payment.totalOver, Payment.deductionIn, h]

/-- Converting at par changes nothing. -/
theorem par (c : Cents) : convert c 1000000 = c := by simp [convert]

/-- `explain` concludes whether a deduction is made. -/
theorem explain_sound (p : Payment) : (explain p).conclusion = decide (p.deductionIn p.earliest > 0) := rfl

end Canteen.ITA.RecharacterizedPayments
