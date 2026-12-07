import Canteen.ITA.S239.Offences

/-!
# Tests: 237(1.1) to (3), 238, 239

Constructed examples.
-/

namespace Canteen.Tests.Offences

open Canteen Canteen.ITA Canteen.ITA.Offences

-- 237(1.2): a corporation's designated number is its business number; a trust's, its account number.
example : designatedNumber .other = .business ∧ designatedNumber .trust = .trustAccount := by decide
-- 237(3): a payer may give a client's business number to a related company filing the T5.
example : mayCommunicate false false true = true ∧ mayCommunicate false false false = false := by decide

-- 239(1): a contractor hiding $400,000 of sales to evade $120,000 of tax: on summary conviction, $60,000 to $240,000
-- and up to two years; on indictment, $120,000 to $240,000 and up to five years.
example : sentence (.evasion 120000_00) .summary = some ⟨60000_00, 240000_00, true, 24⟩ := by decide
example : sentence (.evasion 120000_00) .indictment = some ⟨120000_00, 240000_00, true, 60⟩ := by decide
-- 239(1.1): $90,000 of SR&ED refunds claimed, $10,000 due: on the $80,000 excess.
example : sentence (.falseRefund 90000_00 10000_00) .summary = some ⟨40000_00, 160000_00, true, 24⟩ := by decide
-- 238(1): a corporation failing to file T4s: $1,000 to $25,000; no indictment.
example : sentence .failureToComply .summary = some ⟨1000_00, 25000_00, true, 12⟩ := by decide
example : sentence .failureToComply .indictment = none := by decide
-- 239(2.1): a promoter's wrong shelter number on a $50,000 investment: $50,000 to $100,000, or prison instead.
example : sentence (.shelterNumber 50000_00) .summary = some ⟨50000_00, 100000_00, false, 24⟩ := by decide
-- 239(2.3): misusing a client's business number: up to $5,000.
example : sentence .confidentiality .summary = some ⟨0, 5000_00, false, 12⟩ := by decide

-- 239(3): a gross negligence penalty assessed after the information was laid falls away; before, it stands.
example : civilPenaltyStands true false = false ∧ civilPenaltyStands true true = true := by decide
-- 239(4): the Minister files a stay of the Tax Court appeal on the same facts.
example : appealStayed true true = true ∧ appealStayed false true = false := by decide

example : (explain (.evasion 120000_00) .indictment).conclusion = true := by decide
example : (explain .confidentiality .indictment).conclusion = false := by decide

end Canteen.Tests.Offences
