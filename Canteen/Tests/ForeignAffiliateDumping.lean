import Canteen.ITA.S212_3.ForeignAffiliateDumping

/-!
# Tests: foreign affiliate dumping, 212.3

A foreign parent owns all of Canco, which pays $10 million for the shares of a foreign sister corporation. Constructed
examples.
-/

namespace Canteen.Tests.ForeignAffiliateDumping

open Canteen Canteen.ITA Canteen.ITA.ForeignAffiliateDumping

def canco : Facts := { investment := 1000000000, parents := [("Parent", 5000000000)], withholdingBp := 500 }

-- (2)(a): a $10 million dividend to the parent; Part XIII at a 5% treaty rate.
example : totalDividend canco = 1000000000 ∧ withholding canco 5000000000 = 50000000 := by decide
-- (7)(b): $6 million of paid-up capital of the parent's shares absorbs $6 million, and is ground to nil.
def funded : Facts := { canco with crossBorderPuc := 600000000 }
example : totalDividend funded = 400000000 ∧ pucGrind funded = 600000000 := by decide
-- (7)(c): $12 million of cross-border paid-up capital: no dividend, $10 million ground.
example : totalDividend { canco with crossBorderPuc := 1200000000 } = 0 ∧ pucGrind { canco with crossBorderPuc := 1200000000 } = 1000000000 := by
  decide
-- (7)(a): $3 million raised from arm's length shareholders and used for the investment comes off first.
example : totalDividend { funded with armsLengthPuc := 300000000 } = 100000000 := by decide
-- (7)(d): the form filed late: the reductions are a dividend too.
example : totalDividend { funded with formFiled := false } = 1000000000 := by decide
-- (2)(b): the parent's subscription that funded it is ground as well.
example : pucGrind { funded with pucIncrease := 600000000 } = 1200000000 := by decide

-- Two parents not at arm's length, holding Canco shares worth $60 million and $40 million.
def two : Facts := { canco with parents := [("Parent A", 6000000000), ("Parent B", 4000000000)] }
example : dividendTo two 6000000000 = 600000000 ∧ dividendTo two 4000000000 = 400000000 := by decide

-- (16): a more closely connected business (judged); (18): a reorganization; (1)(b): a 20% foreign shareholder.
example : totalDividend { canco with closelyConnected := .judged "J-FAD-16" true } = 0 := by decide
example : (explain { canco with closelyConnected := .judged "J-FAD-16" false }).reliesOn = ["J-FAD-16"] := by decide
example : totalDividend { canco with reorganization := true } = 0 := by decide
example : applies { canco with parentStakeBp := 2000 } = false := by decide
-- (1)(b)(iii): unless someone else bears the risk of the investment.
example : applies { canco with parentStakeBp := 2000, riskElsewhere := .judged "J-FAD-iii" true } = true := by decide

end Canteen.Tests.ForeignAffiliateDumping
