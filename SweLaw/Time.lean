import SweLaw.Time.T0
import SweLaw.Time.T1
import SweLaw.Time.T2
import SweLaw.Time.T3
import SweLaw.Time.T4
import SweLaw.Time.T5
import SweLaw.Time.T6
import SweLaw.Time.T7
import SweLaw.Time.T8
import SweLaw.Time.T9
import SweLaw.Time.T10
import SweLaw.Time.T11

namespace SweLaw.Time
open SweLaw

def vapenlagen1996 : Lifespan := ⟨"sfs-1996-67", some ⟨1996, 4, 1⟩, some ⟨2026, 6, 1⟩, some "2026:408"⟩
def vapenlagen2026 : Lifespan := ⟨"sfs-2026-408", some ⟨2026, 6, 1⟩, none, none⟩
def skollagen1985 : Lifespan := ⟨"sfs-1985-1100", some ⟨1986, 7, 1⟩, some ⟨2010, 8, 1⟩, some "2010:801"⟩
def skollagen2010 : Lifespan := ⟨"sfs-2010-800", some ⟨2010, 8, 1⟩, none, none⟩

/-- Vapenlagen (1996:67) was in force on 31 May 2026 and repealed on 1 June 2026. -/
theorem vapenlagen_handover :
    vapenlagen1996.inForceAt ⟨2026, 5, 31⟩ = true ∧
    vapenlagen1996.inForceAt ⟨2026, 6, 1⟩ = false ∧
    vapenlagen2026.inForceAt ⟨2026, 6, 1⟩ = true := by decide +kernel

/-- Skollagen (1985:1100) was in force on 1 January 2010 and repealed on 1 July 2011. -/
theorem skollagen_handover :
    skollagen1985.inForceAt ⟨2010, 1, 1⟩ = true ∧
    skollagen1985.inForceAt ⟨2011, 7, 1⟩ = false ∧
    skollagen2010.inForceAt ⟨2011, 7, 1⟩ = true := by decide +kernel

end SweLaw.Time
