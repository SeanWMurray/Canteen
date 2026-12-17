import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S149.ExemptEntities

/-!
# Pension corporations: 149(1)(o.1) to (o.3) and Regulation 4802(1)

*Income Tax Act*, as consolidated to 2026-10-29, and *Income Tax Regulations*, as consolidated to 2026-11-12 (verbatim in
`statute/ITA-149-1-o.1-o.3-ITR-4802.txt`):

**149(1)** No tax is payable on the taxable income of: **(o.1)** a corporation incorporated and operated throughout the
period solely to administer a registered pension plan (or to administer it and act as trustee or administrator of an RCA
trust whose benefits go only to that plan's members) and accepted by the Minister as a funding medium for the plan's
registration; **(o.2)** a corporation (i) incorporated before November 17, 1978 solely in connection with, or to
administer, a registered pension plan, (ii) that has always limited its activities to holding and managing real property
(its own, another such corporation's or a plan's) and investing in partnerships that do only that, made no investments
other than real property or those a pension plan may make under the *Pension Benefits Standards Act, 1985* or a
provincial equivalent, and borrowed only to earn income from real property, (ii.1) that throughout the period has
limited its activities to acquiring, exploring, developing and operating Canadian resource properties, made no
investments other than those properties, property used with them, loans secured by them for those activities, or
pension-permitted investments, and borrowed only to earn income from them, or (iii) that made only pension-permitted
investments, held at least 98% of its assets in cash and investments, accepted no deposits and issued no bonds or
similar obligations, and earned at least 98% of its income from investments; if always (iv) all its shares and rights to
shares are owned by registered pension plans, trusts (or related segregated fund trusts) whose beneficiaries are all
registered pension plans, or prescribed persons, or (v) without share capital, all its property is held only for
registered pension plans (a merged corporation continuing each predecessor); and **(o.3)** a corporation prescribed to
be a small business investment corporation.

**Regulation 4802(1)** The prescribed persons are (a) a trust whose beneficiaries are all (iv)(B) trusts, (b) a
pre-November 17, 1978 pension administration corporation, (c) a provincial pension fund body, (c.1) the Canada Pension
Plan Investment Board, (c.2) the Public Sector Pension Investment Board, (c.3) a pooled registered pension plan, (d) a
provincial workers' compensation body, (e) a province, (f) a trust whose beneficiaries are all registered pension plans,
(iv)(B) or (C) trusts or prescribed persons, (f.1) the Ontario Pension Benefits Guarantee Fund and its investment
corporation, and (g) a corporation all of whose shares are owned by such plans, trusts or persons.

The activities, investments, borrowing, the 98% tests in basis points and each holder's nature are given; whether a
corporation is a prescribed small business investment corporation (Regulation 5101) is given.
-/

namespace Canteen.ITA.PensionCorporations

open Canteen

/-! ## Who may own the shares: 149(1)(o.2)(iv) and Regulation 4802(1) -/

inductive Holder where
  /-- (iv)(A): a registered pension plan. -/
  | rpp
  /-- (iv)(B): a trust whose beneficiaries are all registered pension plans. -/
  | rppTrust
  /-- (iv)(C): a related segregated fund trust whose beneficiaries are all registered pension plans. -/
  | segregatedFund
  /-- 4802(1)(a): a trust whose beneficiaries are all (iv)(B) trusts. -/
  | trustOfRppTrusts
  /-- 4802(1)(b): a pre-November 17, 1978 pension administration corporation. -/
  | pre1978PensionCorp
  /-- 4802(1)(c): a provincial body administering or investing a provincial pension fund. -/
  | provincialPensionBody
  | cppib
  | pspib
  | prpp
  /-- 4802(1)(d): a provincial workers' compensation body. -/
  | workersCompensation
  /-- 4802(1)(e): Her Majesty in right of a province. -/
  | province
  | pensionBenefitsGuaranteeFund
  /-- 4802(1)(f): a trust whose beneficiaries are all qualifying plans, trusts or prescribed persons. -/
  | mixedTrust (allBeneficiariesQualify : Bool)
  /-- 4802(1)(g): a corporation whose shares are all owned by qualifying plans, trusts or prescribed persons. -/
  | ownedCorporation (allShareholdersQualify : Bool)
  /-- Anyone else (including the federal Crown and individuals). -/
  | other
  deriving Repr, DecidableEq, Inhabited

/-- (iv)(A) to (C). -/
def Holder.pensionEntity : Holder → Bool
  | .rpp | .rppTrust | .segregatedFund => true
  | _ => false

/-- Regulation 4802(1). -/
def Holder.prescribed : Holder → Bool
  | .trustOfRppTrusts | .pre1978PensionCorp | .provincialPensionBody | .cppib | .pspib | .prpp
  | .workersCompensation | .province | .pensionBenefitsGuaranteeFund => true
  | .mixedTrust q | .ownedCorporation q => q
  | _ => false

def Holder.qualifies (h : Holder) : Bool := h.pensionEntity || h.prescribed

/-! ## The corporation -/

/-- What the corporation does: (o.2)(i), (ii), (ii.1) or (iii). -/
inductive Kind where
  | pre1978Administration
  /-- (ii): real property. -/
  | realProperty (activitiesLimited investmentsLimited borrowingLimited : Bool)
  /-- (ii.1): Canadian resource properties. -/
  | resource (activitiesLimited investmentsLimited borrowingLimited : Bool)
  /-- (iii): investments. -/
  | investment (pensionPermittedOnly noDepositsOrBonds : Bool) (cashAndInvestmentsBp investmentIncomeBp : Nat)
  /-- None of these. -/
  | other
  deriving Repr, DecidableEq, Inhabited

def Kind.qualifies : Kind → Bool
  | .pre1978Administration => true
  | .realProperty a i b | .resource a i b => a && i && b
  | .investment p n assets income => p && n && decide (9800 ≤ assets) && decide (9800 ≤ income)
  | .other => false

/-- The ownership, always since the later of November 16, 1978 and incorporation. -/
inductive Ownership where
  /-- (iv): the holders of all the shares and rights to shares. -/
  | shares (holders : List Holder)
  /-- (v): no share capital; whether all its property is held only for registered pension plans. -/
  | noShareCapital (heldForPlans : Bool)
  deriving Repr, DecidableEq, Inhabited

def Ownership.qualifies : Ownership → Bool
  | .shares hs => !hs.isEmpty && hs.all Holder.qualifies
  | .noShareCapital p => p

structure Corporation where
  /-- (o.1)(i): administers a registered pension plan only (or also a matching RCA trust). -/
  administersPlanOnly : Bool := false
  /-- (o.1)(ii): accepted by the Minister as a funding medium. -/
  fundingMedium : Bool := false
  kind : Kind := .other
  ownership : Ownership := .shares []
  /-- (o.3): prescribed as a small business investment corporation (Regulation 5101). -/
  prescribedSbic : Bool := false
  deriving Repr, DecidableEq, Inhabited

def Corporation.o1 (c : Corporation) : Bool := c.administersPlanOnly && c.fundingMedium
def Corporation.o2 (c : Corporation) : Bool := c.kind.qualifies && c.ownership.qualifies
def Corporation.o3 (c : Corporation) : Bool := c.prescribedSbic

def Corporation.exempt (c : Corporation) : Bool := c.o1 || c.o2 || c.o3

/-- Exempt under 149(1) by these paragraphs or as one of the organizations in (c) to (n). -/
def exemptUnder149 (c : Corporation) (org : Option ExemptEntities.Organization) : Bool :=
  c.exempt || org.any ExemptEntities.Organization.exempt

def explain (c : Corporation) : Finding :=
  ⟨c.exempt,
    [⟨if c.o1 then "A pension plan's funding medium." else "Not a pension plan funding medium.", "ITA 149(1)(o.1)"⟩,
     ⟨if c.o2 then "A pension investment corporation owned only by pension plans and prescribed persons."
      else "Not a pension investment corporation.", "ITA 149(1)(o.2); ITR 4802(1)"⟩,
     ⟨if c.o3 then "A prescribed small business investment corporation." else "Not a prescribed SBIC.",
      "ITA 149(1)(o.3)"⟩],
    ["the activities", "the investments", "the borrowing", "the holders"]⟩

/-! ## Truths -/

/-- A single share held by anyone outside the pension world takes the corporation out of (o.2). -/
theorem outsider_blocks (c : Corporation) (hs : List Holder) (h : c.ownership = .shares hs) (ho : Holder.other ∈ hs) :
    c.o2 = false := by
  have : hs.all Holder.qualifies = false := by
    rw [List.all_eq_false]; exact ⟨.other, ho, by decide⟩
  simp [Corporation.o2, h, Ownership.qualifies, this]

/-- A corporation with share capital and no holders is not owned by pension plans. -/
theorem no_holders (c : Corporation) (h : c.ownership = .shares []) : c.o2 = false := by
  simp [Corporation.o2, h, Ownership.qualifies]

/-- An investment corporation below 98% in cash and investments is not exempt under (o.2). -/
theorem below_98 (p n : Bool) (a i : Nat) (h : a < 9800) : (Kind.investment p n a i).qualifies = false := by
  simp [Kind.qualifies]; omega

/-- Every pension entity is a qualifying holder. -/
theorem pension_qualifies (h : Holder) (hp : h.pensionEntity = true) : h.qualifies = true := by
  simp [Holder.qualifies, hp]

/-- An (o.1) corporation must be accepted as a funding medium. -/
theorem needs_acceptance (c : Corporation) (h : c.fundingMedium = false) : c.o1 = false := by
  simp [Corporation.o1, h]

/-- `explain` concludes whether the corporation is exempt. -/
theorem explain_sound (c : Corporation) : (explain c).conclusion = c.exempt := rfl

end Canteen.ITA.PensionCorporations
