import Canteen.ITA.S147_5.PrppInvestments

/-!
# Tests: pooled registered pension plans, designated plans, restricted investments and other rules

Constructed examples.
-/

namespace Canteen.Tests.PrppInvestments

open Canteen Canteen.ITA Canteen.ITA.PrppInvestments

-- Twelve unrelated employers, each with 10 members and $100,000 in the plan.
def twelve : List Employer := (List.range 12).map (fun g => ⟨g, 10, 10000000⟩)
example : designated twelve 120 120000000 false false = false := by decide

-- If three of them are related, there are only ten employers, still not designated.
def related3 : List Employer := twelve.map (fun e => if e.group < 3 then { e with group := 0 } else e)
example : (groups related3).length = 10 := by decide
example : designated related3 120 120000000 false false = false := by decide

-- Five related: eight employers, designated under (a).
def related5 : List Employer := twelve.map (fun e => if e.group < 5 then { e with group := 0 } else e)
example : designated related5 120 120000000 false false = true := by decide

-- One employer's staff grows to 120 of the plan's 230 members: designated under (c).
def big : List Employer := twelve.map (fun e => if e.group == 0 then { e with members := 120 } else e)
example : designated big 230 120000000 false false = true := by decide
-- But not in the year the plan was registered.
example : designated big 230 120000000 false true = false := by decide

-- Units of a trust: the member and a sibling hold 12%, a restricted investment; 8% alone is not.
def unitTrust : Investment :=
  { debtOfMember := false, issuerIsCorporation := false, memberSpecifiedShareholder := false,
    memberSpecifiedUnitholder := false, groupInterestPercent := 12, issuerNotArmsLength := false,
    rightToAcquireSuch := false, prescribed := false }
example : restricted unitTrust = true := by decide
def smallTrust : Investment := { unitTrust with groupInterestPercent := 8 }
example : restricted smallTrust = false := by decide

-- The account is an RRSP for transfers under 146(16), but not for, say, the home buyers' plan definitions in 146.01
-- beyond the excluded premium rule.
example : deemedRrspFor "146(16)" = true := by decide
example : deemedRrspFor "146.01(2)" = false := by decide

-- Death in 2025: a last distribution in 2026 keeps the post-death loss; in 2027 it needs a waiver.
example : postDeathLossAvailable 2025 2026 false = true := by decide
example : postDeathLossAvailable 2025 2027 false = false := by decide
example : postDeathLossAvailable 2025 2027 true = true := by decide

example : (explain related5 120 120000000 false false).conclusion = true := by decide
