import Canteen.ITA.S76.PaymentInKind

/-!
# Tests: 76, 76.1

Constructed examples.
-/

namespace Canteen.Tests.PaymentInKind

open Canteen Canteen.ITA Canteen.ITA.PaymentInKind

-- 76(1): a contractor takes $50,000 of the customer's preferred shares in settlement of a $60,000 invoice: $50,000 of
-- income; for a loan's principal (not income): nothing.
example : included true 50000_00 = 50000_00 ∧ included false 50000_00 = 0 := by decide
-- (2): a note received on day 100 for an invoice due on day 130, itself due on day 200: received on day 130; a demand
-- note: on day 100.
example : receivedOn 100 130 200 = 130 ∧ receivedOn 100 130 110 = 100 := by decide

-- 76(4): a farmer's canola ticket for $40,000, delivered in 2025, payable in January 2026: 2026 income; payable with
-- interest, or for corn: 2025.
def ticket : Ticket := { grain := .canola, price := 40000_00 }
example : ticket.yearIncluded 2025 = 2026 := by decide
example : ({ ticket with withoutInterest := false } : Ticket).yearIncluded 2025 = 2025 := by decide
example : ({ ticket with grain := .other } : Ticket).yearIncluded 2025 = 2025 := by decide

-- 76.1(1): a US bank's US$1,000,000 loan booked to its Canadian branch at 1.30 moved to head office at 1.40: deemed
-- settled, a $100,000 loss.
def loan : Debt := ⟨1000000_00, 1300000, true⟩
example : (loan.leave 1400000).1 = (0, 100000_00) := by decide
-- (2): later booked back at 1.35 and repaid at 1.25: a $100,000 gain from 1.35.
example : (((loan.leave 1400000).2.enter 1350000).repay 1250000) = (100000_00, 0) := by decide
-- Without the move, repaid at 1.25 from 1.30: $50,000.
example : loan.repay 1250000 = (50000_00, 0) := by decide

example : (explain true 50000_00).conclusion = true := by decide

end Canteen.Tests.PaymentInKind
