import Canteen.ITA.S55.IntercorporateDividends

/-!
# Paragraphs 55(5)(a) to (e): safe income, and who is related for section 55

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-55.txt`):

**55(5)(a)** The portion of a capital gain attributable to income expected to be earned or realized
by a corporation after the safe-income determination time is deemed attributable to anything other
than income.

**55(5)(b)** The income earned or realized by a corporation for a period throughout which it was
resident in Canada and not a private corporation is deemed to be the total of (i) its income for the
period otherwise determined, with nothing deductible under 37.1 or 20(1)(gg) of the 1952 Act; (ii) the
excess of (A) its capital gains for the period over its taxable capital gains, over (B) its capital
losses over its allowable capital losses; (iii) the amounts included under (iii) as it read for years
ending before February 28, 2000; (iv) the excess of (A) 1/2 of its 14(1)(b) inclusions for years
ending after February 27 and before October 18, 2000, over (B), where it deducted under 20(4.2) or had
an allowable capital loss under 20(4.3) for such a year, V + W (V 1/2 of the 20(4.2) A, W 1/3 of its B,
for the last such year), and (C) otherwise nil; and (v) the excess of (A) its 14(1)(b) inclusions for
years ending after October 17, 2000, over (B) likewise X + Y (X the 20(4.2) A, Y 1/3 of its B).

**55(5)(c)** For a period throughout which it was a private corporation, it is its income for the
period otherwise determined, with (i) nothing deductible under 37.1 (for years ending before 1995)
or 20(1)(gg) of the 1952 Act, and (ii) no 113 deduction included in its capital dividend account
under paragraph (h) of that definition included in income.

**55(5)(d)** For a period ending when it was a foreign affiliate of another corporation, it is the
lesser of (i) its tax-free surplus balance (5905(5.5) of the Regulations, read without 5905(5.6)) in
respect of the other corporation at that time, and (ii) the fair market value then of all its shares.

**55(5)(e)** In determining whether persons are related, whether a person is a specified shareholder,
and whether control has been acquired: (i) brothers and sisters are deemed at arm's length and not
related, except where the dividend is received or paid, as part of the series, by a corporation a
share of which is a qualified small business corporation share or a share of a family farm or
fishing corporation; (ii) a person related to each beneficiary (other than a registered charity) who
is or may be entitled to share in a trust's income or capital is deemed related to the trust (and
to itself); (iii) a trust and a person are deemed not related unless 55(3.2)(d) or (e)(ii) deems
them related, or the person is a corporation controlled by the trust; and (iv) the Act is read
without 251(3) and 251(5)(b).

Each period is of one corporation (the payer, or one below it), with its status throughout; a period
that straddles a change of status, 1972, or the safe-income determination time is split by the caller.
Income "otherwise determined" and the amounts in (b) and (c) are given. Which part of a period's
income could reasonably be considered to contribute to the capital gain on the share, and the share
of it that belongs to that share, are given, the first a fact or a judgment call (income paid out
or spent on taxes, say, is the caller's to take out). Halves and thirds are rounded down to the cent.
For (d), a negative tax-free surplus balance is taken as nil (`SurplusEntitlement.taxFreeSurplus` computes
it). Specified shareholders and acquisitions of control under (e) are left to the caller.
-/

namespace Canteen.ITA.SafeIncome

/-- The corporation's status throughout the period. -/
inductive Status where
  /-- (b) resident in Canada and not a private corporation. -/
  | publicResident
  /-- (c) a private corporation. -/
  | privateCorporation
  /-- (d) ending when it was a foreign affiliate of another corporation. -/
  | foreignAffiliate
  deriving Repr, DecidableEq, Inhabited

/-- (b)(iv)(B), (v)(B): the 20(4.2) values A and B for the last such year (where it deducted an amount
under 20(4.2) or had an allowable capital loss under 20(4.3)). -/
structure Values20_4_2 where
  a : Cents
  b : Cents
  deriving Repr, DecidableEq, Inhabited

structure Period where
  corporation : String
  status : Status
  start : Date
  «end» : Date
  /-- (b)(i), (c): income for the period otherwise determined. -/
  income : Cents := 0
  /-- (b)(i), (c)(i): amounts deducted under 37.1 or 20(1)(gg) of the 1952 Act, added back. -/
  deducted37_1 : Cents := 0
  /-- (b)(ii). -/
  capitalGains : Cents := 0
  taxableCapitalGains : Cents := 0
  capitalLosses : Cents := 0
  allowableCapitalLosses : Cents := 0
  /-- (b)(iii): included under (iii) as it read for years ending before February 28, 2000. -/
  oldInclusion : Cents := 0
  /-- (b)(iv)(A): 14(1)(b) inclusions for years ending after February 27 and before October 18, 2000. -/
  inclusion14_2000 : Cents := 0
  values2000 : Option Values20_4_2 := none
  /-- (b)(v)(A): 14(1)(b) inclusions for years ending after October 17, 2000. -/
  inclusion14 : Cents := 0
  values : Option Values20_4_2 := none
  /-- (c)(ii): 113 deductions included in the capital dividend account under paragraph (h). -/
  deduction113CDA : Cents := 0
  /-- (d)(i): the tax-free surplus balance in respect of the other corporation at the end of the period. -/
  taxFreeSurplus : Int := 0
  /-- (d)(ii): the fair market value then of all the affiliate's issued shares. -/
  sharesValue : Cents := 0
  /-- (2.1)(c): the part of the period's income that could not reasonably be considered to contribute to the
  capital gain on the share. -/
  notContributing : Cents := 0
  /-- (2.1)(c): whether the rest of it could reasonably be considered to contribute: a fact or a judgment call. -/
  contributes : Answer := .fact true
  /-- The share's portion of that income, as a fraction. -/
  portionNum : Nat := 1
  portionDen : Nat := 1
  deriving Repr, Inhabited

/-- (b)(iv): the 2000 eligible capital inclusions. -/
def Period.para_b_iv (p : Period) : Cents :=
  p.inclusion14_2000 / 2 - (match p.values2000 with | some v => v.a / 2 + v.b / 3 | none => 0)

/-- (b)(v): the later eligible capital inclusions. -/
def Period.para_b_v (p : Period) : Cents :=
  p.inclusion14 - (match p.values with | some v => v.a + v.b / 3 | none => 0)

/-- (b)(ii): the untaxed part of the capital gains, net of the unallowed part of the capital losses. -/
def Period.untaxedGains (p : Period) : Cents :=
  (p.capitalGains - p.taxableCapitalGains) - (p.capitalLosses - p.allowableCapitalLosses)

/-- The income earned or realized by the corporation for the period, by (b), (c) or (d). -/
def Period.earned (p : Period) : Cents := match p.status with
  | .publicResident => p.income + p.deducted37_1 + p.untaxedGains + p.oldInclusion + p.para_b_iv + p.para_b_v
  | .privateCorporation => (p.income + p.deducted37_1) - p.deduction113CDA
  | .foreignAffiliate => min p.taxFreeSurplus.toNat p.sharesValue

/-- 1972-01-01: income is counted only after 1971. -/
def after1971 : Date := ⟨1972, 1, 1⟩

/-- (2.1)(c), (5)(a): the period is after 1971 and ends no later than the safe-income determination time. -/
def Period.inWindow (p : Period) (sidt : Date) : Bool := !p.start.before after1971 && !sidt.before p.«end»

/-- The period's contribution to the capital gain on the share. -/
def Period.safeIncome (p : Period) (sidt : Date) : Cents :=
  if p.inWindow sidt && p.contributes.value && p.portionDen != 0 then
    (p.earned - p.notContributing) * p.portionNum / p.portionDen
  else 0

structure Facts where
  periods : List Period
  /-- 55(1) "safe-income determination time" (`IntercorporateDividends.safeIncomeDeterminationTime`). -/
  determinationTime : Date
  deriving Repr, Inhabited

/-- Safe income on the share: the income earned or realized after 1971 and before the safe-income
determination time that could reasonably be considered to contribute to the capital gain on it. -/
def total (f : Facts) : Cents := (f.periods.map (·.safeIncome f.determinationTime)).sum

/-- The 55(2) facts, with safe income computed. -/
def withSafeIncome (d : IntercorporateDividends.Facts) (f : Facts) : IntercorporateDividends.Facts :=
  { d with safeIncome := total f }

def judgments (f : Facts) : List String := f.periods.foldl (fun ids p => mergeIds ids p.contributes.judgments) []

def Status.cite : Status → String
  | .publicResident => "ITA 55(5)(b)"
  | .privateCorporation => "ITA 55(5)(c)"
  | .foreignAffiliate => "ITA 55(5)(d)"

def explain (f : Facts) : Finding :=
  let c := formatCents
  let t := f.determinationTime
  let steps : List Step := f.periods.map fun p =>
    if !p.inWindow t then
      ⟨s!"{p.corporation}, {p.start} to {p.«end»}: not after 1971 and before the safe-income determination time ({t}); " ++
        "income expected later is not income for section 55.", "ITA 55(2.1)(c); 55(5)(a)"⟩
    else
      let how := match p.status with
        | .publicResident => s!"income of {c p.income}, with {c p.untaxedGains} of untaxed capital gains"
        | .privateCorporation => s!"income of {c p.income}, less {c p.deduction113CDA} of 113 deductions in the capital dividend account"
        | .foreignAffiliate => s!"the lesser of the tax-free surplus balance and the shares' value of {c p.sharesValue}"
      ⟨s!"{p.corporation}, {p.start} to {p.«end»}: {how}: {c p.earned} earned or realized; " ++
        (if p.contributes.value then s!"less {c p.notContributing} not contributing, the share's portion is {c (p.safeIncome t)}."
         else "none of it could reasonably be considered to contribute to the gain on the share."), p.status.cite⟩
  ⟨total f > 0, steps ++ [⟨s!"Safe income on the share: {c (total f)}.", "ITA 55(2.1)(c); 55(5)(a) to (d)"⟩], judgments f⟩

/-! ## 55(5)(e): who is related for section 55 -/

/-- (e)(ii), (iii): where one of them is a trust. -/
structure TrustLink where
  /-- (ii): the person is related to each beneficiary (other than a registered charity) who is or may be entitled
  to share in the trust's income or capital (a person is related to itself). -/
  relatedToEachBeneficiary : Bool
  /-- (iii): deemed related by 55(3.2)(d). -/
  by55_3_2_d : Bool := false
  /-- (iii): the person is a corporation controlled by the trust. -/
  controlledByTrust : Bool := false
  deriving Repr, DecidableEq, Inhabited

structure Relationship where
  /-- Related under section 251 otherwise (and 55(3.2), given). -/
  related251 : Bool := false
  /-- (i): they are brothers or sisters, and related only as such. -/
  siblings : Bool := false
  /-- (iv): related only because of 251(3) or 251(5)(b). -/
  only251_3_or_5_b : Bool := false
  /-- (e)(ii), (iii): one of them is a trust. -/
  trust : Option TrustLink := none
  /-- (i): the dividend is received or paid, as part of the series, by a corporation with a qualified small
  business corporation share or a share of a family farm or fishing corporation. -/
  qsbcOrFarm : Bool := false
  deriving Repr, DecidableEq, Inhabited

/-- Related, for section 55. -/
def Relationship.related (r : Relationship) : Bool :=
  match r.trust with
  | some t => t.relatedToEachBeneficiary || t.by55_3_2_d || t.controlledByTrust
  | none => r.related251 && !r.only251_3_or_5_b && (!r.siblings || r.qsbcOrFarm)

/-! ## Truths -/

/-- (5)(a): a period ending after the safe-income determination time contributes nothing. -/
theorem after_determination_time (p : Period) (t : Date) (h : t.before p.«end» = true) : p.safeIncome t = 0 := by
  simp [Period.safeIncome, Period.inWindow, h]

/-- Nor does a period beginning before 1972. -/
theorem before_1972 (p : Period) (t : Date) (h : p.start.before after1971 = true) : p.safeIncome t = 0 := by
  simp [Period.safeIncome, Period.inWindow, h]

/-- (d): never more than the value of the affiliate's shares. -/
theorem foreign_le_value (p : Period) (h : p.status = .foreignAffiliate) : p.earned ≤ p.sharesValue := by
  simp only [Period.earned, h]; exact Nat.min_le_right _ _

/-- (c): a private corporation's untaxed capital gains are not income for (c). -/
theorem private_untaxed_gains (p : Period) (h : p.status = .privateCorporation) (x y : Cents) :
    ({ p with capitalGains := x, taxableCapitalGains := y } : Period).earned = p.earned := by
  simp [Period.earned, h]

/-- (c)(ii): a 113 deduction in the capital dividend account is taken out. -/
theorem private_le (p : Period) (h : p.status = .privateCorporation) : p.earned ≤ p.income + p.deducted37_1 := by
  simp only [Period.earned, h]; exact Nat.sub_le _ _

private theorem mul_div_le (a b d : Nat) (h : b ≤ d) : a * b / d ≤ a := by
  rcases Nat.eq_zero_or_pos d with hd | hd
  · simp [hd]
  · calc a * b / d ≤ a * d / d := Nat.div_le_div_right (Nat.mul_le_mul_left _ h)
      _ = a := Nat.mul_div_cancel _ hd

/-- A share's portion is never more than the income earned. -/
theorem safeIncome_le (p : Period) (t : Date) (h : p.portionNum ≤ p.portionDen) : p.safeIncome t ≤ p.earned := by
  unfold Period.safeIncome; split
  · exact Nat.le_trans (mul_div_le _ _ _ h) (Nat.sub_le _ _)
  · exact Nat.zero_le _

/-- (e)(i): brothers and sisters are not related for section 55, unless qualified small business or
family farm or fishing shares are involved. -/
theorem siblings_not_related (r : Relationship) (h : r.trust = none) (hs : r.siblings = true) (hq : r.qsbcOrFarm = false) :
    r.related = false := by
  simp [Relationship.related, h, hs, hq]

/-- (e)(iii): a trust and a person otherwise related under 251 are not related for section 55 without (ii),
55(3.2)(d) or control. -/
theorem trust_not_related (r : Relationship) (t : TrustLink) (h : r.trust = some t) (h1 : t.relatedToEachBeneficiary = false)
    (h2 : t.by55_3_2_d = false) (h3 : t.controlledByTrust = false) : r.related = false := by
  simp [Relationship.related, h, h1, h2, h3]

/-- Safe income computed here is what 55(2) uses. -/
theorem withSafeIncome_safeIncome (d : IntercorporateDividends.Facts) (f : Facts) :
    (withSafeIncome d f).safeIncome = total f := rfl

end Canteen.ITA.SafeIncome
