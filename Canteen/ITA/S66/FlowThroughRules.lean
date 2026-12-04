import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Flow-through shares, the rest: the 36-month window, renouncing development expenses as exploration, taxable capital,
prohibited relationships, the filings and what failing them costs, late renunciations, and the penalty

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-66-12.6001-12.75.txt`):

**66(12.6001)** For agreements made after February 2018 and before 2021, the 24 months in (12.6) and (12.62) are 36.
**(12.601)** A corporation whose taxable capital amount was at most $15,000,000 when the consideration was given could
renounce, as exploration expense, Canadian development expenses of the kinds in 66.2(5)(a) and (b) (or (f) so read)
incurred from the agreement to the earlier of December 31, 2018 and 24 months after its month, less (c) related
assistance, (d) prescribed overhead and (e) amounts already renounced for them; **(12.602)** a renunciation is deemed not
made to the extent it exceeds (a) the consideration less other renunciations for the share, (b) its cumulative Canadian
development expense on the effective date less (12.601) renunciations for other shares that day or effective earlier,
or (c) where the (12.601) renunciations for the calendar year's expenses, of it and its associated corporations, exceed
$1,000,000. **(12.6011)** The taxable capital amount is its taxable capital employed in Canada for its last year ended more
than 30 days before, plus that of each corporation then associated with it; **(12.6012)** computed under 181.2(1) without
the investment allowance for corporations associated at that year end but not at the time; **(12.6013)** an amalgamated
corporation with no such year uses the total of its predecessors'. **(12.63)** Development expenses renounced under (12.62)
are the investor's, incurred on the effective date, and never the corporation's.

**66(12.67)** A corporation is deemed not to have renounced (a) expenses it was deemed to incur by an unrelated
corporation's renunciation; (b) (12.601) amounts to a trust, corporation or partnership with which it has a prohibited
relationship (unless renounced on by a corporation under (12.6)); (c) under (12.601), development expenses it got under
(12.62); (d) under (12.6), exploration expenses from a (12.601) renunciation to one with which it has a prohibited
relationship (unless ultimately renounced to an individual or to one without one). **(12.671)** A prohibited relationship
exists with (a) a trust in which the issuer or a related corporation is beneficially interested between the agreement
and issue; (b) a corporation related to the issuer immediately before the agreement; (c) a partnership if any of the
amount would, but for (12.7001), be the issuer's (or a corporation related to it, ignoring later flow-through shares)
exploration expense under 66.1(6)(h).

**66(12.68)** The selling instrument or agreement goes to the Minister with the prescribed form by the end of the month
after the month of the agreement or of first delivery, whichever is earlier. **(12.69)** A partnership incurring renounced
expenses files, before the end of the third month after the fiscal period, each member's share; **(12.6901)** otherwise it
is deemed not to have incurred the expense. **(12.691)** A partnership receiving assistance as agent files each member's
share by the end of the third month after the fiscal period or calendar year in which it becomes known; otherwise the
expense relating to it is deemed not incurred. **(12.7)** The corporation files the renunciation form before the end of the
month after the month of renunciation; **(12.7001)** otherwise (12.61) and (12.63) do not apply. **(12.701)** A corporation
receiving assistance as agent files the shareholders' shares by the end of the month after the month the entitlement is
known; **(12.702)** otherwise the expense is deemed not incurred by it.

**66(12.731)** For agreements in 2019 or 2020, (12.73)'s "end of the year" is that of the next year, and "before March of
the calendar year" is of the second calendar year. **(12.74)** A late document is deemed filed on time if filed within 90
days (or later, where the Minister considers it just and equitable) and the penalty is paid on filing. **(12.741)** A late
renunciation is deemed made at the end of the period if made within 90 days (or, at the Minister's discretion, later)
and the penalty is paid within 90 days after it. **(12.75)** The penalty is the lesser of $15,000 and the greater of $100
and ¼ of 1% of the expenses renounced or attributed in the document, of the assistance reported, or of the late
renunciation.

Months are counted from a fixed origin (12 a year); days likewise. Taxable capital, associations, relationships,
beneficial interests, the kinds of expense and assistance are given.
-/

namespace Canteen.ITA.FlowThroughRules

/-- (12.6001): the months after the agreement's month in which expenses may be incurred. Months count from January of
year 0, so `12 * y + (m - 1)` is month `m` of year `y`. -/
def windowMonths (agreementMonth : Nat) : Nat :=
  if 12 * 2018 + 2 ≤ agreementMonth && agreementMonth < 12 * 2021 then 36 else 24

/-- (12.6011)-(12.6013): a corporation counted in the taxable capital amount. -/
structure Capital where
  /-- Its taxable capital employed in Canada for its last year ended more than 30 days before, if any. -/
  tcec : Option Cents
  /-- (12.6012): the investment allowance attributable to corporations associated then but not now (added back). -/
  allowanceAddBack : Cents := 0
  /-- (12.6013): if it is an amalgamated corporation with no such year, its predecessors' amounts. -/
  predecessors : List Cents := []
  deriving Repr, DecidableEq

/-- (12.6012), (12.6013): one corporation's amount. -/
def Capital.amount (c : Capital) : Cents :=
  match c.tcec with
  | some t => t + c.allowanceAddBack
  | none => c.predecessors.sum

/-- (12.6011): the taxable capital amount: the corporation and those associated with it. -/
def taxableCapitalAmount (self : Capital) (associated : List Capital) : Cents :=
  self.amount + (associated.map (·.amount)).sum

/-- (12.601), (12.602): a renunciation of development expenses as exploration expenses. -/
structure CdeRenunciation where
  taxableCapital : Cents
  /-- The qualifying development expenses incurred in the window, by the effective date. -/
  specified : Cents
  /-- (c), (d), (e): assistance, prescribed overhead, and amounts already renounced for them. -/
  reductions : Cents := 0
  /-- (12.602)(a): the consideration for the share, and other renunciations for it. -/
  consideration : Cents
  otherForShare : Cents := 0
  /-- (12.602)(b): the cumulative development expense on the effective date, and (12.601) renunciations for other shares. -/
  ccde : Cents
  otherShares : Cents := 0
  /-- (12.602)(c): (12.601) renunciations already made for the calendar year's expenses by it and associated
  corporations. -/
  groupYear : Cents := 0
  purported : Cents
  deriving Repr, DecidableEq

/-- (12.601), (12.602): the amount effectively renounced. -/
def CdeRenunciation.effective (r : CdeRenunciation) : Cents :=
  if r.taxableCapital ≤ 15000000_00 then
    min r.purported (min (r.specified - r.reductions)
      (min (r.consideration - r.otherForShare) (min (r.ccde - r.otherShares) (1000000_00 - r.groupYear))))
  else 0

/-- (12.671): the investor. -/
inductive Investor where
  | individual
  /-- (a): the issuer or a related corporation is beneficially interested in it between the agreement and issue. -/
  | trust (issuerInterested : Bool)
  /-- (b): related to the issuer immediately before the agreement. -/
  | corporation (relatedBefore : Bool)
  /-- (c): any of the amount would (but for (12.7001)) be the issuer's or a related corporation's 66.1(6)(h) expense. -/
  | partnership (flowsBack : Bool)
  deriving Repr, DecidableEq

/-- (12.671): a prohibited relationship. -/
def Investor.prohibited : Investor → Bool
  | .individual => false
  | .trust b | .corporation b | .partnership b => b

/-- (12.67): the source of the expenses renounced. -/
inductive Source where
  | own
  /-- (a): deemed incurred because of an unrelated corporation's renunciation. -/
  | fromUnrelated
  | fromRelated
  /-- (c): development expenses received under (12.62). -/
  | viaCde
  /-- (d): exploration expenses received under (12.601). -/
  | via601 (ultimatelyToIndividualOrUnprohibited : Bool)
  deriving Repr, DecidableEq

/-- (12.67): whether a renunciation stands. `under601` for (12.601), else (12.6) or (12.62). -/
def standing (under601 : Bool) (src : Source) (to : Investor) (onwardUnder126 : Bool := false) : Bool :=
  match src with
  | .fromUnrelated => false
  | .viaCde => !under601
  | .via601 ok => under601 || !to.prohibited || ok
  | _ => !(under601 && to.prohibited && !onwardUnder126)

/-- The documents. -/
inductive Document where
  /-- (12.68): the selling instrument; the earlier of the agreement month and the first delivery month. -/
  | sellingInstrument (month : Nat)
  /-- (12.69), (12.691)(a): a partnership's form, by fiscal period end month. -/
  | partnershipForm (periodEndMonth : Nat)
  /-- (12.7): the renunciation form, by the month of renunciation. -/
  | renunciation (month : Nat)
  /-- (12.701): the corporation's assistance form, by the month the entitlement is known. -/
  | assistance (month : Nat)
  deriving Repr, DecidableEq

/-- The last month in which the document may be filed. -/
def Document.dueMonth : Document → Nat
  | .sellingInstrument m => m + 1
  | .partnershipForm m => m + 3
  | .renunciation m => m + 1
  | .assistance m => m + 1

/-- (12.75): the penalty, for an amount (expenses renounced or attributed, assistance, or the late renunciation). -/
def penalty (amount : Cents) : Cents := min 15000_00 (max 100_00 (amount / 400))

/-- (12.74), (12.741): whether a late filing or renunciation is deemed on time. -/
def lateOk (daysLate : Nat) (justAndEquitable penaltyPaid : Bool) : Bool :=
  daysLate = 0 || ((daysLate ≤ 90 || justAndEquitable) && penaltyPaid)

/-- (12.6901), (12.691)(c), (12.7001), (12.702): the consequence of a document not (deemed) filed on time: the expense
counted, nil if the filing failed. -/
def afterFiling (expense : Cents) (filedOrDeemed : Bool) : Cents := if filedOrDeemed then expense else 0

/-- (12.731): the year of the (12.73) "end of the year" test for an agreement made in `year`. -/
def lookbackTestYear (year : Nat) : Nat := if year = 2019 || year = 2020 then year + 1 else year

/-- (12.75): the penalty is at least $100 and at most $15,000. -/
private theorem penNat (a : Nat) : 10000 ≤ min 1500000 (max 10000 (a / 400)) := by omega

theorem penalty_ge (a : Cents) : 100_00 ≤ penalty a := penNat a

theorem penalty_le (a : Cents) : penalty a ≤ 15000_00 := Nat.min_le_left _ _

/-- (12.602)(c): never more than $1,000,000. -/
theorem cde_le_million (r : CdeRenunciation) : r.effective ≤ 1000000_00 := by
  unfold CdeRenunciation.effective; split
  · exact Nat.le_trans (Nat.min_le_right _ _) (Nat.le_trans (Nat.min_le_right _ _)
      (Nat.le_trans (Nat.min_le_right _ _) (Nat.le_trans (Nat.min_le_right _ _) (Nat.sub_le _ _))))
  · exact Nat.zero_le _

/-- (12.601)(a.1): over $15,000,000 of taxable capital: nothing. -/
theorem large_nil (r : CdeRenunciation) (h : 15000000_00 < r.taxableCapital) : r.effective = 0 := by
  have : ¬ r.taxableCapital ≤ 15000000_00 := Nat.not_le.mpr h
  simp [CdeRenunciation.effective, this]

/-- (12.67)(a): expenses from an unrelated corporation never pass on. -/
theorem unrelated_out (u : Bool) (to : Investor) (o : Bool) : standing u .fromUnrelated to o = false := rfl

/-- (12.74): within 90 days with the penalty paid, on time. -/
theorem within_90 (d : Nat) (j : Bool) (h : d ≤ 90) : lateOk d j true = true := by
  simp [lateOk, h]

def explain (r : CdeRenunciation) : Finding :=
  ⟨r.effective > 0,
    [⟨s!"Taxable capital amount {r.taxableCapital}, at most $15,000,000: {decide (r.taxableCapital ≤ 15000000_00)}.",
      "ITA 66(12.601)(a.1), (12.6011)"⟩,
     ⟨s!"Specified expenses less reductions: {r.specified - r.reductions}.", "ITA 66(12.601)(c)-(e)"⟩,
     ⟨s!"Consideration less other renunciations: {r.consideration - r.otherForShare}.", "ITA 66(12.602)(a)"⟩,
     ⟨s!"Cumulative development expense less other shares: {r.ccde - r.otherShares}.", "ITA 66(12.602)(b)"⟩,
     ⟨s!"Room in the $1,000,000 group limit: {1000000_00 - r.groupYear}.", "ITA 66(12.602)(c)"⟩,
     ⟨s!"Renounced: {r.effective}.", "ITA 66(12.601)"⟩], []⟩

end Canteen.ITA.FlowThroughRules
