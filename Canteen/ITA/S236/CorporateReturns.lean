import Canteen.Core.Money
import Canteen.Core.Finding
import Canteen.ITA.S150.ReturnFiling

/-!
# Corporate returns under Parts I.3, IV.1 and VI, signing, and officers' liability for offences: sections 181.6,
# 181.7, 181.71, 187.5, 187.6, 187.61, 190.2, 190.21, 190.211, 191.6, 236 and 242

*Income Tax Act*, as consolidated to 2026-10-29 (verbatim in `statute/ITA-181.6-187.5-190.2-236-242.txt`):

**187.5** A corporation liable to Part IV.1 tax for a year files a Part IV.1 return, with an estimate of its 187.2 and
187.3 taxes, by its Part I filing-due date. **190.2** A corporation that is liable to Part VI tax for a year, or would
be but for 190.1(3) (the Part I surtax credit), files a return of capital with an estimate of its Part VI tax by the
same day; **181.6** likewise for Part I.3 (or would be liable but for 181.1(4)). **181.7, 187.6, 190.21, 191.6**
Assessment (152), payment on assessment (158, 159), interest (161), penalties (162 to 167) and the objection and appeal
rules of Division J apply to Parts I.3, IV.1, VI and VI.1. **181.71, 187.61, 190.211** Section 27 (Crown
corporations) applies to Parts I.3, IV.1 and VI.

**236** A return, certificate or other document a corporation makes under the Act or the Regulations is signed on its
behalf by its president, secretary or treasurer, or another officer or person authorized by its board of directors or
other governing body.

**242** When a corporation commits an offence under the Act, any officer, director or agent who directed, authorized,
assented to, acquiesced in or participated in it is a party to and guilty of the offence, and liable on conviction to
its punishment, whether or not the corporation has been prosecuted or convicted.

Liability for each Part, the signer's office and authority, and each person's role in an offence are given.
-/

namespace Canteen.ITA.CorporateReturns

open Canteen Canteen.ITA

/-- The Parts with their own corporate return. -/
inductive Part where
  | partI3 | partIV1 | partVI
  deriving Repr, DecidableEq

/-- A corporation's position under a Part for a year. -/
structure Liability where
  part : Part
  /-- Tax is payable under the Part. -/
  liable : Bool := false
  /-- Tax would be payable but for 181.1(4) (Part I.3) or 190.1(3) (Part VI); not available for Part IV.1. -/
  butForCredit : Bool := false
  deriving Repr, DecidableEq

/-- 181.6, 187.5, 190.2: whether the Part's return must be filed. -/
def Liability.mustFile (l : Liability) : Bool :=
  match l.part with
  | .partIV1 => l.liable
  | _ => l.liable || l.butForCredit

/-- The Part's return is due on the Part I filing-due date: six months after the year end. -/
def dueDate (yearEnd : Date) : Date := ReturnFiling.dueDate (.corporation yearEnd)

/-- 181.7, 187.6, 190.21, 191.6: assessment, interest, penalties and appeals apply to Parts I.3, IV.1, VI and VI.1;
181.71, 187.61, 190.211: section 27 applies to Parts I.3, IV.1 and VI. -/
def divisionsIAndJApply (_ : Part) : Bool := true
def section27Applies (_ : Part) : Bool := true

/-- Who signs, for section 236. -/
inductive Signer where
  | president | secretary | treasurer
  /-- Another officer or person; `authorized`: authorized by the board of directors or other governing body. -/
  | other (authorized : Bool)
  deriving Repr, DecidableEq

/-- 236: the document is signed on the corporation's behalf. -/
def Signer.valid : Signer → Bool
  | .other a => a
  | _ => true

/-- A person's role in a corporation's offence, for section 242. -/
structure Role where
  /-- An officer, director or agent of the corporation. -/
  officerDirectorOrAgent : Bool
  /-- Directed, authorized, assented to, acquiesced in or participated in the offence. -/
  involved : Bool
  deriving Repr, DecidableEq

/-- 242: the person is a party to and guilty of the offence (the corporation's prosecution is irrelevant). -/
def Role.party (r : Role) (_corporationProsecuted : Bool := false) : Bool := r.officerDirectorOrAgent && r.involved

def explain (l : Liability) (yearEnd : Date) : Finding :=
  ⟨l.mustFile, [
    ⟨if l.mustFile then s!"A return for the Part is due {repr (dueDate yearEnd)}." else "No return for the Part.",
      "ITA 181.6, 187.5, 190.2"⟩], []⟩

/-! ## Truths -/

/-- A corporation sheltered from Part VI tax by its Part I surtax still files a return of capital. -/
theorem sheltered_files : (Liability.mustFile ⟨.partVI, false, true⟩) = true := rfl

/-- Part IV.1 returns are filed only when tax is payable. -/
theorem iv1_only_liable (b : Bool) : (Liability.mustFile ⟨.partIV1, false, b⟩) = false := rfl

/-- A liable corporation always files. -/
theorem liable_files (p : Part) (b : Bool) : (Liability.mustFile ⟨p, true, b⟩) = true := by
  cases p <;> rfl

/-- The president, secretary and treasurer may always sign. -/
theorem officers_sign : Signer.president.valid ∧ Signer.secretary.valid ∧ Signer.treasurer.valid := ⟨rfl, rfl, rfl⟩

/-- An officer's liability does not depend on the corporation's prosecution. -/
theorem independent (r : Role) (a b : Bool) : r.party a = r.party b := rfl

/-- `explain` concludes whether a return is required. -/
theorem explain_sound (l : Liability) (e : Date) : (explain l e).conclusion = l.mustFile := rfl

end Canteen.ITA.CorporateReturns
