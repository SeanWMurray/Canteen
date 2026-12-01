import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.Core.Answer

/-!
# Subsection 118.2(2): what a medical expense is

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-118.2-2.txt`):

**118.2(2)** A medical expense of an individual is an amount paid for one of the purposes in paragraphs (a) to (v), for
a patient who is the individual, the spouse or common-law partner, or a dependant (118(6)). Each paragraph is a kind
below, with its conditions summarized; whether they are met (certifications, prescriptions, the payee's business,
reasonableness, and the like) is given as one fact or judgment call for each expense.

Most paragraphs allow the amount paid. The exceptions computed here: (b.1) attendant care, at most $10,000 for the year
($20,000 in the year of death), in `MedicalExpenseRules`; (l.5) moving expenses, at most $2,000 for the move among all
claimants; (l.7) a van adapted for a wheelchair, the lesser of $5,000 and 20% of its price less any part claimed under
(m); (m) a prescribed device, at most the prescribed amount; (q) private health services plan premiums, less any part
deducted under 20.01(1); (r) gluten-free food, only the incremental cost. (g) and (h) are in `MedicalExpenseRules`.
-/

namespace Canteen.ITA.MedicalExpenseList

/-- The paragraph of 118.2(2) an expense falls under. -/
inductive Kind where
  /-- (a) to a medical practitioner, dentist or nurse, or a public or licensed private hospital, for medical or dental
  services in the year. -/
  | practitioner
  /-- (b) one full-time attendant (not the spouse, 18 or over), or full-time nursing home care, for a patient who would
  qualify for the disability credit but for 118.3(1)(c). -/
  | fullTimeAttendantDTC
  /-- (b.1) attendant care in Canada for a disability credit patient, not claimed elsewhere, attendant not the spouse and
  18 or over, receipts with the SIN (capped for the year: `attendantCareTotal`). -/
  | attendantCare
  /-- (b.2) care or supervision in a group home in Canada for those with severe and prolonged impairments, for a disability
  credit patient, not claimed elsewhere, receipts with the SIN. -/
  | groupHome
  /-- (c) one full-time attendant in the patient's home, the patient certified as dependent on others for an indefinite
  period and needing a full-time attendant; the attendant not the spouse, 18 or over; receipts with the SIN. -/
  | fullTimeAttendantHome
  /-- (d) full-time nursing home care, the patient certified as lacking normal mental capacity and dependent on others. -/
  | nursingHome
  /-- (e) care (or care and training) at a school or institution with the special equipment, facilities or personnel the
  patient's certified handicap requires. -/
  | specialCare
  /-- (f) an ambulance to or from a hospital. -/
  | ambulance
  /-- (g) fares for medical travel of 40 km or more (`MedicalExpenseRules.Trip`). -/
  | transport
  /-- (h) other reasonable travel expenses for medical travel of 80 km or more (`MedicalExpenseRules.Trip`). -/
  | travel
  /-- (i) an artificial limb, iron lung, rocking bed, wheelchair, crutches, spinal or limb brace, ileostomy or colostomy
  pad, truss, artificial eye, laryngeal speaking aid, hearing aid, artificial kidney machine, phototherapy equipment, or
  oxygen concentrator. -/
  | listedDevice
  /-- (i.1) diapers, briefs, catheters, trays, tubing or other products for incontinence from illness, injury or affliction. -/
  | incontinence
  /-- (j) eyeglasses or other vision devices prescribed by a medical practitioner or optometrist. -/
  | vision
  /-- (k) oxygen equipment, insulin, oxygen, liver extract or vitamin B12 for pernicious anaemia, prescribed. -/
  | oxygenInsulin
  /-- (l) a specially trained service animal (for severe mental impairment, trained for specific tasks, not emotional
  support), its care and maintenance, and travel, board and lodging to train with it, for a patient who is blind,
  profoundly deaf, or has severe autism, diabetes, epilepsy, mental impairment or impairment of the arms or legs. -/
  | serviceAnimal
  /-- (l.1) for a bone marrow or organ transplant: reasonable costs of finding a donor and arranging it, and reasonable
  travel, board and lodging of the donor, the patient and one companion each. -/
  | transplant
  /-- (l.2) reasonable renovations to the dwelling of a patient lacking normal physical development or with a severe and
  prolonged mobility impairment, for access or mobility, not typically increasing its value, nor normally incurred by
  others. -/
  | renovation
  /-- (l.21) the same, as incremental costs of building the patient's principal residence. -/
  | construction
  /-- (l.3) rehabilitative therapy, including lip reading and sign language training, for hearing or speech loss. -/
  | rehabilitation
  /-- (l.4) sign language interpretation or real-time captioning, paid to a business providing them. -/
  | signLanguage
  /-- (l.41) note-taking services, certified as required, paid to a business. -/
  | noteTaking
  /-- (l.42) voice recognition software, certified as required for a physical impairment. -/
  | voiceRecognition
  /-- (l.43) reading services for the blind or severely learning disabled, certified, paid to a business. -/
  | reading
  /-- (l.44) deaf-blind intervening services, paid to a business. -/
  | deafBlind
  /-- (l.5) reasonable moving expenses (62(3), not deducted under 62) to a more accessible dwelling, at most $2,000 for the
  move among all claimants: `claimedByOthers` is what others claim for it. -/
  | moving (claimedByOthers : Cents)
  /-- (l.6) reasonable driveway alterations for a patient with a severe and prolonged mobility impairment, for bus access. -/
  | driveway
  /-- (l.7) a van adapted (when acquired or within 6 months) to carry a patient who uses a wheelchair: the lesser of
  $5,000 and 20% of the price less any part claimed under (m) (`mPortion`). -/
  | van (mPortion : Cents)
  /-- (l.8) reasonable training of the individual or a relative in caring for a related person in the household or
  dependent on the individual (not paid to the spouse or a minor). -/
  | caregiverTraining
  /-- (l.9) therapy for a disability credit patient's severe and prolonged impairment, prescribed and supervised by a
  medical doctor, nurse practitioner, psychologist (mental) or occupational therapist (physical); payee not the spouse, 18
  or over; receipts with the SIN. -/
  | therapy
  /-- (l.91) tutoring supplementary to primary education, for a learning disability or mental impairment, certified,
  paid to a business serving unrelated people. -/
  | tutoring
  /-- (l.92) designing an individualized therapy plan for a severe and prolonged impairment, as the paragraph sets out. -/
  | therapyPlan
  /-- (m) a prescribed device or equipment (Regulations 5700), prescribed by a medical practitioner, not in another
  paragraph, meeting the prescribed conditions, up to any prescribed amount (`cap`). -/
  | prescribedDevice (cap : Option Cents)
  /-- (n) prescription drugs recorded by a pharmacist, or drugs prescribed by regulation. -/
  | drugs
  /-- (o) laboratory, radiological or other diagnostic procedures, prescribed by a medical practitioner or dentist. -/
  | diagnostic
  /-- (p) dentures, to a licensed dental mechanic. -/
  | denture
  /-- (q) private health services plan premiums for the individual, spouse and related household members, less any part
  deducted under 20.01(1) (`deducted`). -/
  | privateHealthPlan (deducted : Cents)
  /-- (r) the incremental cost of gluten-free food for a certified celiac patient: `comparable` is the cost of the
  comparable products. -/
  | glutenFree (comparable : Cents)
  /-- (s) drugs under Health Canada's Special Access Programme. -/
  | specialAccessDrugs
  /-- (t) medical devices under the Special Access Programme. -/
  | specialAccessDevices
  /-- (u) medical cannabis from a licensed seller, for the holder of a medical document. -/
  | cannabis
  /-- (v) fees to a Canadian fertility clinic or donor bank for sperm, ova or embryos to conceive a child. -/
  | fertility
  deriving Repr, DecidableEq, Inhabited

def Kind.cite : Kind → String
  | .practitioner => "ITA 118.2(2)(a)"
  | .fullTimeAttendantDTC => "ITA 118.2(2)(b)"
  | .attendantCare => "ITA 118.2(2)(b.1)"
  | .groupHome => "ITA 118.2(2)(b.2)"
  | .fullTimeAttendantHome => "ITA 118.2(2)(c)"
  | .nursingHome => "ITA 118.2(2)(d)"
  | .specialCare => "ITA 118.2(2)(e)"
  | .ambulance => "ITA 118.2(2)(f)"
  | .transport => "ITA 118.2(2)(g)"
  | .travel => "ITA 118.2(2)(h)"
  | .listedDevice => "ITA 118.2(2)(i)"
  | .incontinence => "ITA 118.2(2)(i.1)"
  | .vision => "ITA 118.2(2)(j)"
  | .oxygenInsulin => "ITA 118.2(2)(k)"
  | .serviceAnimal => "ITA 118.2(2)(l)"
  | .transplant => "ITA 118.2(2)(l.1)"
  | .renovation => "ITA 118.2(2)(l.2)"
  | .construction => "ITA 118.2(2)(l.21)"
  | .rehabilitation => "ITA 118.2(2)(l.3)"
  | .signLanguage => "ITA 118.2(2)(l.4)"
  | .noteTaking => "ITA 118.2(2)(l.41)"
  | .voiceRecognition => "ITA 118.2(2)(l.42)"
  | .reading => "ITA 118.2(2)(l.43)"
  | .deafBlind => "ITA 118.2(2)(l.44)"
  | .moving _ => "ITA 118.2(2)(l.5)"
  | .driveway => "ITA 118.2(2)(l.6)"
  | .van _ => "ITA 118.2(2)(l.7)"
  | .caregiverTraining => "ITA 118.2(2)(l.8)"
  | .therapy => "ITA 118.2(2)(l.9)"
  | .tutoring => "ITA 118.2(2)(l.91)"
  | .therapyPlan => "ITA 118.2(2)(l.92)"
  | .prescribedDevice _ => "ITA 118.2(2)(m)"
  | .drugs => "ITA 118.2(2)(n)"
  | .diagnostic => "ITA 118.2(2)(o)"
  | .denture => "ITA 118.2(2)(p)"
  | .privateHealthPlan _ => "ITA 118.2(2)(q)"
  | .glutenFree _ => "ITA 118.2(2)(r)"
  | .specialAccessDrugs => "ITA 118.2(2)(s)"
  | .specialAccessDevices => "ITA 118.2(2)(t)"
  | .cannabis => "ITA 118.2(2)(u)"
  | .fertility => "ITA 118.2(2)(v)"

/-- 118.3(1)(c): remuneration for an attendant or nursing home care (other than under (b.1)) claimed for the patient rules
out the disability credit: the full-time attendant and nursing home paragraphs (b), (c) and (d). -/
def Kind.excludesDisabilityCredit : Kind → Bool
  | .fullTimeAttendantDTC | .fullTimeAttendantHome | .nursingHome => true
  | _ => false

structure Expense where
  description : String
  kind : Kind
  /-- The amount paid (for (l.7), the van's price; for (r), the gluten-free products' cost). -/
  paid : Cents
  /-- The paragraph's conditions are met: a fact or a judgment call. -/
  conditions : Answer := .fact true
  deriving Repr, DecidableEq, Inhabited

/-- The medical expense, by the paragraph (before (b.1)'s yearly cap and 118.2(3)). -/
def Expense.amount (e : Expense) : Cents :=
  if !e.conditions.value then 0
  else match e.kind with
    | .moving others => min e.paid (200000 - others)
    | .van m => min 500000 ((e.paid - m) * 20 / 100)
    | .prescribedDevice cap => min e.paid (cap.getD e.paid)
    | .privateHealthPlan d => e.paid - d
    | .glutenFree c => e.paid - c
    | _ => e.paid

/-- (b.1): the attendant care for the year, capped. -/
def attendantCareTotal (es : List Expense) (deathYear : Bool := false) : Cents :=
  min (((es.filter (·.kind == .attendantCare)).map (·.amount)).sum) (if deathYear then 2000000 else 1000000)

/-- The medical expenses for the year (B or D of 118.2(1), before 118.2(3)). -/
def total (es : List Expense) (deathYear : Bool := false) : Cents :=
  ((es.filter (·.kind != .attendantCare)).map (·.amount)).sum + attendantCareTotal es deathYear

/-- 118.3(1)(c): whether a claim rules out the disability credit for the patient. -/
def excludesDisabilityCredit (es : List Expense) : Bool := es.any fun e => e.kind.excludesDisabilityCredit && e.amount > 0

def judgments (es : List Expense) : List String := es.foldl (fun ids e => mergeIds ids e.conditions.judgments) []

def explain (es : List Expense) (deathYear : Bool := false) : Finding :=
  let c := formatCents
  ⟨total es deathYear > 0,
    es.map (fun e => ⟨s!"{e.description}: {c e.amount}" ++ (if e.amount < e.paid then s!" of {c e.paid} paid." else "."), e.kind.cite⟩) ++
    [⟨s!"Medical expenses for the year: {c (total es deathYear)}.", "ITA 118.2(2)"⟩], judgments es⟩

/-! ## Truths -/

private theorem van_amt (p m : Nat) : min 500000 ((p - m) * 20 / 100) ≤ p :=
  Nat.le_trans (Nat.min_le_right _ _) (by omega)

/-- No expense counts for more than was paid. -/
theorem amount_le (e : Expense) : e.amount ≤ e.paid := by
  unfold Expense.amount
  split
  · exact Nat.zero_le _
  · split
    · exact Nat.min_le_left _ _
    · exact van_amt _ _
    · exact Nat.min_le_left _ _
    · exact Nat.sub_le _ _
    · exact Nat.sub_le _ _
    · exact Nat.le_refl _

/-- (l.5): never more than $2,000 for the move, less what others claim for it. -/
theorem moving_le (e : Expense) (o : Cents) (h : e.kind = .moving o) : e.amount ≤ 200000 - o := by
  simp only [Expense.amount, h]
  split
  · exact Nat.zero_le _
  · exact Nat.min_le_right _ _

/-- (l.7): a van never more than $5,000. -/
theorem van_le (e : Expense) (m : Cents) (h : e.kind = .van m) : e.amount ≤ 500000 := by
  simp only [Expense.amount, h]
  split
  · exact Nat.zero_le _
  · exact Nat.min_le_left _ _

/-- (b.1): attendant care never more than $20,000 for the year. -/
theorem attendant_le (es : List Expense) (d : Bool) : attendantCareTotal es d ≤ 2000000 := by
  unfold attendantCareTotal; cases d
  · exact Nat.le_trans (Nat.min_le_right _ _) (by decide)
  · exact Nat.min_le_right _ _

/-- Conditions not met: nothing. -/
theorem not_met (e : Expense) (h : e.conditions.value = false) : e.amount = 0 := by simp [Expense.amount, h]

end Canteen.ITA.MedicalExpenseList
