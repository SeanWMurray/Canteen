import Canteen.ITA.S253.DeemedBusiness

/-!
# Tests: extended meaning of carrying on business in Canada (sections 253 and 255)

Constructed examples.
-/

namespace Canteen.Tests.DeemedBusiness

open Canteen Canteen.ITA Canteen.ITA.DeemedBusiness

-- A US corporation has its furniture assembled under contract in Ontario and ships it all back to the US unsold: 253(a).
def usFurniture : Person := { activities := [.produces .land] }
example : usFurniture.carriesOnBusiness = true := by decide
example : mustFile usFurniture = true := by decide
-- A UK software seller with a Canadian sales employee taking orders, contracts signed in London: 253(b).
example : ({ activities := [.solicits .land true] } : Person).carriesOnBusiness = true := by decide
-- The same seller advertising online with no agent or servant in Canada: not deemed, and no return is required.
def ukOnline : Person := { activities := [.solicits .land false] }
example : ukOnline.carriesOnBusiness = false := by decide
example : mustFile ukOnline = false := by decide
-- A non-resident developer sells Toronto condominium units it built for sale (inventory): 253(c)(iii).
example : ({ activities := [.disposesRealty true false] } : Person).carriesOnBusiness = true := by decide
-- A non-resident investor sells a Vancouver rental building held as capital property: not deemed (but a taxable
-- Canadian property disposition still requires a return).
def investor : Person := { activities := [.disposesRealty true true] }
example : investor.carriesOnBusiness = false := by decide
example : mustFile investor true = true := by decide
-- Canadian resource property sold where 66.2(1)(a) includes the proceeds: not deemed; otherwise deemed.
example : (Activity.disposesResource true).deemed = false ∧ (Activity.disposesResource false).deemed = true := by
  decide
-- Non-depreciable timber resource property: deemed.
example : (Activity.disposesTimber false).deemed = true := by decide

-- 255: a Norwegian driller on the licensed Grand Banks seabed, and its supply helicopters above it.
example : ({ activities := [.produces .licensedSeabed] } : Person).carriesOnBusiness = true := by decide
example : (Activity.produces (.aboveLicensed true)).deemed = true := by decide
-- A fishing fleet above the same area (not a resource activity), and drilling in unlicensed waters: not in Canada.
example : (Activity.produces (.aboveLicensed false)).deemed = false := by decide
example : (Activity.produces .outside).deemed = false := by decide

-- A Canadian resident corporation: section 253 does not apply.
example : ({ covered := false, activities := [.produces .land] } : Person).deemedActivities = [] := by decide

#guard (explain usFurniture).conclusion
#guard !(explain ukOnline).conclusion
