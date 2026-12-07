import Canteen.ITA.S164.Refunds

/-!
# Tests: 164(1) to (1.7), (2), (2.01), (3) to (5.1), (7)

Constructed examples.
-/

namespace Canteen.Tests.Refunds

open Canteen Canteen.ITA Canteen.ITA.Refunds

-- 164(7): a corporation that paid $250,000 of instalments on $180,000 of tax: a $70,000 overpayment.
example : overpayment 250000_00 180000_00 = 70000_00 := by decide

-- 164(1): a 2020 return filed by December 31, 2023: refundable; filed January 2, 2024: not.
example : refundable ⟨2020, 12, 31⟩ ⟨2023, 12, 31⟩ = true ∧ refundable ⟨2020, 12, 31⟩ ⟨2024, 1, 2⟩ = false := by decide
-- (1)(a)(i), (ii): a CCPC claiming a $90,000 refund with a $60,000 refundable SR&ED credit and $20,000 of film credit:
-- $80,000 before assessment.
example : beforeAssessment 90000_00 60000_00 20000_00 = 80000_00 := by decide
-- (1)(b): an application within the normal reassessment period: the Minister must refund.
example : mustRefund ⟨2022, 12, 31⟩ ⟨2023, 6, 30⟩ ⟨2026, 3, 1⟩ ⟨2026, 8, 15⟩ = true := by decide
example : mustRefund ⟨2022, 12, 31⟩ ⟨2023, 6, 30⟩ ⟨2026, 9, 1⟩ ⟨2026, 8, 15⟩ = false := by decide

-- (1.5): an individual's 2015 return filed in 2025: allowed; in 2026: not; a 227(10.1) assessment of a purchaser in
-- June 2024, the vendor's return filed May 2026: allowed.
example : (Late.individual ⟨2015, 12, 31⟩ ⟨2025, 12, 31⟩).allowed = true := by decide
example : (Late.individual ⟨2015, 12, 31⟩ ⟨2026, 1, 2⟩).allowed = false := by decide
example : (Late.withholding ⟨2024, 6, 1⟩ ⟨2026, 5, 31⟩).allowed = true := by decide

-- (1.1): a $1,000,000 assessment, $800,000 in controversy, $500,000 paid, the objection unanswered for 150 days:
-- $300,000 repaid; a large corporation keeps half the controversy collected: nothing; with $400,000 of security as
-- well: $300,000.
def pending : Pending := { objectionDays := 150, paid := 500000_00, assessed := 1000000_00, inControversy := 800000_00 }
example : pending.repayment = 300000_00 := by decide
example : ({ pending with largeOrShelter := true } : Pending).repayment = 0 := by decide
example : ({ pending with largeOrShelter := true, security := 400000_00 } : Pending).repayment = 300000_00 := by decide
-- Only 100 days, or a jeopardy order, or 116 security: nothing.
example : ({ pending with objectionDays := 100 } : Pending).repayment = 0 := by decide
example : ({ pending with jeopardy := true } : Pending).repayment = 0 := by decide
example : ({ pending with objectionDays := 0, appealed := true, section116 := true } : Pending).repayment = 0 := by decide
-- (1.2), (1.3): applied 40 days after the request, heard 7 days later: timely.
example : jeopardyApplicationTimely ⟨2025, 3, 1⟩ ⟨2025, 4, 10⟩ ⟨2025, 4, 17⟩ = true := by decide
example : jeopardyApplicationTimely ⟨2025, 3, 1⟩ ⟨2025, 4, 20⟩ ⟨2025, 4, 30⟩ = false := by decide

-- (1.51) to (1.53): $400,000 of instalments on a $150,000 expected tax after a collapse in sales: up to $250,000;
-- $200,000 refunded leaves $200,000 counted.
example : excessInstalments 400000_00 150000_00 true = 250000_00 ∧ excessInstalments 400000_00 150000_00 false = 0 := by decide
example : instalmentsCounted 400000_00 200000_00 = 200000_00 := by decide

-- (2): a $70,000 refund against a $25,000 GST/HST debt: $45,000 paid out, $25,000 applied.
example : setOff 70000_00 25000_00 = (45000_00, 25000_00) := by decide
-- (2.01): an unfiled GST return: nothing.
example : mayRefund 1 = false ∧ mayRefund 0 = true := by decide

-- (3): a December 31, 2024 year-end, the return filed on time May 30, 2025, the overpayment arising March 31, 2025:
-- interest from April 30, 2025; filed late on August 15, 2025: from September 14, 2025.
def facts : InterestFacts :=
  { yearEnd := ⟨2024, 12, 31⟩, filed := ⟨2025, 5, 30⟩, filingDue := ⟨2025, 6, 30⟩, arose := ⟨2025, 3, 31⟩ }
set_option maxRecDepth 4000 in
example : facts.start = ⟨2025, 4, 30⟩ := by decide
example : ({ facts with filed := ⟨2025, 8, 15⟩ } : InterestFacts).start = ⟨2025, 9, 14⟩ := by decide
-- A later overpayment (a December 1, 2025 payment): from then.
example : ({ facts with arose := ⟨2025, 12, 1⟩ } : InterestFacts).start = ⟨2025, 12, 1⟩ := by decide
-- (3.2): a 220(3.1) relief request on March 1, 2026: from March 31.
example : reliefStart ⟨2026, 3, 1⟩ = ⟨2026, 3, 31⟩ := by decide
-- (5): a 2026 non-capital loss carried back to 2024, the 2026 return and T2A filed June 20, 2027: the overpayment
-- arises July 20, 2027.
set_option maxRecDepth 4000 in
example : carrybackArose ⟨2026, 1, 1⟩ ⟨2027, 6, 20⟩ none (some ⟨2027, 6, 20⟩) = ⟨2027, 7, 20⟩ := by decide
-- $100,000 for 365 days at 5%: $5,000.
example : interest 100000_00 500 365 = 5000_00 ∧ interestDays ⟨2025, 4, 30⟩ ⟨2026, 4, 30⟩ = 365 := by decide

-- (3.1), (4): $6,000 of interest paid on an overpayment that should have earned $2,000: $4,000 payable back.
example : interestExcess 6000_00 2000_00 = 4000_00 := by decide

example : (explain pending).conclusion = true := by decide

end Canteen.Tests.Refunds
