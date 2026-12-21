import Canteen.ITA.S122_5.GstOneTime

/-!
# Tests: the GST/HST credit's one-time payments of 2020 and 2022-23

Constructed examples.
-/

namespace Canteen.Tests.GstOneTime

open Canteen Canteen.ITA Canteen.ITA.GstCredit Canteen.ITA.GstSpecial Canteen.ITA.GstOneTime

-- Ines, single with no children and $20,000 of income in 2018: A is $580 + min($306, 2% of $10,588 = $211.76), or
-- $791.76. Her regular credit from July 2019 was $395.88 a year (four payments of $98.97), so the May 2020 payment is
-- $395.88, doubling her credit.
def ines : Facts := { taxationYear := 2018, income := 2000000, adjustedIncome := 2000000 }
example : annualWith amounts2020 ines = 79176 := by decide
example : may2020 ines 39588 = 39588 := by decide

-- A couple with two children and $50,000 of adjusted income in 2021: A is $918 × 2 + $483 × 2 = $2,802; B is 15% of
-- $10,174, $1,526.10; a quarter of the difference is $318.97. With a regular payment of $159.48 in each month, each
-- one-time payment is $159.49.
def family : Facts :=
  { taxationYear := 2021, relation := true, dependants := 2, income := 5000000, adjustedIncome := 5000000 }
example : annualWith amounts2022 family = 127590 := by decide
example : payment2022 family 15948 = 15949 := by decide
example : total2022 family 15948 15948 = 31898 := by decide

-- The same facts on a 2022 return give nothing.
def family22 : Facts := { family with taxationYear := 2022 }
example : payment2022 family22 15948 = 0 := by decide

example : (explain ines 39588 0 0).conclusion = true := by decide
