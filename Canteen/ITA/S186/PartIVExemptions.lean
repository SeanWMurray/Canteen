import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Sections 186.1 and 186.2, Regulations 6703 and 6704: corporations and dividends exempt from Part IV

*Income Tax Act* and *Income Tax Regulations*, as consolidated to 2026-10-29 (verbatim in
`statute/ITA-186.1-186.2-ITR-6703-6704.txt`):

**186.1** No Part IV tax is payable for a taxation year by a corporation (a) that was a bankrupt at any time in the year,
or (b) that was, throughout the year, (i) a bank, (ii) a corporation authorized to offer its services to the public as a
trustee, (iii) an insurance corporation, (iv) a prescribed labour-sponsored venture capital corporation (Regulation
6701), (v) a prescribed investment contract corporation, (vi) a non-resident-owned investment corporation, or (vii) a
registered securities dealer that was throughout the year a member or participating organization of a designated stock
exchange in Canada. **Regulation 6703** A prescribed investment contract corporation is one described in
146(1)(j)(ii)(B) (a corporation licensed to issue investment contracts).

**186.2** For 186(1), dividends a prescribed venture capital corporation (Regulation 6700) receives in a year
throughout which it was one, from a prescribed qualifying corporation in respect of those dividends, are deemed not to
be taxable dividends. **Regulation 6704** A corporation is a prescribed qualifying corporation for a shareholder's
dividends if, when the shareholder acquired the shares, they were an investment, eligible investment or qualified
investment under the provincial venture capital statute or policy under which the shareholder is registered.

So a bank, an insurer, a trust company or a bankrupt corporation pays no Part IV tax on the dividends it receives, and a
provincial venture capital corporation pays none on dividends from the businesses it invests in.

Each status (and whether it held throughout the year), the 6701 and 6700 registrations and whether the shares were a
qualifying investment when acquired are given.
-/

namespace Canteen.ITA.PartIVExemptions

/-- 186.1(b): the kinds of corporation exempt when they are one throughout the year. -/
inductive Status where
  | bank
  | trustCompany
  | insurer
  /-- (iv): a prescribed labour-sponsored venture capital corporation (Regulation 6701). -/
  | labourSponsored
  /-- (v): a prescribed investment contract corporation (Regulation 6703: 146(1)(j)(ii)(B)). -/
  | investmentContract
  | nonResidentOwned
  /-- (vii): a registered securities dealer that is a member or participating organization of a designated stock
  exchange in Canada. -/
  | exchangeDealer
  deriving Repr, DecidableEq, Inhabited

structure Facts where
  /-- (a): a bankrupt at any time in the year. -/
  bankruptInYear : Bool := false
  /-- (b): a status the corporation held throughout the year, if any. -/
  throughoutYear : Option Status := none
  deriving Repr, DecidableEq, Inhabited

/-- 186.1: no Part IV tax for the year. -/
def exempt (f : Facts) : Bool := f.bankruptInYear || f.throughoutYear.isSome

/-- Part IV tax as computed under 186(1), reduced to nil where 186.1 applies. -/
def partIVTax (f : Facts) (computed : Cents) : Cents := if exempt f then 0 else computed

/-! ## 186.2 -/

structure Dividend where
  amount : Cents
  /-- The recipient was a prescribed venture capital corporation (Regulation 6700) throughout the year. -/
  recipientVentureCapitalThroughout : Bool
  /-- Regulation 6704: the shares were a qualifying investment under the recipient's statute when it acquired them. -/
  qualifyingWhenAcquired : Bool
  deriving Repr, DecidableEq, Inhabited

/-- 186.2: the dividend is deemed not a taxable dividend for 186(1). -/
def Dividend.excluded (d : Dividend) : Bool := d.recipientVentureCapitalThroughout && d.qualifyingWhenAcquired

/-- The taxable dividends counted for 186(1). -/
def counted (ds : List Dividend) : Cents := ((ds.filter (fun d => !d.excluded)).map (·.amount)).sum

def explain (f : Facts) : Finding :=
  ⟨exempt f, [
    if f.bankruptInYear then ⟨"The corporation was a bankrupt in the year: no Part IV tax.", "ITA 186.1(a)"⟩
    else match f.throughoutYear with
      | some _ => ⟨"The corporation was throughout the year a bank, trust company, insurer, prescribed labour-sponsored " ++
          "or investment contract corporation, NRO or exchange-member dealer: no Part IV tax.", "ITA 186.1(b); ITR 6701, 6703"⟩
      | none => ⟨"No 186.1 exemption: Part IV applies as computed.", "ITA 186.1"⟩], []⟩

/-! ## Truths -/

/-- 186.1(a): a corporation bankrupt at any time in the year pays no Part IV tax. -/
theorem bankrupt_free (f : Facts) (c : Cents) (h : f.bankruptInYear = true) : partIVTax f c = 0 := by
  simp [partIVTax, exempt, h]

/-- 186.1(b): a corporation with an exempt status throughout the year pays none. -/
theorem status_free (f : Facts) (s : Status) (c : Cents) (h : f.throughoutYear = some s) : partIVTax f c = 0 := by
  simp [partIVTax, exempt, h]

/-- Otherwise, Part IV is unchanged. -/
theorem otherwise (f : Facts) (c : Cents) (h1 : f.bankruptInYear = false) (h2 : f.throughoutYear = none) :
    partIVTax f c = c := by
  simp [partIVTax, exempt, h1, h2]

private theorem sum_filter_le (p : Dividend → Bool) :
    ∀ ds : List Dividend, ((ds.filter p).map (·.amount)).sum ≤ (ds.map (·.amount)).sum
  | [] => Nat.le_refl _
  | d :: ds => by
    have ih := sum_filter_le p ds
    by_cases h : p d = true
    · rw [List.filter_cons_of_pos h]; simp only [List.map_cons, List.sum_cons]; exact Nat.add_le_add_left ih _
    · rw [List.filter_cons_of_neg h]; simp only [List.map_cons, List.sum_cons]; exact Nat.le_trans ih (Nat.le_add_left _ _)

/-- 186.2: the dividends counted never exceed those received. -/
theorem counted_le (ds : List Dividend) : counted ds ≤ (ds.map (·.amount)).sum := sum_filter_le _ ds

end Canteen.ITA.PartIVExemptions
