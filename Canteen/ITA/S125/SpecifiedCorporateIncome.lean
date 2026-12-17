import Canteen.ITA.S125.SmallBusinessDeduction

/-!
# Subsection 125(7) "specified corporate income" (a)(i), "specified farming or fishing income" and "income of the
# corporation for the year from an active business": sorting active business income for the small business deduction

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-125-1-1.1-3.2-6-10-sbd.txt` and
`statute/ITA-125-7-farming.txt`):

**"income of the corporation for the year from an active business"** (a) its income from an active business it carries
on, including income pertaining or incident to it, other than income from a source in Canada that is a property (129(4));
and (b) any 12(10.2) amount (NISA Fund No. 2).

**"specified corporate income" (a)(i)** income from an active business from providing services or property, directly or
indirectly, to a private corporation, other than specified farming or fishing income, if (A) at any time in the year the
corporation (or a shareholder) or a person not at arm's length with either holds a direct or indirect interest in the
private corporation, and (B) it is not the case that all or substantially all of its active business income is from
providing services or property to (I) persons (other than that private corporation) it deals with at arm's length, or (II)
arm's length partnerships in which no non-arm's length person holds an interest. 125(1)(a)(i)(B) takes this income out of
the corporation's own active business income; it counts for the small business deduction only as specified corporate
income, within the business limit the private corporation assigns under 125(3.2).

**"specified farming or fishing income"** income (other than a 135(7) amount) from selling the farming products or
fishing catches of its farming or fishing business to another corporation with which it deals at arm's length.

"All or substantially all" is read, as the Canada Revenue Agency reads it, as 90% or more, unless the judgment is given
otherwise. Each sale's income, customer and relationships are given.
-/

namespace Canteen.ITA.SpecifiedCorporateIncome

open Canteen

inductive Customer where
  /-- A private corporation. `interestHeld`: (A), the corporation, a shareholder or a non-arm's length person holds an
  interest in it at some time in the year. -/
  | privateCorporation (interestHeld : Bool) (armsLength : Bool)
  /-- A partnership; `nonArmsLengthInterest`: a non-arm's length person holds an interest in it. -/
  | partnership (armsLength : Bool) (nonArmsLengthInterest : Bool)
  /-- Any other person (a public corporation, an individual, a trust). -/
  | other (armsLength : Bool)
  deriving Repr, DecidableEq, Inhabited

structure Sale where
  /-- The income from the sale (or service), from an active business. -/
  income : Cents
  customer : Customer
  /-- The farming products or fishing catches of the corporation's farming or fishing business. -/
  farmingOrFishing : Bool := false
  /-- An amount included under 135(7) (a cooperative's patronage payment). -/
  under135_7 : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- "specified farming or fishing income". -/
def Sale.specifiedFarming (s : Sale) : Bool :=
  s.farmingOrFishing && !s.under135_7 &&
    match s.customer with
    | .privateCorporation _ al => al
    | _ => false

/-- (a)(i): a sale to a private corporation in which an interest is held, other than specified farming or fishing income. -/
def Sale.toInterestedPrivate (s : Sale) : Bool :=
  match s.customer with
  | .privateCorporation held _ => held && !s.specifiedFarming
  | _ => false

/-- (B)(I), (II): a sale to an arm's length customer that counts toward "all or substantially all" (not a private
corporation caught by (A), not a partnership with a non-arm's length interest). -/
def Sale.armsLengthCustomer (s : Sale) : Bool :=
  match s.customer with
  | .privateCorporation held al => al && !held
  | .partnership al nal => al && !nal
  | .other al => al

structure Facts where
  sales : List Sale
  /-- Income from a source in Canada that is property (129(4)), included in the sales' income otherwise; never active. -/
  propertyIncome : Cents := 0
  /-- (b) of "income ... from an active business": 12(10.2) amounts. -/
  nisaAmount : Cents := 0
  /-- "All or substantially all", if given as a judgment; otherwise 90% or more. -/
  substantiallyAll : Option Bool := none
  deriving Repr, DecidableEq, Inhabited

def total (f : Facts) : Cents := (f.sales.map (·.income)).sum

def armsLengthIncome (f : Facts) : Cents := ((f.sales.filter (·.armsLengthCustomer)).map (·.income)).sum

/-- (B): all or substantially all from arm's length customers. -/
def mostlyArmsLength (f : Facts) : Bool :=
  f.substantiallyAll.getD (decide (total f * 9 ≤ armsLengthIncome f * 10))

/-- "specified corporate income" (a)(i). -/
def servicesToPrivate (f : Facts) : Cents :=
  if mostlyArmsLength f then 0 else ((f.sales.filter (·.toInterestedPrivate)).map (·.income)).sum

/-- "income of the corporation for the year from an active business", less the (a)(i) amounts (125(1)(a)(i)(B)). -/
def ownActiveIncome (f : Facts) : Cents := total f - f.propertyIncome + f.nisaAmount - servicesToPrivate f

/-- The small business deduction facts, with the active income sorted. -/
def sorted (f : Facts) (sbd : SmallBusinessDeduction.Facts) : SmallBusinessDeduction.Facts :=
  { sbd with activeIncome := ownActiveIncome f, servicesToPrivate := servicesToPrivate f }

def explain (f : Facts) : Finding :=
  let c := formatCents
  ⟨servicesToPrivate f > 0, [
    ⟨s!"Of {c (total f)} of active business income, {c (armsLengthIncome f)} is from arm's length customers.", "ITA 125(7) \"specified corporate income\" (a)(i)(B)"⟩,
    if mostlyArmsLength f then
      ⟨"That is all or substantially all of it: nothing is specified corporate income.", "ITA 125(7) \"specified corporate income\" (a)(i)(B)"⟩
    else
      ⟨s!"It is not: {c (servicesToPrivate f)} from private corporations in which it, a shareholder or a non-arm's length person holds an interest (other than specified farming or fishing income) is specified corporate income, eligible only within a business limit assigned to it.", "ITA 125(7) \"specified corporate income\" (a)(i); 125(1)(a)(i)(B)"⟩], []⟩

/-! ## Truths -/

private theorem sum_filter_le (l : List Sale) (p : Sale → Bool) :
    ((l.filter p).map (·.income)).sum ≤ (l.map (·.income)).sum := by
  induction l with
  | nil => exact Nat.le_refl _
  | cons a t ih =>
    by_cases h : p a = true
    · simp only [List.filter_cons_of_pos h, List.map_cons, List.sum_cons]; exact Nat.add_le_add_left ih _
    · simp only [List.filter_cons_of_neg h, List.map_cons, List.sum_cons]; exact Nat.le_trans ih (Nat.le_add_left _ _)

/-- Mostly arm's length customers: no specified corporate income. -/
theorem arms_length_none (f : Facts) (h : mostlyArmsLength f = true) : servicesToPrivate f = 0 := by
  simp [servicesToPrivate, h]

/-- Specified farming or fishing income is never caught. -/
theorem farming_excluded (s : Sale) (h : s.specifiedFarming = true) : s.toInterestedPrivate = false := by
  unfold Sale.toInterestedPrivate; split <;> simp_all

/-- The income taken out of the corporation's own active income is never more than its sales. -/
theorem services_le (f : Facts) : servicesToPrivate f ≤ total f := by
  unfold servicesToPrivate total; split
  · exact Nat.zero_le _
  · exact sum_filter_le _ _

private theorem arith (t p n s : Nat) (h : p ≤ t - s) (hs : s ≤ t) : t - p + n - s + s = t - p + n := by omega

/-- Nothing is lost: the two parts make up the active income, where the property income is within the sales. -/
theorem split_whole (f : Facts) (h : f.propertyIncome ≤ total f - servicesToPrivate f) :
    ownActiveIncome f + servicesToPrivate f = total f - f.propertyIncome + f.nisaAmount := by
  exact arith _ _ _ _ h (services_le f)

/-- `explain` concludes what `servicesToPrivate` finds. -/
theorem explain_sound (f : Facts) : (explain f).conclusion = decide (servicesToPrivate f > 0) := rfl

end Canteen.ITA.SpecifiedCorporateIncome
