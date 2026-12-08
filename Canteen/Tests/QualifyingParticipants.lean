import Canteen.ITA.S95.QualifyingParticipants

/-!
# Tests: qualifying members and shareholders, designated corporations and partnerships, 95(2)(n) to (t), (v), (y), (z)

Constructed examples.
-/

namespace Canteen.Tests.QualifyingParticipants

open Canteen Canteen.ITA Canteen.ITA.QualifyingParticipants

-- (o): a passive member with 2% of a partnership worth $10,000,000, whose related group holds 12%: qualifying. With 2%
-- and a related group at 8%, not, unless it works in the business.
def passive : Membership := { ownValue := 200000_00, withRelatedValue := 1200000_00, allValue := 10000000_00 }
example : passive.qualifying = true := by decide
example : { passive with withRelatedValue := 800000_00 }.qualifying = false := by decide
example : { passive with withRelatedValue := 800000_00, activelyEngaged := true }.qualifying = true := by decide

-- (p): 5% of the votes and 5% of the value, 15% of each with related persons: qualifying. Non-voting shares worth 20%
-- do not make up for 0.5% of the votes.
def holder : Shareholding := { votingOwn := 50, votingWithRelated := 150, votingIssued := 1000, valueOwn := 50000_00,
                               valueWithRelated := 150000_00, valueAll := 1000000_00 }
example : holder.qualifying = true := by decide
example : { holder with votingOwn := 5, valueOwn := 200000_00 }.qualifying = false := by decide

-- (q), (v): a partnership holds 300 voting shares; the member's interest is worth $2,000,000 of $6,000,000, so it owns
-- 100. Through a holding corporation (its 40% of the holding corporation's value), 40 of those.
example : lookThrough 300 2000000_00 6000000_00 = 100 := by decide
example : lookThroughChain 300 [(2000000_00, 6000000_00), (400000_00, 1000000_00)] = 40 := by decide

-- (s): a leasing company owned 60% by value by the affiliate's qualifying shareholders and controlled by one of them,
-- one of whom is also its qualifying shareholder: designated. At exactly 50%, not.
def lessor : Corporation := { commonQualifyingShareholder := true, controlledByOne := true, groupValue := 600000_00,
                              allValue := 1000000_00 }
example : lessor.designated = true := by decide
example : { lessor with groupValue := 500000_00 }.designated = false := by decide
-- Controlled only when the group's shares are put together: still designated.
example : { lessor with controlledByOne := false, controlledTogether := true }.designated = true := by decide

-- (t): the affiliate holds 30% and a related affiliate 25% of a partnership's interests, and the affiliate is a
-- qualifying member: designated.
def lp : Partnership := { qualifyingMember := true, affiliateValue := 300000_00, relatedValue := 250000_00,
                          allValue := 1000000_00 }
example : lp.designated = true := by decide
-- Without the related affiliate's 25%, but carrying on the business as a qualifying member of another partnership whose
-- qualifying members hold another 25%: still designated.
example : { lp with relatedValue := 0, throughOtherPartnership := true,
                    otherPartnershipMembersValue := 250000_00 }.designated = true := by decide

-- (n): the affiliate is a sister corporation's qualifying-interest affiliate; the sister is related, so it counts. A
-- relationship only through a 251(5)(b) right does not.
example : deemedQualifyingAffiliate false [(.related, true)] = true := by decide
example : deemedQualifyingAffiliate false [(.onlyByRight, true), (.none, true)] = false := by decide
-- (r): a partnership of which a related corporation's qualifying-interest affiliate is a qualifying member.
example : deemedQualifyingPartnership false [(.related, true, true)] = true := by decide
example : deemedQualifyingPartnership false [(.related, true, false)] = false := by decide

-- (z): the affiliate's $500,000 share of partnership FAPI includes $300,000 of interest from a sister affiliate that
-- 95(2)(a) treats as the sister's active business income: $200,000 remains.
example : fapiThroughPartnership 500000_00 300000_00 300000_00 = 200000_00 := by decide

example : (explain holder).conclusion = true := by decide

end Canteen.Tests.QualifyingParticipants
