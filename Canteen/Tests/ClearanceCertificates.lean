import Canteen.ITA.S116.ClearanceCertificates

/-!
# Tests: 116(1) to (4), (5.02), (5.1), (5.2), (5.4), (6), (6.1), (7), (8)

Constructed examples.
-/

namespace Canteen.Tests.ClearanceCertificates

open Canteen Canteen.ITA Canteen.ITA.ClearanceCertificates

-- 116(6): listed shares, debt and a non-resident's inventory of goods: excluded; private company shares: not; real
-- property inventory: not; an option on listed shares: excluded.
example : Property.excluded { kind := .listedShare } = true ∧ Property.excluded { kind := .debt } = true := by decide
example : Property.excluded { kind := .inventory false } = true ∧ Property.excluded { kind := .inventory true } = false := by decide
example : Property.excluded { kind := .other } = false ∧ Property.excluded { kind := .listedShare, derived := true } = true := by decide
-- (6.1): treaty-protected shares sold to an unrelated buyer: excluded; to a related buyer without its notice: not.
example : Property.excluded { kind := .other, treatyProtected := true } = true := by decide
example : Property.excluded { kind := .other, treatyProtected := true, relatedPurchaser := true } = false := by decide
example : Property.excluded { kind := .other, treatyProtected := true, relatedPurchaser := true, purchaserNotice := true } = true := by decide

-- (1), (2): a US resident selling private company shares, estimated at $900,000 with a $300,000 ACB: $150,000 for a
-- certificate with a $900,000 limit.
example : payment 900000_00 300000_00 = 150000_00 := by decide
example : certificateLimit (certificateIssued true false true) 900000_00 = some 900000_00 := by decide
-- (3): sold for $950,000, above the estimate: a fresh notice within 10 days; for $880,000 to the same buyer: none.
def notice : Notice := ⟨true, 900000_00, 300000_00⟩
example : afterNoticeRequired { kind := .other } (some notice) 950000_00 300000_00 = true := by decide
example : afterNoticeRequired { kind := .other } (some notice) 880000_00 300000_00 = false := by decide
example : afterNoticeDue 100 = 110 := by decide
-- (5.1): a gift to a nephew of shares worth $500,000: measured at $500,000.
example : measure true 0 500000_00 = 500000_00 ∧ payment (measure true 0 500000_00) 100000_00 = 100000_00 := by decide
-- (5.2): a rental building (depreciable): not the (1) to (4) procedure.
example : Property.inRegime { kind := .section116_5_2 } = false := by decide
-- (5.02): the purchaser's notice on day 25 after acquiring: in time.
example : purchaserNoticeTimely 0 25 = true ∧ purchaserNoticeTimely 0 31 = false := by decide
-- (8): a Toronto condo with unfiled Underused Housing Tax returns: the certificate may be declined.
example : certificateIssued true true false = false := by decide

example : (explain { kind := .other } none 950000_00 300000_00).conclusion = true := by decide

end Canteen.Tests.ClearanceCertificates
