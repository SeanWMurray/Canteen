import Canteen.ITA.S110_6.QualifiedShares

/-!
# Tests: qualified small business corporation shares (110.6(1)) and small business corporations (248(1))

An individual sells the shares of Holdco, which owns all of Opco. Constructed examples.
-/

namespace Canteen.Tests.QualifiedShares

open Canteen Canteen.ITA Canteen.ITA.QualifiedShares

-- Opco: $900,000 of active business assets and $100,000 of investments (90%). Holdco: only Opco's shares.
def opco : Corp := { name := "Opco", active := 90000000, other := 10000000 }
def holdco : Corp := { name := "Holdco", active := 0, holdings := [{ corp := 1, value := 100000000 }] }
def clean : List Corp := [holdco, opco]
example : sbc clean 3 0 = true ∧ assetTest clean = true ∧ qualifies {} clean [clean, clean] = true := by decide

-- (d): a year ago Holdco also held $400,000 of cash beside $600,000 of Opco shares (60%), and Opco was 70% active. On the
-- ordinary reading Opco's shares count (more than 50%), but Holdco is not at 90%, so Opco must be at 90%: it is not,
-- and Holdco fails.
def cashy : List Corp := [{ holdco with other := 40000000, holdings := [{ corp := 1, value := 60000000 }] }, { opco with active := 70000000, other := 30000000 }]
example : assetTest cashy = false := by decide
-- Had Opco been 95% active, its shares count, and Holdco is 60% qualifying: the 50% test is met.
def cashyButActive : List Corp := [{ holdco with other := 40000000, holdings := [{ corp := 1, value := 60000000 }] }, { opco with active := 95000000, other := 5000000 }]
example : assetTest cashyButActive = true := by decide
-- So: purified before the sale (now `clean`), with the year-ago snapshot `cashyButActive`: qualified; with `cashy`: not.
example : qualifies {} clean [cashyButActive, clean] = true ∧ qualifies {} clean [cashy, clean] = false := by decide
-- (a): at the sale, Holdco still holds the cash: not a small business corporation, so not qualified.
example : sbc cashyButActive 3 0 = false ∧ qualifies {} cashyButActive [cashyButActive] = false := by decide
-- (ii)(A): Opco's shares were bought from a stranger within the 24 months: they do not count.
def bought : List Corp := [{ holdco with holdings := [{ corp := 1, value := 100000000, heldRelated := false }] }, opco]
example : assetTest bought = false := by decide
-- (b): a stranger held the Holdco shares within the 24 months.
example : qualifies { relatedThroughout := false } clean [clean] = false := by decide
-- Not a CCPC (say, controlled by a non-resident): not qualified.
example : assetTest [{ opco with ccpc := false }] = false := by decide

end Canteen.Tests.QualifiedShares
