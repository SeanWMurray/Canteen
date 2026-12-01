import Canteen.Core.StatuteSyntax
import Canteen.Core.Answer
import Canteen.Core.Money

/-!
# Subsection 125(1): the small business deduction, with partnerships and specified corporate income

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-125-1-1.1-3.2-6-10-sbd.txt`):

**125(1)** A corporation that was a Canadian-controlled private corporation throughout the year deducts its small
business deduction rate times the least of:
* (a) (i) its income from active businesses carried on in Canada, other than (A) income from a partnership's business
  or from providing services or property to a partnership (the G amounts of "specified partnership income"), (B)
  income from providing services or property to a private corporation in which it, a shareholder or a non-arm's length
  person holds an interest ("specified corporate income" (a)(i)), and (C) 129(6) income from an associated corporation
  that is not a CCPC or has elected under 256(2); plus (ii) its specified partnership income and (ii.1) its specified
  corporate income; less (iii) its losses from active businesses carried on in Canada (not as a partner) and (iv) its
  specified partnership loss;
* (b) its taxable income, less (i) 100/28 of its 126(1) foreign tax credits, (ii) its 126(2) credits times the relevant
  factor (95(1): 1 / (38% less the general rate reduction percentage), 4 after 2011), and (iii) taxable income exempt
  from Part I by an Act of Parliament;
* (c) its business limit (`BusinessLimit`), less what it assigns under 125(3.2).

**125(1.1)** The rate is 17.5% for days before 2018, 18% for days in 2018 and 19% for days after 2018, by days.

**125(7) "specified partnership income"** A + B: A, for each partnership of which the corporation is a member or a
designated member, the least of (a) G − H (its share of the partnership's active business income, its income from
providing services or property to the partnership, and 34.2 amounts, less its own deductions for the business), (b)
for a member its specified partnership business limit, and for a designated member what was assigned to it under
125(8), and (c) nil where the partnership provides services or property to a private corporation (or a partnership)
in which the corporation or a non-arm's length person holds an interest, unless all or substantially all of its active
business income is from arm's length customers; B the lesser of (a) the 125(1)(a)(iii) and (iv) losses and (b) the
total, for each partnership, of N − O, the (a) amount less the (b) amount (so losses absorb the partnership income
above the limit first). **"specified partnership business limit"** (K/L) × M − T: K the corporation's share and L the
partnership's whole active business income from Canada, M the lesser of $500,000 and $500,000 × the days of the
partnership's fiscal periods ending in the year / 365, T what the member assigned under 125(8). **"specified
partnership loss"** A + B: its share of the partnership's active business losses, and its deductions for the business
beyond the income (H − G). **"specified corporate income"** the lesser of (a) the lesser of (i) its income from
providing services or property to a private corporation in which it, a shareholder or a non-arm's length person holds
an interest (unless all or substantially all its active business income is from arm's length customers) and (ii) the
business limit assigned to it under 125(3.2) by those private corporations, and (b) an amount the Minister determines
reasonable. **"designated member"** a CCPC, not a member, providing services or property to the partnership, a
shareholder (or a non-arm's length person) holding an interest in it. **"personal services business"** providing
services where an incorporated employee (or a related person) is a specified shareholder and the employee would
reasonably be regarded as an officer or employee of the client but for the corporation, unless the corporation
employs more than five full-time employees throughout the year or the client is associated with it.

**125(3.2)** A CCPC may assign some or all of its business limit to another CCPC that earns (a)(i) specified corporate
income from providing services or property directly to it, up to that income less what the first corporation deducts
for it under (1)(a)(i)(A) or (B). **125(8)** A partnership member may assign some or all of its specified partnership
business limit to a designated member.

**125(6)** Where one of the main reasons for separate partnerships is to multiply the deduction, the specified
partnership income is computed as if the partnerships' active business income were nil except the greatest.
**(6.1)** A member of a partnership that is a member of another is a member of that one, with its share.
**(6.2), (6.3)** A partnership controlled (more than half its income) by non-residents or public corporations has its
active business income deemed nil for specified partnership income. **125(9)** Income from services or property
provided to an interest holder instead of the partnership or corporation, to avoid (1)(a)(ii) or (ii.1), counts for
nothing in (1)(a). **125(10)** For (1)(a)(i)(B) and (ii.1), income from an associated corporation is left out if it is
not deductible to the associated corporation against its own (1)(a)(i)(A) to (C) amounts.

**248(1) "active business"**: a business other than a specified investment business or a personal services business.

The amounts are given per partnership (the shares, through tiers under (6.1), already worked out); whether the (c)
nil rule, (6), (6.2), (9) or (10) applies is a fact or a judgment call. The Minister's (b) amount in "specified
corporate income", where none is determined, is read as not limiting. Each product is computed in cents and rounded
down once.
-/

namespace Canteen.ITA.SmallBusinessDeduction

/-- $500,000, the business limit of 125(2) for a corporation not associated with another CCPC. -/
def fullLimit : Cents := 50000000

/-- A partnership of which the corporation is a member, or a designated member. -/
structure Partnership where
  name : String
  /-- Member (`false`: designated member). -/
  member : Bool := true
  /-- G: the corporation's share of the partnership's active business income from Canada, its income from providing
  services or property to the partnership, and 34.2 amounts for the business. -/
  g : Cents := 0
  /-- H: the corporation's own deductions for the business. -/
  h : Cents := 0
  /-- K: the corporation's share of the partnership's active business income from Canada. -/
  share : Cents := 0
  /-- L: the partnership's whole active business income from Canada for its fiscal periods ending in the year. -/
  income : Cents := 0
  /-- S: the days in the partnership's fiscal periods ending in the year. -/
  days : Nat := 365
  /-- T: specified partnership business limit the member assigned to designated members under 125(8). -/
  assignedOut : Cents := 0
  /-- For a designated member: the amounts assigned to it under 125(8). -/
  assignedIn : Cents := 0
  /-- A (c): the partnership serves a private corporation or partnership in which the corporation (or a shareholder, or
  a non-arm's length person) holds an interest, and not all or substantially all of its income is from arm's length
  customers. Often a judgment call. -/
  nilRule : Answer := .fact false
  /-- 125(6.2), (6.3): the shares of the partnership's income of non-residents and public corporations. -/
  controllersShare : Cents := 0
  /-- Specified partnership loss A: the corporation's share of the partnership's active business loss from Canada. -/
  lossShare : Cents := 0
  deriving Repr, Inhabited

/-- 125(6.2), (6.3): controlled by non-residents or public corporations (more than half of its income). -/
def Partnership.foreignOrPublic (p : Partnership) : Bool := decide (p.income < 2 * p.controllersShare)

/-- "specified partnership business limit": (K/L) × M − T. -/
def Partnership.businessLimit (p : Partnership) : Cents :=
  let m := min fullLimit (fullLimit * p.days / 365)
  (if p.income = 0 then 0 else p.share * m / p.income) - p.assignedOut

/-- A (a): G − H. -/
def Partnership.net (p : Partnership) : Cents := p.g - p.h

/-- A (b): the member's specified partnership business limit, or what was assigned to the designated member. -/
def Partnership.limit (p : Partnership) : Cents := if p.member then p.businessLimit else p.assignedIn

/-- A: the least of (a), (b) and, where it applies, nil (with 125(6.2)). -/
def Partnership.a (p : Partnership) : Cents :=
  if p.nilRule.value || p.foreignOrPublic then 0 else min p.net p.limit

/-- B (b): N − O. -/
def Partnership.excess (p : Partnership) : Cents := p.net - p.limit

/-- "specified partnership loss": A + B, for a partnership of which the corporation is a member. -/
def Partnership.loss (p : Partnership) : Cents := if p.member then p.lossShare + (p.h - p.g) else 0

structure Facts where
  /-- 125(1.1): the days of the year before 2018, in 2018, and after 2018. -/
  daysBefore2018 : Nat := 0
  days2018 : Nat := 0
  daysAfter2018 : Nat := 365
  /-- A Canadian-controlled private corporation throughout the year. -/
  ccpc : Bool := true
  /-- (1)(a)(i): income from active businesses carried on in Canada, other than from partnerships (in `partnerships`),
  from serving private corporations (in `servicesToPrivate`), and 129(6) income from associated non-CCPCs. -/
  activeIncome : Cents
  /-- "specified corporate income" (a)(i): income from providing services or property to private corporations in
  which it, a shareholder or a non-arm's length person holds an interest (with 125(10)), and not all or substantially
  all of its income from arm's length customers. -/
  servicesToPrivate : Cents := 0
  /-- "specified corporate income" (a)(ii): business limit assigned to it under 125(3.2) by those corporations. -/
  assignedFromPrivate : Cents := 0
  /-- "specified corporate income" (b): an amount the Minister determines reasonable, if any. -/
  ministerAmount : Option Cents := none
  /-- (1)(a)(iii): losses from active businesses carried on in Canada (not as a partner). -/
  activeLosses : Cents := 0
  partnerships : List Partnership := []
  /-- 125(6): one of the main reasons for the separate partnerships is to multiply the deduction. -/
  multiplied : Bool := false
  /-- 125(9): income from serving an interest holder, to avoid (1)(a)(ii) or (ii.1). -/
  avoided : Cents := 0
  taxableIncome : Cents
  /-- (1)(b)(i), (ii): the 126(1) and 126(2) foreign tax credits; (iii) taxable income exempt from Part I. -/
  ftc126_1 : Cents := 0
  ftc126_2 : Cents := 0
  exemptTaxable : Cents := 0
  /-- The general rate reduction percentage (123.4), in basis points, for the relevant factor. -/
  generalRateReduction : Nat := 1300
  /-- (1)(c): the business limit (after 125(2) to (5.1)). -/
  businessLimit : Cents
  /-- 125(3.2): business limit assigned to other CCPCs. -/
  assignedOut : Cents := 0
  deriving Repr, Inhabited

/-- 125(6): only the partnership with the greatest active business income counts. -/
def counted (f : Facts) : List Partnership :=
  if !f.multiplied then f.partnerships
  else match f.partnerships.foldl (fun best p => match best with
      | none => some p
      | some b => if b.income < p.income then some p else some b) none with
    | none => []
    | some b => f.partnerships.map fun p => if p.name == b.name then p else { p with g := 0, h := 0, share := 0, income := 0 }

/-- "specified partnership loss". -/
def specifiedPartnershipLoss (f : Facts) : Cents := (f.partnerships.map Partnership.loss).sum

/-- "specified partnership income": A + B. -/
def specifiedPartnershipIncome (f : Facts) : Cents :=
  ((counted f).map Partnership.a).sum +
    min (f.activeLosses + specifiedPartnershipLoss f) ((counted f).map Partnership.excess).sum

/-- "specified corporate income". -/
def specifiedCorporateIncome (f : Facts) : Cents :=
  let a := min f.servicesToPrivate f.assignedFromPrivate
  match f.ministerAmount with | some m => min a m | none => a

/-- 125(1)(a). -/
def paraA (f : Facts) : Cents :=
  (f.activeIncome - f.avoided) + specifiedPartnershipIncome f + specifiedCorporateIncome f -
    (f.activeLosses + specifiedPartnershipLoss f)

/-- 125(1)(b): taxable income less 100/28 of 126(1) credits, the relevant factor times 126(2) credits, and exempt income. -/
def paraB (f : Facts) : Cents :=
  f.taxableIncome - (f.ftc126_1 * 100 / 28 + f.ftc126_2 * 10000 / (3800 - f.generalRateReduction) + f.exemptTaxable)

/-- 125(1)(c), with 125(3.2). -/
def paraC (f : Facts) : Cents := f.businessLimit - f.assignedOut

/-- The least of (a), (b) and (c). -/
def least (f : Facts) : Cents := min (paraA f) (min (paraB f) (paraC f))

def days (f : Facts) : Nat := f.daysBefore2018 + f.days2018 + f.daysAfter2018

/-- 125(1), (1.1): the deduction, rate by days. -/
def deduction (f : Facts) : Cents :=
  if !f.ccpc || days f = 0 then 0
  else (1750 * f.daysBefore2018 + 1800 * f.days2018 + 1900 * f.daysAfter2018) * least f / (10000 * days f)

/-- 125(3.2)(c): the most a corporation may assign to a corporation serving it: A − B. -/
def assignable (incomeFromServing deductedForIt : Cents) : Cents := incomeFromServing - deductedForIt

/-- 125(7) "personal services business": the facts. -/
structure ServicesFacts where
  /-- (a), (b): the incorporated employee, or a related person, is a specified shareholder. -/
  specifiedShareholder : Bool
  /-- The incorporated employee would reasonably be regarded as an officer or employee of the client but for the
  corporation. Usually a judgment call. -/
  wouldBeEmployee : Answer
  /-- (c): more than five full-time employees throughout the year. -/
  moreThanFiveEmployees : Bool := false
  /-- (d): the client is associated with the corporation. -/
  associatedClient : Bool := false
  deriving Repr, Inhabited

/-- 125(7) "personal services business". -/
statute personalServicesBusiness (s : ServicesFacts) named "\"personal services business\" (125(7))" cites "ITA 125(7)"
  applies where
    | "(a), (b)" s.specifiedShareholder
        => "The incorporated employee, or a person related to them, is a specified shareholder of the corporation."
        else "Neither the incorporated employee nor a related person is a specified shareholder."
    | "employee but for the corporation" judgments s.wouldBeEmployee.judgments s.wouldBeEmployee.value
        => "But for the corporation, the incorporated employee would reasonably be regarded as an officer or employee of the client."
        else "The incorporated employee would not reasonably be regarded as the client's officer or employee."
  except where
    | (c) s.moreThanFiveEmployees
        => "The corporation employs more than five full-time employees in the business throughout the year."
        else "The corporation does not employ more than five full-time employees throughout the year."
    | (d) s.associatedClient
        => "The amount for the services is received from a corporation associated with it."
        else "The client is not associated with the corporation."

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨deduction f > 0, [
    ⟨s!"Active business income {c (f.activeIncome - f.avoided)}, specified partnership income {c (specifiedPartnershipIncome f)} and " ++
      s!"specified corporate income {c (specifiedCorporateIncome f)}, less losses of {c (f.activeLosses + specifiedPartnershipLoss f)}: " ++
      s!"{c (paraA f)}.", "ITA 125(1)(a); 125(7)"⟩,
    ⟨s!"Taxable income less the foreign tax credit and exempt amounts: {c (paraB f)}. Business limit: {c (paraC f)}.", "ITA 125(1)(b), (c)"⟩,
    ⟨s!"The small business deduction on the least, {c (least f)}: {c (deduction f)}.", "ITA 125(1), (1.1)"⟩], []⟩

/-! ## Truths -/

/-- "specified partnership business limit": never more than $500,000. -/
theorem Partnership.businessLimit_le (p : Partnership) (h : p.share ≤ p.income) : p.businessLimit ≤ fullLimit := by
  unfold Partnership.businessLimit; simp only
  split
  · exact Nat.le_trans (Nat.sub_le _ _) (Nat.zero_le _)
  · have hm : min fullLimit (fullLimit * p.days / 365) ≤ fullLimit := Nat.min_le_left _ _
    have hq : p.share * min fullLimit (fullLimit * p.days / 365) / p.income ≤ min fullLimit (fullLimit * p.days / 365) :=
      Nat.div_le_of_le_mul (Nat.le_trans (Nat.mul_le_mul_right _ h) (Nat.le_refl _))
    exact Nat.le_trans (Nat.sub_le _ _) (Nat.le_trans hq hm)

/-- A: never more than the partnership's (net) income to the corporation, nor its limit. -/
theorem Partnership.a_le (p : Partnership) : p.a ≤ p.net ∧ p.a ≤ p.limit := by
  unfold Partnership.a; split
  · exact ⟨Nat.zero_le _, Nat.zero_le _⟩
  · exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- 125(6.2): a partnership controlled by non-residents or public corporations gives no specified partnership income. -/
theorem Partnership.public_nil (p : Partnership) (h : p.foreignOrPublic = true) : p.a = 0 := by
  simp [Partnership.a, h]

private theorem rate_le (a b c : Nat) : 1750 * a + 1800 * b + 1900 * c ≤ 1900 * (a + b + c) := by omega

private theorem nineteen (d l : Nat) (hd : 0 < d) : 1900 * d * l / (10000 * d) = 19 * l / 100 := by
  have h1 : 1900 * d * l = 19 * l * (100 * d) := by rw [show (1900 : Nat) = 19 * 100 from rfl]; ac_rfl
  have h2 : 10000 * d = 100 * (100 * d) := by rw [← Nat.mul_assoc]
  rw [h1, h2, Nat.mul_div_mul_right _ _ (Nat.mul_pos (by decide) hd)]

/-- The deduction is at most 19% of the least amount. -/
theorem deduction_le (f : Facts) : deduction f ≤ 19 * least f / 100 := by
  unfold deduction; split
  · exact Nat.zero_le _
  · rename_i h
    have hd : 0 < days f := by
      rcases Nat.eq_zero_or_pos (days f) with h0 | h0
      · simp [h0] at h
      · exact h0
    rw [← nineteen (days f) (least f) hd]
    exact Nat.div_le_div_right (Nat.mul_le_mul_right _ (rate_le _ _ _))

/-- After 2018, 19%: with no partnerships or specified corporate income, the least of active business income (less
losses), taxable income and the business limit. -/
theorem after_2018 (f : Facts) (h : f.ccpc = true) (hb : f.daysBefore2018 = 0) (h18 : f.days2018 = 0) (hd : 0 < f.daysAfter2018) :
    deduction f = 19 * least f / 100 := by
  have hdays : days f = f.daysAfter2018 := by simp [days, hb, h18]
  have : ¬ (f.daysAfter2018 = 0) := Nat.pos_iff_ne_zero.mp hd
  simp only [deduction, h, Bool.not_true, Bool.false_or, hdays, this, decide_false, Bool.false_eq_true, ite_false, hb, h18,
    Nat.mul_zero, Nat.zero_add]
  exact nineteen _ _ hd

end Canteen.ITA.SmallBusinessDeduction
