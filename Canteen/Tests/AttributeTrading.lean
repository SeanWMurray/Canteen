import Canteen.ITA.S256_1.AttributeTrading

/-!
# Tests: deemed acquisition of control, section 256.1

Constructed examples. Corporation 10, with subsidiary 11; person 1 the investor, person 2 the founder.
-/

namespace Canteen.Tests.AttributeTrading

open Canteen Canteen.ITA Canteen.ITA.AttributeTrading

-- A loss company worth $1,000,000. The investor buys non-voting preferred shares worth $800,000 from treasury (the
-- founder's voting common now worth $200,000), avoiding control to keep the losses: caught.
def buyIn : Facts :=
  { holdings := [{ holder := 1, before := 0, after := 80000000 }, { holder := 2, before := 20000000, after := 20000000 }]
    group := [1], controls := false, avoidance := .judged "main reason to avoid 111(5)" true, subsidiaries := [11]
    corporation := 10 }
example : applies buyIn = true ∧ deemedAcquired buyIn = [10, 11] := by decide
example : deemedUnrelated buyIn true 11 = true ∧ deemedUnrelated buyIn false 11 = false := by decide
example : (explain buyIn).reliesOn = ["main reason to avoid 111(5)"] := by decide

-- Exactly 75%: not more than 75%.
def threeQuarters : Facts :=
  { buyIn with holdings := [{ holder := 1, before := 0, after := 60000000 }, { holder := 2, before := 20000000, after := 20000000 }] }
example : applies threeQuarters = false := by decide
-- The investor also takes voting control: an ordinary acquisition of control, not (3).
example : applies { buyIn with controls := true } = false := by decide
-- A commercial reason for staying below control: not caught.
example : applies { buyIn with avoidance := .judged "main reason to avoid 111(5)" false } = false := by decide
-- The investor already held 80% before: (2)(b) fails.
def before80 : Facts :=
  { buyIn with holdings := [{ holder := 1, before := 80000000, after := 90000000 }, { holder := 2, before := 20000000, after := 10000000 }] }
example : applies before80 = false := by decide

-- A group: two investors at 40% each.
def pair : Facts :=
  { buyIn with holdings := [{ holder := 1, before := 0, after := 40000000 }, { holder := 3, before := 0, after := 40000000 },
      { holder := 2, before := 20000000, after := 20000000 }], group := [1, 3] }
example : applies pair = true := by decide
example : applies { pair with group := [1] } = false := by decide

-- (5): all the shares are worth nil; on a deemed $100,000, the investor's shares would be worth $90,000.
def nilValue : Facts :=
  { buyIn with holdings := [{ holder := 1, before := 0, after := 0, nilAfter := 9000000 },
      { holder := 2, before := 0, after := 0, nilBefore := 10000000, nilAfter := 1000000 }] }
example : applies nilValue = true := by decide

-- (6): control acquired from a related person (256(7) deems it not acquired), mainly to keep the losses.
example : restricted threeQuarters false true (.judged "main reason to avoid 111(5)" true) = true := by decide
example : restricted threeQuarters false true (.fact false) = false := by decide

end Canteen.Tests.AttributeTrading
