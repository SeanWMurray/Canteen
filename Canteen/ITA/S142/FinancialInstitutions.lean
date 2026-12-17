import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 142.2: which taxpayers are financial institutions, and which property is marked to market

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-142.2.txt`, with the 248(1) definition of
"restricted financial institution"):

**142.2(1) "financial institution"** (a) a corporation that is (i) a bank, trust company, credit union, insurance
corporation, money lender or 181(1)(g) corporation (paragraphs (a) to (e.1) of "restricted financial institution"),
(ii) an investment dealer, or (iii) controlled by persons or partnerships each of which is a financial institution,
unless control was acquired on a debtor's default and is retained only to minimize losses; (b) a trust or partnership
more than 50% of the fair market value of whose interests financial institutions hold; but not (c) an investment
corporation, mortgage investment corporation, mutual fund corporation or deposit insurance corporation, (d) a mutual
fund trust, or (e) a prescribed person.

**"mark-to-market property"** Property, other than excluded property, that is (a) a share, (b) for a taxpayer other
than an investment dealer, a specified debt obligation that is fair value property, (c) for an investment dealer, a
specified debt obligation, or (d) tracking property that is fair value property.

**"excluded property"** (a) a share of a corporation in which the taxpayer has a significant interest at any time in
the year, (b) a prescribed payment card corporation share, (c) an investment dealer's prescribed securities exchange
investment, (d) a share of a corporation the control of which the taxpayer (or related persons) acquires in the 24
months after the year, if the taxpayer elects, or (e) prescribed property.

**"specified debt obligation"** The taxpayer's interest in (a) a loan, bond, mortgage, note or similar indebtedness, or
(b) a debt obligation it purchased, other than (c) an income bond or debenture or prescribed property, or (d) an
instrument of a person related to or not dealing at arm's length with the taxpayer, or in which it has a significant
interest.

**"fair value property"** Property valued in the year-end balance sheet at fair value under GAAP, otherwise than solely
because its fair value fell below cost, or (for a specified debt obligation) because of the debtor's default.
**"tracking property"** Property whose value is determined primarily by reference to the value, gains or income of
property that would be mark-to-market property if the taxpayer owned it.

**142.2(2), (3)** A significant interest in a corporation: the taxpayer is related to it, or holds shares with 10% or
more of the votes *and* 10% or more of the value, counting shares held by related persons and disregarding shares taken
on a debtor's default (retained to minimize losses) and prescribed shares. **(4)** For relatedness, a partnership or
non-discretionary trust is a corporation with 100 shares divided by the fair market value of the interests.

Financial institution status is computed over a list of entities: a corporation's controllers are indices into the
list, a trust's or partnership's holders are indices with the fair market value they hold. Control can chain; the
status is the least fixed point, reached by iterating once per entity.

The prescribed persons, shares and debts (Regulations 6209, 9000 to 9004) are `PrescribedMarkToMarket`.
-/

namespace Canteen.ITA.FinancialInstitutions

/-! ## Financial institutions -/

/-- 248(1) "restricted financial institution" (a) to (e.1), 142.2(1) "investment dealer", or neither. -/
inductive Category
  | bank | trustCompany | creditUnion | insurer | moneyLender | part6Institution | investmentDealer | other
  deriving DecidableEq, Repr

/-- 142.2(1) "financial institution" (c) to (e): the excluded kinds. -/
inductive Exclusion
  | none | investmentCorporation | mortgageInvestmentCorporation | mutualFundCorporation | depositInsurer
  | mutualFundTrust | prescribed
  deriving DecidableEq, Repr

inductive Form | corporation | trust | partnership
  deriving DecidableEq, Repr

structure Entity where
  form : Form
  category : Category := .other
  exclusion : Exclusion := .none
  /-- The persons or partnerships that together control a corporation (indices into the list). -/
  controllers : List Nat := []
  /-- Control was acquired on a debtor's default and is retained only to minimize losses. -/
  defaultControl : Bool := false
  /-- A trust's or partnership's interests: (holder, fair market value). -/
  holders : List (Nat × Cents) := []
  deriving Repr

/-- Paragraph (a)(i), (ii): a restricted financial institution of paragraphs (a) to (e.1), or an investment dealer. -/
def Category.listed : Category → Bool
  | .other => false
  | _ => true

/-- The fair market value of interests held by the entities `fi` marks. -/
def heldBy (fi : Nat → Bool) : List (Nat × Cents) → Cents
  | [] => 0
  | (i, v) :: hs => (if fi i then v else 0) + heldBy fi hs

def total : List (Nat × Cents) → Cents
  | [] => 0
  | (_, v) :: hs => v + total hs

/-- One application of the definition, given which entities are already known to be financial institutions. -/
def Entity.qualifies (fi : Nat → Bool) (e : Entity) : Bool :=
  e.exclusion == .none &&
  match e.form with
  | .corporation =>
    e.category.listed ||
      (!e.controllers.isEmpty && e.controllers.all fi && !e.defaultControl)
  | .trust | .partnership => decide (2 * heldBy fi e.holders > total e.holders)

/-- Iterating the definition `n` times. -/
def status (es : List Entity) : Nat → Nat → Bool
  | 0, _ => false
  | n + 1, i => match es[i]? with
    | none => false
    | some e => e.qualifies (status es n)

/-- 142.2(1) "financial institution": the `i`th entity. -/
def financialInstitution (es : List Entity) (i : Nat) : Bool := status es (es.length + 1) i

private theorem heldBy_mono (p q : Nat → Bool) (h : ∀ i, p i = true → q i = true) :
    ∀ hs, heldBy p hs ≤ heldBy q hs
  | [] => Nat.le_refl _
  | (i, v) :: hs => by
    have ih := heldBy_mono p q h hs
    simp only [heldBy]
    cases hp : p i
    · simp only [Bool.false_eq_true, ite_false]; exact Nat.add_le_add (Nat.zero_le _) ih
    · simp only [h i hp, ite_true]; exact Nat.add_le_add (Nat.le_refl _) ih

theorem qualifies_mono (p q : Nat → Bool) (h : ∀ i, p i = true → q i = true) (e : Entity) :
    e.qualifies p = true → e.qualifies q = true := by
  unfold Entity.qualifies
  cases e.form with
  | corporation =>
    simp only [Bool.and_eq_true, Bool.or_eq_true, beq_iff_eq, Bool.not_eq_true', List.all_eq_true]
    rintro ⟨hx, hc | ⟨⟨hne, hall⟩, hd⟩⟩
    · exact ⟨hx, Or.inl hc⟩
    · exact ⟨hx, Or.inr ⟨⟨hne, fun x hx' => h x (hall x hx')⟩, hd⟩⟩
  | trust =>
    simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq]
    rintro ⟨hx, hg⟩; exact ⟨hx, Nat.lt_of_lt_of_le hg (Nat.mul_le_mul_left 2 (heldBy_mono p q h _))⟩
  | partnership =>
    simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq]
    rintro ⟨hx, hg⟩; exact ⟨hx, Nat.lt_of_lt_of_le hg (Nat.mul_le_mul_left 2 (heldBy_mono p q h _))⟩

/-- Iterating further never takes the status away: control chains only add financial institutions. -/
theorem status_mono (es : List Entity) : ∀ n i, status es n i = true → status es (n + 1) i = true
  | 0, _, h => by simp [status] at h
  | n + 1, i, h => by
    simp only [status] at h ⊢
    cases hi : es[i]? with
    | none => simp [hi] at h
    | some e =>
      simp only [hi] at h ⊢
      exact qualifies_mono _ _ (status_mono es n) e h

/-- Paragraphs (c) to (e): an excluded entity is never a financial institution, whoever holds or controls it. -/
theorem excluded_never (es : List Entity) (i : Nat) (e : Entity) (hi : es[i]? = some e)
    (hx : e.exclusion ≠ .none) : financialInstitution es i = false := by
  simp only [financialInstitution, status, hi, Entity.qualifies]
  have : (e.exclusion == Exclusion.none) = false := by
    cases h : e.exclusion <;> simp_all
  simp [this]

/-- Paragraph (a)(i), (ii): a bank, trust company, credit union, insurer, money lender or investment dealer, not
excluded, is a financial institution whatever else is in the group. -/
theorem listed_is (es : List Entity) (i : Nat) (e : Entity) (hi : es[i]? = some e) (hf : e.form = .corporation)
    (hc : e.category.listed = true) (hx : e.exclusion = .none) : financialInstitution es i = true := by
  simp [financialInstitution, status, hi, Entity.qualifies, hf, hc, hx]

/-- Paragraph (a)(iii): control acquired on a debtor's default and retained to minimize losses does not make the
corporation a financial institution (unless it is one in its own right). -/
theorem default_control (es : List Entity) (i : Nat) (e : Entity) (hi : es[i]? = some e)
    (hf : e.form = .corporation) (hc : e.category.listed = false) (hd : e.defaultControl = true) :
    financialInstitution es i = false := by
  simp [financialInstitution, status, hi, Entity.qualifies, hf, hc, hd]

/-! ## Significant interest, 142.2(2) to (4) -/

structure Holding where
  votes : Nat
  value : Cents
  /-- (3)(a): held by a person or partnership related to the taxpayer, so deemed held by it. -/
  related : Bool := false
  /-- (3)(b): acquired on a debtor's default, retained to minimize losses. -/
  onDefault : Bool := false
  /-- (3)(c): prescribed in respect of the taxpayer. -/
  prescribed : Bool := false
  deriving Repr

def Holding.counted (h : Holding) : Bool := !h.onDefault && !h.prescribed

def votesHeld (hs : List Holding) : Nat := ((hs.filter Holding.counted).map Holding.votes).sum
def valueHeld (hs : List Holding) : Cents := ((hs.filter Holding.counted).map Holding.value).sum

/-- 142.2(2): related to the corporation, or 10% of the votes and 10% of the value. -/
def significantInterest (relatedToCorporation : Bool) (totalVotes : Nat) (totalValue : Cents) (hs : List Holding) :
    Bool :=
  relatedToCorporation || (decide (10 * votesHeld hs ≥ totalVotes) && decide (10 * valueHeld hs ≥ totalValue))

/-- 142.2(4): the shares, of 100, a member of a partnership (or beneficiary of a non-discretionary trust) is deemed to
own: its interest's value over the value of all interests. -/
def deemedShares (interest allInterests : Cents) : Nat := if allInterests = 0 then 0 else 100 * interest / allInterests

/-- (3)(b), (c): shares taken on a default or prescribed shares never count toward a significant interest. -/
theorem disregarded (r : Bool) (tv : Nat) (tval : Cents) (hs : List Holding) (h : Holding)
    (hc : h.counted = false) : significantInterest r tv tval (h :: hs) = significantInterest r tv tval hs := by
  simp [significantInterest, votesHeld, valueHeld, hc]

/-- Both tests: votes alone are not enough. -/
theorem needs_value (tv : Nat) (tval : Cents) (hs : List Holding) (h : 10 * valueHeld hs < tval) :
    significantInterest false tv tval hs = false := by
  have hn : ¬ (10 * valueHeld hs ≥ tval) := Nat.not_le.mpr h
  simp [significantInterest, hn]

/-! ## Property -/

/-- 142.2(1) "fair value property": at fair value in the year-end balance sheet, not merely written down below cost
or for the debtor's default. -/
def fairValueProperty (atFairValue onlyWrittenDown : Bool) : Bool := atFairValue && !onlyWrittenDown

structure Instrument where
  /-- (a): a loan, bond, debenture, mortgage, note, agreement of sale or similar indebtedness. -/
  indebtedness : Bool := true
  /-- (b): a debt obligation the taxpayer purchased. -/
  purchased : Bool := false
  incomeBond : Bool := false
  prescribed : Bool := false
  /-- (d): issued by or made with a related or non-arm's length person, or one in which the taxpayer has a significant
  interest. -/
  nonArmsLength : Bool := false
  significantInterest : Bool := false
  deriving Repr

/-- 142.2(1) "specified debt obligation". -/
def Instrument.specified (i : Instrument) : Bool :=
  (i.indebtedness || i.purchased) && !(i.incomeBond || i.prescribed || i.nonArmsLength || i.significantInterest)

inductive Kind
  | share
  | debt (i : Instrument)
  /-- Tracking property: the tracked property, if owned, would be mark-to-market property. -/
  | tracking (trackedMarkToMarket : Bool)
  | other
  deriving Repr

structure Property where
  kind : Kind
  fairValue : Bool := false
  /-- Excluded property (a): a share of a corporation in which the taxpayer has a significant interest in the year. -/
  significantInterest : Bool := false
  /-- (b): a prescribed payment card corporation share throughout. -/
  paymentCard : Bool := false
  /-- (c): a prescribed securities exchange investment throughout. -/
  exchangeInvestment : Bool := false
  /-- (d): control acquired in the next 24 months, and the taxpayer elects. -/
  acquisitionElection : Bool := false
  /-- (e): prescribed property. -/
  prescribed : Bool := false
  deriving Repr

def Property.isShare (p : Property) : Bool := match p.kind with | .share => true | _ => false

/-- 142.2(1) "excluded property". -/
def Property.excluded (dealer : Bool) (p : Property) : Bool :=
  (p.isShare && p.significantInterest) || p.paymentCard || (dealer && p.exchangeInvestment) ||
    (p.isShare && p.acquisitionElection) || p.prescribed

/-- 142.2(1) "mark-to-market property". -/
def Property.markToMarket (dealer : Bool) (p : Property) : Bool :=
  !p.excluded dealer &&
  match p.kind with
  | .share => true
  | .debt i => i.specified && (dealer || p.fairValue)
  | .tracking tracked => tracked && p.fairValue
  | .other => false

/-- Excluded property (a): a share of a corporation in which the institution has a significant interest is never
marked to market. -/
theorem significant_share (dealer : Bool) (p : Property) (hs : p.kind = .share) (h : p.significantInterest = true) :
    p.markToMarket dealer = false := by
  simp [Property.markToMarket, Property.excluded, Property.isShare, hs, h]

/-- (b): an institution other than an investment dealer marks a specified debt obligation to market only if it is
fair value property; otherwise it is left to 142.3 and 142.4. -/
theorem debt_needs_fair_value (p : Property) (i : Instrument) (hk : p.kind = .debt i) (hf : p.fairValue = false) :
    p.markToMarket false = false := by
  simp [Property.markToMarket, hk, hf]

/-- (c): an investment dealer marks every specified debt obligation that is not excluded. -/
theorem dealer_debt (p : Property) (i : Instrument) (hk : p.kind = .debt i) (hs : i.specified = true)
    (hx : p.excluded true = false) : p.markToMarket true = true := by
  simp [Property.markToMarket, hk, hs, hx]

/-- Specified debt obligation (d): a related or non-arm's length debt is never marked to market. -/
theorem related_debt (dealer : Bool) (p : Property) (i : Instrument) (hk : p.kind = .debt i)
    (hn : i.nonArmsLength = true) : p.markToMarket dealer = false := by
  simp [Property.markToMarket, hk, Instrument.specified, hn]

def explain (dealer : Bool) (p : Property) : Finding :=
  ⟨p.markToMarket dealer,
    [⟨if p.markToMarket dealer then "Mark-to-market property: included at fair value each year end."
      else "Not mark-to-market property.", "ITA 142.2(1), 142.5"⟩], []⟩

end Canteen.ITA.FinancialInstitutions
