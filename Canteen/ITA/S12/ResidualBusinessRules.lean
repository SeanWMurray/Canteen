import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Sections 12.4, 80.5, 139.2, 141.1 and 219.2: written-down inventory sold, deemed interest on low-interest loans,
# mutual holding corporation distributions, non-life insurers, and treaty-limited branch tax

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-12.4-80.5-139.2-141.1-219.2.txt`):

**12.4** Where a taxpayer disposes of inventory in respect of which it deducted an amount under 20(1)(p) (a bad debt)
in the year or an earlier year, it includes in income from the business the excess of (a) those 20(1)(p) deductions
over (b) the amounts included under 12(1)(i) (recoveries) in respect of it.

**80.5** A benefit deemed received under 80.4(1) or (2) is, for 8(1)(j)(i) and 20(1)(c), interest paid in and payable
for the year by the debtor under a legal obligation to pay interest on borrowed money.

**139.2** A mutual holding corporation (139.1(1)) that distributes property to a policyholder of its insurance
corporation is deemed to pay, and the policyholder to receive, a dividend equal to the property's fair market value.

**141.1** An insurance corporation other than a life insurer that would be a private corporation is deemed not to be one
for 55(5), the 89(1) capital dividend account, 123.3 and 129.

**219.2** Where a treaty does not limit the branch tax but limits the tax on dividends a wholly-owned Canadian
subsidiary pays to a parent resident there, the branch tax rate in 219 is that limit, for a year at whose end the treaty
applies.

Whether the borrowed money was used to earn income (so that 20(1)(c) allows the deemed interest) and the treaty rates
are given; rates are in basis points. 80.2 (reimbursements of Crown charges in years beginning before 2008) is spent.
-/

namespace Canteen.ITA.ResidualBusinessRules

open Canteen

/-! ## 12.4 -/

/-- The inclusion when written-down inventory is disposed of. -/
def inventoryInclusion (disposed : Bool) (deducted20p included12i : Cents) : Cents :=
  if disposed then deducted20p - included12i else 0

/-! ## 80.5 -/

/-- The deemed interest the debtor may deduct under 20(1)(c): the 80.4 benefit, where the borrowed money was used for
an income-earning purpose. -/
def deemedInterest (benefit : Cents) (usedToEarnIncome : Bool) : Cents := if usedToEarnIncome then benefit else 0

/-! ## 139.2 -/

/-- The dividend a policyholder receives on a mutual holding corporation's distribution. -/
def mhcDividend (fairMarketValue : Cents) : Cents := fairMarketValue

/-! ## 141.1 -/

inductive Purpose where
  | safeIncome55_5
  | capitalDividendAccount
  | additionalRefundableTax123_3
  | dividendRefund129
  | other
  deriving Repr, DecidableEq, Inhabited

/-- Whether a corporation is a private corporation for a purpose: a non-life insurer is not, for the four listed. -/
def isPrivate (privateOtherwise nonLifeInsurer : Bool) (p : Purpose) : Bool :=
  privateOtherwise && !(nonLifeInsurer && p != .other)

/-! ## 219.2 -/

/-- The branch tax rate (basis points): 25% under 219(1), or the treaty's limit on a wholly-owned subsidiary's
dividends where the treaty does not limit the branch tax itself. -/
def branchRate (treatyLimitsBranchTax : Bool) (whollyOwnedDividendLimitBp : Option Nat) : Nat :=
  match treatyLimitsBranchTax, whollyOwnedDividendLimitBp with
  | false, some r => r
  | _, _ => 2500

def explain (deducted included : Cents) : Finding :=
  ⟨decide (included < deducted), [⟨s!"Bad debts of {formatCents deducted} were deducted on the inventory and " ++
    s!"{formatCents included} recovered: {formatCents (inventoryInclusion true deducted included)} is included.",
    "ITA 12.4"⟩], []⟩

/-! ## Proofs -/

theorem inclusion_le (d : Bool) (x y : Cents) : inventoryInclusion d x y ≤ x := by
  unfold inventoryInclusion; split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

theorem not_private_cda (b : Bool) : isPrivate b true .capitalDividendAccount = false := by
  simp [isPrivate]

theorem life_insurer_unaffected (b : Bool) (p : Purpose) : isPrivate b false p = b := by
  simp [isPrivate]

end Canteen.ITA.ResidualBusinessRules
