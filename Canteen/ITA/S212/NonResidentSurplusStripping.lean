import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer

/-!
# Section 212.1: shares sold by a non-resident to a non-arm's length Canadian corporation

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-212.1.txt`):

**212.1(1)** (1.1) applies where a non-resident person disposes of shares of a corporation resident in Canada (the
subject corporation) to another corporation resident in Canada (the purchaser corporation) with which it does not
deal at arm's length (otherwise than because of a 251(5)(b) right), and immediately after the subject corporation
is connected with the purchaser corporation (186(4), read as the subsection says).

**212.1(1.1)** (a) The excess of the value of the consideration (other than shares of the purchaser corporation) over
the paid-up capital of the subject shares is a dividend paid to the non-resident (i) by the subject corporation, if
the purchaser corporation controlled the non-resident immediately before, and (ii) otherwise by the purchaser
corporation; and (b) the paid-up capital of each class of the purchaser corporation's shares is reduced by its
proportion (by its increase) of the increase in paid-up capital over the excess of the subject shares' paid-up
capital over that consideration. **(1.2)** With no consideration from the purchaser corporation, the non-resident is
deemed to receive non-share consideration equal to the excess of the subject shares' value over the increase in
the value of the purchaser corporation's shares.

**212.1(3)(a)** A non-resident is deemed not at arm's length with the purchaser corporation if it was one of a group
of fewer than 6 persons that controlled the subject corporation immediately before, and one of such a group
(all of whose members were in the first) that controlled the purchaser corporation immediately after.

**212.1(4)** (1.1) does not apply to a disposition by a non-resident corporation that the purchaser corporation
controlled immediately before, unless a non-resident person not at arm's length with the purchaser corporation
holds its shares at the time or in the series.

**212(2)** The dividend bears Part XIII tax at 25%, or the treaty rate.

Being at arm's length (apart from (3)(a)), connection, control, and the facts of (4) are given; so are the
paid-up capital increases by class. 212.1(2) (the later add-back), (3)(b) to (d) (whose shares count for (3)(a)),
(5) and (6) (trusts and partnerships) are in `StrippingConduits`. Proportions are rounded down to the cent.
-/

namespace Canteen.ITA.NonResidentSurplusStripping

structure ShareClassIncrease where
  name : String
  /-- The increase in the class's paid-up capital because of the disposition, before (1.1)(b). -/
  increase : Cents
  deriving Repr, DecidableEq, Inhabited

inductive Payer where
  | subject
  | purchaser
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- The vendor is a non-resident person; the subject and purchaser corporations are resident in Canada. -/
  nonResident : Bool := true
  residentCorporations : Bool := true
  /-- Not at arm's length with the purchaser corporation, apart from (3)(a). -/
  notArmsLength : Answer := .fact false
  /-- (3)(a): one of a group of fewer than 6 controlling the subject corporation before and the purchaser after. -/
  smallGroup : Bool := false
  /-- 186(4): the subject corporation is connected with the purchaser corporation immediately after. -/
  connected : Bool := true
  /-- The paid-up capital of the subject shares immediately before. -/
  pucSubject : Cents
  /-- The value of the subject shares. -/
  value : Cents
  /-- The value of the consideration other than shares of the purchaser corporation, if any. -/
  nonShare : Option Cents := none
  /-- (1.2): the increase in the value of the purchaser corporation's shares because of the disposition. -/
  purchaserValueIncrease : Cents := 0
  classes : List ShareClassIncrease := []
  /-- (1.1)(a)(i): the purchaser corporation controlled the non-resident immediately before. -/
  purchaserControlsVendor : Bool := false
  /-- (4): the vendor is a non-resident corporation. -/
  vendorCorporation : Bool := false
  /-- (4)(b): a non-resident not at arm's length with the purchaser holds its shares, at the time or in the series. -/
  nonResidentShareholder : Bool := false
  /-- 212(2): the Part XIII rate, in percent (25, or less under a treaty). -/
  rate : Nat := 25
  deriving Repr, DecidableEq, Inhabited

def nonArmsLength (f : Facts) : Bool := f.notArmsLength.value || f.smallGroup

/-- (4). -/
def excepted (f : Facts) : Bool := f.vendorCorporation && f.purchaserControlsVendor && !f.nonResidentShareholder

/-- (1), with (4). -/
def applies (f : Facts) : Bool := f.nonResident && f.residentCorporations && nonArmsLength f && f.connected && !excepted f

/-- (1.2): the consideration other than purchaser shares. -/
def consideration (f : Facts) : Cents := f.nonShare.getD (f.value - f.purchaserValueIncrease)

/-- (1.1)(a): the deemed dividend. -/
def dividend (f : Facts) : Cents := if applies f then consideration f - f.pucSubject else 0

/-- (1.1)(a)(i), (ii): who pays it. -/
def payer (f : Facts) : Payer := if f.purchaserControlsVendor then .subject else .purchaser

def totalIncrease (f : Facts) : Cents := (f.classes.map (·.increase)).sum

/-- (1.1)(b): the reduction in the paid-up capital of a class. -/
def pucReduction (f : Facts) (c : ShareClassIncrease) : Cents :=
  if !applies f || totalIncrease f = 0 then 0
  else (totalIncrease f - (f.pucSubject - consideration f)) * c.increase / totalIncrease f

/-- 212(2): Part XIII tax on the dividend. -/
def partXIII (f : Facts) : Cents := dividend f * min 25 f.rate / 100

def explain (f : Facts) : Finding :=
  let c := formatCents
  if !applies f then
    ⟨false, [⟨if excepted f then "The vendor is a non-resident corporation the purchaser controlled, with no non-resident shareholder of the purchaser: 212.1(1.1) does not apply."
      else "The vendor is at arm's length with the purchaser corporation, or the corporations are not connected: 212.1(1.1) does not apply.",
      "ITA 212.1(1), (4)"⟩], f.notArmsLength.judgments⟩
  else
    ⟨true, [
      ⟨s!"Consideration other than purchaser shares of {c (consideration f)} exceeds the subject shares' paid-up capital of {c f.pucSubject} by " ++
        s!"{c (dividend f)}: a dividend paid by the " ++ (match payer f with | .subject => "subject" | .purchaser => "purchaser") ++ " corporation.",
        "ITA 212.1(1.1)(a); 212.1(1.2)"⟩,
      ⟨s!"Part XIII tax at {min 25 f.rate}%: {c (partXIII f)}.", "ITA 212(2)"⟩,
      ⟨s!"The purchaser's new shares have their paid-up capital ground down by {c ((f.classes.map (pucReduction f)).sum)}.", "ITA 212.1(1.1)(b)"⟩],
      f.notArmsLength.judgments⟩

/-! ## Truths -/

/-- Consideration within paid-up capital: no dividend. -/
theorem within_puc (f : Facts) (h : consideration f ≤ f.pucSubject) : dividend f = 0 := by
  unfold dividend; split
  · exact Nat.sub_eq_zero_of_le h
  · rfl

/-- (3)(a): a member of a small controlling group is never at arm's length for 212.1. -/
theorem small_group (f : Facts) (h : f.smallGroup = true) : nonArmsLength f = true := by simp [nonArmsLength, h]

/-- (4): the purchaser buying from a non-resident corporation it controls, with no non-resident shareholder of its own. -/
theorem controlled_vendor (f : Facts) (h1 : f.vendorCorporation = true) (h2 : f.purchaserControlsVendor = true)
    (h3 : f.nonResidentShareholder = false) : dividend f = 0 := by
  simp [dividend, applies, excepted, h1, h2, h3]

/-- (1.1)(b): no class's paid-up capital is reduced by more than its increase. -/
theorem reduction_le (f : Facts) (c : ShareClassIncrease) : pucReduction f c ≤ c.increase := by
  rcases Nat.eq_zero_or_pos (totalIncrease f) with h0 | hpos
  · simp [pucReduction, h0]
  · unfold pucReduction; split
    · exact Nat.zero_le _
    · calc (totalIncrease f - (f.pucSubject - consideration f)) * c.increase / totalIncrease f
          ≤ totalIncrease f * c.increase / totalIncrease f := Nat.div_le_div_right (Nat.mul_le_mul_right _ (Nat.sub_le _ _))
        _ = c.increase := by rw [Nat.mul_comm]; exact Nat.mul_div_cancel _ hpos

end Canteen.ITA.NonResidentSurplusStripping
