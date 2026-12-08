import Canteen.ITA.S256.ControlAcquisition

/-!
# Tests: 256(7)(a)(i)(E), (a)(ii)(B), (b) to (j), (8)

Constructed examples.
-/

namespace Canteen.Tests.ControlAcquisition

open Canteen Canteen.ITA Canteen.ITA.ControlAcquisition

-- (b): Lossco (unrelated) amalgamates with Profitco, whose controller then controls the new corporation; Lossco's
-- shareholders get 10% of the new shares. Lossco's control is acquired (ii); Profitco's is not.
def lossco : Predecessor := { controlledByNewControllers := false, relatedToEachOther := false,
                              shareholdersWouldControl := false }
def profitco : Predecessor := { controlledByNewControllers := true, relatedToEachOther := false,
                                shareholdersWouldControl := true }
example : amalgamation [lossco, profitco] = [true, false] := by decide
-- Two widely held corporations of equal size merge, no one controlling the new corporation: (iii)(C) protects both.
def equal : Predecessor := { controlledByNewControllers := true, relatedToEachOther := false,
                             shareholdersWouldControl := false }
example : amalgamation [equal, equal] = [false, false] := by decide
-- Three such corporations: (iii)(C) does not reach, and control of each is deemed acquired.
example : amalgamation [equal, equal, equal] = [true, true, true] := by decide
-- Two parents and a subsidiary they would control together: (iii)(C)(II) still protects.
example : amalgamation [equal, equal, { equal with subsidiary := true }] = [false, false, false] := by decide
-- Related predecessors: no acquisition.
example : amalgamation [{ equal with relatedToEachOther := true }, { equal with relatedToEachOther := true },
    { equal with relatedToEachOther := true }] = [false, false, false] := by decide
example : (explain [lossco, profitco]).conclusion = true := by decide

-- (c): three unrelated shareholders exchange their shares of Target for 60% of Acquirer's shares; one person holding
-- them all would control Acquirer: control of Acquirer is acquired. With 40%, it is not.
example : shareExchange 3 false true = true ∧ shareExchange 3 false false = false := by decide
-- One transferor alone: (c) does not apply. A 256(7)(a) exception: neither.
example : shareExchange 1 false true = false ∧ shareExchange 3 false true true = false := by decide

-- (c.1): a SIFT's unitholders exchange units for a corporation's shares; no affiliated majority holder, and one person
-- with all the shares would control it: control acquired. With a 70% affiliated holder throughout, not.
def sift : Conversion := { sift := true, acquirers := 5000, affiliatedMajority := false, oneWouldControl := true,
                           acquiredValue := 100_000_000_00, sharesValue := 100_000_000_00 }
example : conversion sift = true ∧ conversion { sift with affiliatedMajority := true } = false := by decide
-- (c.2): a partnership's partners do the same where (c.1) already applies in the series: (c.2) does not deem again.
example : conversion { sift with sift := false, siftApplies := true } = false := by decide
-- (ii): the securities acquired would not control and are 40% of the value: no acquisition.
example : conversion { sift with oneWouldControl := false, acquiredValue := 40_000_000_00 } = false := by decide

-- (d): Ms. A transfers her Opco shares to a new Holdco for Holdco shares and controls both after: Holdco does not
-- acquire control of Opco.
example : holdingInsertion true true true = true := by decide

-- (e): a public company inserts a new parent: all shares, the parent widely held, Opco shares 97% of its assets.
def pubco : PublicInsertion := { solelyShares := true, ownsAllShares := true, acquirerUncontrolled := true,
                                 sharesValue := 97_00, assetsValue := 100_00 }
example : pubco.protected = true ∧ ({ pubco with sharesValue := 94_00 } : PublicInsertion).protected = false := by
  decide

-- (f), (g), (h): trust wind-ups and loss restriction events.
example : trustOfTrust true true true = true := by decide
example : siftWindUp true true true true 60_00 100_00 = true ∧ siftWindUp true true true true 50_00 100_00 = false := by
  decide
example : trustEvent true true = true := by decide
-- (i): a new trustee of a non-discretionary trust, no change of beneficial ownership: no acquisition; a discretionary
-- trust: (i) does not apply. (j): an employee ownership trust's change of trustee: none.
example : trusteeChange false false false = true ∧ trusteeChange false true false = false ∧
    trusteeChange false true true = true := by decide

-- (a)(i)(E), (a)(ii)(B).
example : butterflyException true true = true ∧ estateRedemptionException true false = false := by decide

-- 256(8): a buyer takes an option on 51% of Lossco to use its losses before buying: treated as exercised, control is
-- acquired now. Without the loss purpose, not yet.
example : controlAcquired false true true true = true ∧ controlAcquired false true true false = false := by decide

end Canteen.Tests.ControlAcquisition
