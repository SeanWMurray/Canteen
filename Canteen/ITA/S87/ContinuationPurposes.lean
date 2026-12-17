import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Subsections 87(2) and (9): the purposes for which an amalgamated corporation continues its predecessors, and the deemings for
# options, taxable dividends, depreciable property, controlled corporations, reserves and carried-over accounts

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-87-2-continuation-purposes.txt`):

Many paragraphs of **87(2)** say that, for the purposes of named provisions, "the new corporation is deemed to be the
same corporation as, and a continuation of, each predecessor corporation". They are listed here, each with the
provisions it names: (e.5), (g.1), (g.2), (g.4), (g.5), (g.6) (unless one of the main purposes of the amalgamation is
to qualify for or increase the 125.7 wage or rent subsidy), (g.7), (g.8), (h.1), (j.2) to (j.7), (j.9), (j.91) (not for
the fiscal period, or tax for years ending before the amalgamation), (j.92) to (j.97), (l.21), (l.3) (property taken,
destroyed or a former business property, for 13, 44 and "former business property"), (l.4), (l.5), (m.1), (m.2), (q),
(y), (z.2), (bb.1) (for 39.1, where the predecessor and the new corporation are both investment, mortgage investment or
mutual fund corporations), (kk)(ii), (ll), (qq) (not for the fiscal period or a predecessor's tax), (qq.1), (rr), (ss),
(tt) and (uu). (l.2) extends "predecessor corporation" for (l.1) to the predecessors of a predecessor; (s.1) makes the
new corporation a SIFT wind-up corporation if a predecessor was one.

**(d.1)** Depreciable property (not of a prescribed class) acquired from a predecessor is deemed acquired before 1972 at
the predecessor's actual cost, with the predecessor's allowances under 20(1)(a) deemed allowed to the new corporation.
**(j.1)** A predecessor's 12(1)(r) inclusion for its last year is deemed the new corporation's for a year just before its
first, for 20(1)(ii). **(o)** For 49(2), an option a predecessor granted that expires after the amalgamation is deemed
granted by the new corporation, its proceeds received by it, and the grantee at (or not at) arm's length with it as with
the predecessor when granted. **(t)** For 88(2.1), capital property a predecessor owned on December 31, 1971 is deemed
acquired before 1972 at the predecessor's actual cost. **(u)** On a foreign affiliate's shares acquired from a
predecessor, the predecessor's section 92 adjustments and its exempt dividends (for 93(2.01) to (2.31)) are the new
corporation's. **(x)** For 112(3) to (4.22), a predecessor's deductible taxable dividends, and its other dividends, on a
share are deemed received by the new corporation, and a share acquired from a predecessor is deemed owned by the new
corporation while the predecessor owned it. **(kk)** For 40(2)(h), a corporation a predecessor controlled, and the new
corporation controls, is deemed controlled since the predecessor acquired control; and where the predecessor and the new
corporation are controlled by the same corporation, the new corporation continues the predecessor. **(ll)** For the
20(1)(n) reserve and the 40(1)(a)(iii) and 44(1)(e)(iii) claims on a predecessor's disposition, it continues the
predecessor. **(bb), (cc), (nn), (pp)** The new corporation's capital gains dividend account and refundable capital gains
tax on hand (a mutual fund or investment corporation), allowable refundable tax on hand (a non-resident-owned investment
corporation), refundable Part VII tax on hand and cumulative offset account add each predecessor's (for (nn) and (pp),
less its refund or deduction for its last year).

**87(9)(a.1) to (a.5)** On a triangular amalgamation, the parent's shares are the new corporation's for 87(4.1) and
(4.2), its listed rights for 87(4.3), its shares and share obligations for 87(4.4)(d), the parent reads for the new
corporation in 87(5), new corporation shares the parent acquires are new shares for 87(9)(c), and the parent or the
public corporation reads for the new corporation in 87(10).

Which provisions apply, costs, allowances, days and accounts are given.
-/

namespace Canteen.ITA.ContinuationPurposes

open Canteen

/-! ## The table -/

structure Deeming where
  /-- The paragraph of 87(2). -/
  para : String
  /-- The provisions it names, as cited. -/
  purposes : List String
  /-- Any limit on it. -/
  limit : String := ""
  deriving Repr, DecidableEq, Inhabited

/-- Every 87(2) paragraph deeming the new corporation the same corporation as, and a continuation of, its predecessors. -/
def table : List Deeming :=
  [ ⟨"(e.5)", ["112(5)", "112(5.1)", "112(5.2)", "112(5.4)", "142.2(1) mark-to-market property"], ""⟩,
    ⟨"(g.1)", ["12.4", "26", "97(3)", "256.1"], ""⟩,
    ⟨"(g.2)", ["142.4(4)(c)", "142.4(4)(d)", "142.51(11)", "142.6(1)"], ""⟩,
    ⟨"(g.4)", ["40(3.5)(c)"], "for a share a predecessor acquired"⟩,
    ⟨"(g.5)", ["135"], ""⟩,
    ⟨"(g.6)", ["125.7"], "unless a main purpose is to qualify for or increase the 125.7(2) to (2.2) overpayment"⟩,
    ⟨"(g.7)", ["6(2.2)", "6(2.3)"], ""⟩,
    ⟨"(g.8)", ["127.43"], ""⟩,
    ⟨"(h.1)", ["61.4", "79(3) F", "80(1) forgiven amount", "80.03(7)", "80.04"], ""⟩,
    ⟨"(j.2)", ["18(9)", "18(9.01)", "18.1", "20(1)(mm)"], ""⟩,
    ⟨"(j.3)", ["12(1)(n.1)", "12(1)(n.2)", "12(1)(n.3)", "20(1)(r)", "20(1)(s)", "20(1)(oo)", "20(1)(pp)", "32.1",
      "104(13)(b)", "144.1(4)", "144.1(5)", "144.1(6)", "144.1(7)", "Part XI.3"], ""⟩,
    ⟨"(j.4)", ["12(3)", "12(9)", "12.2", "20(19)", "148(9) adjusted cost basis"], ""⟩,
    ⟨"(j.5)", ["20(1)(z)", "20(1)(z.1)"], ""⟩,
    ⟨"(j.6)", ["12(1)(t)", "12(1)(x)", "12(2.2)", "13(7.1)", "13(7.4)", "13(24)", "13(27)(b)", "13(28)(c)", "13(29)",
      "18(9.1)", "20(1)(e)", "20(1)(e.1)", "20(1)(v)", "20(1)(hh)", "20.1", "32", "37(1)(c)", "39(13)",
      "53(2)(c)(vi)", "53(2)(h)(ii)", "53(2)(s)", "53(2.1)", "66(11.4)", "66.7(11)", "84.1(2.31)", "84.1(2.32)",
      "110.61", "110.62", "127(10.2)", "127(10.31)", "127(10.32)", "139.1", "152(4.3)", "13(21) undepreciated capital cost D",
      "66.1(6) cumulative Canadian exploration expense L", "248(1) qualifying business transfer",
      "248(1) qualifying cooperative conversion"], ""⟩,
    ⟨"(j.7)", ["74.4", "74.5"], ""⟩,
    ⟨"(j.9)", ["125.3"], ""⟩,
    ⟨"(j.91)", ["181.1(4)", "190.1(3)"], "not for the fiscal period, or tax for years ending before the amalgamation"⟩,
    ⟨"(j.92)", ["125(5.1)", "157.1(1) eligible corporation"], ""⟩,
    ⟨"(j.93)", ["12(1)(z.1)", "12(1)(z.2)", "20(1)(ss)", "20(1)(tt)", "107.3", "127.41"], ""⟩,
    ⟨"(j.94)", ["125.4", "125.5"], ""⟩,
    ⟨"(j.95)", ["94", "94.1", "94.2"], ""⟩,
    ⟨"(j.96)", ["125.6"], ""⟩,
    ⟨"(j.97)", ["110(0.1)", "110(1)(e)", "110(1.31)"], ""⟩,
    ⟨"(l.21)", ["61.3", "80(1) unrecognized loss", "80.01(10)"], ""⟩,
    ⟨"(l.3)", ["13", "44", "248(1) former business property"],
      "for a predecessor's property taken, destroyed or a former business property, and its replacement"⟩,
    ⟨"(l.4)", ["13(4.3)", "20(16.1)(b)"], ""⟩,
    ⟨"(l.5)", ["143.4"], ""⟩,
    ⟨"(m.1)", ["40(1.01)"], ""⟩,
    ⟨"(m.2)", ["248(35)"], ""⟩,
    ⟨"(q)", ["147", "147.1", "147.2"], ""⟩,
    ⟨"(y)", ["84(1)", "84(10)"], ""⟩,
    ⟨"(z.2)", ["Part III", "Part III.1"], ""⟩,
    ⟨"(bb.1)", ["39.1"], "where both are investment, mortgage investment or mutual fund corporations"⟩,
    ⟨"(kk)(ii)", ["40(2)(h)"], "where the same corporation controls the predecessor before and the new corporation after"⟩,
    ⟨"(ll)", ["20(1)(n)", "40(1)(a)(iii)", "44(1)(e)(iii)"], "for a predecessor's disposition"⟩,
    ⟨"(qq)", ["127(9) investment tax credit"], "not for the fiscal period or a predecessor's tax"⟩,
    ⟨"(qq.1)", ["127.44", "127.45", "127.48", "127.49", "127.491", "Part XII.7"], ""⟩,
    ⟨"(rr)", ["112(2.9)", "191(4)", "191.1(2)", "191.1(4)"], ""⟩,
    ⟨"(ss)", ["191.3"], ""⟩,
    ⟨"(tt)", ["80.3(3)", "80.3(5)"], ""⟩,
    ⟨"(uu)", ["12(1)(x.1)", "111(8) non-capital loss D.1", "111(10)", "111(11)"], ""⟩ ]

/-- 87(9)(a.1) to (a.5): on a triangular amalgamation, the parent's shares (or rights, or the parent) stand in for the new
corporation's for these provisions. -/
def triangular : List Deeming :=
  [ ⟨"87(9)(a.1)", ["87(4.1)", "87(4.2)"], "a parent share issued for a predecessor share is a new corporation share"⟩,
    ⟨"87(9)(a.2)", ["87(4.3)"], "a listed right to acquire a parent share is one to acquire a new corporation share"⟩,
    ⟨"87(9)(a.21)", ["87(4.4)(d)(i)"], "parent shares received, and the parent's obligation to issue shares, are the new corporation's"⟩,
    ⟨"87(9)(a.3)", ["87(5)"], "\"the new corporation\" reads as \"the parent\""⟩,
    ⟨"87(9)(a.4)", ["87(9)(c)"], "new corporation shares the parent acquires are new shares"⟩,
    ⟨"87(9)(a.5)", ["87(10)"], "the parent, or the public corporation, reads for \"the new corporation\""⟩ ]

/-- The 87(9) paragraphs adapting a provision to a triangular amalgamation. -/
def triangularFor (provision : String) : List String :=
  (triangular.filter (·.purposes.contains provision)).map (·.para)

/-- The paragraphs of 87(2) under which the new corporation continues its predecessors for a provision. -/
def paragraphsFor (provision : String) : List String :=
  (table.filter (·.purposes.contains provision)).map (·.para)

/-- Whether it continues them for the provision: (g.6) not where a main purpose is the 125.7 subsidy. -/
def continues (provision : String) (subsidyPurpose : Bool := false) : Bool :=
  !(paragraphsFor provision).isEmpty && !(provision == "125.7" && subsidyPurpose)

/-! ## Options, (o) -/

structure GrantedOption where
  grantedBy : String
  proceeds : Cents
  /-- Whether the grantee dealt at arm's length with the predecessor when it was granted. -/
  armsLength : Bool
  /-- Whether it expires after the amalgamation. -/
  expiresAfter : Bool
  deriving Repr, DecidableEq, Inhabited

/-- (o): for 49(2), the option as the new corporation's, if it expires after the amalgamation. -/
def GrantedOption.continued (o : GrantedOption) (newCorporation : String) : GrantedOption :=
  if o.expiresAfter then { o with grantedBy := newCorporation } else o

/-! ## Taxable dividends and holding periods, (x) -/

structure HeldShare where
  /-- Days the predecessor owned it, and the new corporation after. -/
  predecessorDays : Nat
  newDays : Nat
  /-- Taxable dividends deductible to the predecessor under 112 or 138(6), and other dividends, received on it. -/
  predecessorDeductible : Cents := 0
  predecessorOther : Cents := 0
  newDeductible : Cents := 0
  newOther : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- (x)(iii): the new corporation's period of ownership, for 112(3) to (4.22). -/
def HeldShare.days (s : HeldShare) : Nat := s.predecessorDays + s.newDays

/-- (x)(i): the deductible taxable dividends counted as the new corporation's. -/
def HeldShare.deductible (s : HeldShare) : Cents := s.predecessorDeductible + s.newDeductible

/-- (x)(ii): the other dividends counted as the new corporation's. -/
def HeldShare.other (s : HeldShare) : Cents := s.predecessorOther + s.newOther

/-! ## Depreciable property, (d.1), and pre-1972 capital property, (t) -/

structure Depreciable where
  actualCost : Cents
  /-- Allowances under 20(1)(a) allowed to the predecessor for it. -/
  allowed : Cents
  prescribedClass : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- (d.1): the new corporation's actual cost and the allowances deemed allowed to it, unless of a prescribed class. -/
def Depreciable.continued (d : Depreciable) : Option (Cents × Cents) :=
  if d.prescribedClass then none else some (d.actualCost, d.allowed)

/-! ## Control, (kk)(i) -/

/-- (kk)(i): for 40(2)(h), when the new corporation acquired control of a corporation the predecessor controlled
(yyyymmdd). -/
def controlAcquired (predecessorAcquired amalgamation : Nat) (predecessorControlledBefore newControlsAfter : Bool) : Nat :=
  if predecessorControlledBefore && newControlsAfter then predecessorAcquired else amalgamation

/-! ## Carried-over accounts, (bb), (cc), (nn), (pp) -/

structure Account where
  /-- The predecessor's account at the end of its last year (or immediately before the amalgamation). -/
  balance : Cents
  /-- (nn), (pp): its refund, or deduction, for its last year. -/
  usedInLastYear : Cents := 0
  deriving Repr, DecidableEq, Inhabited

/-- The addition to the new corporation's account. -/
def addition (predecessors : List Account) : Cents := (predecessors.map fun a => a.balance - a.usedInLastYear).sum

def explain (provision : String) (subsidyPurpose : Bool := false) : Finding :=
  ⟨continues provision subsidyPurpose, [
    match paragraphsFor provision with
    | [] => ⟨s!"No paragraph of 87(2) deems the new corporation to continue its predecessors for {provision}.", "ITA 87(2)"⟩
    | ps => if provision == "125.7" && subsidyPurpose then
        ⟨"A main purpose of the amalgamation is the 125.7 subsidy: (g.6) does not apply.", "ITA 87(2)(g.6)"⟩
      else ⟨s!"For {provision}, the new corporation is the same corporation as, and a continuation of, each predecessor.",
        String.intercalate ", " (ps.map ("ITA 87(2)" ++ ·))⟩], []⟩

/-! ## Truths -/

/-- For 84(1), and so the contributed surplus of a predecessor, the new corporation continues it, under (y). -/
theorem contributed_surplus : paragraphsFor "84(1)" = ["(y)"] := by decide

/-- For the stop-loss rules' 112(2.9) and Part VI.1, under (rr); for Parts III and III.1, under (z.2). -/
theorem preferred_shares : paragraphsFor "191.1(2)" = ["(rr)"] ∧ paragraphsFor "Part III" = ["(z.2)"] := by decide

/-- On a triangular amalgamation, 87(5) reads with the parent, under (a.3). -/
theorem triangular_options : triangularFor "87(5)" = ["87(9)(a.3)"] := by decide

/-- The 125.7 subsidy: continued, unless that is a main purpose. -/
theorem subsidy_purpose : continues "125.7" = true ∧ continues "125.7" true = false := by decide

/-- (x): the new corporation's ownership period covers the predecessor's. -/
theorem days_ge (s : HeldShare) : s.predecessorDays ≤ s.days := Nat.le_add_right _ _

/-- (o): the grantee's arm's length standing, and the proceeds, carry over. -/
theorem option_kept (o : GrantedOption) (n : String) :
    (o.continued n).armsLength = o.armsLength ∧ (o.continued n).proceeds = o.proceeds := by
  unfold GrantedOption.continued; split <;> simp

/-- An option expiring before the amalgamation stays the predecessor's. -/
theorem option_before (o : GrantedOption) (n : String) (h : o.expiresAfter = false) : o.continued n = o := by
  simp [GrantedOption.continued, h]

/-- The carried-over accounts never exceed the predecessors' balances. -/
theorem addition_le (ps : List Account) : addition ps ≤ (ps.map (·.balance)).sum := by
  induction ps with
  | nil => exact Nat.le_refl _
  | cons a ps ih =>
    simp only [addition, List.map_cons, List.sum_cons] at *
    exact Nat.add_le_add (Nat.sub_le _ _) ih

/-- `explain` concludes what `continues` decides. -/
theorem explain_sound (p : String) (b : Bool) : (explain p b).conclusion = continues p b := rfl

end Canteen.ITA.ContinuationPurposes
