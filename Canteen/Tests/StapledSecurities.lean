import Canteen.ITA.S18.StapledSecurities

/-!
# Tests: stapled securities, 18.3 and 12.6

Constructed examples. Entity 1 a REIT; 2 an operating corporation; 3, 5 and 6 corporations; 4 a SIFT trust.
-/

namespace Canteen.Tests.StapledSecurities

open Canteen Canteen.ITA Canteen.ITA.StapledSecurities

def world : World :=
  { entities := [{ id := 1, kind := .reit, equityValue := 100000000 }, { id := 2, kind := .corporation, equityValue := 50000000 },
      { id := 3, kind := .corporation, equityValue := 50000000 }, { id := 4, kind := .siftTrust, equityValue := 10000000 },
      { id := 5, kind := .corporation, equityValue := 10000000 }, { id := 6, kind := .corporation, equityValue := 10000000 }]
    holdings := [{ holder := 3, issuer := 5, value := 2000000 }, { holder := 5, issuer := 6, value := 5000000 }] }

def unit : Security := { issuer := 1, kind := .interest, listed := true }
def opShare : Security := { issuer := 2, kind := .share, listed := false }
-- A REIT unit trading with a share of an operating corporation: stapled, under (c)(iii).
def reitStaple : Staple := { security := unit, references := [opShare] }
example : reitStaple.stapled world = true := by decide
-- Rent the operating corporation pays the REIT is not deductible; its payments to others are.
example : paymentDenied world [reitStaple] 2 1 = true := by decide
example : paymentDenied world [reitStaple] 2 3 = false := by decide
-- Unless paid on condition that the recipient pay the REIT.
example : paymentDenied world [reitStaple] 2 3 (conduit := true) = true := by decide

-- A listed note of corporation 3 stapled to its own share: (c)(i); its interest is not deductible.
def note : Security := { issuer := 3, kind := .liability, listed := true }
def ownShare : Security := { issuer := 3, kind := .share, listed := true }
example : interestDenied world { security := note, references := [ownShare] } = true := by decide
-- Stapled only to another of its notes: interest allowed.
example : interestDenied world { security := note, references := [{ note with listed := false }] } = false := by decide
-- Not listed anywhere: not stapled.
example : stapledTo world { note with listed := false } { ownShare with listed := false } = false := by decide

-- Corporation 3 holds 20% of corporation 5, which holds half of corporation 6: both are its subsidiaries.
example : world.subsidiaries 3 = [5, 6] := by decide
-- A note of 3 stapled to a share of its subsidiary 6: (c)(ii).
example : interestDenied world { security := note, references := [{ issuer := 6, kind := .share, listed := false }] }
    = true := by decide
-- Stapled to a share of unrelated corporation 2: neither a subsidiary nor a REIT, so not stapled.
example : stapledTo world note opShare = false := by decide

-- 12.6: re-stapled; of $15,000 deducted meanwhile, $10,000 would have been denied.
example : recapture [(1000000, true), (500000, false)] = 1000000 := by decide

example : (explain world { security := note, references := [ownShare] }).conclusion = true := by decide

end Canteen.Tests.StapledSecurities
