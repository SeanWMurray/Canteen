import Canteen.ITA.Reg5900.AffiliatesThroughPartnerships

/-!
# Tests: foreign affiliate shares held through partnerships, Regulation 5908

Constructed examples.
-/

namespace Canteen.Tests.AffiliatesThroughPartnerships

open Canteen Canteen.ITA Canteen.ITA.AffiliatesThroughPartnerships

-- (1): an LP owns 1,000 shares of an affiliate; Canco's interest is worth $3,000,000 of $10,000,000: 300 shares.
example : deemedShares 1000 [⟨3000000_00, 10000000_00⟩] = 300 := by decide
-- (9): Canco holds half of an upper LP, which holds 30% of the lower: 150 shares.
example : deemedShares 1000 [⟨3000000_00, 10000000_00⟩, ⟨1, 2⟩] = 150 := by decide

-- (2): Canco's interest falls from 30% to 20%: 100 shares deemed disposed of; (3)(b): selling its whole interest,
-- all 300.
example : (Change.mk 300 200).disposed = 100 ∧ (Change.mk 300 200).acquired = 0 := by decide
example : (Change.mk 300 0).disposed = 300 := by decide

-- (4): Canco disposes of 100 shares; its Canadian sister is deemed by (2)(b) to acquire 60 of the 100 acquired by
-- anyone: 60 are disposed of to the sister. Without (2)(b), all 100.
example : disposedToRelated 100 (some (60, 100)) = 60 ∧ disposedToRelated 100 none = 100 := by decide

-- (6)(a): the partnership's cost amount of each share is $500; Canco is deemed to own 300 of the 1,000: $150.
example : costAmount 500_00 300 1000 = 150_00 := by decide
-- (7): a $2,000,000 tax-free surplus balance at a 30% percentage: $600,000.
example : tfsbPart 2000000_00 300000 = 600000_00 := by decide

-- (8)(c): the partnership's affiliate disposes of 400 of 1,000 shares of a second affiliate whose shares would receive
-- $5,000,000 on a payout of the net surplus: 1/2 × 5,000,000 × 400 / 1,000 = $1,000,000, under the $1,200,000 gain.
def sale : Disposition := { taxableGain := 1200000_00, classEntitlement := 5000000_00, electedShares := 400,
                            issuedShares := 1000 }
example : sale.prescribed = 1000000_00 := by decide

-- (10): cost $1,000,000, plus $250,000 of earnings and $100,000 contributed, less $80,000 distributed.
def lp : Interest := { cost := 1000000_00, additions := [250000_00, 100000_00], deductions := [80000_00] }
example : lp.acb 0 = 1270000_00 := by decide
-- (10)(c): reacquired, earlier adjustments drop away.
example : ({ lp with reacquired := true } : Interest).acb 0 = 1000000_00 := by decide

-- (11): a $300,000 (7.2)(a) amount, the partnership's percentage 40%: $120,000 added to the partnership's cost base of
-- the share; the member holding a quarter of the partnership adds $30,000 to its interest, and nothing to the share.
def push : PushDown := { amounts := [(300000_00, 400000)], memberFmv := 1, allFmv := 4 }
example : push.partnershipAddition = 120000_00 ∧ push.memberAmount = 30000_00 ∧ push.directAddition = 0 := by decide

-- (12): a $120,000 adjustment amount, the affiliate holding 25% of the partnership: $30,000.
example : adjustmentShare 120000_00 25 100 = 30000_00 := by decide
-- (13): $80,000 times the affiliate's $200,000 share of $800,000 of income: $20,000. (14): no income or loss.
example : incomeShare 80000_00 200000_00 800000_00 = 20000_00 := by decide
example : incomeShare 80000_00 250000_00 0 = 20000_00 := by decide

example : (explain 1000 [⟨3, 10⟩]).conclusion = true := by decide

end Canteen.Tests.AffiliatesThroughPartnerships
