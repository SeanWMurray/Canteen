import Canteen.ITA.S207_04.PlanInvestments

/-!
# Tests: prohibited and non-qualified investments and advantages (207.04 to 207.07)

Constructed examples.
-/

namespace Canteen.Tests.PlanInvestments

open Canteen Canteen.ITA Canteen.ITA.PlanInvestments

-- Nora's TFSA buys $40,000 of shares of her own corporation in 2024: a prohibited investment (and non-qualified, but
-- prohibited only). The tax is $20,000.
def nora : Acquisition :=
  { plan := .tfsa, year := 2024, fmv := 4000000, prohibited := true, nonQualified := true }
example : status true true = .prohibited := by decide
example : tax nora = 2000000 := by decide

-- If she did not know and the TFSA sells them in 2025, the $20,000 is refunded; sold in 2026, it is not, unless the
-- Minister allows.
example : refund { nora with disposedIn := some 2025 } = 2000000 := by decide
example : refund { nora with disposedIn := some 2026 } = 0 := by decide
example : refund { nora with disposedIn := some 2026, extended := true } = 2000000 := by decide
-- Knowing they were prohibited, no refund.
example : refund { nora with disposedIn := some 2025, knew := true } = 0 := by decide

-- An RRSP buying shares of a private company that is not a small business corporation: non-qualified, the same tax.
example : tax { plan := .rrsp, year := 2024, fmv := 1000000, nonQualified := true } = 500000 := by decide
-- Listed shares: nothing.
example : tax { plan := .rrsp, year := 2024, fmv := 1000000 } = 0 := by decide

-- An RESP's two subscribers are jointly liable; a TFSA has one holder.
example : jointlyLiable .resp = true := by decide
example : jointlyLiable .tfsa = false := by decide

-- A $5,000 loan from the RRIF to the annuitant's son is an advantage taxed at $5,000; a swap strip of $12,000 at $12,000.
example : advantageTax (.loan 500000) = 500000 := by decide
example : advantageTax (.strip 1200000) = 1200000 := by decide
-- A bonus offered by the bank that is the issuer is the bank's tax.
example : advantagePayer true = .issuer := by decide

-- A $3,000 TFSA over-contribution by reasonable error, withdrawn at once with $40 of income: the Minister may waive.
example : mayWaiveExcess true 304000 300000 4000 = true := by decide
example : mayWaiveExcess true 300000 300000 4000 = false := by decide

-- The 2024 return is due by June 30, 2025; with a $20,000 tax and a $20,000 refund nothing is owing.
example : dueYear 2024 = 2025 := by decide
example : balanceDue 2000000 2000000 = 0 := by decide
example : refundable 2024 2027 = true := by decide
example : refundable 2024 2028 = false := by decide

#guard (explain nora).conclusion

end Canteen.Tests.PlanInvestments
