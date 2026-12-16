import Canteen.ITA.Reg400.PermanentEstablishment

/-!
# Tests: permanent establishments, Regulations 400(2) and 8201

Constructed examples.
-/

namespace Canteen.Tests.PermanentEstablishment

open Canteen Canteen.ITA Canteen.ITA.PermanentEstablishment

-- A manufacturer with a plant in Ontario, a sales agent with authority to contract in Quebec, and land it owns in
-- Manitoba: three establishments for allocation; the Manitoba land does not count under 8201.
def mfg : Facts := { places := [{ name := "Ontario", fixedPlaceOfBusiness := true },
                                { name := "Quebec", agentWithAuthority := true },
                                { name := "Manitoba", landOwned := true }] }
example : mfg.establishments .allocation = ["Ontario", "Quebec", "Manitoba"] := by decide
example : mfg.establishments .general = ["Ontario", "Quebec"] := by decide

-- A consultant with no fixed place of business: the principal place where it works.
def consultant : Facts := { places := [{ name := "Nova Scotia", principalPlace := true }, { name := "Alberta" }] }
example : consultant.establishments .general = ["Nova Scotia"] := by decide

-- A holding company whose only connection is a broker in Alberta: none under 8201; for allocation, (e.1) its
-- registered office in British Columbia.
def holdco : Facts :=
  { places := [{ name := "Alberta" }, { name := "British Columbia", designatedHeadOffice := true }] }
example : holdco.establishments .general = [] := by decide
example : holdco.establishments .allocation = ["British Columbia"] := by decide

-- A contractor's crane on a site in Saskatchewan for part of the year: (e), 8201(c).
example : ({ places := [{ name := "Saskatchewan", substantialMachinery := true }] } : Facts).has .general
    "Saskatchewan" = true := by decide

-- A U.S. resident whose treaty test finds no establishment: the treaty meaning governs under 8201.
example : ({ mfg with treatyEstablishments := some [] } : Facts).establishments .general = [] := by decide

example : (explain mfg .allocation).conclusion = true := by decide

end Canteen.Tests.PermanentEstablishment
