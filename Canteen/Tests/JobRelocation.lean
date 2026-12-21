import Canteen.ITA.S54_1.JobRelocation

/-!
# Tests: principal residence, years away because of a job relocation

Constructed examples.
-/

namespace Canteen.Tests.JobRelocation

open Canteen Canteen.ITA Canteen.ITA.JobRelocation

-- Ravi's bank transfers Ravi from Halifax to Calgary for six years; the Halifax house is rented out under a 45(2)
-- election, and Ravi moves back while still with the bank.
def ravi : Facts :=
  { employerRelated := false, extraDistanceKm := 4800, employmentEnded := none, returned := some 2032,
    diedWhileEmployed := false }
example : excluded ravi = true := by decide
example : fullyCovered ravi 6 = true := by decide

-- Moving back two years after leaving the bank is too late: six years count, more than four.
def lateReturn : Facts := { ravi with employmentEnded := some 2030, returned := some 2032 }
example : fullyCovered lateReturn 6 = false := by decide
-- Moving back the year after leaving is in time.
def onTime : Facts := { ravi with employmentEnded := some 2031, returned := some 2032 }
example : excluded onTime = true := by decide

-- Working for the family company does not qualify.
def family : Facts := { ravi with employerRelated := true }
example : countedYears family 6 = 6 := by decide

-- A transfer across town (15 km) does not qualify.
def nearby : Facts := { ravi with extraDistanceKm := 15 }
example : excluded nearby = false := by decide

-- Dying in Calgary while still with the bank: the years are excluded.
def died : Facts := { ravi with returned := none, diedWhileEmployed := true }
example : excluded died = true := by decide

example : (explain ravi 6).conclusion = true := by decide
