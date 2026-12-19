import Canteen.Core.Money
import Canteen.Core.Finding

/-!
# Special work sites, remote locations and disability-related benefits (6(6), (16))

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-6-6-16.txt`):

**6(6)** Despite 6(1), employment income excludes the value of, or a reasonable allowance for, (a) board and lodging
for a period at (i) a special work site, where the duties were temporary, if the employee kept elsewhere a
self-contained domestic establishment as principal residence that stayed available and unrented and from which the
employee could not reasonably return daily, or (ii) a location so remote from any established community that the
employee could not reasonably keep a self-contained domestic establishment there, if the duties required the employee
to be away from the principal residence, or at the site, for at least 36 hours; and (b) transportation between the
principal residence and the special work site, or between the remote location and a location in Canada or the country
of employment, for such a period in which the employer gave board and lodging or a reasonable allowance for it.
**6(16)** Nor does it include the value of, or a reasonable allowance for, (a) transportation between home and work,
including parking near work, for an employee who is blind or eligible for the disability tax credit because of a
mobility impairment, or (b) an attendant to help in the duties of an employee eligible for the disability tax credit
(118.3, read without 118.3(1)(c)).

The site's nature, the residence, the hours away and eligibility for the disability tax credit are given.
-/

namespace Canteen.ITA.WorkSiteBenefits

open Canteen

inductive Site where
  /-- (6)(a)(i): temporary duties; `homeKept` the principal residence available and unrented; `tooFar` from which the
  employee could not reasonably return daily. -/
  | special (homeKept tooFar : Bool)
  /-- (6)(a)(ii): too remote to establish a self-contained domestic establishment. -/
  | remote
  /-- Any other place of work. -/
  | ordinary
  deriving Repr, DecidableEq, Inhabited

inductive Kind where
  /-- (6)(a): board and lodging at the site. -/
  | boardAndLodging (site : Site) (hours : Nat)
  /-- (6)(b): transportation to and from the site; `boardGiven` if board and lodging, or a reasonable allowance, was
  given for the period. -/
  | siteTransport (site : Site) (hours : Nat) (boardGiven : Bool)
  /-- (16)(a): transportation between home and work, including parking; `eligible` if blind or with a mobility
  impairment qualifying for the disability tax credit. -/
  | commuting (eligible : Bool)
  /-- (16)(b): an attendant; `eligible` if qualifying for the disability tax credit. -/
  | attendant (eligible : Bool)
  /-- Any other benefit. -/
  | other
  deriving Repr, DecidableEq, Inhabited

structure Benefit where
  kind : Kind
  value : Cents
  /-- An allowance not in excess of a reasonable amount, or the value of a benefit in kind. -/
  reasonable : Bool := true
  deriving Repr, DecidableEq, Inhabited

def qualifyingSite : Site → Bool
  | .special k f => k && f
  | .remote => true
  | .ordinary => false

/-- 6(6), (16): the benefit is excluded. -/
def excluded (b : Benefit) : Bool :=
  b.reasonable &&
    match b.kind with
    | .boardAndLodging s h => qualifyingSite s && decide (36 ≤ h)
    | .siteTransport s h g => qualifyingSite s && decide (36 ≤ h) && g
    | .commuting e => e
    | .attendant e => e
    | .other => false

def included (b : Benefit) : Cents := if excluded b then 0 else b.value

def total (bs : List Benefit) : Cents := (bs.map included).sum

def explain (b : Benefit) : Finding :=
  let c := formatCents
  ⟨excluded b,
    [⟨if excluded b then s!"The {c b.value} is excluded from employment income."
      else s!"The {c b.value} is not excluded.", "ITA 6(6), (16)"⟩],
    ["the site's nature and the residence kept", "the hours away", "eligibility for the disability tax credit"]⟩

/-! ## Truths -/

/-- Board and lodging at an ordinary workplace is never excluded. -/
theorem ordinary_site (h : Nat) (v : Cents) (r : Bool) :
    included { kind := .boardAndLodging .ordinary h, value := v, reasonable := r } = v := by
  simp [included, excluded, qualifyingSite]

/-- Stays shorter than 36 hours are never excluded under 6(6). -/
theorem short_stay (s : Site) (h : Nat) (hh : h < 36) (v : Cents) (r : Bool) :
    included { kind := .boardAndLodging s h, value := v, reasonable := r } = v := by
  have : ¬ 36 ≤ h := Nat.not_le.mpr hh
  simp [included, excluded, this]

/-- An unreasonable allowance is never excluded. -/
theorem unreasonable (k : Kind) (v : Cents) : included { kind := k, value := v, reasonable := false } = v := by
  simp [included, excluded]

/-- No benefit is included at more than its value. -/
theorem included_le (b : Benefit) : included b ≤ b.value := by
  unfold included; split
  · exact Nat.zero_le _
  · exact Nat.le_refl _

/-- `explain` concludes an exclusion exactly when there is one. -/
theorem explain_sound (b : Benefit) : (explain b).conclusion = excluded b := rfl

end Canteen.ITA.WorkSiteBenefits
