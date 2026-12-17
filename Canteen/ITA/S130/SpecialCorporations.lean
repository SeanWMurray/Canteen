import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Investment corporations and cooperative corporations: sections 130 and 136

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-130-136.txt`):

**130(3)(a)** A corporation is an investment corporation throughout a year if (i) it was throughout a Canadian public
corporation; (ii) at least 80% of its property throughout was shares, bonds, marketable securities or cash; (iii) at
least 95% of its income (without 49(2)) came from those investments or their disposition; (iv) at least 85% of its gross
revenue was from Canadian sources; (v) at most 25% was interest; (vi) at no time did more than 10% of its property
consist of securities of one corporation or debtor (other than Canada, a province or a Canadian municipality); (vii) no
one held more than 25% of any class of its shares, counting shares of related persons (with relation narrowed to an
individual's spouse or common-law partner and children under 19); and (viii) it distributed before year-end, otherwise
than as capital gains dividends, at least 85% of 2/3 of its taxable income over its taxed capital gains, plus its
112 or 113 deductible taxable dividends over its non-capital loss computed with nil under 3(b) (less dividends and
interest received in securities not yet sold). **(b)** Taxed capital gains are taxable capital gains less allowable
capital losses and the 111(1)(b) deduction. **(1)** It deducts 20% of its taxable income over its taxed capital gains.
**(2)** 131(1) to (3.2), (4.1) and (6) apply to it as if it were a mutual fund corporation (with nil capital gains
redemptions for years it would not have been one). **(4)** It may elect to look through wholly-owned Canadian
subsidiaries for (ii) and (vi).

**136(1)** A cooperative corporation that would be a private corporation is not one, except for 87(2)(vv), (ww), the
89(1) general and low rate income pool and excessive eligible dividend designation definitions, 89(4) to (6), (8) to
(10), 123.4, 125, 125.1, 127, 127.1, the 142.2(1) mark-to-market definition, 152, 157, 185.2(3), the 248(1) qualifying
cooperative business and (for 39(1)(c)) small business corporation definitions, and 249(3.1). **(2)** A cooperative
corporation is incorporated or continued under a law providing for cooperatives, to market members' or customers'
natural products, purchase supplies for them, or perform services for them, where (a) its constating documents or
contracts held out patronage payments; (b) no member but another cooperative has more than one vote; (c) at least 90% of
its members are individuals, cooperatives, or farming corporations or partnerships; and (d) at least 90% of its shares
are held by such members or their registered plans.

Percentages are given in basis points; amounts in cents.
-/

namespace Canteen.ITA.SpecialCorporations

open Canteen

/-! ## Investment corporations, 130 -/

structure Investment where
  canadianPublicThroughout : Bool
  /-- (ii): the lowest share, at any time in the year, of its property that was shares, bonds, securities or cash (with
  the (4) look-through if elected). -/
  minInvestmentPropertyBp : Nat
  /-- (iii) to (v). -/
  incomeFromInvestmentsBp : Nat
  canadianRevenueBp : Nat
  interestRevenueBp : Nat
  /-- (vi): the greatest share, at any time, held in one non-government issuer. -/
  maxSingleIssuerBp : Nat
  /-- (vii): the greatest holding of any class by one person and the narrowed related group. -/
  maxHolderBp : Nat
  taxableIncome : Cents
  taxableCapitalGains : Cents
  allowableCapitalLosses : Cents := 0
  netCapitalLossDeduction : Cents := 0
  /-- (viii)(B): 112 or 113 deductible taxable dividends, and the non-capital loss with nil under 3(b). -/
  deductibleDividends : Cents := 0
  nonCapitalLossNoGains : Cents := 0
  /-- Dividends and interest received in securities not sold by year-end. -/
  unsoldInKind : Cents := 0
  /-- Distributed before year-end, other than as capital gains dividends. -/
  distributed : Cents
  deriving Repr, DecidableEq, Inhabited

/-- (3)(b). -/
def Investment.taxedCapitalGains (i : Investment) : Cents :=
  i.taxableCapitalGains - (i.allowableCapitalLosses + i.netCapitalLossDeduction)

def Investment.ordinaryIncome (i : Investment) : Cents := i.taxableIncome - i.taxedCapitalGains

/-- (3)(a)(viii): the distribution required. -/
def Investment.requiredDistribution (i : Investment) : Cents :=
  ((2 * i.ordinaryIncome / 3 + (i.deductibleDividends - i.nonCapitalLossNoGains)) - i.unsoldInKind) * 85 / 100

/-- (3)(a). -/
def Investment.qualifies (i : Investment) : Bool :=
  i.canadianPublicThroughout && decide (8000 ≤ i.minInvestmentPropertyBp) &&
    decide (9500 ≤ i.incomeFromInvestmentsBp) && decide (8500 ≤ i.canadianRevenueBp) &&
    decide (i.interestRevenueBp ≤ 2500) && decide (i.maxSingleIssuerBp ≤ 1000) &&
    decide (i.maxHolderBp ≤ 2500) && decide (i.requiredDistribution ≤ i.distributed)

/-- (1): the deduction from tax. -/
def Investment.deduction (i : Investment) : Cents := if i.qualifies then i.ordinaryIncome / 5 else 0

/-- (2): the mutual fund corporation rules of 131 apply. -/
def Investment.mutualFundRules (i : Investment) (alreadyMutualFund : Bool) : Bool := i.qualifies && !alreadyMutualFund

/-! ## Cooperative corporations, 136 -/

inductive Purpose where
  | marketing | purchasing | services | other
  deriving Repr, DecidableEq, Inhabited

structure Cooperative where
  underCooperativeLaw : Bool
  purpose : Purpose
  /-- (a): patronage payments held out. -/
  patronageHeldOut : Bool
  /-- (b): a member other than a cooperative has more than one vote. -/
  multipleVotes : Bool := false
  /-- (c), (d): qualifying members, and shares held by them or their registered plans. -/
  qualifyingMembersBp : Nat
  qualifyingSharesBp : Nat := 10000
  /-- Would otherwise be a private corporation. -/
  wouldBePrivate : Bool := true
  deriving Repr, DecidableEq, Inhabited

/-- (2). -/
def Cooperative.isCooperative (c : Cooperative) : Bool :=
  c.underCooperativeLaw && c.purpose != .other && c.patronageHeldOut && !c.multipleVotes &&
    decide (9000 ≤ c.qualifyingMembersBp) && decide (9000 ≤ c.qualifyingSharesBp)

/-- The provisions for which a cooperative remains a private corporation, (1). -/
def privateProvisions : List String :=
  ["87(2)(vv)", "87(2)(ww)", "89(1) excessive eligible dividend designation", "89(1) general rate income pool",
   "89(1) low rate income pool", "89(4)-(6)", "89(8)-(10)", "123.4", "125", "125.1", "127", "127.1",
   "142.2(1) mark-to-market property", "152", "157", "185.2(3)", "248(1) qualifying cooperative business",
   "248(1) small business corporation (39(1)(c))", "249(3.1)"]

/-- (1): whether it is a private corporation for a provision. -/
def Cooperative.privateFor (c : Cooperative) (provision : String) : Bool :=
  c.wouldBePrivate && (!c.isCooperative || privateProvisions.contains provision)

/-! ## Truths -/

theorem deduction_le (i : Investment) : i.deduction ≤ i.ordinaryIncome := by
  unfold Investment.deduction; split
  · exact Nat.div_le_self _ _
  · exact Nat.zero_le _

theorem private_not_public (i : Investment) (h : i.canadianPublicThroughout = false) : i.deduction = 0 := by
  simp [Investment.deduction, Investment.qualifies, h]

theorem one_vote (c : Cooperative) (h : c.multipleVotes = true) : c.isCooperative = false := by
  simp [Cooperative.isCooperative, h]

def explain (i : Investment) : Finding :=
  ⟨i.qualifies, [⟨s!"Investment corporation: {i.qualifies}; distribution required " ++
    s!"{formatCents i.requiredDistribution}, made {formatCents i.distributed}; deduction " ++
    s!"{formatCents i.deduction}.", "ITA 130(1), (3)"⟩], []⟩

end Canteen.ITA.SpecialCorporations
