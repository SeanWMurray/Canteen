import Canteen.Core.Answer
import Canteen.ITA.S191.PreferredShareTax

/-!
# Sections 191 and 191.3: excluded dividends, substantial interest, and transferring Part VI.1 liability

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-191-191.3.txt`):

**191(1)** An *excluded dividend* is one (a) to a shareholder with a substantial interest in the payer, (b) paid by a
financial intermediary corporation or a private holding corporation, (c) paid by a corporation that would be a financial
intermediary corporation but for its corporate shareholders (except to those controlling shareholders), (d) paid by a
mortgage investment corporation, or (e) that is a capital gains dividend.

**(2)** A shareholder has a *substantial interest* in a taxable Canadian corporation if (a) it is related to the
corporation (otherwise than by a 251(5)(b) right), or (b) it owns shares with (i) 25% or more of the votes and (ii) 25%
or more of the value of all shares, and either (iii) 25% or more of the value of the shares other than taxable
preferred shares (read without (b)(iv) of that definition), or (iv) 25% or more of the value of each class; counting
shares owned by persons related to it. **(3)** It does not if (a) the principal purpose of acquiring the interest is
to avoid Part I, IV.1 or VI.1, (b) for dividends on a share acquired for that purpose from someone without one, (c) it
is a financial intermediary corporation not related to the corporation, (d) it is a partnership or trust (other than
one of related members or beneficiaries, or with one beneficiary), or (e) the share is deemed a taxable preferred share
by (g) of that definition.

**(4)** A share issued, or whose terms or agreement are changed, specifying an amount for which it is to be redeemed,
acquired or cancelled no greater than the fair market value of the consideration for it (on issue) or of the share
immediately before (on a change): a dividend deemed by 84(2) or (3) on its redemption is (d) an excluded dividend, and
an excepted dividend for 187.2, unless the consideration included (or the share was) a taxable preferred share; and (e)
not denied the 112(1) or (2) deduction by 112(2.1), unless the consideration included (or the share was) a term
preferred share, or it was for raising capital. **(5)** Not to the extent the amount paid on the redemption, with
paid-up capital reductions since, exceeds the specified amount. **(6)** A dividend to a partnership is deemed paid to
each member in its specified proportion.

**191.3(1)** A taxable Canadian corporation related to the transferor throughout both years may agree to pay part of
the transferor's Part VI.1 tax: (c) the transferor deducts it, (d) the transferee adds it, and (e) both are liable.
**(1.1)** Property given for the agreement is disposed of and acquired at fair market value, with no other inclusion,
deduction or benefit.

Relatedness, the class and type of each share, and the main-purpose tests are facts or judgment calls; 191(1)(c) and the
financial intermediary and private holding corporation definitions are given; 191.3(2), (4) and (6) are in
`LiabilityTransfer`.
-/

namespace Canteen.ITA.ExcludedDividends

open Canteen Canteen.ITA

structure Share where
  holder : Nat
  cls : Nat
  value : Cents
  votes : Nat := 0
  /-- A taxable preferred share if the 248(1) definition were read without (b)(iv) (and issued after June 18, 1987,
  not grandfathered). -/
  preferredLike : Bool := false
  deriving Repr

structure Holder where
  id : Nat
  /-- (2): the persons related to the holder (otherwise than by a 251(5)(b) right), whose shares it is deemed to own. -/
  related : List Nat := []
  /-- (2)(a): related to the corporation. -/
  relatedToCorporation : Bool := false
  /-- (3)(a), (b): the principal purpose of acquiring the interest, or the share, is to avoid Part I, IV.1 or VI.1. -/
  avoidance : Answer := .fact false
  /-- (3)(c): a financial intermediary corporation (191(1)(a) to (f)); (3)(c) only counts relatedness for it. -/
  intermediary : Bool := false
  /-- (3)(d): a partnership or trust not of related persons (nor a trust with one beneficiary). -/
  unrelatedEntity : Bool := false
  /-- (3)(e): the share is deemed a taxable preferred share by (g) of the definition. -/
  deemedPreferred : Bool := false
  deriving Repr

def valueOf (ss : List Share) : Cents := (ss.map (·.value)).sum
def votesOf (ss : List Share) : Nat := (ss.map (·.votes)).sum

/-- 25% or more. -/
def quarter (part whole : Nat) : Bool := 4 * part ≥ whole

/-- (2)(b): the 25% tests on the shares the holder owns or is deemed to own. -/
def ownershipTest (shares : List Share) (h : Holder) : Bool :=
  let owned := shares.filter fun s => s.holder == h.id || h.related.contains s.holder
  let common := shares.filter (!·.preferredLike)
  let classes := (shares.map (·.cls)).eraseDups
  quarter (votesOf owned) (votesOf shares) && quarter (valueOf owned) (valueOf shares) &&
    (quarter (valueOf (owned.filter (!·.preferredLike))) (valueOf common) ||
      classes.all fun c => quarter (valueOf (owned.filter (·.cls == c))) (valueOf (shares.filter (·.cls == c))))

/-- (2), (3): a substantial interest in a taxable Canadian corporation. -/
def substantialInterest (taxableCanadian : Bool) (shares : List Share) (h : Holder) : Bool :=
  taxableCanadian && !h.avoidance.value && !h.unrelatedEntity && !h.deemedPreferred &&
    (h.relatedToCorporation || (!h.intermediary && ownershipTest shares h))

structure Payer where
  taxableCanadian : Bool := true
  /-- (1)(b): a financial intermediary or private holding corporation. -/
  intermediaryOrHolding : Bool := false
  /-- (1)(c): would be a financial intermediary but for (h) or (i), and the dividend is not to its controlling
  corporations or their specified persons. -/
  paraC : Bool := false
  mic : Bool := false
  deriving Repr

/-- (1): an excluded dividend. `capitalGains`: a 131(1) capital gains dividend. -/
def excluded (p : Payer) (shares : List Share) (h : Holder) (capitalGains : Bool := false) : Bool :=
  substantialInterest p.taxableCanadian shares h || p.intermediaryOrHolding || p.paraC || p.mic || capitalGains

/-- 191(4) facts about a share redeemed, acquired or cancelled. -/
structure Specified where
  /-- The amount specified for the redemption, acquisition or cancellation. -/
  amount : Cents
  /-- The fair market value of the consideration (on issue) or of the share immediately before (on a change). -/
  valueThen : Cents
  /-- (d)(i), (ii): the consideration included, or the share then was, a taxable preferred share. -/
  taxablePreferred : Bool := false
  /-- (e): a term preferred share, or for raising capital. -/
  termOrCapital : Bool := false
  /-- (5): the amount paid on the redemption, and paid-up capital reductions since. -/
  paid : Cents
  pucReductions : Cents := 0
  deriving Repr

def Specified.qualifies (s : Specified) : Bool := s.amount ≤ s.valueThen

/-- (5): the part of the 84(2) or (3) dividend (4) can reach. -/
def Specified.covered (s : Specified) (dividend : Cents) : Cents :=
  if s.qualifies then dividend - min dividend ((s.paid + s.pucReductions) - s.amount) else 0

/-- (4)(d): the part that is an excluded dividend (and an excepted dividend for 187.2). -/
def Specified.excludedPart (s : Specified) (dividend : Cents) : Cents :=
  if s.taxablePreferred then 0 else s.covered dividend

/-- (4)(e): the part 112(2.1) does not deny. -/
def Specified.deductiblePart (s : Specified) (dividend : Cents) : Cents :=
  if s.termOrCapital then 0 else s.covered dividend

/-- (6): a member's deemed dividend, `proportion` of `total`. -/
def memberDividend (dividend proportion total : Cents) : Cents := if total = 0 then 0 else dividend * proportion / total

/-- 191.3(1): the transferor's tax after the agreement, and the transferee's. -/
def transferorTax (tax transferred : Cents) : Cents := tax - transferred
def transfereeTax (tax transferred : Cents) : Cents := tax + transferred

/-! ## Results -/

theorem related_substantial (shares : List Share) (h : Holder) (hr : h.relatedToCorporation = true)
    (ha : h.avoidance.value = false) (he : h.unrelatedEntity = false) (hd : h.deemedPreferred = false) :
    substantialInterest true shares h = true := by
  simp [substantialInterest, hr, ha, he, hd]

theorem avoidance_none (tc : Bool) (shares : List Share) (h : Holder) (ha : h.avoidance.value = true) :
    substantialInterest tc shares h = false := by
  simp [substantialInterest, ha]

theorem mic_excluded (p : Payer) (shares : List Share) (h : Holder) (hm : p.mic = true) : excluded p shares h = true := by
  simp [excluded, hm]

theorem covered_le (s : Specified) (d : Cents) : s.covered d ≤ d := by
  unfold Specified.covered; split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

/-- Redeemed for no more than the specified amount: all of the dividend is covered. -/
theorem covered_all (s : Specified) (d : Cents) (hq : s.qualifies = true) (hp : s.paid + s.pucReductions ≤ s.amount) :
    s.covered d = d := by
  simp [Specified.covered, hq, Nat.sub_eq_zero_of_le hp]

/-- A specified amount above the value: no protection. -/
theorem over_value (s : Specified) (d : Cents) (h : s.valueThen < s.amount) : s.covered d = 0 := by
  have : s.qualifies = false := by simp [Specified.qualifies]; omega
  simp [Specified.covered, this]

private theorem shift (a b t : Nat) (h : t ≤ a) : a - t + (b + t) = a + b := by omega

/-- 191.3 shifts tax without changing the total. -/
theorem transfer_conserved (a b t : Cents) (h : t ≤ a) : transferorTax a t + transfereeTax b t = a + b :=
  shift a b t h

def explain (p : Payer) (shares : List Share) (h : Holder) : Finding :=
  ⟨excluded p shares h,
    [⟨if substantialInterest p.taxableCanadian shares h then "The shareholder has a substantial interest."
      else "No substantial interest.", "ITA 191(2), (3)"⟩,
     ⟨if excluded p shares h then "An excluded dividend: no Part VI.1 or IV.1 tax." else "Not an excluded dividend.",
      "ITA 191(1)"⟩], h.avoidance.judgments⟩

end Canteen.ITA.ExcludedDividends
