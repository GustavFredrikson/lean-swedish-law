import SweLaw.S.d1900.P0
import SweLaw.Kernel.Index

namespace SweLaw.S.d1900
open SweLaw

/-- Every act of the bucket `d1900` held in the catalogue, in force or not. -/
noncomputable def cat : List Act := [«sfs-1901-bih-56-s-1».act, «sfs-1909-bih-29-s-1».act, «sfs-1900-63-s-25».act, «sfs-1902-71-s-1».act, «sfs-1904-12-s-3».act, «sfs-1904-26-s-1».act, «sfs-1904-48-s-1».act, «sfs-1904-48s1».act, «sfs-1904-60-s-1».act, «sfs-1905-31-s-1».act, «sfs-1905-38-s-1».act, «sfs-1906-12-s-1».act, «sfs-1906-60-s-1».act, «sfs-1907-15-s-1».act, «sfs-1907-36-s-22».act, «sfs-1908-74-s-1».act, «sfs-1908-128-s-1».act, «sfs-1909-24-s-1».act, «sfs-1909-30».act, «sfs-1909-53-s-7».act]

-- `cat` lists exactly the acts declared under this namespace, each once.
#index_complete SweLaw.S.d1900.cat : SweLaw.Act under SweLaw.S.d1900

end SweLaw.S.d1900
