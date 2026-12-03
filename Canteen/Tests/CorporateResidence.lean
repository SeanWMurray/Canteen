import Canteen.ITA.S250.CorporateResidence

/-!
# Tests: corporate residence, 250(4), (5), (5.1)

Constructed examples.
-/

namespace Canteen.Tests.CorporateResidence

open Canteen Canteen.ITA Canteen.ITA.CorporateResidence

-- Incorporated in Ontario in 2005, managed from Bermuda: resident by 250(4)(a); unless a treaty tie-breaker puts it in
-- the other country (250(5)).
def ontario : Corporation := { incorporated := 20050301, inCanada := true }
example : resident ontario 20260101 = true ∧ resident { ontario with treatyElsewhere := true } 20260101 = false := by
  decide

-- Continued to Delaware on 2024-06-30: resident until then; afterwards only if managed from Canada.
def continued : Corporation := { ontario with continuances := [(20240630, false)] }
example : resident continued 20240629 = true ∧ resident continued 20240630 = false ∧
    resident { continued with centralManagement := true } 20250101 = true := by decide
example : emigrates continued 20240629 20240630 = true := by decide

-- A Delaware corporation managed from Toronto is resident at common law; continued into British Columbia in 2025, it
-- is deemed resident wherever it is managed.
def delaware : Corporation := { incorporated := 19900101, inCanada := false, centralManagement := true }
example : resident delaware 20200101 = true ∧ resident { delaware with centralManagement := false } 20200101 = false := by
  decide
example : resident { delaware with centralManagement := false, continuances := [(20250115, true)] } 20260101 = true := by
  decide

-- 250(4)(c): incorporated in Canada in 1950: resident only if resident or carrying on business here after April 26,
-- 1965.
def old : Corporation := { incorporated := 19500101, inCanada := true }
example : resident old 20260101 = false ∧ resident { old with connected := true } 20260101 = true := by decide

end Canteen.Tests.CorporateResidence
