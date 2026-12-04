import Canteen.ITA.S95.AffiliateStatus

/-!
# Tests: foreign affiliate status, 95(1), (2)(m), (2.01) to (2.21), (4) to (7), (9) to (13)

Constructed examples. Percentages are parts per million.
-/

namespace Canteen.Tests.AffiliateStatus

open Canteen Canteen.ITA Canteen.ITA.AffiliateStatus

-- 95(4): 30 of 100 common shares and 80 of 100 preferred: 80%.
example : directEquity [(30, 100), (80, 100)] = 800000 := by decide

-- Canco (0) owns 50% of a foreign holding company (2), which owns 4% of the target (3); Canco's sister (1) owns 9%.
def world : World :=
  ⟨4, fun p t => match p, t with
    | 0, 2 => 500000
    | 2, 3 => 40000
    | 1, 3 => 90000
    | _, _ => 0⟩
-- Canco's equity percentage: 2%; with its sister, 11%: a foreign affiliate. Without the sister: 2%, not.
example : world.equity 2 0 3 = 20000 := by decide
example : foreignAffiliate world 2 0 3 [1] true = true := by decide
example : foreignAffiliate world 2 0 3 [] true = false := by decide
-- Not of a non-resident-owned investment corporation, and never a resident corporation.
example : foreignAffiliate world 2 0 3 [1] true true = false ∧ foreignAffiliate world 2 0 3 [1] false = false := by decide

-- 95(2)(m): 10% of the votes and 12% of the value: a qualifying interest; 9% of the votes: not.
example : qualifyingInterest 10 100 12 100 = true ∧ qualifyingInterest 9 100 50 100 = false := by decide
-- Through a partnership with nil income, a member entitled to $250,000 of a deemed $1,000,000: 250 of 1,000 shares.
example : throughPartnership 1000 0 0 250000_00 = 250 ∧ throughPartnership 1000 30 120 0 = 250 := by decide

-- 95(2.01): a holding company's 600 shares, the shareholder with 25% of its value: 150; a discretionary trust's 600: all.
example : lookThrough .corporation 600 25 100 = 150 ∧ lookThrough .discretionaryTrust 600 1 100 = 600 := by decide

-- Controlled foreign affiliate: Canco 30 votes, a related company 10, five unrelated Canadian residents 5 each, and
-- foreign holders 35. Canco, its related company and any four residents: 60 of 100, controlled.
def holders : List Shareholder :=
  [⟨0, 30, true, true, false, []⟩, ⟨1, 10, false, true, true, []⟩, ⟨2, 5, false, true, false, []⟩,
   ⟨3, 5, false, true, false, []⟩, ⟨4, 5, false, true, false, []⟩, ⟨5, 5, false, true, false, []⟩,
   ⟨6, 5, false, true, false, []⟩, ⟨7, 35, false, false, false, []⟩]
example : controlled holders = true := by decide
-- The residents replaced by foreign holders: 40 of 100, not controlled.
def foreignHeld : List Shareholder :=
  [⟨0, 30, true, true, false, []⟩, ⟨1, 10, false, true, true, []⟩, ⟨7, 60, false, false, false, []⟩]
example : controlled foreignHeld = false := by decide
-- A foreign holder not at arm's length with a relevant resident counts: Canco 30, one resident 5, its foreign parent
-- 20, others 45.
def throughParent : List Shareholder :=
  [⟨0, 30, true, true, false, []⟩, ⟨2, 5, false, true, false, []⟩, ⟨8, 20, false, false, false, [2]⟩,
   ⟨7, 45, false, false, false, []⟩]
example : controlled throughParent = true := by decide
-- Control by Canco alone.
example : controlled [⟨0, 51, true, true, false, []⟩, ⟨7, 49, false, false, false, []⟩] = true := by decide

-- 95(2.2), (2.201): bought in mid-year and held at the end: all year.
example : deemedThroughout true false true = true ∧ deemedThroughout true false false = false := by decide
-- 95(2.21): $100,000 of income, $40,000 accrued before: $60,000 for a new corporation buying from a related resident.
example : countedIncome 100000_00 40000_00 true = 60000_00 ∧ countedIncome 100000_00 40000_00 false = 100000_00 := by
  decide

-- 95(5), (6), (7)
example : incomeBondIsShare false = true ∧ incomeBondIsShare true = false := by decide
example : relatedFor95_2a true true = false ∧ deemedOwned 10 15 true = 25 ∧ afterTrade 10 40 true = 10 := by decide
example : stockDividend 50000_00 = 0 := by decide

-- 95(4): a controlled foreign affiliate at both times with 95% participating: eligible; 85%: not.
example : eligibleCfa true true 950000 = true ∧ eligibleCfa true true 850000 = false := by decide
-- Relevant cost base: $400,000 surplus-neutral, an elected $700,000 for property worth $600,000: $600,000.
example : relevantCostBase 400000_00 0 0 true 700000_00 600000_00 = 600000_00 := by decide
example : relevantCostBase 400000_00 0 0 false 700000_00 600000_00 = 400000_00 := by decide

-- 95(9) to (13)
example : separateBusiness true false = true ∧ separateBusiness true true = false := by decide
example : separateCorporation false true true true = true ∧ separateCorporation true true true true = false := by decide
example : trackingCfa false true true = true ∧ trackingCfa false true false = false := by decide

example : (explain holders).conclusion = true := by decide

end Canteen.Tests.AffiliateStatus
