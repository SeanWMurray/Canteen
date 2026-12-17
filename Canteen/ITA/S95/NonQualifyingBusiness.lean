import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 95(1) and (1.1): non-qualifying countries and businesses, and specified persons or partnerships

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-95-1-nonqualifying-specified.txt`):

**"non-qualifying country"** at a time, a jurisdiction (a) with which Canada has no tax treaty and has signed no agreement
that will become one, (a.1) if the time is after February 2014, for which the Convention on Mutual Administrative
Assistance in Tax Matters is not in force and effect, (b) with which Canada has no comprehensive tax information exchange
agreement in force and effect, and (c) with which Canada began negotiating such an agreement, or invited it in writing
to, more than 60 months before (unless the time is before 2014 and Canada was negotiating with it on March 19, 2007).

**95(1.1)** For (b), the British Overseas Territory of the British Virgin Islands is deemed to have a comprehensive tax
information exchange agreement with Canada in force and effect after 2013 and before March 11, 2014.

**"non-qualifying business"** a business a foreign affiliate carries on through a permanent establishment in a
jurisdiction that is a non-qualifying country at the end of the affiliate's taxation year, other than an investment
business or a business 95(2) deems not active. **"income from a non-qualifying business"** includes income pertaining or
incident to it, but not income from property or from a business 95(2) deems not active. A non-qualifying business is not
an active business, so its income is taxable surplus, not exempt surplus.

**"specified person or partnership"** of a taxpayer: the taxpayer, (a) a resident person not at arm's length with it,
(b) a specified predecessor corporation of it or of such a person, (c) a foreign affiliate of the taxpayer or of an (a),
(b) or (d) person or partnership, or (d) a partnership a member of which is one. **"lease obligation"** and **"licensing
of property"** include authorizing the use, production or reproduction of property, including information.

Dates are yyyymmdd; whether a treaty, the Convention or an agreement is in force, and the relationships, are given.
-/

namespace Canteen.ITA.NonQualifyingBusiness

open Canteen

/-! ## Non-qualifying countries -/

structure Jurisdiction where
  name : String
  /-- (a): a tax treaty, or an agreement signed that will become one. -/
  treatyOrSigned : Bool := false
  /-- (a.1): the Convention on Mutual Administrative Assistance in Tax Matters is in force and has effect for it. -/
  conventionInForce : Bool := false
  /-- (b): a comprehensive tax information exchange agreement in force and effect. -/
  exchangeAgreement : Bool := false
  /-- (c): when Canada began negotiating such an agreement, or invited it in writing to (yyyymmdd). -/
  approachedOn : Option Nat := none
  /-- (c): Canada was negotiating with it on March 19, 2007. -/
  negotiating2007 : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (c): approached more than 60 months before the time. -/
def Jurisdiction.approachedLongAgo (j : Jurisdiction) (time : Nat) : Bool :=
  match j.approachedOn with
  | some d => decide (d + 50000 < time) && !(decide (time < 20140101) && j.negotiating2007)
  | none => false

/-- 95(1.1): for (b), the British Virgin Islands are deemed to have an agreement in force after 2013 and before March 11,
2014. -/
def Jurisdiction.hasAgreement (j : Jurisdiction) (time : Nat) : Bool :=
  j.exchangeAgreement || (j.name == "British Virgin Islands" && decide (20131231 < time) && decide (time < 20140311))

/-- "non-qualifying country" at a time. -/
def Jurisdiction.nonQualifying (j : Jurisdiction) (time : Nat) : Bool :=
  !j.treatyOrSigned && (decide (time ≤ 20140228) || !j.conventionInForce) && !j.hasAgreement time &&
    j.approachedLongAgo time

/-! ## Non-qualifying businesses -/

inductive Kind where
  | ordinary
  | investmentBusiness
  /-- Deemed by 95(2) not to be an active business. -/
  | deemedNotActive
  deriving Repr, DecidableEq, Inhabited

structure Business where
  /-- The jurisdiction of the permanent establishment through which it is carried on. -/
  where_ : Jurisdiction
  kind : Kind := .ordinary
  /-- Its income, including income pertaining or incident to it, and the part of that from property. -/
  income : Cents
  propertyIncome : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- "non-qualifying business", judged at the end of the affiliate's taxation year. -/
def Business.nonQualifying (b : Business) (yearEnd : Nat) : Bool := b.kind == .ordinary && b.where_.nonQualifying yearEnd

/-- "income from a non-qualifying business". -/
def Business.nonQualifyingIncome (b : Business) (yearEnd : Nat) : Cents :=
  if b.nonQualifying yearEnd then b.income - b.propertyIncome else 0

/-- Whether the business's income can be active business income (the definition of "active business" leaves out a
non-qualifying business). -/
def Business.canBeActive (b : Business) (yearEnd : Nat) : Bool := b.kind == .ordinary && !b.nonQualifying yearEnd

/-! ## Specified persons or partnerships -/

inductive Relation where
  | theTaxpayer
  /-- (a): a resident person (not a partnership) not at arm's length with the taxpayer. -/
  | residentNonArmsLength
  /-- (b): a specified predecessor corporation of the taxpayer or of a specified person or partnership. -/
  | specifiedPredecessor
  /-- (c): a foreign affiliate of the taxpayer, or of an (a), (b) or (d) person or partnership. -/
  | affiliateOf (ofSpecified : Bool)
  /-- (d): a partnership with a specified person or partnership as a member. -/
  | partnershipWith (memberSpecified : Bool)
  | unrelated
  deriving Repr, DecidableEq, Inhabited

def Relation.specified : Relation → Bool
  | .theTaxpayer | .residentNonArmsLength | .specifiedPredecessor => true
  | .affiliateOf s | .partnershipWith s => s
  | .unrelated => false

def explain (b : Business) (yearEnd : Nat) : Finding :=
  let m := formatCents
  ⟨b.nonQualifying yearEnd, [
    if b.where_.nonQualifying yearEnd then
      ⟨s!"{b.where_.name} is a non-qualifying country at the end of the year: no treaty, no tax information exchange agreement, and approached more than 60 months before.", "ITA 95(1) \"non-qualifying country\""⟩
    else ⟨s!"{b.where_.name} is not a non-qualifying country at the end of the year.", "ITA 95(1) \"non-qualifying country\""⟩,
    if b.nonQualifying yearEnd then
      ⟨s!"The business is a non-qualifying business; {m (b.nonQualifyingIncome yearEnd)} of income from it is not active business income.", "ITA 95(1) \"non-qualifying business\", \"income from a non-qualifying business\", \"active business\""⟩
    else ⟨"The business is not a non-qualifying business.", "ITA 95(1) \"non-qualifying business\""⟩], []⟩

/-! ## Truths -/

/-- A treaty (or a signed one) is never a non-qualifying country. -/
theorem treaty_never (j : Jurisdiction) (t : Nat) (h : j.treatyOrSigned = true) : j.nonQualifying t = false := by
  simp [Jurisdiction.nonQualifying, h]

/-- Before 2014 or from March 11, 2014, the British Virgin Islands deeming changes nothing. -/
theorem bvi_window (j : Jurisdiction) (t : Nat) (h : t ≤ 20131231 ∨ 20140311 ≤ t) :
    j.hasAgreement t = j.exchangeAgreement := by
  unfold Jurisdiction.hasAgreement; rcases h with h | h <;> simp <;> omega

/-- After February 2014, the Convention in force is enough. -/
theorem convention_enough (j : Jurisdiction) (t : Nat) (h : 20140228 < t) (hc : j.conventionInForce = true) :
    j.nonQualifying t = false := by
  simp [Jurisdiction.nonQualifying, hc]; omega

/-- Never approached: never non-qualifying. -/
theorem never_approached (j : Jurisdiction) (t : Nat) (h : j.approachedOn = none) : j.nonQualifying t = false := by
  simp [Jurisdiction.nonQualifying, Jurisdiction.approachedLongAgo, h]

/-- An investment business is never a non-qualifying business. -/
theorem investment_not (b : Business) (y : Nat) (h : b.kind = .investmentBusiness) : b.nonQualifying y = false := by
  simp [Business.nonQualifying, h]

/-- Income from a non-qualifying business never exceeds the business's income. -/
theorem income_le (b : Business) (y : Nat) : b.nonQualifyingIncome y ≤ b.income := by
  unfold Business.nonQualifyingIncome; split
  · exact Nat.sub_le _ _
  · exact Nat.zero_le _

/-- `explain` concludes what `nonQualifying` decides. -/
theorem explain_sound (b : Business) (y : Nat) : (explain b y).conclusion = b.nonQualifying y := rfl

end Canteen.ITA.NonQualifyingBusiness
