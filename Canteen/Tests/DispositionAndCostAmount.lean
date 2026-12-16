import Canteen.ITA.S248.DispositionAndCostAmount

/-!
# Tests: what is a disposition, and the cost amount of a property, 248(1)

Constructed examples.
-/

namespace Canteen.Tests.DispositionAndCostAmount

open Canteen Canteen.ITA Canteen.ITA.DispositionAndCostAmount

-- A sale, a redemption of preferred shares, a repaid loan, an expired option: all dispositions.
example : Event.proceeds.disposition ∧ Event.redeemedOrSettled.disposition ∧ Event.optionExpires.disposition := by
  decide
-- A corporation issuing its own shares or bonds, and a pledge of shares to secure a loan: not dispositions.
example : Event.issue.disposition = false ∧ Event.securing.disposition = false := by decide

-- Moving shares to a bare trustee: no change in beneficial ownership, not a disposition; to an alter ego-style trust
-- for oneself: (e)(i) keeps it a disposition; to a trust only to secure a loan, (k) takes it out again.
example : (Event.transfer { route := .other }).disposition = false := by decide
example : (Event.transfer { route := .toOwnTrust }).disposition = true := by decide
example : (Event.transfer { route := .toOwnTrust, securityTrust := true }).disposition = false := by decide
-- A trust winding up into a new empty Canadian trust for the same beneficiaries: (f), unless the transferee elects out.
example : (Event.transfer { route := .trustToTrust, rollover := some {} }).disposition = false := by decide
example : (Event.transfer { route := .trustToTrust, rollover := some { electedOut := true } }).disposition = true := by
  decide
-- A bare trust that stops acting as agent: (b)(v), unless it is a trust in (a) to (e.1) of 108(1) "trust".
example : (Event.agentTrustCeases false).disposition = true ∧ (Event.agentTrustCeases true).disposition = false := by
  decide

-- A $10,000 payment from a mutual fund trust: $6,000 out of the year's income, so $4,000 disposes of capital; on a unit
-- trust whose units are not reduced, none.
def payment : TrustPayment := { amount := 10000_00, outOfIncome := 6000_00 }
example : payment.disposed = 4000_00 := by decide
example : ({ payment with unitTrust := true } : TrustPayment).disposed = 0 := by decide

-- A subsidiary's shares of its parent cancelled on their 87(11) vertical amalgamation for nothing: (n).
example : (Event.mergerCancellation { kind := .parentSubsidiary true }).disposition = false := by decide
-- The parent's shares of the subsidiary on a horizontal amalgamation outside 87(11), for nothing: (n) too; but for
-- shares of the new corporation, a disposition.
example : (Event.mergerCancellation { kind := .amalgamation, noConsideration := false }).disposition = true := by
  decide
-- A foreign merger where the holder gets back only the issuer's own property: (n)(iii)(B).
def foreign : MergerCancellation := { kind := .foreign, noConsideration := false, onlyIssuerProperty := true }
example : (Event.mergerCancellation foreign).disposition = false := by decide

-- Cost amount: a Class 8 machine costing $30,000 of a class that cost $100,000 with $40,000 of UCC: $12,000.
example : costAmount (.depreciable 40000_00 100000_00 30000_00) = 12000_00 := by decide
-- A $50,000 receivable: $50,000; one written off under 20(1)(p) costing $50,000 with $50,000 deducted: nil.
example : costAmount (.right 50000_00 50000_00 0 false) = 50000_00 := by decide
example : costAmount (.right 50000_00 50000_00 50000_00 true) = 0 := by decide
-- Prepaid rent of $12,000 with $8,000 deducted in earlier years: $4,000.
example : costAmount (.other 12000_00 8000_00) = 4000_00 := by decide

example : (explain .proceeds).conclusion = true := by decide

end Canteen.Tests.DispositionAndCostAmount
