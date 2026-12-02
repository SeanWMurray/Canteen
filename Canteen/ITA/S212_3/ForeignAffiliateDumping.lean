import Canteen.Core.Answer
import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Section 212.3: foreign affiliate dumping

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-212.3-1-3-7-16-18.txt`):

**212.3(1)** Subsection (2) applies to an investment by a corporation resident in Canada (the CRIC) in a non-resident
corporation (the subject corporation) where (a) the subject corporation is, or becomes in the series, a foreign
affiliate of the CRIC (or of a Canadian corporation not at arm's length with it), (b) the CRIC is, or becomes in the
series, controlled by a non-resident person (or a non-arm's length group, the parents) and (i) a parent and those not
at arm's length with it own shares of the CRIC with 25% or more of the votes or value, (ii) (19) applies, or (iii)
someone other than the CRIC and related persons has, under an arrangement, the risk of loss or opportunity for gain on
property relating to the investment; and (c) neither (16) nor (18) applies.

**212.3(2)** (a) The CRIC is deemed to pay each parent a dividend of A × B/C: A the value of the property transferred,
obligations assumed or incurred and benefits conferred by the CRIC that relate to the investment; B/C the parent's share
of the parents' shares of the CRIC (one, for a single parent). (b) Increases in paid-up capital relating to the
investment are ground. **(3)** A substitute payer or recipient may be elected.

**212.3(7)** The deemed dividend is reduced: (a) by paid-up capital, demonstrated to have arisen from transfers of
property used to make the investment, of classes all owned by persons at arm's length with the CRIC (that paid-up
capital being ground in turn); (b) where A is at least the paid-up capital of the cross-border classes (those the
parents and non-arm's length non-residents hold), by that paid-up capital, which is ground to nil; (c) otherwise, to
nil, the cross-border paid-up capital being ground by A; (d) and if the prescribed form is not filed by the CRIC's
filing-due date, the reductions are deemed paid as a dividend on that date.

**212.3(16)** Not where the CRIC demonstrates that the subject corporation's business is more closely connected to the
business of the CRIC (and its Canadian group) than to that of any non-resident non-arm's length corporation, and that
Canadian officers made, and will make, the decisions. **(18)** Nor on the listed corporate reorganizations (from related
Canadian corporations, amalgamations of related corporations, 51, 85.1(3), 86, foreign mergers, 88(3), redemptions,
dividends and returns of capital of affiliates, 97(2), and exchanges for debt that 51 would cover).

Each condition is a fact or a judgment call; the values and paid-up capitals are given. The deemed dividend is subject
to Part XIII tax (212(2)) at the rate given. Proportions are rounded down to the cent.
-/

namespace Canteen.ITA.ForeignAffiliateDumping

structure Facts where
  /-- (1)(a): the subject corporation is or becomes a foreign affiliate of the CRIC (or of a non-arm's length Canadian
  corporation). -/
  foreignAffiliate : Bool := true
  /-- (1)(b): controlled by one non-resident, or a non-arm's length group of them. -/
  nonResidentControl : Bool := true
  /-- (1)(b)(i): the votes or value (basis points) the parents and those not at arm's length with them own. -/
  parentStakeBp : Nat := 10000
  /-- (1)(b)(ii): subsection (19) applies. -/
  nineteen : Bool := false
  /-- (1)(b)(iii): another person has the risk of loss or opportunity for gain on property relating to the investment. -/
  riskElsewhere : Answer := .fact false
  /-- (16): the more closely connected business exception, as demonstrated. Often a judgment call. -/
  closelyConnected : Answer := .fact false
  /-- (18): one of the listed reorganizations. -/
  reorganization : Bool := false
  /-- (2)(a) A: the value of property transferred, obligations and benefits relating to the investment. -/
  investment : Cents
  /-- (2)(a) B, C: each parent and the value of the CRIC's shares it holds, directly or indirectly. -/
  parents : List (String × Cents)
  /-- (2)(b): the increase in paid-up capital relating to the investment. -/
  pucIncrease : Cents := 0
  /-- (7)(a): paid-up capital demonstrated to have funded the investment, of classes owned at arm's length. -/
  armsLengthPuc : Cents := 0
  /-- (7)(b), (c): the paid-up capital of the cross-border classes immediately after the dividend time. -/
  crossBorderPuc : Cents := 0
  /-- (7)(d): the prescribed form filed by the filing-due date. -/
  formFiled : Bool := true
  /-- 212(2): the Part XIII rate, in basis points (2,500, or as reduced by treaty). -/
  withholdingBp : Nat := 2500
  deriving Repr, Inhabited

/-- (1): the subsection applies. -/
def applies (f : Facts) : Bool :=
  f.foreignAffiliate && f.nonResidentControl &&
    (decide (2500 ≤ f.parentStakeBp) || f.nineteen || f.riskElsewhere.value) &&
    !f.closelyConnected.value && !f.reorganization

/-- (7)(a)(i): A after the arm's length paid-up capital. -/
def afterArmsLength (f : Facts) : Cents := f.investment - min f.investment f.armsLengthPuc

/-- (7)(b), (c): A after the cross-border paid-up capital (nil under (c)). -/
def base (f : Facts) : Cents := afterArmsLength f - f.crossBorderPuc

/-- The reductions of A under (7)(a)(i), (b)(i) and (c)(i). -/
def reductions (f : Facts) : Cents := f.investment - base f

/-- (2)(a), (7)(d): the total deemed dividend: A as reduced, plus the reductions if the form is late. -/
def totalDividend (f : Facts) : Cents :=
  if applies f then (if f.formFiled then base f else f.investment) else 0

/-- B / C: each parent's dividend. -/
def dividendTo (f : Facts) (value : Cents) : Cents :=
  let c := (f.parents.map (·.2)).sum
  if f.parents.length ≤ 1 then totalDividend f else if c = 0 then 0 else totalDividend f * value / c

/-- 212(2): the Part XIII tax on each parent's dividend. -/
def withholding (f : Facts) (value : Cents) : Cents := dividendTo f value * f.withholdingBp / 10000

/-- (2)(b), (7)(a)(ii), (b)(ii), (c)(ii): the total grind of the CRIC's paid-up capital. -/
def pucGrind (f : Facts) : Cents :=
  if applies f then f.pucIncrease + min f.investment f.armsLengthPuc + min (afterArmsLength f) f.crossBorderPuc else 0

def judgments (f : Facts) : List String := mergeIds f.riskElsewhere.judgments f.closelyConnected.judgments

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨totalDividend f > 0,
    (if !applies f then [⟨"Subsection 212.3(2) does not apply: not a foreign affiliate dumping investment, or an exception.",
      "ITA 212.3(1), (16), (18)"⟩]
    else [
      ⟨s!"An investment of {c f.investment}; reduced by {c (reductions f)} of paid-up capital.", "ITA 212.3(2)(a), (7)"⟩,
      ⟨s!"Deemed dividends to the parents: {c (totalDividend f)}" ++ (if f.formFiled then "." else ", the form being late."),
        "ITA 212.3(2)(a), (7)(d)"⟩,
      ⟨s!"Paid-up capital ground by {c (pucGrind f)}.", "ITA 212.3(2)(b), (7)"⟩]),
    judgments f⟩

/-! ## Truths -/

/-- The deemed dividend never exceeds the investment. -/
theorem total_le (f : Facts) : totalDividend f ≤ f.investment := by
  unfold totalDividend base afterArmsLength; split
  · split
    · exact Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _)
    · exact Nat.le_refl _
  · exact Nat.zero_le _

/-- (7): what is not a dividend was a reduction. -/
theorem base_add_reductions (f : Facts) : base f + reductions f = f.investment := by
  exact Nat.add_sub_cancel' (Nat.le_trans (Nat.sub_le _ _) (Nat.sub_le _ _))

/-- (7)(c): cross-border paid-up capital at least the investment leaves no dividend (the form filed). -/
theorem covered (f : Facts) (h : f.investment ≤ f.crossBorderPuc) (hf : f.formFiled = true) : totalDividend f = 0 := by
  have : base f = 0 := Nat.sub_eq_zero_of_le (Nat.le_trans (Nat.sub_le _ _) h)
  unfold totalDividend; split
  · simp [this]
  · rfl

/-- (16): a more closely connected business is outside. -/
theorem connected (f : Facts) (h : f.closelyConnected.value = true) : totalDividend f = 0 := by
  simp [totalDividend, applies, h]

/-- (1)(b): under 25%, with no (19) and no risk elsewhere, not caught. -/
theorem minority (f : Facts) (h : f.parentStakeBp < 2500) (hn : f.nineteen = false) (hr : f.riskElsewhere.value = false) :
    applies f = false := by
  simp [applies, Nat.not_le.mpr h, hn, hr]

end Canteen.ITA.ForeignAffiliateDumping
