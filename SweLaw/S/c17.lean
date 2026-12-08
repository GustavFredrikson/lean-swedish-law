import SweLaw.S.c17.P0
import SweLaw.Kernel.Index

namespace SweLaw.S.c17
open SweLaw

/-- Every act of the bucket `c17` held in the catalogue, in force or not. -/
noncomputable def cat : List Act := [«sfs-1723-1016-1».act, «sfs-1736-0123-1».act, «sfs-1736-0123-2».act, «sfs-1757-0119».act, «sfs-1772-1104».act]

-- `cat` lists exactly the acts declared under this namespace, each once.
#index_complete SweLaw.S.c17.cat : SweLaw.Act under SweLaw.S.c17

end SweLaw.S.c17
