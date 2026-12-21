import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# FHSAs: the arrangement's conditions, the trust's tax, transfers, death and cessation (146.6(2) to (4), (8) to (18))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-146.6-administration.txt`):

**146.6(2)** A qualifying arrangement must (a) be kept for the holder's exclusive benefit; (b) give no one but the
holder and issuer rights over distributions and investing; (c) allow contributions only by the holder; (d) permit
distributions to reduce 207.021 tax; (e) transfer to the holder's other FHSA, RRSP or RRIF on direction; (f) as a trust,
not borrow; (g) end after the maximum participation period; (h) give a depositary issuer no right of offset; and (i)
meet prescribed conditions. **(3)** The trust pays tax only on income from businesses and non-qualified investments,
with gains in full; **(4)** the holder is jointly liable for the business part, and the issuer only up to the trust's
property it controls plus distributions after the assessment. **(8)** A transfer under (7) is neither included nor
deducted; **(9)** any other transfer to an FHSA, RRSP or RRIF is received by the holder and contributed; **(10)** a
partly qualifying transfer is split. **(11)** Pledging trust property puts its fair market value in the holder's income;
**(12)** when the pledge ends, that amount less the trust's net loss is deductible. **(13)** A surviving spouse or
common-law partner named successor holder takes the FHSA as a new arrangement, unless a qualifying survivor makes no
contributions or withdrawals and moves it to an RRSP or RRIF or takes it by the end of the year after the death, or the
survivor is not a qualifying individual. **(14)** Distributions to beneficiaries on death are their income. **(15)** An
estate payment to a survivor, or to the survivor's FHSA, RRSP or RRIF, may by joint designation be treated as from the
FHSA, up to the survivor's amount, reducing the legal representative's distribution. **(16)** An arrangement stops being
an FHSA at the earliest of the end of the last holder's participation period, the end of the year after the last
holder's death, ceasing to qualify, and maladministration, or a later time the Minister specifies. **(17)** On ceasing,
the fair market value is received by the living holder (or distributed to the beneficiaries), and the trust is deemed to
dispose of and reacquire its property. **(18)** Information returns are prescribed by regulation.

Times are year numbers; the arrangement's terms, the trust's income, the issuer's holdings and the survivor's status are
given.
-/

namespace Canteen.ITA.FhsaAdministration

open Canteen

structure Terms where
  exclusiveBenefit : Bool
  noThirdPartyRights : Bool
  onlyHolderContributes : Bool
  permits207021Distributions : Bool
  transfersOnDirection : Bool
  /-- `true` if the arrangement is not a trust, or is a trust that may not borrow. -/
  noBorrowing : Bool
  endsAfterParticipation : Bool
  noOffset : Bool
  meetsPrescribed : Bool
  deriving Repr, DecidableEq

def conditions (t : Terms) : List (Bool × String) :=
  [(t.exclusiveBenefit, "ITA 146.6(2)(a)"), (t.noThirdPartyRights, "ITA 146.6(2)(b)"),
   (t.onlyHolderContributes, "ITA 146.6(2)(c)"), (t.permits207021Distributions, "ITA 146.6(2)(d)"),
   (t.transfersOnDirection, "ITA 146.6(2)(e)"), (t.noBorrowing, "ITA 146.6(2)(f)"),
   (t.endsAfterParticipation, "ITA 146.6(2)(g)"), (t.noOffset, "ITA 146.6(2)(h)"),
   (t.meetsPrescribed, "ITA 146.6(2)(i)")]

def qualifying (t : Terms) : Bool := (conditions t).all Prod.fst

/-- (3): the trust's taxable amount (business and non-qualified investment income, gains in full). -/
def trustTaxable (businessIncome nonQualifiedIncome : Cents) : Cents := businessIncome + nonQualifiedIncome

/-- (4)(b): the most the issuer can be made to pay for the business tax. -/
def issuerLiability (tax propertyControlled distributionsAfterNotice : Cents) : Cents :=
  min tax (propertyControlled + distributionsAfterNotice)

/-- (8) to (10): a transfer split into the part under (7) (neither included nor deducted) and the rest (received by the
holder and contributed). -/
def splitTransfer (amount underSeven : Cents) : Cents × Cents := (min amount underSeven, amount - min amount underSeven)

/-- (11), (12): the inclusion on pledging, and the deduction when the pledge ends. -/
def pledgeInclusion (fmv : Cents) : Cents := fmv
def releaseDeduction (included netLoss : Cents) : Cents := included - netLoss

/-- (13): the surviving successor holder. -/
structure Survivor where
  qualifyingIndividual : Bool
  contributesAfter : Bool
  withdrawsAfter : Bool
  /-- The balance goes to the survivor's RRSP or RRIF, or is distributed, by the end of the year after the death. -/
  timelyExit : Bool
  deriving Repr, DecidableEq

/-- Whether the survivor is deemed to have entered into a new arrangement (and so carries on the FHSA). -/
def newArrangement (s : Survivor) : Bool :=
  s.qualifyingIndividual && !(!s.contributesAfter && !s.withdrawsAfter && s.timelyExit)

/-- (15): the designated part of an estate payment (up to the survivor's amount), and the legal representative's
distribution after the designation. -/
def designated (payment survivorsAmount : Cents) : Cents := min payment survivorsAmount
def representativeIncluded (distributed designatedTotal : Cents) : Cents := distributed - designatedTotal

/-- (16): the year the arrangement ceases to be an FHSA. -/
def ceaseYear (participationEnd : Nat) (deathPlusOne disqualified maladministered : Option Nat)
    (ministerLater : Option Nat) : Nat :=
  let earliest := [deathPlusOne, disqualified, maladministered].foldl
    (fun acc o => match o with | some y => min acc y | none => acc) participationEnd
  match ministerLater with
  | some y => max earliest y
  | none => earliest

/-- (17)(b), (c): who is deemed to receive the fair market value on cessation. -/
inductive Recipient where
  | holder | beneficiaries
  deriving Repr, DecidableEq

def cessationRecipient (holderAlive : Bool) : Recipient := if holderAlive then .holder else .beneficiaries

def explain (t : Terms) : Finding :=
  ⟨qualifying t,
    (conditions t).map (fun c =>
      ⟨if c.1 then "The arrangement meets this condition." else "The arrangement fails this condition.", c.2⟩),
    ["the arrangement's terms"]⟩

/-! ## Truths -/

/-- The two parts of a transfer add up to it. -/
theorem split_adds (a u : Cents) : (splitTransfer a u).1 + (splitTransfer a u).2 = a := by
  have key : ∀ x y : Nat, min x y + (x - min x y) = x := by intro x y; omega
  exact key a u

/-- The issuer never pays more than the trust's property it controls plus later distributions. -/
theorem issuer_capped (t p d : Cents) : issuerLiability t p d ≤ p + d := Nat.min_le_right _ _

/-- A survivor who is not a qualifying individual never carries on the FHSA. -/
theorem nonqualifying_survivor (s : Survivor) (h : s.qualifyingIndividual = false) : newArrangement s = false := by
  simp [newArrangement, h]

/-- Without a ministerial extension, the FHSA ends no later than the participation period. -/
theorem cease_le (p : Nat) (a b c : Option Nat) : ceaseYear p a b c none ≤ p := by
  simp only [ceaseYear, List.foldl]
  cases a <;> cases b <;> cases c <;> simp <;> omega

/-- `explain` concludes qualifying exactly when the arrangement is. -/
theorem explain_sound (t : Terms) : (explain t).conclusion = qualifying t := rfl

end Canteen.ITA.FhsaAdministration
