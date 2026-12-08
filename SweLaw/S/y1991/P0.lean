import SweLaw.Kernel.Basic

namespace SweLaw.S.y1991
open SweLaw

noncomputable def «sfs-1991-1».act : Act := ⟨"sfs-1991-1", .repealed, 1991, []⟩

noncomputable def «sfs-1991-2».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-2».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-2».act : Act := ⟨"sfs-1991-2", .inForce, 1991, [«sfs-1991-2».a0, «sfs-1991-2».a1]⟩

noncomputable def «sfs-1991-7».act : Act := ⟨"sfs-1991-7", .repealed, 1991, []⟩

noncomputable def «sfs-1991-45».a0 : Art := ⟨"1:1", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a1 : Art := ⟨"1:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a2 : Art := ⟨"1:3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a3 : Art := ⟨"1:4", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-3", .inForce), ("st-3/p-1", .inForce), ("st-3/p-2", .inForce), ("st-3/p-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a4 : Art := ⟨"1:5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a5 : Art := ⟨"1:6", .repealed, []⟩
noncomputable def «sfs-1991-45».a6 : Art := ⟨"1:7", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a7 : Art := ⟨"1:8", .repealed, []⟩
noncomputable def «sfs-1991-45».a8 : Art := ⟨"2:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a9 : Art := ⟨"2:2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a10 : Art := ⟨"2:3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a11 : Art := ⟨"2:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a12 : Art := ⟨"2:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a13 : Art := ⟨"2:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a14 : Art := ⟨"2:7", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a15 : Art := ⟨"2:7a", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a16 : Art := ⟨"2:7b", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a17 : Art := ⟨"2:7c", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-45».a18 : Art := ⟨"2:8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a19 : Art := ⟨"2:9", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a20 : Art := ⟨"2:9a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a21 : Art := ⟨"2:9b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a22 : Art := ⟨"2:10", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a23 : Art := ⟨"3:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a24 : Art := ⟨"3:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a25 : Art := ⟨"3:3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-45».a26 : Art := ⟨"3:4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a27 : Art := ⟨"3:5", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-2/p-4", .inForce), ("st-2/p-5", .inForce), ("st-2/p-6", .inForce), ("st-2/p-7", .inForce), ("st-2/p-8", .inForce), ("st-2/p-9", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-45».a28 : Art := ⟨"3:5a", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a29 : Art := ⟨"3:5b", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-45».a30 : Art := ⟨"3:5c", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a31 : Art := ⟨"3:5d", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a32 : Art := ⟨"3:5e", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-45».a33 : Art := ⟨"3:5f", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a34 : Art := ⟨"3:6", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-3/p-1", .inForce), ("st-3/p-2", .inForce), ("st-3/p-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-45».a35 : Art := ⟨"3:7", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-45».a36 : Art := ⟨"3:8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a37 : Art := ⟨"4:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a38 : Art := ⟨"4:2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce)]⟩
noncomputable def «sfs-1991-45».a39 : Art := ⟨"4:3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a40 : Art := ⟨"4:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a41 : Art := ⟨"4:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a42 : Art := ⟨"4:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a43 : Art := ⟨"4:7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a44 : Art := ⟨"4:8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a45 : Art := ⟨"4:9", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a46 : Art := ⟨"4:10", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a47 : Art := ⟨"4:11", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a48 : Art := ⟨"5:1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-45».a49 : Art := ⟨"5:2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a50 : Art := ⟨"5:3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a51 : Art := ⟨"5:4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a52 : Art := ⟨"5:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a53 : Art := ⟨"5:6", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a54 : Art := ⟨"5:7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a55 : Art := ⟨"5:8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a56 : Art := ⟨"5:9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a57 : Art := ⟨"5:10", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a58 : Art := ⟨"5:11", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a59 : Art := ⟨"6:1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a60 : Art := ⟨"6:2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-45».a61 : Art := ⟨"6:3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a62 : Art := ⟨"6:4", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a63 : Art := ⟨"7:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a64 : Art := ⟨"7:2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a65 : Art := ⟨"7:3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a66 : Art := ⟨"7:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a67 : Art := ⟨"7:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a68 : Art := ⟨"7:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a69 : Art := ⟨"7:7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a70 : Art := ⟨"8:1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a71 : Art := ⟨"8:2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a72 : Art := ⟨"8:3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-3/p-1", .inForce), ("st-3/p-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a73 : Art := ⟨"8:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a74 : Art := ⟨"8:5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a75 : Art := ⟨"8:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a76 : Art := ⟨"8:6a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce)]⟩
noncomputable def «sfs-1991-45».a77 : Art := ⟨"8:6b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a78 : Art := ⟨"8:7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a79 : Art := ⟨"8:8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a80 : Art := ⟨"8:8a", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a81 : Art := ⟨"8:9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a82 : Art := ⟨"8:10", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a83 : Art := ⟨"8:11", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a84 : Art := ⟨"8:12", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a85 : Art := ⟨"9:1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a86 : Art := ⟨"9:2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a87 : Art := ⟨"9:3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a88 : Art := ⟨"9:4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a89 : Art := ⟨"9:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a90 : Art := ⟨"9:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a91 : Art := ⟨"9:7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a92 : Art := ⟨"9:8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a93 : Art := ⟨"9:9", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a94 : Art := ⟨"9:10", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a95 : Art := ⟨"9:11", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a96 : Art := ⟨"9:12", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a97 : Art := ⟨"9:13", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a98 : Art := ⟨"9:14", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a99 : Art := ⟨"9:15", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a100 : Art := ⟨"9:16", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a101 : Art := ⟨"9:17", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a102 : Art := ⟨"9:18", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a103 : Art := ⟨"9:19", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a104 : Art := ⟨"9:20", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a105 : Art := ⟨"9:21", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a106 : Art := ⟨"9:22", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a107 : Art := ⟨"9:23", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a108 : Art := ⟨"9:24", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a109 : Art := ⟨"9:25", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a110 : Art := ⟨"9:26", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a111 : Art := ⟨"10:1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a112 : Art := ⟨"10:1a", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a113 : Art := ⟨"10:2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a114 : Art := ⟨"10:3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a115 : Art := ⟨"10:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a116 : Art := ⟨"10:5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a117 : Art := ⟨"10:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a118 : Art := ⟨"10:7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-45».a119 : Art := ⟨"12:1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a120 : Art := ⟨"12:2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a121 : Art := ⟨"12:3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a122 : Art := ⟨"12:4", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a123 : Art := ⟨"12:5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a124 : Art := ⟨"12:6", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a125 : Art := ⟨"12:7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a126 : Art := ⟨"12:8", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a127 : Art := ⟨"12:9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a128 : Art := ⟨"13:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a129 : Art := ⟨"13:2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a130 : Art := ⟨"13:3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a131 : Art := ⟨"13:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a132 : Art := ⟨"13:5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a133 : Art := ⟨"13:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a134 : Art := ⟨"13:7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a135 : Art := ⟨"13:8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a136 : Art := ⟨"14:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a137 : Art := ⟨"14:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a138 : Art := ⟨"14:3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-2/p-4", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-45».a139 : Art := ⟨"14:4", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a140 : Art := ⟨"14:5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a141 : Art := ⟨"15:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a142 : Art := ⟨"15:2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a143 : Art := ⟨"15:3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a144 : Art := ⟨"15:4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a145 : Art := ⟨"15:5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a146 : Art := ⟨"15:6", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a147 : Art := ⟨"16:1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce), ("st-9", .inForce), ("st-10", .inForce), ("st-11", .inForce), ("st-12", .inForce), ("st-13", .inForce), ("st-14", .inForce), ("st-15", .inForce), ("st-16", .inForce), ("st-17", .inForce), ("st-18", .inForce), ("st-19", .inForce), ("st-20", .inForce), ("st-21", .inForce), ("st-22", .inForce), ("st-23", .inForce), ("st-24", .inForce), ("st-25", .inForce), ("st-26", .inForce), ("st-27", .inForce), ("st-28", .inForce), ("st-29", .inForce), ("st-30", .inForce), ("st-31", .inForce), ("st-32", .inForce), ("st-33", .inForce), ("st-34", .inForce), ("st-35", .inForce), ("st-36", .inForce), ("st-37", .inForce), ("st-38", .inForce)]⟩
noncomputable def «sfs-1991-45».a148 : Art := ⟨"16:2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a149 : Art := ⟨"16:3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a150 : Art := ⟨"16:4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a151 : Art := ⟨"16:4a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a152 : Art := ⟨"16:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a153 : Art := ⟨"16:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-45».a154 : Art := ⟨"16:7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce), ("st-9", .inForce), ("st-10", .inForce), ("st-11", .inForce), ("st-12", .inForce), ("st-13", .inForce), ("st-14", .inForce), ("st-15", .inForce), ("st-16", .inForce), ("st-17", .inForce), ("st-18", .inForce), ("st-19", .inForce), ("st-20", .inForce), ("st-21", .inForce), ("st-22", .inForce), ("st-23", .inForce), ("st-24", .inForce), ("st-25", .inForce)]⟩
noncomputable def «sfs-1991-45».a155 : Art := ⟨"17:1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a156 : Art := ⟨"17:2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-45».a157 : Art := ⟨"17:3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-45».a158 : Art := ⟨"17:4", .repealed, []⟩
noncomputable def «sfs-1991-45».a159 : Art := ⟨"kap-11", .repealed, []⟩
noncomputable def «sfs-1991-45».act : Act := ⟨"sfs-1991-45", .inForce, 1991, [«sfs-1991-45».a0, «sfs-1991-45».a1, «sfs-1991-45».a2, «sfs-1991-45».a3, «sfs-1991-45».a4, «sfs-1991-45».a5, «sfs-1991-45».a6, «sfs-1991-45».a7, «sfs-1991-45».a8, «sfs-1991-45».a9, «sfs-1991-45».a10, «sfs-1991-45».a11, «sfs-1991-45».a12, «sfs-1991-45».a13, «sfs-1991-45».a14, «sfs-1991-45».a15, «sfs-1991-45».a16, «sfs-1991-45».a17, «sfs-1991-45».a18, «sfs-1991-45».a19, «sfs-1991-45».a20, «sfs-1991-45».a21, «sfs-1991-45».a22, «sfs-1991-45».a23, «sfs-1991-45».a24, «sfs-1991-45».a25, «sfs-1991-45».a26, «sfs-1991-45».a27, «sfs-1991-45».a28, «sfs-1991-45».a29, «sfs-1991-45».a30, «sfs-1991-45».a31, «sfs-1991-45».a32, «sfs-1991-45».a33, «sfs-1991-45».a34, «sfs-1991-45».a35, «sfs-1991-45».a36, «sfs-1991-45».a37, «sfs-1991-45».a38, «sfs-1991-45».a39, «sfs-1991-45».a40, «sfs-1991-45».a41, «sfs-1991-45».a42, «sfs-1991-45».a43, «sfs-1991-45».a44, «sfs-1991-45».a45, «sfs-1991-45».a46, «sfs-1991-45».a47, «sfs-1991-45».a48, «sfs-1991-45».a49, «sfs-1991-45».a50, «sfs-1991-45».a51, «sfs-1991-45».a52, «sfs-1991-45».a53, «sfs-1991-45».a54, «sfs-1991-45».a55, «sfs-1991-45».a56, «sfs-1991-45».a57, «sfs-1991-45».a58, «sfs-1991-45».a59, «sfs-1991-45».a60, «sfs-1991-45».a61, «sfs-1991-45».a62, «sfs-1991-45».a63, «sfs-1991-45».a64, «sfs-1991-45».a65, «sfs-1991-45».a66, «sfs-1991-45».a67, «sfs-1991-45».a68, «sfs-1991-45».a69, «sfs-1991-45».a70, «sfs-1991-45».a71, «sfs-1991-45».a72, «sfs-1991-45».a73, «sfs-1991-45».a74, «sfs-1991-45».a75, «sfs-1991-45».a76, «sfs-1991-45».a77, «sfs-1991-45».a78, «sfs-1991-45».a79, «sfs-1991-45».a80, «sfs-1991-45».a81, «sfs-1991-45».a82, «sfs-1991-45».a83, «sfs-1991-45».a84, «sfs-1991-45».a85, «sfs-1991-45».a86, «sfs-1991-45».a87, «sfs-1991-45».a88, «sfs-1991-45».a89, «sfs-1991-45».a90, «sfs-1991-45».a91, «sfs-1991-45».a92, «sfs-1991-45».a93, «sfs-1991-45».a94, «sfs-1991-45».a95, «sfs-1991-45».a96, «sfs-1991-45».a97, «sfs-1991-45».a98, «sfs-1991-45».a99, «sfs-1991-45».a100, «sfs-1991-45».a101, «sfs-1991-45».a102, «sfs-1991-45».a103, «sfs-1991-45».a104, «sfs-1991-45».a105, «sfs-1991-45».a106, «sfs-1991-45».a107, «sfs-1991-45».a108, «sfs-1991-45».a109, «sfs-1991-45».a110, «sfs-1991-45».a111, «sfs-1991-45».a112, «sfs-1991-45».a113, «sfs-1991-45».a114, «sfs-1991-45».a115, «sfs-1991-45».a116, «sfs-1991-45».a117, «sfs-1991-45».a118, «sfs-1991-45».a119, «sfs-1991-45».a120, «sfs-1991-45».a121, «sfs-1991-45».a122, «sfs-1991-45».a123, «sfs-1991-45».a124, «sfs-1991-45».a125, «sfs-1991-45».a126, «sfs-1991-45».a127, «sfs-1991-45».a128, «sfs-1991-45».a129, «sfs-1991-45».a130, «sfs-1991-45».a131, «sfs-1991-45».a132, «sfs-1991-45».a133, «sfs-1991-45».a134, «sfs-1991-45».a135, «sfs-1991-45».a136, «sfs-1991-45».a137, «sfs-1991-45».a138, «sfs-1991-45».a139, «sfs-1991-45».a140, «sfs-1991-45».a141, «sfs-1991-45».a142, «sfs-1991-45».a143, «sfs-1991-45».a144, «sfs-1991-45».a145, «sfs-1991-45».a146, «sfs-1991-45».a147, «sfs-1991-45».a148, «sfs-1991-45».a149, «sfs-1991-45».a150, «sfs-1991-45».a151, «sfs-1991-45».a152, «sfs-1991-45».a153, «sfs-1991-45».a154, «sfs-1991-45».a155, «sfs-1991-45».a156, «sfs-1991-45».a157, «sfs-1991-45».a158, «sfs-1991-45».a159]⟩

noncomputable def «sfs-1991-86».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-86».act : Act := ⟨"sfs-1991-86", .inForce, 1991, [«sfs-1991-86».a0]⟩

noncomputable def «sfs-1991-87».act : Act := ⟨"sfs-1991-87", .repealed, 1991, []⟩

noncomputable def «sfs-1991-89».act : Act := ⟨"sfs-1991-89", .repealed, 1991, []⟩

noncomputable def «sfs-1991-90».act : Act := ⟨"sfs-1991-90", .repealed, 1991, []⟩

noncomputable def «sfs-1991-93».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-93».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-93».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-93».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-93».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-93».act : Act := ⟨"sfs-1991-93", .inForce, 1991, [«sfs-1991-93».a0, «sfs-1991-93».a1, «sfs-1991-93».a2, «sfs-1991-93».a3, «sfs-1991-93».a4]⟩

noncomputable def «sfs-1991-99».act : Act := ⟨"sfs-1991-99", .repealed, 1991, []⟩

noncomputable def «sfs-1991-100».act : Act := ⟨"sfs-1991-100", .repealed, 1991, []⟩

noncomputable def «sfs-1991-102».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-102».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-102».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-102».act : Act := ⟨"sfs-1991-102", .inForce, 1991, [«sfs-1991-102».a0, «sfs-1991-102».a1, «sfs-1991-102».a2]⟩

noncomputable def «sfs-1991-106».act : Act := ⟨"sfs-1991-106", .repealed, 1991, []⟩

noncomputable def «sfs-1991-112».act : Act := ⟨"sfs-1991-112", .repealed, 1991, []⟩

noncomputable def «sfs-1991-114».act : Act := ⟨"sfs-1991-114", .repealed, 1991, []⟩

noncomputable def «sfs-1991-115».act : Act := ⟨"sfs-1991-115", .repealed, 1991, []⟩

noncomputable def «sfs-1991-119».act : Act := ⟨"sfs-1991-119", .repealed, 1991, []⟩

noncomputable def «sfs-1991-123».act : Act := ⟨"sfs-1991-123", .repealed, 1991, []⟩

noncomputable def «sfs-1991-126».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-126».act : Act := ⟨"sfs-1991-126", .inForce, 1991, [«sfs-1991-126».a0]⟩

noncomputable def «sfs-1991-127».act : Act := ⟨"sfs-1991-127", .repealed, 1991, []⟩

noncomputable def «sfs-1991-132».act : Act := ⟨"sfs-1991-132", .repealed, 1991, []⟩

noncomputable def «sfs-1991-133».act : Act := ⟨"sfs-1991-133", .repealed, 1991, []⟩

noncomputable def «sfs-1991-135».act : Act := ⟨"sfs-1991-135", .repealed, 1991, []⟩

noncomputable def «sfs-1991-139».act : Act := ⟨"sfs-1991-139", .repealed, 1991, []⟩

noncomputable def «sfs-1991-149».act : Act := ⟨"sfs-1991-149", .neverInForce, 1991, []⟩

noncomputable def «sfs-1991-150».act : Act := ⟨"sfs-1991-150", .neverInForce, 1991, []⟩

noncomputable def «sfs-1991-151».act : Act := ⟨"sfs-1991-151", .neverInForce, 1991, []⟩

noncomputable def «sfs-1991-152».act : Act := ⟨"sfs-1991-152", .neverInForce, 1991, []⟩

noncomputable def «sfs-1991-156».act : Act := ⟨"sfs-1991-156", .repealed, 1991, []⟩

noncomputable def «sfs-1991-162».act : Act := ⟨"sfs-1991-162", .repealed, 1991, []⟩

noncomputable def «sfs-1991-166».act : Act := ⟨"sfs-1991-166", .repealed, 1991, []⟩

noncomputable def «sfs-1991-171».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-171».act : Act := ⟨"sfs-1991-171", .inForce, 1991, [«sfs-1991-171».a0]⟩

noncomputable def «sfs-1991-186».act : Act := ⟨"sfs-1991-186", .repealed, 1991, []⟩

noncomputable def «sfs-1991-189».act : Act := ⟨"sfs-1991-189", .repealed, 1991, []⟩

noncomputable def «sfs-1991-194».act : Act := ⟨"sfs-1991-194", .repealed, 1991, []⟩

noncomputable def «sfs-1991-195».act : Act := ⟨"sfs-1991-195", .repealed, 1991, []⟩

noncomputable def «sfs-1991-196».act : Act := ⟨"sfs-1991-196", .repealed, 1991, []⟩

noncomputable def «sfs-1991-228».act : Act := ⟨"sfs-1991-228", .repealed, 1991, []⟩

noncomputable def «sfs-1991-329».act : Act := ⟨"sfs-1991-329", .repealed, 1991, []⟩

noncomputable def «sfs-1991-333».act : Act := ⟨"sfs-1991-333", .repealed, 1991, []⟩

noncomputable def «sfs-1991-336».act : Act := ⟨"sfs-1991-336", .repealed, 1991, []⟩

noncomputable def «sfs-1991-338».act : Act := ⟨"sfs-1991-338", .repealed, 1991, []⟩

noncomputable def «sfs-1991-339».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-339».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-339».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-339».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-339».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-339».a5 : Art := ⟨"6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-339».a6 : Art := ⟨"7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-339».a7 : Art := ⟨"8", .repealed, []⟩
noncomputable def «sfs-1991-339».a8 : Art := ⟨"9", .repealed, []⟩
noncomputable def «sfs-1991-339».a9 : Art := ⟨"10", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-339».a10 : Art := ⟨"10a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-339».a11 : Art := ⟨"11", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-339».act : Act := ⟨"sfs-1991-339", .inForce, 1991, [«sfs-1991-339».a0, «sfs-1991-339».a1, «sfs-1991-339».a2, «sfs-1991-339».a3, «sfs-1991-339».a4, «sfs-1991-339».a5, «sfs-1991-339».a6, «sfs-1991-339».a7, «sfs-1991-339».a8, «sfs-1991-339».a9, «sfs-1991-339».a10, «sfs-1991-339».a11]⟩

noncomputable def «sfs-1991-341».act : Act := ⟨"sfs-1991-341", .repealed, 1991, []⟩

noncomputable def «sfs-1991-343».act : Act := ⟨"sfs-1991-343", .repealed, 1991, []⟩

noncomputable def «sfs-1991-351».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-351».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-351».a2 : Art := ⟨"3", .repealed, []⟩
noncomputable def «sfs-1991-351».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-351».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-351».a5 : Art := ⟨"6", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-351».a6 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-351».a7 : Art := ⟨"8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-351».a8 : Art := ⟨"9", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-351».a9 : Art := ⟨"10", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-351».a10 : Art := ⟨"11", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-351».a11 : Art := ⟨"12", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-351».a12 : Art := ⟨"13", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-351».a13 : Art := ⟨"14", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-351».a14 : Art := ⟨"15", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-351».a15 : Art := ⟨"16", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-351».a16 : Art := ⟨"17", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-351».a17 : Art := ⟨"18", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-351».a18 : Art := ⟨"19", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-351».a19 : Art := ⟨"20", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-351».a20 : Art := ⟨"21", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-351».a21 : Art := ⟨"22", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-351».a22 : Art := ⟨"23", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-351».a23 : Art := ⟨"24", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce)]⟩
noncomputable def «sfs-1991-351».a24 : Art := ⟨"25", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-351».a25 : Art := ⟨"26", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-351».a26 : Art := ⟨"27", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-351».a27 : Art := ⟨"28", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-351».a28 : Art := ⟨"29", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-351».a29 : Art := ⟨"30", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-351».a30 : Art := ⟨"31", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-351».a31 : Art := ⟨"32", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-351».a32 : Art := ⟨"33", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-351».a33 : Art := ⟨"34", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-351».a34 : Art := ⟨"35", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-351».a35 : Art := ⟨"36", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-351».act : Act := ⟨"sfs-1991-351", .inForce, 1991, [«sfs-1991-351».a0, «sfs-1991-351».a1, «sfs-1991-351».a2, «sfs-1991-351».a3, «sfs-1991-351».a4, «sfs-1991-351».a5, «sfs-1991-351».a6, «sfs-1991-351».a7, «sfs-1991-351».a8, «sfs-1991-351».a9, «sfs-1991-351».a10, «sfs-1991-351».a11, «sfs-1991-351».a12, «sfs-1991-351».a13, «sfs-1991-351».a14, «sfs-1991-351».a15, «sfs-1991-351».a16, «sfs-1991-351».a17, «sfs-1991-351».a18, «sfs-1991-351».a19, «sfs-1991-351».a20, «sfs-1991-351».a21, «sfs-1991-351».a22, «sfs-1991-351».a23, «sfs-1991-351».a24, «sfs-1991-351».a25, «sfs-1991-351».a26, «sfs-1991-351».a27, «sfs-1991-351».a28, «sfs-1991-351».a29, «sfs-1991-351».a30, «sfs-1991-351».a31, «sfs-1991-351».a32, «sfs-1991-351».a33, «sfs-1991-351».a34, «sfs-1991-351».a35]⟩

noncomputable def «sfs-1991-354».act : Act := ⟨"sfs-1991-354", .repealed, 1991, []⟩

noncomputable def «sfs-1991-359».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-359».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-359».a2 : Art := ⟨"2a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-359».a3 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-359».a4 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-359».a5 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-359».a6 : Art := ⟨"6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-359».a7 : Art := ⟨"7", .repealed, []⟩
noncomputable def «sfs-1991-359».a8 : Art := ⟨"8", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-6/p-1", .inForce), ("st-6/p-2", .inForce), ("st-7", .inForce), ("st-8", .inForce), ("st-9", .inForce), ("st-10", .inForce)]⟩
noncomputable def «sfs-1991-359».act : Act := ⟨"sfs-1991-359", .inForce, 1991, [«sfs-1991-359».a0, «sfs-1991-359».a1, «sfs-1991-359».a2, «sfs-1991-359».a3, «sfs-1991-359».a4, «sfs-1991-359».a5, «sfs-1991-359».a6, «sfs-1991-359».a7, «sfs-1991-359».a8]⟩

noncomputable def «sfs-1991-360».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-360».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-360».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-360».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-360».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-360».a5 : Art := ⟨"6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-360».a6 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-360».a7 : Art := ⟨"8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-360».a8 : Art := ⟨"9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-360».a9 : Art := ⟨"10", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-360».act : Act := ⟨"sfs-1991-360", .inForce, 1991, [«sfs-1991-360».a0, «sfs-1991-360».a1, «sfs-1991-360».a2, «sfs-1991-360».a3, «sfs-1991-360».a4, «sfs-1991-360».a5, «sfs-1991-360».a6, «sfs-1991-360».a7, «sfs-1991-360».a8, «sfs-1991-360».a9]⟩

noncomputable def «sfs-1991-370».act : Act := ⟨"sfs-1991-370", .repealed, 1991, []⟩

noncomputable def «sfs-1991-375».act : Act := ⟨"sfs-1991-375", .repealed, 1991, []⟩

noncomputable def «sfs-1991-418».act : Act := ⟨"sfs-1991-418", .repealed, 1991, []⟩

noncomputable def «sfs-1991-419».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce), ("st-1/p-8", .inForce), ("st-1/p-9", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-419».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-419».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-419».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-419».act : Act := ⟨"sfs-1991-419", .inForce, 1991, [«sfs-1991-419».a0, «sfs-1991-419».a1, «sfs-1991-419».a2, «sfs-1991-419».a3]⟩

noncomputable def «sfs-1991-425».act : Act := ⟨"sfs-1991-425", .repealed, 1991, []⟩

noncomputable def «sfs-1991-433».act : Act := ⟨"sfs-1991-433", .repealed, 1991, []⟩

noncomputable def «sfs-1991-435».act : Act := ⟨"sfs-1991-435", .repealed, 1991, []⟩

noncomputable def «sfs-1991-446».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-446».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce)]⟩
noncomputable def «sfs-1991-446».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-446».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-446».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-446».a5 : Art := ⟨"6", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-446».a6 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-446».a7 : Art := ⟨"7a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-446».a8 : Art := ⟨"7b", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-446».a9 : Art := ⟨"7c", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-446».a10 : Art := ⟨"7d", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-446».a11 : Art := ⟨"8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-446».a12 : Art := ⟨"9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-446».a13 : Art := ⟨"10", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce)]⟩
noncomputable def «sfs-1991-446».a14 : Art := ⟨"11", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce)]⟩
noncomputable def «sfs-1991-446».a15 : Art := ⟨"12", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-446».a16 : Art := ⟨"13", .repealed, []⟩
noncomputable def «sfs-1991-446».a17 : Art := ⟨"14", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-446».a18 : Art := ⟨"15", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-446».a19 : Art := ⟨"16", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-446».a20 : Art := ⟨"16a", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-446».a21 : Art := ⟨"17", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-3/p-1", .inForce), ("st-3/p-2", .inForce)]⟩
noncomputable def «sfs-1991-446».a22 : Art := ⟨"18", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-446».a23 : Art := ⟨"19", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-446».a24 : Art := ⟨"19a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-446».a25 : Art := ⟨"20", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-446».a26 : Art := ⟨"21", .repealed, []⟩
noncomputable def «sfs-1991-446».act : Act := ⟨"sfs-1991-446", .inForce, 1991, [«sfs-1991-446».a0, «sfs-1991-446».a1, «sfs-1991-446».a2, «sfs-1991-446».a3, «sfs-1991-446».a4, «sfs-1991-446».a5, «sfs-1991-446».a6, «sfs-1991-446».a7, «sfs-1991-446».a8, «sfs-1991-446».a9, «sfs-1991-446».a10, «sfs-1991-446».a11, «sfs-1991-446».a12, «sfs-1991-446».a13, «sfs-1991-446».a14, «sfs-1991-446».a15, «sfs-1991-446».a16, «sfs-1991-446».a17, «sfs-1991-446».a18, «sfs-1991-446».a19, «sfs-1991-446».a20, «sfs-1991-446».a21, «sfs-1991-446».a22, «sfs-1991-446».a23, «sfs-1991-446».a24, «sfs-1991-446».a25, «sfs-1991-446».a26]⟩

noncomputable def «sfs-1991-447».act : Act := ⟨"sfs-1991-447", .repealed, 1991, []⟩

noncomputable def «sfs-1991-448».act : Act := ⟨"sfs-1991-448", .repealed, 1991, []⟩

noncomputable def «sfs-1991-453».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce)]⟩
noncomputable def «sfs-1991-453».act : Act := ⟨"sfs-1991-453", .inForce, 1991, [«sfs-1991-453».a0]⟩

noncomputable def «sfs-1991-481».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-481».a1 : Art := ⟨"1a", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce), ("st-1/p-8", .inForce), ("st-1/p-9", .inForce), ("st-1/p-10", .inForce), ("st-1/p-11", .inForce), ("st-1/p-12", .inForce), ("st-1/p-13", .inForce), ("st-1/p-14", .inForce), ("st-1/p-15", .inForce), ("st-1/p-16", .inForce), ("st-1/p-17", .inForce)]⟩
noncomputable def «sfs-1991-481».a2 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a3 : Art := ⟨"2a", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-481».a4 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-481».a5 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a6 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-481».a7 : Art := ⟨"5a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-481».a8 : Art := ⟨"6", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-481».a9 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a10 : Art := ⟨"7a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-481».a11 : Art := ⟨"8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-481».a12 : Art := ⟨"9", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-481».a13 : Art := ⟨"10", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-481».a14 : Art := ⟨"10a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a15 : Art := ⟨"11", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a16 : Art := ⟨"12", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-481».a17 : Art := ⟨"13", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-481».a18 : Art := ⟨"13a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-481».a19 : Art := ⟨"14", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a20 : Art := ⟨"15", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-481».a21 : Art := ⟨"16", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a22 : Art := ⟨"17", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-3/p-1", .inForce), ("st-3/p-2", .inForce), ("st-3/p-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a23 : Art := ⟨"17a", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-481».a24 : Art := ⟨"17b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-481».a25 : Art := ⟨"18", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-481».a26 : Art := ⟨"18a", .repealed, []⟩
noncomputable def «sfs-1991-481».a27 : Art := ⟨"18b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-481».a28 : Art := ⟨"18c", .repealed, []⟩
noncomputable def «sfs-1991-481».a29 : Art := ⟨"18d", .repealed, []⟩
noncomputable def «sfs-1991-481».a30 : Art := ⟨"18e", .repealed, []⟩
noncomputable def «sfs-1991-481».a31 : Art := ⟨"18f", .repealed, []⟩
noncomputable def «sfs-1991-481».a32 : Art := ⟨"19", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-481».a33 : Art := ⟨"20", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-481».a34 : Art := ⟨"21", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-481».a35 : Art := ⟨"22", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-481».a36 : Art := ⟨"23", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-481».a37 : Art := ⟨"24", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-481».a38 : Art := ⟨"25", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-481».a39 : Art := ⟨"26", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a40 : Art := ⟨"26a", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-481».a41 : Art := ⟨"26b", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a42 : Art := ⟨"26c", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-481».a43 : Art := ⟨"27", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-481».a44 : Art := ⟨"27a", .repealed, []⟩
noncomputable def «sfs-1991-481».a45 : Art := ⟨"28", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-2/p-4", .inForce)]⟩
noncomputable def «sfs-1991-481».a46 : Art := ⟨"29", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce)]⟩
noncomputable def «sfs-1991-481».a47 : Art := ⟨"30", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-3/p-1", .inForce), ("st-3/p-2", .inForce), ("st-3/p-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a48 : Art := ⟨"30a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-481».a49 : Art := ⟨"31", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-481».a50 : Art := ⟨"32", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-481».a51 : Art := ⟨"32a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a52 : Art := ⟨"32b", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-481».a53 : Art := ⟨"32c", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a54 : Art := ⟨"33", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-481».a55 : Art := ⟨"34", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-481».a56 : Art := ⟨"35", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-481».a57 : Art := ⟨"36", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-481».a58 : Art := ⟨"37", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a59 : Art := ⟨"38", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a60 : Art := ⟨"39", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a61 : Art := ⟨"40", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a62 : Art := ⟨"41", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-481».a63 : Art := ⟨"42", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-481».a64 : Art := ⟨"43", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-481».act : Act := ⟨"sfs-1991-481", .inForce, 1991, [«sfs-1991-481».a0, «sfs-1991-481».a1, «sfs-1991-481».a2, «sfs-1991-481».a3, «sfs-1991-481».a4, «sfs-1991-481».a5, «sfs-1991-481».a6, «sfs-1991-481».a7, «sfs-1991-481».a8, «sfs-1991-481».a9, «sfs-1991-481».a10, «sfs-1991-481».a11, «sfs-1991-481».a12, «sfs-1991-481».a13, «sfs-1991-481».a14, «sfs-1991-481».a15, «sfs-1991-481».a16, «sfs-1991-481».a17, «sfs-1991-481».a18, «sfs-1991-481».a19, «sfs-1991-481».a20, «sfs-1991-481».a21, «sfs-1991-481».a22, «sfs-1991-481».a23, «sfs-1991-481».a24, «sfs-1991-481».a25, «sfs-1991-481».a26, «sfs-1991-481».a27, «sfs-1991-481».a28, «sfs-1991-481».a29, «sfs-1991-481».a30, «sfs-1991-481».a31, «sfs-1991-481».a32, «sfs-1991-481».a33, «sfs-1991-481».a34, «sfs-1991-481».a35, «sfs-1991-481».a36, «sfs-1991-481».a37, «sfs-1991-481».a38, «sfs-1991-481».a39, «sfs-1991-481».a40, «sfs-1991-481».a41, «sfs-1991-481».a42, «sfs-1991-481».a43, «sfs-1991-481».a44, «sfs-1991-481».a45, «sfs-1991-481».a46, «sfs-1991-481».a47, «sfs-1991-481».a48, «sfs-1991-481».a49, «sfs-1991-481».a50, «sfs-1991-481».a51, «sfs-1991-481».a52, «sfs-1991-481».a53, «sfs-1991-481».a54, «sfs-1991-481».a55, «sfs-1991-481».a56, «sfs-1991-481».a57, «sfs-1991-481».a58, «sfs-1991-481».a59, «sfs-1991-481».a60, «sfs-1991-481».a61, «sfs-1991-481».a62, «sfs-1991-481».a63, «sfs-1991-481».a64]⟩

noncomputable def «sfs-1991-482».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-482».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-482».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-482».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-482».a4 : Art := ⟨"5", .repealed, []⟩
noncomputable def «sfs-1991-482».a5 : Art := ⟨"6", .repealed, []⟩
noncomputable def «sfs-1991-482».a6 : Art := ⟨"7", .repealed, []⟩
noncomputable def «sfs-1991-482».a7 : Art := ⟨"8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-482».a8 : Art := ⟨"9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-482».a9 : Art := ⟨"10", .repealed, []⟩
noncomputable def «sfs-1991-482».act : Act := ⟨"sfs-1991-482", .inForce, 1991, [«sfs-1991-482».a0, «sfs-1991-482».a1, «sfs-1991-482».a2, «sfs-1991-482».a3, «sfs-1991-482».a4, «sfs-1991-482».a5, «sfs-1991-482».a6, «sfs-1991-482».a7, «sfs-1991-482».a8, «sfs-1991-482».a9]⟩

noncomputable def «sfs-1991-483».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-483».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-483».a2 : Art := ⟨"3", .repealed, []⟩
noncomputable def «sfs-1991-483».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-483».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-483».a5 : Art := ⟨"6", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-483».a6 : Art := ⟨"7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-483».a7 : Art := ⟨"8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-483».a8 : Art := ⟨"9", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-483».a9 : Art := ⟨"10", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-483».act : Act := ⟨"sfs-1991-483", .inForce, 1991, [«sfs-1991-483».a0, «sfs-1991-483».a1, «sfs-1991-483».a2, «sfs-1991-483».a3, «sfs-1991-483».a4, «sfs-1991-483».a5, «sfs-1991-483».a6, «sfs-1991-483».a7, «sfs-1991-483».a8, «sfs-1991-483».a9]⟩

noncomputable def «sfs-1991-572».act : Act := ⟨"sfs-1991-572", .repealed, 1991, []⟩

noncomputable def «sfs-1991-580».act : Act := ⟨"sfs-1991-580", .repealed, 1991, []⟩

noncomputable def «sfs-1991-586».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-586».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-586».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-586».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-586».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-6a", .inForce), ("st-1/p-7", .inForce), ("st-1/p-8", .inForce), ("st-1/p-9", .inForce), ("st-1/p-10", .inForce), ("st-1/p-11", .inForce), ("st-1/p-12", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce)]⟩
noncomputable def «sfs-1991-586».a5 : Art := ⟨"6", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce)]⟩
noncomputable def «sfs-1991-586».a6 : Art := ⟨"6a", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce)]⟩
noncomputable def «sfs-1991-586».a7 : Art := ⟨"6b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-586».a8 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-586».a9 : Art := ⟨"8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-586».a10 : Art := ⟨"9", .repealed, []⟩
noncomputable def «sfs-1991-586».a11 : Art := ⟨"9a", .repealed, []⟩
noncomputable def «sfs-1991-586».a12 : Art := ⟨"9b", .repealed, []⟩
noncomputable def «sfs-1991-586».a13 : Art := ⟨"9c", .repealed, []⟩
noncomputable def «sfs-1991-586».a14 : Art := ⟨"10", .repealed, []⟩
noncomputable def «sfs-1991-586».a15 : Art := ⟨"11", .repealed, []⟩
noncomputable def «sfs-1991-586».a16 : Art := ⟨"12", .repealed, []⟩
noncomputable def «sfs-1991-586».a17 : Art := ⟨"12a", .repealed, []⟩
noncomputable def «sfs-1991-586».a18 : Art := ⟨"13", .repealed, []⟩
noncomputable def «sfs-1991-586».a19 : Art := ⟨"14", .repealed, []⟩
noncomputable def «sfs-1991-586».a20 : Art := ⟨"15", .repealed, []⟩
noncomputable def «sfs-1991-586».a21 : Art := ⟨"16", .repealed, []⟩
noncomputable def «sfs-1991-586».a22 : Art := ⟨"17", .repealed, []⟩
noncomputable def «sfs-1991-586».a23 : Art := ⟨"18", .repealed, []⟩
noncomputable def «sfs-1991-586».a24 : Art := ⟨"19", .repealed, []⟩
noncomputable def «sfs-1991-586».a25 : Art := ⟨"20", .repealed, []⟩
noncomputable def «sfs-1991-586».a26 : Art := ⟨"21", .repealed, []⟩
noncomputable def «sfs-1991-586».a27 : Art := ⟨"22", .repealed, []⟩
noncomputable def «sfs-1991-586».act : Act := ⟨"sfs-1991-586", .inForce, 1991, [«sfs-1991-586».a0, «sfs-1991-586».a1, «sfs-1991-586».a2, «sfs-1991-586».a3, «sfs-1991-586».a4, «sfs-1991-586».a5, «sfs-1991-586».a6, «sfs-1991-586».a7, «sfs-1991-586».a8, «sfs-1991-586».a9, «sfs-1991-586».a10, «sfs-1991-586».a11, «sfs-1991-586».a12, «sfs-1991-586».a13, «sfs-1991-586».a14, «sfs-1991-586».a15, «sfs-1991-586».a16, «sfs-1991-586».a17, «sfs-1991-586».a18, «sfs-1991-586».a19, «sfs-1991-586».a20, «sfs-1991-586».a21, «sfs-1991-586».a22, «sfs-1991-586».a23, «sfs-1991-586».a24, «sfs-1991-586».a25, «sfs-1991-586».a26, «sfs-1991-586».a27]⟩

noncomputable def «sfs-1991-591».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-591».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-591».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce), ("st-9", .inForce), ("st-10", .inForce)]⟩
noncomputable def «sfs-1991-591».a3 : Art := ⟨"3a", .repealed, []⟩
noncomputable def «sfs-1991-591».a4 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-591».a5 : Art := ⟨"5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-591».a6 : Art := ⟨"5a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-591».a7 : Art := ⟨"6", .repealed, []⟩
noncomputable def «sfs-1991-591».a8 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-591».a9 : Art := ⟨"8", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-591».a10 : Art := ⟨"9", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-591».a11 : Art := ⟨"10", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-591».a12 : Art := ⟨"11", .repealed, []⟩
noncomputable def «sfs-1991-591».a13 : Art := ⟨"12", .repealed, []⟩
noncomputable def «sfs-1991-591».a14 : Art := ⟨"13", .repealed, []⟩
noncomputable def «sfs-1991-591».a15 : Art := ⟨"14", .repealed, []⟩
noncomputable def «sfs-1991-591».a16 : Art := ⟨"15", .repealed, []⟩
noncomputable def «sfs-1991-591».a17 : Art := ⟨"16", .repealed, []⟩
noncomputable def «sfs-1991-591».a18 : Art := ⟨"17", .repealed, []⟩
noncomputable def «sfs-1991-591».a19 : Art := ⟨"17a", .repealed, []⟩
noncomputable def «sfs-1991-591».a20 : Art := ⟨"18", .repealed, []⟩
noncomputable def «sfs-1991-591».a21 : Art := ⟨"19", .repealed, []⟩
noncomputable def «sfs-1991-591».a22 : Art := ⟨"20", .repealed, []⟩
noncomputable def «sfs-1991-591».a23 : Art := ⟨"21", .repealed, []⟩
noncomputable def «sfs-1991-591».a24 : Art := ⟨"22", .repealed, []⟩
noncomputable def «sfs-1991-591».a25 : Art := ⟨"23", .repealed, []⟩
noncomputable def «sfs-1991-591».a26 : Art := ⟨"24", .repealed, []⟩
noncomputable def «sfs-1991-591».act : Act := ⟨"sfs-1991-591", .inForce, 1991, [«sfs-1991-591».a0, «sfs-1991-591».a1, «sfs-1991-591».a2, «sfs-1991-591».a3, «sfs-1991-591».a4, «sfs-1991-591».a5, «sfs-1991-591».a6, «sfs-1991-591».a7, «sfs-1991-591».a8, «sfs-1991-591».a9, «sfs-1991-591».a10, «sfs-1991-591».a11, «sfs-1991-591».a12, «sfs-1991-591».a13, «sfs-1991-591».a14, «sfs-1991-591».a15, «sfs-1991-591».a16, «sfs-1991-591».a17, «sfs-1991-591».a18, «sfs-1991-591».a19, «sfs-1991-591».a20, «sfs-1991-591».a21, «sfs-1991-591».a22, «sfs-1991-591».a23, «sfs-1991-591».a24, «sfs-1991-591».a25, «sfs-1991-591».a26]⟩

noncomputable def «sfs-1991-601».act : Act := ⟨"sfs-1991-601", .repealed, 1991, []⟩

noncomputable def «sfs-1991-606».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-606».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-606».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-606».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-606».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-606».act : Act := ⟨"sfs-1991-606", .inForce, 1991, [«sfs-1991-606».a0, «sfs-1991-606».a1, «sfs-1991-606».a2, «sfs-1991-606».a3, «sfs-1991-606».a4]⟩

noncomputable def «sfs-1991-613».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-613».act : Act := ⟨"sfs-1991-613", .inForce, 1991, [«sfs-1991-613».a0]⟩

noncomputable def «sfs-1991-614».a0 : Art := ⟨"1:1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a1 : Art := ⟨"1:2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a2 : Art := ⟨"1:3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a3 : Art := ⟨"1:4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a4 : Art := ⟨"1:5", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a5 : Art := ⟨"1:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a6 : Art := ⟨"1:7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a7 : Art := ⟨"1:8", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a8 : Art := ⟨"1:9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a9 : Art := ⟨"1:10", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a10 : Art := ⟨"2:1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a11 : Art := ⟨"2:2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a12 : Art := ⟨"2:3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a13 : Art := ⟨"2:4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a14 : Art := ⟨"2:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a15 : Art := ⟨"2:6", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a16 : Art := ⟨"2:7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a17 : Art := ⟨"2:8", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a18 : Art := ⟨"2:9", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a19 : Art := ⟨"2:10", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a20 : Art := ⟨"2:11", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a21 : Art := ⟨"2:12", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a22 : Art := ⟨"2:13", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a23 : Art := ⟨"2:14", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a24 : Art := ⟨"3:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a25 : Art := ⟨"3:1a", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a26 : Art := ⟨"3:2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a27 : Art := ⟨"3:3", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a28 : Art := ⟨"3:3a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a29 : Art := ⟨"3:3b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a30 : Art := ⟨"3:4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a31 : Art := ⟨"3:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a32 : Art := ⟨"4:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a33 : Art := ⟨"4:2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a34 : Art := ⟨"4:3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a35 : Art := ⟨"4:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a36 : Art := ⟨"4:5", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a37 : Art := ⟨"4:6", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-614».a38 : Art := ⟨"4:7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a39 : Art := ⟨"4:8", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-614».a40 : Art := ⟨"4:9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a41 : Art := ⟨"4:10", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a42 : Art := ⟨"4:11", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a43 : Art := ⟨"5:1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a44 : Art := ⟨"5:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a45 : Art := ⟨"5:3", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce), ("st-1/p-8", .inForce), ("st-1/p-9", .inForce), ("st-1/p-10", .inForce), ("st-1/p-11", .inForce)]⟩
noncomputable def «sfs-1991-614».a46 : Art := ⟨"5:4", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce)]⟩
noncomputable def «sfs-1991-614».a47 : Art := ⟨"5:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a48 : Art := ⟨"5:6", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a49 : Art := ⟨"5:7", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a50 : Art := ⟨"5:8", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a51 : Art := ⟨"5:9", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a52 : Art := ⟨"5:10", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a53 : Art := ⟨"5:11", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a54 : Art := ⟨"5:12", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a55 : Art := ⟨"5:13", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a56 : Art := ⟨"5:14", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a57 : Art := ⟨"5:15", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a58 : Art := ⟨"6:1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a59 : Art := ⟨"6:1a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a60 : Art := ⟨"6:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a61 : Art := ⟨"6:3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a62 : Art := ⟨"6:4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a63 : Art := ⟨"6:5", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a64 : Art := ⟨"6:6", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a65 : Art := ⟨"6:7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a66 : Art := ⟨"6:8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a67 : Art := ⟨"6:9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a68 : Art := ⟨"6:10", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a69 : Art := ⟨"6:11", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a70 : Art := ⟨"7:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a71 : Art := ⟨"7:2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-614».a72 : Art := ⟨"7:3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a73 : Art := ⟨"7:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a74 : Art := ⟨"7:5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a75 : Art := ⟨"7:6", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a76 : Art := ⟨"7:7", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a77 : Art := ⟨"7:8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a78 : Art := ⟨"7:9", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-3/p-1", .inForce), ("st-3/p-2", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce)]⟩
noncomputable def «sfs-1991-614».a79 : Art := ⟨"7:9a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-614».a80 : Art := ⟨"7:10", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a81 : Art := ⟨"7:10a", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a82 : Art := ⟨"7:10b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a83 : Art := ⟨"7:11", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a84 : Art := ⟨"7:12", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-3/p-1", .inForce), ("st-3/p-2", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce)]⟩
noncomputable def «sfs-1991-614».a85 : Art := ⟨"7:12a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a86 : Art := ⟨"7:13", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a87 : Art := ⟨"7:14", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce)]⟩
noncomputable def «sfs-1991-614».a88 : Art := ⟨"7:15", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a89 : Art := ⟨"7:16", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a90 : Art := ⟨"7:16a", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a91 : Art := ⟨"7:17", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a92 : Art := ⟨"7:18", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-1a", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce), ("st-1/p-8", .inForce), ("st-1/p-9", .inForce)]⟩
noncomputable def «sfs-1991-614».a93 : Art := ⟨"7:19", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a94 : Art := ⟨"7:20", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-614».a95 : Art := ⟨"7:21", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a96 : Art := ⟨"7:22", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a97 : Art := ⟨"7:23", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-614».a98 : Art := ⟨"7:24", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a99 : Art := ⟨"7:25", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a100 : Art := ⟨"7:26", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a101 : Art := ⟨"7:27", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a102 : Art := ⟨"7:28", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a103 : Art := ⟨"7:29", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a104 : Art := ⟨"7:30", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a105 : Art := ⟨"7:31", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a106 : Art := ⟨"7:32", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a107 : Art := ⟨"7:33", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a108 : Art := ⟨"8:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a109 : Art := ⟨"8:2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a110 : Art := ⟨"8:3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a111 : Art := ⟨"8:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a112 : Art := ⟨"8:5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a113 : Art := ⟨"8:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a114 : Art := ⟨"8:7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a115 : Art := ⟨"8:8", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a116 : Art := ⟨"9:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a117 : Art := ⟨"9:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a118 : Art := ⟨"9:3", .repealed, []⟩
noncomputable def «sfs-1991-614».a119 : Art := ⟨"9:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a120 : Art := ⟨"9:5", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce), ("st-1/p-8", .inForce), ("st-1/p-9", .inForce), ("st-1/p-10", .inForce), ("st-1/p-11", .inForce), ("st-1/p-12", .inForce), ("st-1/p-13", .inForce)]⟩
noncomputable def «sfs-1991-614».a121 : Art := ⟨"9:6", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-614».a122 : Art := ⟨"9:7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a123 : Art := ⟨"9:8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a124 : Art := ⟨"9:9", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a125 : Art := ⟨"9:9a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a126 : Art := ⟨"9:9b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a127 : Art := ⟨"9:10", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-614».a128 : Art := ⟨"9:11", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a129 : Art := ⟨"9:12", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce)]⟩
noncomputable def «sfs-1991-614».a130 : Art := ⟨"9:13", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a131 : Art := ⟨"9:14", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce)]⟩
noncomputable def «sfs-1991-614».a132 : Art := ⟨"9:15", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a133 : Art := ⟨"9:16", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-1a", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a134 : Art := ⟨"9:17", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a135 : Art := ⟨"9:18", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a136 : Art := ⟨"9:18a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a137 : Art := ⟨"9:19", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a138 : Art := ⟨"9:19a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a139 : Art := ⟨"9:20", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a140 : Art := ⟨"9:21", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a141 : Art := ⟨"9:22", .repealed, []⟩
noncomputable def «sfs-1991-614».a142 : Art := ⟨"9:23", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a143 : Art := ⟨"9:24", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a144 : Art := ⟨"9:25", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a145 : Art := ⟨"9:26", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a146 : Art := ⟨"9:27", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a147 : Art := ⟨"9:28", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a148 : Art := ⟨"9:29", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a149 : Art := ⟨"9:29a", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a150 : Art := ⟨"9:30", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a151 : Art := ⟨"9:31", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a152 : Art := ⟨"10:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a153 : Art := ⟨"10:1a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a154 : Art := ⟨"10:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a155 : Art := ⟨"10:3", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce)]⟩
noncomputable def «sfs-1991-614».a156 : Art := ⟨"11:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a157 : Art := ⟨"11:2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a158 : Art := ⟨"11:3", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-614».a159 : Art := ⟨"11:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-614».a160 : Art := ⟨"11:5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».a161 : Art := ⟨"11:6", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-614».act : Act := ⟨"sfs-1991-614", .inForce, 1991, [«sfs-1991-614».a0, «sfs-1991-614».a1, «sfs-1991-614».a2, «sfs-1991-614».a3, «sfs-1991-614».a4, «sfs-1991-614».a5, «sfs-1991-614».a6, «sfs-1991-614».a7, «sfs-1991-614».a8, «sfs-1991-614».a9, «sfs-1991-614».a10, «sfs-1991-614».a11, «sfs-1991-614».a12, «sfs-1991-614».a13, «sfs-1991-614».a14, «sfs-1991-614».a15, «sfs-1991-614».a16, «sfs-1991-614».a17, «sfs-1991-614».a18, «sfs-1991-614».a19, «sfs-1991-614».a20, «sfs-1991-614».a21, «sfs-1991-614».a22, «sfs-1991-614».a23, «sfs-1991-614».a24, «sfs-1991-614».a25, «sfs-1991-614».a26, «sfs-1991-614».a27, «sfs-1991-614».a28, «sfs-1991-614».a29, «sfs-1991-614».a30, «sfs-1991-614».a31, «sfs-1991-614».a32, «sfs-1991-614».a33, «sfs-1991-614».a34, «sfs-1991-614».a35, «sfs-1991-614».a36, «sfs-1991-614».a37, «sfs-1991-614».a38, «sfs-1991-614».a39, «sfs-1991-614».a40, «sfs-1991-614».a41, «sfs-1991-614».a42, «sfs-1991-614».a43, «sfs-1991-614».a44, «sfs-1991-614».a45, «sfs-1991-614».a46, «sfs-1991-614».a47, «sfs-1991-614».a48, «sfs-1991-614».a49, «sfs-1991-614».a50, «sfs-1991-614».a51, «sfs-1991-614».a52, «sfs-1991-614».a53, «sfs-1991-614».a54, «sfs-1991-614».a55, «sfs-1991-614».a56, «sfs-1991-614».a57, «sfs-1991-614».a58, «sfs-1991-614».a59, «sfs-1991-614».a60, «sfs-1991-614».a61, «sfs-1991-614».a62, «sfs-1991-614».a63, «sfs-1991-614».a64, «sfs-1991-614».a65, «sfs-1991-614».a66, «sfs-1991-614».a67, «sfs-1991-614».a68, «sfs-1991-614».a69, «sfs-1991-614».a70, «sfs-1991-614».a71, «sfs-1991-614».a72, «sfs-1991-614».a73, «sfs-1991-614».a74, «sfs-1991-614».a75, «sfs-1991-614».a76, «sfs-1991-614».a77, «sfs-1991-614».a78, «sfs-1991-614».a79, «sfs-1991-614».a80, «sfs-1991-614».a81, «sfs-1991-614».a82, «sfs-1991-614».a83, «sfs-1991-614».a84, «sfs-1991-614».a85, «sfs-1991-614».a86, «sfs-1991-614».a87, «sfs-1991-614».a88, «sfs-1991-614».a89, «sfs-1991-614».a90, «sfs-1991-614».a91, «sfs-1991-614».a92, «sfs-1991-614».a93, «sfs-1991-614».a94, «sfs-1991-614».a95, «sfs-1991-614».a96, «sfs-1991-614».a97, «sfs-1991-614».a98, «sfs-1991-614».a99, «sfs-1991-614».a100, «sfs-1991-614».a101, «sfs-1991-614».a102, «sfs-1991-614».a103, «sfs-1991-614».a104, «sfs-1991-614».a105, «sfs-1991-614».a106, «sfs-1991-614».a107, «sfs-1991-614».a108, «sfs-1991-614».a109, «sfs-1991-614».a110, «sfs-1991-614».a111, «sfs-1991-614».a112, «sfs-1991-614».a113, «sfs-1991-614».a114, «sfs-1991-614».a115, «sfs-1991-614».a116, «sfs-1991-614».a117, «sfs-1991-614».a118, «sfs-1991-614».a119, «sfs-1991-614».a120, «sfs-1991-614».a121, «sfs-1991-614».a122, «sfs-1991-614».a123, «sfs-1991-614».a124, «sfs-1991-614».a125, «sfs-1991-614».a126, «sfs-1991-614».a127, «sfs-1991-614».a128, «sfs-1991-614».a129, «sfs-1991-614».a130, «sfs-1991-614».a131, «sfs-1991-614».a132, «sfs-1991-614».a133, «sfs-1991-614».a134, «sfs-1991-614».a135, «sfs-1991-614».a136, «sfs-1991-614».a137, «sfs-1991-614».a138, «sfs-1991-614».a139, «sfs-1991-614».a140, «sfs-1991-614».a141, «sfs-1991-614».a142, «sfs-1991-614».a143, «sfs-1991-614».a144, «sfs-1991-614».a145, «sfs-1991-614».a146, «sfs-1991-614».a147, «sfs-1991-614».a148, «sfs-1991-614».a149, «sfs-1991-614».a150, «sfs-1991-614».a151, «sfs-1991-614».a152, «sfs-1991-614».a153, «sfs-1991-614».a154, «sfs-1991-614».a155, «sfs-1991-614».a156, «sfs-1991-614».a157, «sfs-1991-614».a158, «sfs-1991-614».a159, «sfs-1991-614».a160, «sfs-1991-614».a161]⟩

noncomputable def «sfs-1991-615».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-615».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-615».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-615».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-615».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-615».act : Act := ⟨"sfs-1991-615", .inForce, 1991, [«sfs-1991-615».a0, «sfs-1991-615».a1, «sfs-1991-615».a2, «sfs-1991-615».a3, «sfs-1991-615».a4]⟩

noncomputable def «sfs-1991-630».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce), ("st-1/p-8", .inForce), ("st-1/p-9", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-630».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce)]⟩
noncomputable def «sfs-1991-630».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce)]⟩
noncomputable def «sfs-1991-630».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-630».a4 : Art := ⟨"4a", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce), ("st-1/p-8", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-630».a5 : Art := ⟨"4b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-630».a6 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-630».a7 : Art := ⟨"6", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce)]⟩
noncomputable def «sfs-1991-630».a8 : Art := ⟨"7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-630».a9 : Art := ⟨"8", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-630».a10 : Art := ⟨"9", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-630».a11 : Art := ⟨"10", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-630».a12 : Art := ⟨"10a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-2/p-4", .inForce), ("st-2/p-5", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-630».a13 : Art := ⟨"10b", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-630».a14 : Art := ⟨"10c", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-630».a15 : Art := ⟨"10d", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-630».a16 : Art := ⟨"10e", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-630».a17 : Art := ⟨"11", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-630».a18 : Art := ⟨"12", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-630».a19 : Art := ⟨"13", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-630».a20 : Art := ⟨"14", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-630».a21 : Art := ⟨"15", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-630».a22 : Art := ⟨"16", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-630».a23 : Art := ⟨"17", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-630».a24 : Art := ⟨"18", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-630».a25 : Art := ⟨"19", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-630».a26 : Art := ⟨"19a", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-630».a27 : Art := ⟨"20", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-630».act : Act := ⟨"sfs-1991-630", .inForce, 1991, [«sfs-1991-630».a0, «sfs-1991-630».a1, «sfs-1991-630».a2, «sfs-1991-630».a3, «sfs-1991-630».a4, «sfs-1991-630».a5, «sfs-1991-630».a6, «sfs-1991-630».a7, «sfs-1991-630».a8, «sfs-1991-630».a9, «sfs-1991-630».a10, «sfs-1991-630».a11, «sfs-1991-630».a12, «sfs-1991-630».a13, «sfs-1991-630».a14, «sfs-1991-630».a15, «sfs-1991-630».a16, «sfs-1991-630».a17, «sfs-1991-630».a18, «sfs-1991-630».a19, «sfs-1991-630».a20, «sfs-1991-630».a21, «sfs-1991-630».a22, «sfs-1991-630».a23, «sfs-1991-630».a24, «sfs-1991-630».a25, «sfs-1991-630».a26, «sfs-1991-630».a27]⟩

noncomputable def «sfs-1991-639».act : Act := ⟨"sfs-1991-639", .repealed, 1991, []⟩

noncomputable def «sfs-1991-659».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-659».act : Act := ⟨"sfs-1991-659", .inForce, 1991, [«sfs-1991-659».a0]⟩

noncomputable def «sfs-1991-673».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-673».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-673».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-673».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-673».act : Act := ⟨"sfs-1991-673", .inForce, 1991, [«sfs-1991-673».a0, «sfs-1991-673».a1, «sfs-1991-673».a2, «sfs-1991-673».a3]⟩

noncomputable def «sfs-1991-683».act : Act := ⟨"sfs-1991-683", .repealed, 1991, []⟩

noncomputable def «sfs-1991-687».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-687».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce), ("st-9", .inForce), ("st-10", .inForce), ("st-11", .inForce), ("st-12", .inForce), ("st-13", .inForce), ("st-14", .inForce), ("st-15", .inForce), ("st-16", .inForce), ("st-17", .inForce), ("st-18", .inForce)]⟩
noncomputable def «sfs-1991-687».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-687».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-687».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-687».act : Act := ⟨"sfs-1991-687", .inForce, 1991, [«sfs-1991-687».a0, «sfs-1991-687».a1, «sfs-1991-687».a2, «sfs-1991-687».a3, «sfs-1991-687».a4]⟩

noncomputable def «sfs-1991-703».act : Act := ⟨"sfs-1991-703", .repealed, 1991, []⟩

noncomputable def «sfs-1991-704».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-704».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-704».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-704».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-704».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-704».a5 : Art := ⟨"6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-704».a6 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-704».a7 : Art := ⟨"8", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-704».act : Act := ⟨"sfs-1991-704", .inForce, 1991, [«sfs-1991-704».a0, «sfs-1991-704».a1, «sfs-1991-704».a2, «sfs-1991-704».a3, «sfs-1991-704».a4, «sfs-1991-704».a5, «sfs-1991-704».a6, «sfs-1991-704».a7]⟩

noncomputable def «sfs-1991-708».act : Act := ⟨"sfs-1991-708", .repealed, 1991, []⟩

noncomputable def «sfs-1991-712».act : Act := ⟨"sfs-1991-712", .repealed, 1991, []⟩

noncomputable def «sfs-1991-713».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-713».act : Act := ⟨"sfs-1991-713", .inForce, 1991, [«sfs-1991-713».a0]⟩

noncomputable def «sfs-1991-731».act : Act := ⟨"sfs-1991-731", .repealed, 1991, []⟩

noncomputable def «sfs-1991-736».act : Act := ⟨"sfs-1991-736", .repealed, 1991, []⟩

noncomputable def «sfs-1991-738».act : Act := ⟨"sfs-1991-738", .repealed, 1991, []⟩

noncomputable def «sfs-1991-739».act : Act := ⟨"sfs-1991-739", .repealed, 1991, []⟩

noncomputable def «sfs-1991-742».act : Act := ⟨"sfs-1991-742", .repealed, 1991, []⟩

noncomputable def «sfs-1991-746».act : Act := ⟨"sfs-1991-746", .repealed, 1991, []⟩

noncomputable def «sfs-1991-749».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-749».a1 : Art := ⟨"2", .repealed, []⟩
noncomputable def «sfs-1991-749».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-749».a3 : Art := ⟨"3a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-749».a4 : Art := ⟨"3b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-749».a5 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-749».a6 : Art := ⟨"4a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-749».a7 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-749».a8 : Art := ⟨"5a", .repealed, []⟩
noncomputable def «sfs-1991-749».a9 : Art := ⟨"5b", .repealed, []⟩
noncomputable def «sfs-1991-749».a10 : Art := ⟨"5c", .repealed, []⟩
noncomputable def «sfs-1991-749».a11 : Art := ⟨"6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-749».a12 : Art := ⟨"6a", .repealed, []⟩
noncomputable def «sfs-1991-749».a13 : Art := ⟨"6b", .repealed, []⟩
noncomputable def «sfs-1991-749».a14 : Art := ⟨"7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-749».a15 : Art := ⟨"8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-749».a16 : Art := ⟨"9", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-749».a17 : Art := ⟨"10", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-749».a18 : Art := ⟨"10a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-749».a19 : Art := ⟨"10b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-749».a20 : Art := ⟨"11", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-4/p-1", .inForce), ("st-4/p-2", .inForce), ("st-4/p-3", .inForce)]⟩
noncomputable def «sfs-1991-749».a21 : Art := ⟨"12", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-749».a22 : Art := ⟨"13", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce)]⟩
noncomputable def «sfs-1991-749».a23 : Art := ⟨"14", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-749».a24 : Art := ⟨"15", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-749».act : Act := ⟨"sfs-1991-749", .inForce, 1991, [«sfs-1991-749».a0, «sfs-1991-749».a1, «sfs-1991-749».a2, «sfs-1991-749».a3, «sfs-1991-749».a4, «sfs-1991-749».a5, «sfs-1991-749».a6, «sfs-1991-749».a7, «sfs-1991-749».a8, «sfs-1991-749».a9, «sfs-1991-749».a10, «sfs-1991-749».a11, «sfs-1991-749».a12, «sfs-1991-749».a13, «sfs-1991-749».a14, «sfs-1991-749».a15, «sfs-1991-749».a16, «sfs-1991-749».a17, «sfs-1991-749».a18, «sfs-1991-749».a19, «sfs-1991-749».a20, «sfs-1991-749».a21, «sfs-1991-749».a22, «sfs-1991-749».a23, «sfs-1991-749».a24]⟩

noncomputable def «sfs-1991-750».act : Act := ⟨"sfs-1991-750", .repealed, 1991, []⟩

noncomputable def «sfs-1991-751».act : Act := ⟨"sfs-1991-751", .repealed, 1991, []⟩

noncomputable def «sfs-1991-806».act : Act := ⟨"sfs-1991-806", .repealed, 1991, []⟩

noncomputable def «sfs-1991-808».act : Act := ⟨"sfs-1991-808", .repealed, 1991, []⟩

noncomputable def «sfs-1991-813».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-4/p-1", .inForce), ("st-4/p-2", .inForce), ("st-4/p-3", .inForce), ("st-4/p-4", .inForce), ("st-4/p-5", .inForce), ("st-4/p-6", .inForce), ("st-4/p-7", .inForce), ("st-4/p-8", .inForce), ("st-4/p-9", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce)]⟩
noncomputable def «sfs-1991-813».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-813».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-2/p-4", .inForce), ("st-2/p-5", .inForce), ("st-2/p-6", .inForce), ("st-2/p-7", .inForce)]⟩
noncomputable def «sfs-1991-813».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-813».act : Act := ⟨"sfs-1991-813", .inForce, 1991, [«sfs-1991-813».a0, «sfs-1991-813».a1, «sfs-1991-813».a2, «sfs-1991-813».a3]⟩

noncomputable def «sfs-1991-827».act : Act := ⟨"sfs-1991-827", .repealed, 1991, []⟩

noncomputable def «sfs-1991-836».act : Act := ⟨"sfs-1991-836", .repealed, 1991, []⟩

noncomputable def «sfs-1991-840».act : Act := ⟨"sfs-1991-840", .repealed, 1991, []⟩

noncomputable def «sfs-1991-852».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-852».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-852».a2 : Art := ⟨"3", .repealed, []⟩
noncomputable def «sfs-1991-852».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-852».act : Act := ⟨"sfs-1991-852", .inForce, 1991, [«sfs-1991-852».a0, «sfs-1991-852».a1, «sfs-1991-852».a2, «sfs-1991-852».a3]⟩

noncomputable def «sfs-1991-876».act : Act := ⟨"sfs-1991-876", .repealed, 1991, []⟩

noncomputable def «sfs-1991-900».act : Act := ⟨"sfs-1991-900", .repealed, 1991, []⟩

noncomputable def «sfs-1991-901».act : Act := ⟨"sfs-1991-901", .repealed, 1991, []⟩

noncomputable def «sfs-1991-911».act : Act := ⟨"sfs-1991-911", .repealed, 1991, []⟩

noncomputable def «sfs-1991-914».act : Act := ⟨"sfs-1991-914", .repealed, 1991, []⟩

noncomputable def «sfs-1991-916».act : Act := ⟨"sfs-1991-916", .repealed, 1991, []⟩

noncomputable def «sfs-1991-921».act : Act := ⟨"sfs-1991-921", .repealed, 1991, []⟩

noncomputable def «sfs-1991-931».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-931».a1 : Art := ⟨"1a", .repealed, []⟩
noncomputable def «sfs-1991-931».a2 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-931».a3 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-931».a4 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce)]⟩
noncomputable def «sfs-1991-931».a5 : Art := ⟨"5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-931».a6 : Art := ⟨"6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-931».a7 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-931».a8 : Art := ⟨"8", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-931».a9 : Art := ⟨"9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-931».a10 : Art := ⟨"10", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-931».a11 : Art := ⟨"10a", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-931».a12 : Art := ⟨"10b", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-931».a13 : Art := ⟨"10c", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-931».a14 : Art := ⟨"10d", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-931».a15 : Art := ⟨"11", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-931».a16 : Art := ⟨"12", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-931».a17 : Art := ⟨"13", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-931».a18 : Art := ⟨"13a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-931».a19 : Art := ⟨"14", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-931».a20 : Art := ⟨"15", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-931».act : Act := ⟨"sfs-1991-931", .inForce, 1991, [«sfs-1991-931».a0, «sfs-1991-931».a1, «sfs-1991-931».a2, «sfs-1991-931».a3, «sfs-1991-931».a4, «sfs-1991-931».a5, «sfs-1991-931».a6, «sfs-1991-931».a7, «sfs-1991-931».a8, «sfs-1991-931».a9, «sfs-1991-931».a10, «sfs-1991-931».a11, «sfs-1991-931».a12, «sfs-1991-931».a13, «sfs-1991-931».a14, «sfs-1991-931».a15, «sfs-1991-931».a16, «sfs-1991-931».a17, «sfs-1991-931».a18, «sfs-1991-931».a19, «sfs-1991-931».a20]⟩

noncomputable def «sfs-1991-936».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-936».act : Act := ⟨"sfs-1991-936", .inForce, 1991, [«sfs-1991-936».a0]⟩

noncomputable def «sfs-1991-937».act : Act := ⟨"sfs-1991-937", .repealed, 1991, []⟩

noncomputable def «sfs-1991-944».act : Act := ⟨"sfs-1991-944", .repealed, 1991, []⟩

noncomputable def «sfs-1991-952».act : Act := ⟨"sfs-1991-952", .repealed, 1991, []⟩

noncomputable def «sfs-1991-960».act : Act := ⟨"sfs-1991-960", .repealed, 1991, []⟩

noncomputable def «sfs-1991-975».act : Act := ⟨"sfs-1991-975", .repealed, 1991, []⟩

noncomputable def «sfs-1991-976».act : Act := ⟨"sfs-1991-976", .repealed, 1991, []⟩

noncomputable def «sfs-1991-977».act : Act := ⟨"sfs-1991-977", .repealed, 1991, []⟩

noncomputable def «sfs-1991-978».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce)]⟩
noncomputable def «sfs-1991-978».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-978».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-978».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-978».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-978».a5 : Art := ⟨"6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-978».act : Act := ⟨"sfs-1991-978", .inForce, 1991, [«sfs-1991-978».a0, «sfs-1991-978».a1, «sfs-1991-978».a2, «sfs-1991-978».a3, «sfs-1991-978».a4, «sfs-1991-978».a5]⟩

noncomputable def «sfs-1991-980».a0 : Art := ⟨"1:1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce), ("st-9", .inForce), ("st-10", .inForce), ("st-11", .inForce), ("st-11/p-1", .inForce), ("st-11/p-2", .inForce), ("st-11/p-3", .inForce), ("st-11/p-4", .inForce), ("st-12", .inForce), ("st-13", .inForce), ("st-14", .inForce), ("st-15", .inForce), ("st-16", .inForce), ("st-17", .inForce), ("st-18", .inForce), ("st-19", .inForce)]⟩
noncomputable def «sfs-1991-980».a1 : Art := ⟨"1:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a2 : Art := ⟨"1:3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a3 : Art := ⟨"2a:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a4 : Art := ⟨"2a:2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-2/p-4", .inForce), ("st-2/p-5", .inForce), ("st-2/p-6", .inForce), ("st-2/p-7", .inForce), ("st-2/p-8", .inForce), ("st-2/p-9", .inForce), ("st-2/p-10", .inForce), ("st-2/p-11", .inForce), ("st-2/p-12", .inForce), ("st-2/p-13", .inForce), ("st-2/p-14", .inForce)]⟩
noncomputable def «sfs-1991-980».a5 : Art := ⟨"2a:3", .repealed, []⟩
noncomputable def «sfs-1991-980».a6 : Art := ⟨"2a:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a7 : Art := ⟨"2a:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a8 : Art := ⟨"2a:6", .repealed, []⟩
noncomputable def «sfs-1991-980».a9 : Art := ⟨"2a:7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a10 : Art := ⟨"2a:8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a11 : Art := ⟨"2a:9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a12 : Art := ⟨"2a:10", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-980».a13 : Art := ⟨"2a:11", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a14 : Art := ⟨"3:1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-2/p-4", .inForce), ("st-2/p-5", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-980».a15 : Art := ⟨"3:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a16 : Art := ⟨"3:3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-2/p-4", .inForce), ("st-2/p-5", .inForce)]⟩
noncomputable def «sfs-1991-980».a17 : Art := ⟨"3:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a18 : Art := ⟨"4:1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-980».a19 : Art := ⟨"4:2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce), ("st-9", .inForce), ("st-10", .inForce), ("st-11", .inForce)]⟩
noncomputable def «sfs-1991-980».a20 : Art := ⟨"4:3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a21 : Art := ⟨"4:4", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-2/p-4", .inForce), ("st-2/p-5", .inForce), ("st-2/p-6", .inForce), ("st-2/p-7", .inForce), ("st-2/p-8", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-980».a22 : Art := ⟨"4:5", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-980».a23 : Art := ⟨"4:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a24 : Art := ⟨"4:7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a25 : Art := ⟨"4:8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a26 : Art := ⟨"4:9", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-980».a27 : Art := ⟨"4:10", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a28 : Art := ⟨"4:11", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a29 : Art := ⟨"4:12", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-980».a30 : Art := ⟨"4:13", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a31 : Art := ⟨"4:13a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a32 : Art := ⟨"4:14", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a33 : Art := ⟨"4:15", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a34 : Art := ⟨"4:16", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-980».a35 : Art := ⟨"4:17", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a36 : Art := ⟨"4:18", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a37 : Art := ⟨"4:19", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a38 : Art := ⟨"4:20", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a39 : Art := ⟨"4:21", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a40 : Art := ⟨"4:22", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a41 : Art := ⟨"4:23", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a42 : Art := ⟨"4:24", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a43 : Art := ⟨"5:1", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a44 : Art := ⟨"5:2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a45 : Art := ⟨"5:2a", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a46 : Art := ⟨"5:2b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a47 : Art := ⟨"5:3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a48 : Art := ⟨"6:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a49 : Art := ⟨"6:1a", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-980».a50 : Art := ⟨"6:1b", .repealed, []⟩
noncomputable def «sfs-1991-980».a51 : Art := ⟨"6:1c", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-980».a52 : Art := ⟨"6:1d", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-980».a53 : Art := ⟨"6:1e", .repealed, []⟩
noncomputable def «sfs-1991-980».a54 : Art := ⟨"6:1f", .repealed, []⟩
noncomputable def «sfs-1991-980».a55 : Art := ⟨"6:1g", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a56 : Art := ⟨"6:1h", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a57 : Art := ⟨"6:2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a58 : Art := ⟨"6:3", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce)]⟩
noncomputable def «sfs-1991-980».a59 : Art := ⟨"6:3a", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a60 : Art := ⟨"6:3b", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce)]⟩
noncomputable def «sfs-1991-980».a61 : Art := ⟨"6:3c", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-980».a62 : Art := ⟨"6:3d", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a63 : Art := ⟨"6:3e", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a64 : Art := ⟨"6:3f", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a65 : Art := ⟨"6:3g", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a66 : Art := ⟨"6:3h", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-980».a67 : Art := ⟨"6:3i", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a68 : Art := ⟨"6:3j", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a69 : Art := ⟨"6:3k", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a70 : Art := ⟨"6:3l", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a71 : Art := ⟨"6:3m", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-980».a72 : Art := ⟨"6:3n", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a73 : Art := ⟨"6:3o", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-980».a74 : Art := ⟨"6:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a75 : Art := ⟨"6:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a76 : Art := ⟨"6:5a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-980».a77 : Art := ⟨"6:6", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-980».a78 : Art := ⟨"7:1", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce), ("st-1/p-8", .inForce)]⟩
noncomputable def «sfs-1991-980».a79 : Art := ⟨"7:2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce)]⟩
noncomputable def «sfs-1991-980».a80 : Art := ⟨"8:1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-980».act : Act := ⟨"sfs-1991-980", .inForce, 1991, [«sfs-1991-980».a0, «sfs-1991-980».a1, «sfs-1991-980».a2, «sfs-1991-980».a3, «sfs-1991-980».a4, «sfs-1991-980».a5, «sfs-1991-980».a6, «sfs-1991-980».a7, «sfs-1991-980».a8, «sfs-1991-980».a9, «sfs-1991-980».a10, «sfs-1991-980».a11, «sfs-1991-980».a12, «sfs-1991-980».a13, «sfs-1991-980».a14, «sfs-1991-980».a15, «sfs-1991-980».a16, «sfs-1991-980».a17, «sfs-1991-980».a18, «sfs-1991-980».a19, «sfs-1991-980».a20, «sfs-1991-980».a21, «sfs-1991-980».a22, «sfs-1991-980».a23, «sfs-1991-980».a24, «sfs-1991-980».a25, «sfs-1991-980».a26, «sfs-1991-980».a27, «sfs-1991-980».a28, «sfs-1991-980».a29, «sfs-1991-980».a30, «sfs-1991-980».a31, «sfs-1991-980».a32, «sfs-1991-980».a33, «sfs-1991-980».a34, «sfs-1991-980».a35, «sfs-1991-980».a36, «sfs-1991-980».a37, «sfs-1991-980».a38, «sfs-1991-980».a39, «sfs-1991-980».a40, «sfs-1991-980».a41, «sfs-1991-980».a42, «sfs-1991-980».a43, «sfs-1991-980».a44, «sfs-1991-980».a45, «sfs-1991-980».a46, «sfs-1991-980».a47, «sfs-1991-980».a48, «sfs-1991-980».a49, «sfs-1991-980».a50, «sfs-1991-980».a51, «sfs-1991-980».a52, «sfs-1991-980».a53, «sfs-1991-980».a54, «sfs-1991-980».a55, «sfs-1991-980».a56, «sfs-1991-980».a57, «sfs-1991-980».a58, «sfs-1991-980».a59, «sfs-1991-980».a60, «sfs-1991-980».a61, «sfs-1991-980».a62, «sfs-1991-980».a63, «sfs-1991-980».a64, «sfs-1991-980».a65, «sfs-1991-980».a66, «sfs-1991-980».a67, «sfs-1991-980».a68, «sfs-1991-980».a69, «sfs-1991-980».a70, «sfs-1991-980».a71, «sfs-1991-980».a72, «sfs-1991-980».a73, «sfs-1991-980».a74, «sfs-1991-980».a75, «sfs-1991-980».a76, «sfs-1991-980».a77, «sfs-1991-980».a78, «sfs-1991-980».a79, «sfs-1991-980».a80]⟩

noncomputable def «sfs-1991-981».act : Act := ⟨"sfs-1991-981", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1007».act : Act := ⟨"sfs-1991-1007", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1046».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1046».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce)]⟩
noncomputable def «sfs-1991-1046».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1046».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1046».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1046».a5 : Art := ⟨"6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1046».a6 : Art := ⟨"7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1046».a7 : Art := ⟨"8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1046».a8 : Art := ⟨"9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1046».act : Act := ⟨"sfs-1991-1046", .inForce, 1991, [«sfs-1991-1046».a0, «sfs-1991-1046».a1, «sfs-1991-1046».a2, «sfs-1991-1046».a3, «sfs-1991-1046».a4, «sfs-1991-1046».a5, «sfs-1991-1046».a6, «sfs-1991-1046».a7, «sfs-1991-1046».a8]⟩

noncomputable def «sfs-1991-1047».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1047».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1047».a2 : Art := ⟨"2a", .repealed, []⟩
noncomputable def «sfs-1991-1047».a3 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1047».a4 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1047».a5 : Art := ⟨"4a", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce)]⟩
noncomputable def «sfs-1991-1047».a6 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce)]⟩
noncomputable def «sfs-1991-1047».a7 : Art := ⟨"6", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1047».a8 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1047».a9 : Art := ⟨"8", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1047».a10 : Art := ⟨"9", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1047».a11 : Art := ⟨"10", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1047».a12 : Art := ⟨"10a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1047».a13 : Art := ⟨"11", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1047».a14 : Art := ⟨"12", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1047».a15 : Art := ⟨"13", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1047».a16 : Art := ⟨"14", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1047».a17 : Art := ⟨"15", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1047».a18 : Art := ⟨"16", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1047».a19 : Art := ⟨"17", .repealed, []⟩
noncomputable def «sfs-1991-1047».a20 : Art := ⟨"17a", .repealed, []⟩
noncomputable def «sfs-1991-1047».a21 : Art := ⟨"17b", .repealed, []⟩
noncomputable def «sfs-1991-1047».a22 : Art := ⟨"17c", .repealed, []⟩
noncomputable def «sfs-1991-1047».a23 : Art := ⟨"17d", .repealed, []⟩
noncomputable def «sfs-1991-1047».a24 : Art := ⟨"17e", .repealed, []⟩
noncomputable def «sfs-1991-1047».a25 : Art := ⟨"18", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1047».a26 : Art := ⟨"19", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1047».a27 : Art := ⟨"20", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1047».a28 : Art := ⟨"21", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1047».a29 : Art := ⟨"22", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1047».a30 : Art := ⟨"23", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1047».a31 : Art := ⟨"24", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1047».a32 : Art := ⟨"25", .repealed, []⟩
noncomputable def «sfs-1991-1047».a33 : Art := ⟨"26", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce), ("st-9", .inForce), ("st-10", .inForce), ("st-11", .inForce)]⟩
noncomputable def «sfs-1991-1047».a34 : Art := ⟨"27", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1047».a35 : Art := ⟨"28", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-1047».act : Act := ⟨"sfs-1991-1047", .inForce, 1991, [«sfs-1991-1047».a0, «sfs-1991-1047».a1, «sfs-1991-1047».a2, «sfs-1991-1047».a3, «sfs-1991-1047».a4, «sfs-1991-1047».a5, «sfs-1991-1047».a6, «sfs-1991-1047».a7, «sfs-1991-1047».a8, «sfs-1991-1047».a9, «sfs-1991-1047».a10, «sfs-1991-1047».a11, «sfs-1991-1047».a12, «sfs-1991-1047».a13, «sfs-1991-1047».a14, «sfs-1991-1047».a15, «sfs-1991-1047».a16, «sfs-1991-1047».a17, «sfs-1991-1047».a18, «sfs-1991-1047».a19, «sfs-1991-1047».a20, «sfs-1991-1047».a21, «sfs-1991-1047».a22, «sfs-1991-1047».a23, «sfs-1991-1047».a24, «sfs-1991-1047».a25, «sfs-1991-1047».a26, «sfs-1991-1047».a27, «sfs-1991-1047».a28, «sfs-1991-1047».a29, «sfs-1991-1047».a30, «sfs-1991-1047».a31, «sfs-1991-1047».a32, «sfs-1991-1047».a33, «sfs-1991-1047».a34, «sfs-1991-1047».a35]⟩

noncomputable def «sfs-1991-1079».act : Act := ⟨"sfs-1991-1079", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1080».act : Act := ⟨"sfs-1991-1080", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1081».act : Act := ⟨"sfs-1991-1081", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1096».act : Act := ⟨"sfs-1991-1096", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1099».act : Act := ⟨"sfs-1991-1099", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1108».act : Act := ⟨"sfs-1991-1108", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1109».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1109».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1109».a2 : Art := ⟨"3", .repealed, []⟩
noncomputable def «sfs-1991-1109».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1109».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1109».act : Act := ⟨"sfs-1991-1109", .inForce, 1991, [«sfs-1991-1109».a0, «sfs-1991-1109».a1, «sfs-1991-1109».a2, «sfs-1991-1109».a3, «sfs-1991-1109».a4]⟩

noncomputable def «sfs-1991-1110».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1110».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1110».a2 : Art := ⟨"2a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1110».a3 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1110».act : Act := ⟨"sfs-1991-1110", .inForce, 1991, [«sfs-1991-1110».a0, «sfs-1991-1110».a1, «sfs-1991-1110».a2, «sfs-1991-1110».a3]⟩

noncomputable def «sfs-1991-1120».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1120».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1120».act : Act := ⟨"sfs-1991-1120", .inForce, 1991, [«sfs-1991-1120».a0, «sfs-1991-1120».a1]⟩

noncomputable def «sfs-1991-1121».act : Act := ⟨"sfs-1991-1121", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1122».act : Act := ⟨"sfs-1991-1122", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1123».act : Act := ⟨"sfs-1991-1123", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1124».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-2/p-4", .inForce), ("st-2/p-5", .inForce), ("st-2/p-6", .inForce), ("st-2/p-7", .inForce), ("st-2/p-8", .inForce)]⟩
noncomputable def «sfs-1991-1124».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1124».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1124».act : Act := ⟨"sfs-1991-1124", .inForce, 1991, [«sfs-1991-1124».a0, «sfs-1991-1124».a1, «sfs-1991-1124».a2]⟩

noncomputable def «sfs-1991-1128».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1128».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1128».a2 : Art := ⟨"2a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1128».a3 : Art := ⟨"2b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a4 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1128».a5 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a6 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1128».a7 : Art := ⟨"6", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a8 : Art := ⟨"6a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1128».a9 : Art := ⟨"6b", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a10 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1128».a11 : Art := ⟨"7a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce)]⟩
noncomputable def «sfs-1991-1128».a12 : Art := ⟨"8", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a13 : Art := ⟨"9", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1128».a14 : Art := ⟨"10", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a15 : Art := ⟨"11", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a16 : Art := ⟨"12", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a17 : Art := ⟨"13", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a18 : Art := ⟨"14", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a19 : Art := ⟨"15", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a20 : Art := ⟨"15a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a21 : Art := ⟨"16", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a22 : Art := ⟨"17", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1128».a23 : Art := ⟨"18", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a24 : Art := ⟨"18a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a25 : Art := ⟨"19", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1128».a26 : Art := ⟨"19a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1128».a27 : Art := ⟨"20", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1128».a28 : Art := ⟨"20a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1128».a29 : Art := ⟨"20b", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a30 : Art := ⟨"21", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a31 : Art := ⟨"22", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a32 : Art := ⟨"22a", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a33 : Art := ⟨"22b", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1128».a34 : Art := ⟨"22c", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a35 : Art := ⟨"23", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a36 : Art := ⟨"23a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a37 : Art := ⟨"23b", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1128».a38 : Art := ⟨"24", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a39 : Art := ⟨"25", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1128».a40 : Art := ⟨"25a", .repealed, []⟩
noncomputable def «sfs-1991-1128».a41 : Art := ⟨"26", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce), ("st-9", .inForce), ("st-10", .inForce)]⟩
noncomputable def «sfs-1991-1128».a42 : Art := ⟨"26a", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-1128».a43 : Art := ⟨"27", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a44 : Art := ⟨"28", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a45 : Art := ⟨"29", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce), ("st-1/p-8", .inForce), ("st-1/p-9", .inForce), ("st-1/p-10", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1128».a46 : Art := ⟨"30", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce), ("st-9", .inForce), ("st-10", .inForce), ("st-11", .inForce), ("st-12", .inForce), ("st-13", .inForce), ("st-14", .inForce), ("st-15", .inForce)]⟩
noncomputable def «sfs-1991-1128».a47 : Art := ⟨"31", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1128».a48 : Art := ⟨"31a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a49 : Art := ⟨"31b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a50 : Art := ⟨"32", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1128».a51 : Art := ⟨"33", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1128».a52 : Art := ⟨"34", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a53 : Art := ⟨"35", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1128».a54 : Art := ⟨"36", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a55 : Art := ⟨"37", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1128».a56 : Art := ⟨"37a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a57 : Art := ⟨"38", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a58 : Art := ⟨"38a", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a59 : Art := ⟨"39", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce), ("st-1/p-8", .inForce), ("st-1/p-9", .inForce), ("st-1/p-10", .inForce)]⟩
noncomputable def «sfs-1991-1128».a60 : Art := ⟨"40", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a61 : Art := ⟨"41", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a62 : Art := ⟨"42", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a63 : Art := ⟨"43", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a64 : Art := ⟨"44", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a65 : Art := ⟨"45", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a66 : Art := ⟨"46", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a67 : Art := ⟨"47", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-2/p-4", .inForce), ("st-2/p-5", .inForce), ("st-2/p-6", .inForce), ("st-2/p-7", .inForce), ("st-3", .inForce), ("st-3/p-1", .inForce), ("st-3/p-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a68 : Art := ⟨"47a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1128».a69 : Art := ⟨"47b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1128».a70 : Art := ⟨"48", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».a71 : Art := ⟨"49", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1128».act : Act := ⟨"sfs-1991-1128", .inForce, 1991, [«sfs-1991-1128».a0, «sfs-1991-1128».a1, «sfs-1991-1128».a2, «sfs-1991-1128».a3, «sfs-1991-1128».a4, «sfs-1991-1128».a5, «sfs-1991-1128».a6, «sfs-1991-1128».a7, «sfs-1991-1128».a8, «sfs-1991-1128».a9, «sfs-1991-1128».a10, «sfs-1991-1128».a11, «sfs-1991-1128».a12, «sfs-1991-1128».a13, «sfs-1991-1128».a14, «sfs-1991-1128».a15, «sfs-1991-1128».a16, «sfs-1991-1128».a17, «sfs-1991-1128».a18, «sfs-1991-1128».a19, «sfs-1991-1128».a20, «sfs-1991-1128».a21, «sfs-1991-1128».a22, «sfs-1991-1128».a23, «sfs-1991-1128».a24, «sfs-1991-1128».a25, «sfs-1991-1128».a26, «sfs-1991-1128».a27, «sfs-1991-1128».a28, «sfs-1991-1128».a29, «sfs-1991-1128».a30, «sfs-1991-1128».a31, «sfs-1991-1128».a32, «sfs-1991-1128».a33, «sfs-1991-1128».a34, «sfs-1991-1128».a35, «sfs-1991-1128».a36, «sfs-1991-1128».a37, «sfs-1991-1128».a38, «sfs-1991-1128».a39, «sfs-1991-1128».a40, «sfs-1991-1128».a41, «sfs-1991-1128».a42, «sfs-1991-1128».a43, «sfs-1991-1128».a44, «sfs-1991-1128».a45, «sfs-1991-1128».a46, «sfs-1991-1128».a47, «sfs-1991-1128».a48, «sfs-1991-1128».a49, «sfs-1991-1128».a50, «sfs-1991-1128».a51, «sfs-1991-1128».a52, «sfs-1991-1128».a53, «sfs-1991-1128».a54, «sfs-1991-1128».a55, «sfs-1991-1128».a56, «sfs-1991-1128».a57, «sfs-1991-1128».a58, «sfs-1991-1128».a59, «sfs-1991-1128».a60, «sfs-1991-1128».a61, «sfs-1991-1128».a62, «sfs-1991-1128».a63, «sfs-1991-1128».a64, «sfs-1991-1128».a65, «sfs-1991-1128».a66, «sfs-1991-1128».a67, «sfs-1991-1128».a68, «sfs-1991-1128».a69, «sfs-1991-1128».a70, «sfs-1991-1128».a71]⟩

noncomputable def «sfs-1991-1129».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce)]⟩
noncomputable def «sfs-1991-1129».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1129».a2 : Art := ⟨"2a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1129».a3 : Art := ⟨"2b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1129».a4 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1129».a5 : Art := ⟨"3a", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1129».a6 : Art := ⟨"3b", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce)]⟩
noncomputable def «sfs-1991-1129».a7 : Art := ⟨"3c", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-1129».a8 : Art := ⟨"3d", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1129».a9 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1129».a10 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1129».a11 : Art := ⟨"6", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1129».a12 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1129».a13 : Art := ⟨"8", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1129».a14 : Art := ⟨"8a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1129».a15 : Art := ⟨"8b", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1129».a16 : Art := ⟨"9", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1129».a17 : Art := ⟨"10", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce)]⟩
noncomputable def «sfs-1991-1129».a18 : Art := ⟨"10a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1129».a19 : Art := ⟨"10b", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1129».a20 : Art := ⟨"11", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1129».a21 : Art := ⟨"11a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1129».a22 : Art := ⟨"11b", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1129».a23 : Art := ⟨"11c", .repealed, []⟩
noncomputable def «sfs-1991-1129».a24 : Art := ⟨"12", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1129».a25 : Art := ⟨"12a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-1129».a26 : Art := ⟨"13", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1129».a27 : Art := ⟨"14", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1129».a28 : Art := ⟨"15", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce)]⟩
noncomputable def «sfs-1991-1129».a29 : Art := ⟨"16", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1129».a30 : Art := ⟨"16a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1129».a31 : Art := ⟨"16b", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1129».a32 : Art := ⟨"17", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1129».a33 : Art := ⟨"18", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce), ("st-1/p-8", .inForce), ("st-1/p-9", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1129».a34 : Art := ⟨"18a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1129».a35 : Art := ⟨"19", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1129».a36 : Art := ⟨"19a", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1129».a37 : Art := ⟨"19b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1129».a38 : Art := ⟨"19c", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1129».a39 : Art := ⟨"19d", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1129».a40 : Art := ⟨"20", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1129».a41 : Art := ⟨"21", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1129».a42 : Art := ⟨"21a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-1129».a43 : Art := ⟨"21b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1129».a44 : Art := ⟨"21c", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1129».a45 : Art := ⟨"22", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce)]⟩
noncomputable def «sfs-1991-1129».a46 : Art := ⟨"22a", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1129».a47 : Art := ⟨"22b", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-1129».a48 : Art := ⟨"23", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce), ("st-1/p-8", .inForce), ("st-1/p-9", .inForce), ("st-1/p-10", .inForce)]⟩
noncomputable def «sfs-1991-1129».a49 : Art := ⟨"24", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1129».a50 : Art := ⟨"25", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1129».a51 : Art := ⟨"26", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1129».a52 : Art := ⟨"26a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1129».a53 : Art := ⟨"27", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1129».a54 : Art := ⟨"28", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-1129».a55 : Art := ⟨"29", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1129».a56 : Art := ⟨"30", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1129».act : Act := ⟨"sfs-1991-1129", .inForce, 1991, [«sfs-1991-1129».a0, «sfs-1991-1129».a1, «sfs-1991-1129».a2, «sfs-1991-1129».a3, «sfs-1991-1129».a4, «sfs-1991-1129».a5, «sfs-1991-1129».a6, «sfs-1991-1129».a7, «sfs-1991-1129».a8, «sfs-1991-1129».a9, «sfs-1991-1129».a10, «sfs-1991-1129».a11, «sfs-1991-1129».a12, «sfs-1991-1129».a13, «sfs-1991-1129».a14, «sfs-1991-1129».a15, «sfs-1991-1129».a16, «sfs-1991-1129».a17, «sfs-1991-1129».a18, «sfs-1991-1129».a19, «sfs-1991-1129».a20, «sfs-1991-1129».a21, «sfs-1991-1129».a22, «sfs-1991-1129».a23, «sfs-1991-1129».a24, «sfs-1991-1129».a25, «sfs-1991-1129».a26, «sfs-1991-1129».a27, «sfs-1991-1129».a28, «sfs-1991-1129».a29, «sfs-1991-1129».a30, «sfs-1991-1129».a31, «sfs-1991-1129».a32, «sfs-1991-1129».a33, «sfs-1991-1129».a34, «sfs-1991-1129».a35, «sfs-1991-1129».a36, «sfs-1991-1129».a37, «sfs-1991-1129».a38, «sfs-1991-1129».a39, «sfs-1991-1129».a40, «sfs-1991-1129».a41, «sfs-1991-1129».a42, «sfs-1991-1129».a43, «sfs-1991-1129».a44, «sfs-1991-1129».a45, «sfs-1991-1129».a46, «sfs-1991-1129».a47, «sfs-1991-1129».a48, «sfs-1991-1129».a49, «sfs-1991-1129».a50, «sfs-1991-1129».a51, «sfs-1991-1129».a52, «sfs-1991-1129».a53, «sfs-1991-1129».a54, «sfs-1991-1129».a55, «sfs-1991-1129».a56]⟩

noncomputable def «sfs-1991-1136».act : Act := ⟨"sfs-1991-1136", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1137».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce)]⟩
noncomputable def «sfs-1991-1137».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1137».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1137».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1137».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1137».a5 : Art := ⟨"5a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1137».a6 : Art := ⟨"5b", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1137».a7 : Art := ⟨"6", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1137».a8 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1137».a9 : Art := ⟨"8", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1137».a10 : Art := ⟨"9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1137».a11 : Art := ⟨"10", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1137».a12 : Art := ⟨"11", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1137».a13 : Art := ⟨"12", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1137».a14 : Art := ⟨"13", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1137».a15 : Art := ⟨"14", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1137».a16 : Art := ⟨"14a", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce)]⟩
noncomputable def «sfs-1991-1137».a17 : Art := ⟨"14b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1137».a18 : Art := ⟨"15", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1137».a19 : Art := ⟨"16", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1137».a20 : Art := ⟨"16a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1137».a21 : Art := ⟨"17", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1137».act : Act := ⟨"sfs-1991-1137", .inForce, 1991, [«sfs-1991-1137».a0, «sfs-1991-1137».a1, «sfs-1991-1137».a2, «sfs-1991-1137».a3, «sfs-1991-1137».a4, «sfs-1991-1137».a5, «sfs-1991-1137».a6, «sfs-1991-1137».a7, «sfs-1991-1137».a8, «sfs-1991-1137».a9, «sfs-1991-1137».a10, «sfs-1991-1137».a11, «sfs-1991-1137».a12, «sfs-1991-1137».a13, «sfs-1991-1137».a14, «sfs-1991-1137».a15, «sfs-1991-1137».a16, «sfs-1991-1137».a17, «sfs-1991-1137».a18, «sfs-1991-1137».a19, «sfs-1991-1137».a20, «sfs-1991-1137».a21]⟩

noncomputable def «sfs-1991-1148».act : Act := ⟨"sfs-1991-1148", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1149».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1149».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce), ("st-9", .inForce), ("st-10", .inForce), ("st-11", .inForce), ("st-12", .inForce), ("st-13", .inForce), ("st-14", .inForce), ("st-15", .inForce), ("st-16", .inForce), ("st-17", .inForce), ("st-18", .inForce), ("st-19", .inForce), ("st-20", .inForce), ("st-21", .inForce), ("st-22", .inForce), ("st-23", .inForce), ("st-24", .inForce), ("st-25", .inForce), ("st-26", .inForce), ("st-27", .inForce)]⟩
noncomputable def «sfs-1991-1149».act : Act := ⟨"sfs-1991-1149", .inForce, 1991, [«sfs-1991-1149».a0, «sfs-1991-1149».a1]⟩

noncomputable def «sfs-1991-1158».act : Act := ⟨"sfs-1991-1158", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1160».act : Act := ⟨"sfs-1991-1160", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1170».act : Act := ⟨"sfs-1991-1170", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1172».act : Act := ⟨"sfs-1991-1172", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1180».act : Act := ⟨"sfs-1991-1180", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1190».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1190».act : Act := ⟨"sfs-1991-1190", .inForce, 1991, [«sfs-1991-1190».a0]⟩

noncomputable def «sfs-1991-1195».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1195».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1195».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1195».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1195».a4 : Art := ⟨"4a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1195».a5 : Art := ⟨"5", .repealed, []⟩
noncomputable def «sfs-1991-1195».a6 : Art := ⟨"6", .repealed, []⟩
noncomputable def «sfs-1991-1195».a7 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1195».a8 : Art := ⟨"8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1195».a9 : Art := ⟨"8a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1195».a10 : Art := ⟨"9", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-1195».a11 : Art := ⟨"10", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1195».a12 : Art := ⟨"11", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1195».a13 : Art := ⟨"12", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1195».a14 : Art := ⟨"13", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1195».a15 : Art := ⟨"14", .repealed, []⟩
noncomputable def «sfs-1991-1195».a16 : Art := ⟨"15", .repealed, []⟩
noncomputable def «sfs-1991-1195».a17 : Art := ⟨"16", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1195».act : Act := ⟨"sfs-1991-1195", .inForce, 1991, [«sfs-1991-1195».a0, «sfs-1991-1195».a1, «sfs-1991-1195».a2, «sfs-1991-1195».a3, «sfs-1991-1195».a4, «sfs-1991-1195».a5, «sfs-1991-1195».a6, «sfs-1991-1195».a7, «sfs-1991-1195».a8, «sfs-1991-1195».a9, «sfs-1991-1195».a10, «sfs-1991-1195».a11, «sfs-1991-1195».a12, «sfs-1991-1195».a13, «sfs-1991-1195».a14, «sfs-1991-1195».a15, «sfs-1991-1195».a16, «sfs-1991-1195».a17]⟩

noncomputable def «sfs-1991-1200».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1200».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1200».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce)]⟩
noncomputable def «sfs-1991-1200».a3 : Art := ⟨"3a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1200».a4 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1200».act : Act := ⟨"sfs-1991-1200", .inForce, 1991, [«sfs-1991-1200».a0, «sfs-1991-1200».a1, «sfs-1991-1200».a2, «sfs-1991-1200».a3, «sfs-1991-1200».a4]⟩

noncomputable def «sfs-1991-1216».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1216».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1216».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1216».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1216».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1216».act : Act := ⟨"sfs-1991-1216", .inForce, 1991, [«sfs-1991-1216».a0, «sfs-1991-1216».a1, «sfs-1991-1216».a2, «sfs-1991-1216».a3, «sfs-1991-1216».a4]⟩

noncomputable def «sfs-1991-1220».act : Act := ⟨"sfs-1991-1220", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1224».act : Act := ⟨"sfs-1991-1224", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1232».act : Act := ⟨"sfs-1991-1232", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1234».act : Act := ⟨"sfs-1991-1234", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1238».act : Act := ⟨"sfs-1991-1238", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1239».act : Act := ⟨"sfs-1991-1239", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1256».act : Act := ⟨"sfs-1991-1256", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1259».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1259».act : Act := ⟨"sfs-1991-1259", .inForce, 1991, [«sfs-1991-1259».a0]⟩

noncomputable def «sfs-1991-1269».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1269».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1269».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1269».a3 : Art := ⟨"4", .repealed, []⟩
noncomputable def «sfs-1991-1269».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1269».a5 : Art := ⟨"6", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1269».a6 : Art := ⟨"7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1269».a7 : Art := ⟨"8", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1269».a8 : Art := ⟨"9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1269».a9 : Art := ⟨"10", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1269».a10 : Art := ⟨"11", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1269».act : Act := ⟨"sfs-1991-1269", .inForce, 1991, [«sfs-1991-1269».a0, «sfs-1991-1269».a1, «sfs-1991-1269».a2, «sfs-1991-1269».a3, «sfs-1991-1269».a4, «sfs-1991-1269».a5, «sfs-1991-1269».a6, «sfs-1991-1269».a7, «sfs-1991-1269».a8, «sfs-1991-1269».a9, «sfs-1991-1269».a10]⟩

noncomputable def «sfs-1991-1271».act : Act := ⟨"sfs-1991-1271", .neverInForce, 1991, []⟩

noncomputable def «sfs-1991-1272».act : Act := ⟨"sfs-1991-1272", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1273».act : Act := ⟨"sfs-1991-1273", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1274».act : Act := ⟨"sfs-1991-1274", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1277».act : Act := ⟨"sfs-1991-1277", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1278».act : Act := ⟨"sfs-1991-1278", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1280».act : Act := ⟨"sfs-1991-1280", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1281».act : Act := ⟨"sfs-1991-1281", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1285».act : Act := ⟨"sfs-1991-1285", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1288».act : Act := ⟨"sfs-1991-1288", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1289».act : Act := ⟨"sfs-1991-1289", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1290».act : Act := ⟨"sfs-1991-1290", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1319».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1319».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1319».act : Act := ⟨"sfs-1991-1319", .inForce, 1991, [«sfs-1991-1319».a0, «sfs-1991-1319».a1]⟩

noncomputable def «sfs-1991-1320».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1320».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1320».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1320».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1320».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1320».act : Act := ⟨"sfs-1991-1320", .inForce, 1991, [«sfs-1991-1320».a0, «sfs-1991-1320».a1, «sfs-1991-1320».a2, «sfs-1991-1320».a3, «sfs-1991-1320».a4]⟩

noncomputable def «sfs-1991-1321».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1321».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-1321».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce)]⟩
noncomputable def «sfs-1991-1321».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1321».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1321».a5 : Art := ⟨"6", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1321».a6 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-1321».a7 : Art := ⟨"8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1321».a8 : Art := ⟨"9", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1321».a9 : Art := ⟨"10", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1321».a10 : Art := ⟨"11", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-1321».a11 : Art := ⟨"12", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1321».a12 : Art := ⟨"13", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1321».a13 : Art := ⟨"14", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1321».act : Act := ⟨"sfs-1991-1321", .inForce, 1991, [«sfs-1991-1321».a0, «sfs-1991-1321».a1, «sfs-1991-1321».a2, «sfs-1991-1321».a3, «sfs-1991-1321».a4, «sfs-1991-1321».a5, «sfs-1991-1321».a6, «sfs-1991-1321».a7, «sfs-1991-1321».a8, «sfs-1991-1321».a9, «sfs-1991-1321».a10, «sfs-1991-1321».a11, «sfs-1991-1321».a12, «sfs-1991-1321».a13]⟩

noncomputable def «sfs-1991-1333».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1333».act : Act := ⟨"sfs-1991-1333", .inForce, 1991, [«sfs-1991-1333».a0]⟩

noncomputable def «sfs-1991-1335».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1335».act : Act := ⟨"sfs-1991-1335", .inForce, 1991, [«sfs-1991-1335».a0]⟩

noncomputable def «sfs-1991-1336».act : Act := ⟨"sfs-1991-1336", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1339».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1339».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1339».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1339».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1339».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1339».a5 : Art := ⟨"6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1339».a6 : Art := ⟨"7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1339».a7 : Art := ⟨"8", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1339».a8 : Art := ⟨"8a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1339».a9 : Art := ⟨"9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1339».a10 : Art := ⟨"10", .repealed, []⟩
noncomputable def «sfs-1991-1339».a11 : Art := ⟨"11", .repealed, []⟩
noncomputable def «sfs-1991-1339».a12 : Art := ⟨"12", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1339».a13 : Art := ⟨"13", .repealed, []⟩
noncomputable def «sfs-1991-1339».a14 : Art := ⟨"14", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1339».a15 : Art := ⟨"15", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1339».a16 : Art := ⟨"16", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1339».a17 : Art := ⟨"17", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1339».act : Act := ⟨"sfs-1991-1339", .inForce, 1991, [«sfs-1991-1339».a0, «sfs-1991-1339».a1, «sfs-1991-1339».a2, «sfs-1991-1339».a3, «sfs-1991-1339».a4, «sfs-1991-1339».a5, «sfs-1991-1339».a6, «sfs-1991-1339».a7, «sfs-1991-1339».a8, «sfs-1991-1339».a9, «sfs-1991-1339».a10, «sfs-1991-1339».a11, «sfs-1991-1339».a12, «sfs-1991-1339».a13, «sfs-1991-1339».a14, «sfs-1991-1339».a15, «sfs-1991-1339».a16, «sfs-1991-1339».a17]⟩

noncomputable def «sfs-1991-1340».act : Act := ⟨"sfs-1991-1340", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1379».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1379».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1379».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1379».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1379».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1379».a5 : Art := ⟨"6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1379».a6 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1379».a7 : Art := ⟨"8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1379».a8 : Art := ⟨"9", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1379».a9 : Art := ⟨"10", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1379».a10 : Art := ⟨"11", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1379».a11 : Art := ⟨"12", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1379».a12 : Art := ⟨"13", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce)]⟩
noncomputable def «sfs-1991-1379».a13 : Art := ⟨"14", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1379».a14 : Art := ⟨"15", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1379».a15 : Art := ⟨"16", .repealed, []⟩
noncomputable def «sfs-1991-1379».a16 : Art := ⟨"17", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1379».a17 : Art := ⟨"19", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1379».a18 : Art := ⟨"20", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1379».a19 : Art := ⟨"21", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1379».a20 : Art := ⟨"22", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1379».a21 : Art := ⟨"23", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1379».a22 : Art := ⟨"24", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1379».a23 : Art := ⟨"25", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1379».a24 : Art := ⟨"26", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1379».act : Act := ⟨"sfs-1991-1379", .inForce, 1991, [«sfs-1991-1379».a0, «sfs-1991-1379».a1, «sfs-1991-1379».a2, «sfs-1991-1379».a3, «sfs-1991-1379».a4, «sfs-1991-1379».a5, «sfs-1991-1379».a6, «sfs-1991-1379».a7, «sfs-1991-1379».a8, «sfs-1991-1379».a9, «sfs-1991-1379».a10, «sfs-1991-1379».a11, «sfs-1991-1379».a12, «sfs-1991-1379».a13, «sfs-1991-1379».a14, «sfs-1991-1379».a15, «sfs-1991-1379».a16, «sfs-1991-1379».a17, «sfs-1991-1379».a18, «sfs-1991-1379».a19, «sfs-1991-1379».a20, «sfs-1991-1379».a21, «sfs-1991-1379».a22, «sfs-1991-1379».a23, «sfs-1991-1379».a24]⟩

noncomputable def «sfs-1991-1381».act : Act := ⟨"sfs-1991-1381", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1384».act : Act := ⟨"sfs-1991-1384", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1385».act : Act := ⟨"sfs-1991-1385", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1395».act : Act := ⟨"sfs-1991-1395", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1396».act : Act := ⟨"sfs-1991-1396", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1412».act : Act := ⟨"sfs-1991-1412", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1413».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1413».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1413».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1413».a3 : Art := ⟨"3a", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1413».a4 : Art := ⟨"3b", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1413».a5 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1413».a6 : Art := ⟨"5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1413».a7 : Art := ⟨"6", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1413».a8 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1413».a9 : Art := ⟨"7a", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-1413».a10 : Art := ⟨"8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1413».a11 : Art := ⟨"9", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1413».a12 : Art := ⟨"10", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1413».a13 : Art := ⟨"11", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1413».a14 : Art := ⟨"12", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1413».a15 : Art := ⟨"13", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1413».act : Act := ⟨"sfs-1991-1413", .inForce, 1991, [«sfs-1991-1413».a0, «sfs-1991-1413».a1, «sfs-1991-1413».a2, «sfs-1991-1413».a3, «sfs-1991-1413».a4, «sfs-1991-1413».a5, «sfs-1991-1413».a6, «sfs-1991-1413».a7, «sfs-1991-1413».a8, «sfs-1991-1413».a9, «sfs-1991-1413».a10, «sfs-1991-1413».a11, «sfs-1991-1413».a12, «sfs-1991-1413».a13, «sfs-1991-1413».a14, «sfs-1991-1413».a15]⟩

noncomputable def «sfs-1991-1427».act : Act := ⟨"sfs-1991-1427", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1430».act : Act := ⟨"sfs-1991-1430", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1437».act : Act := ⟨"sfs-1991-1437", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1438».act : Act := ⟨"sfs-1991-1438", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1469».a0 : Art := ⟨"1:1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a1 : Art := ⟨"1:2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a2 : Art := ⟨"1:3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1469».a3 : Art := ⟨"1:4", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-1469».a4 : Art := ⟨"1:5", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-1469».a5 : Art := ⟨"1:6", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1469».a6 : Art := ⟨"1:7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1469».a7 : Art := ⟨"1:8", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1469».a8 : Art := ⟨"1:9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a9 : Art := ⟨"1:10", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-1469».a10 : Art := ⟨"1:11", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a11 : Art := ⟨"1:12", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a12 : Art := ⟨"1:13", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a13 : Art := ⟨"1:14", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a14 : Art := ⟨"1:15", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a15 : Art := ⟨"1:16", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1469».a16 : Art := ⟨"1:17", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a17 : Art := ⟨"1:18", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a18 : Art := ⟨"1:19", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a19 : Art := ⟨"1:20", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a20 : Art := ⟨"1:21", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a21 : Art := ⟨"2:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a22 : Art := ⟨"2:2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1469».a23 : Art := ⟨"2:3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a24 : Art := ⟨"2:4", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a25 : Art := ⟨"2:5", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a26 : Art := ⟨"2:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a27 : Art := ⟨"2:7", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a28 : Art := ⟨"3:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a29 : Art := ⟨"3:2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce)]⟩
noncomputable def «sfs-1991-1469».a30 : Art := ⟨"3:3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a31 : Art := ⟨"3:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a32 : Art := ⟨"3:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a33 : Art := ⟨"3:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a34 : Art := ⟨"3:7", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a35 : Art := ⟨"3:8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a36 : Art := ⟨"3:9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a37 : Art := ⟨"3:10", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a38 : Art := ⟨"3:11", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a39 : Art := ⟨"3:12", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a40 : Art := ⟨"3:13", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a41 : Art := ⟨"3:14", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a42 : Art := ⟨"3:15", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a43 : Art := ⟨"3:16", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a44 : Art := ⟨"3:17", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a45 : Art := ⟨"3:18", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a46 : Art := ⟨"3:19", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a47 : Art := ⟨"3:20", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a48 : Art := ⟨"3:21", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a49 : Art := ⟨"4:1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a50 : Art := ⟨"4:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a51 : Art := ⟨"4:3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a52 : Art := ⟨"4:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a53 : Art := ⟨"4:5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a54 : Art := ⟨"4:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a55 : Art := ⟨"4:7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1469».a56 : Art := ⟨"5:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a57 : Art := ⟨"5:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a58 : Art := ⟨"5:3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a59 : Art := ⟨"5:4", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1469».a60 : Art := ⟨"5:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a61 : Art := ⟨"5:6", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a62 : Art := ⟨"5:7", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a63 : Art := ⟨"5:8", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1469».a64 : Art := ⟨"6:1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a65 : Art := ⟨"6:2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-1469».a66 : Art := ⟨"6:3", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-1469».a67 : Art := ⟨"6:4", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce)]⟩
noncomputable def «sfs-1991-1469».a68 : Art := ⟨"6:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a69 : Art := ⟨"6:6", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a70 : Art := ⟨"6:7", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a71 : Art := ⟨"6:8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a72 : Art := ⟨"6:9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a73 : Art := ⟨"7:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a74 : Art := ⟨"7:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a75 : Art := ⟨"7:3", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a76 : Art := ⟨"7:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a77 : Art := ⟨"7:5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a78 : Art := ⟨"7:6", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a79 : Art := ⟨"7:7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a80 : Art := ⟨"8:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a81 : Art := ⟨"8:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a82 : Art := ⟨"8:3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a83 : Art := ⟨"8:4", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1469».a84 : Art := ⟨"8:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a85 : Art := ⟨"8:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a86 : Art := ⟨"9:1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1469».a87 : Art := ⟨"9:2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1469».a88 : Art := ⟨"9:3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a89 : Art := ⟨"9:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a90 : Art := ⟨"9:5", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1469».a91 : Art := ⟨"9:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a92 : Art := ⟨"9:7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a93 : Art := ⟨"10:1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a94 : Art := ⟨"11:1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce)]⟩
noncomputable def «sfs-1991-1469».a95 : Art := ⟨"11:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a96 : Art := ⟨"11:3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce)]⟩
noncomputable def «sfs-1991-1469».a97 : Art := ⟨"11:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a98 : Art := ⟨"11:5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a99 : Art := ⟨"11:6", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a100 : Art := ⟨"11:7", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1469».a101 : Art := ⟨"12:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a102 : Art := ⟨"12:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a103 : Art := ⟨"12:3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».a104 : Art := ⟨"12:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1469».act : Act := ⟨"sfs-1991-1469", .inForce, 1991, [«sfs-1991-1469».a0, «sfs-1991-1469».a1, «sfs-1991-1469».a2, «sfs-1991-1469».a3, «sfs-1991-1469».a4, «sfs-1991-1469».a5, «sfs-1991-1469».a6, «sfs-1991-1469».a7, «sfs-1991-1469».a8, «sfs-1991-1469».a9, «sfs-1991-1469».a10, «sfs-1991-1469».a11, «sfs-1991-1469».a12, «sfs-1991-1469».a13, «sfs-1991-1469».a14, «sfs-1991-1469».a15, «sfs-1991-1469».a16, «sfs-1991-1469».a17, «sfs-1991-1469».a18, «sfs-1991-1469».a19, «sfs-1991-1469».a20, «sfs-1991-1469».a21, «sfs-1991-1469».a22, «sfs-1991-1469».a23, «sfs-1991-1469».a24, «sfs-1991-1469».a25, «sfs-1991-1469».a26, «sfs-1991-1469».a27, «sfs-1991-1469».a28, «sfs-1991-1469».a29, «sfs-1991-1469».a30, «sfs-1991-1469».a31, «sfs-1991-1469».a32, «sfs-1991-1469».a33, «sfs-1991-1469».a34, «sfs-1991-1469».a35, «sfs-1991-1469».a36, «sfs-1991-1469».a37, «sfs-1991-1469».a38, «sfs-1991-1469».a39, «sfs-1991-1469».a40, «sfs-1991-1469».a41, «sfs-1991-1469».a42, «sfs-1991-1469».a43, «sfs-1991-1469».a44, «sfs-1991-1469».a45, «sfs-1991-1469».a46, «sfs-1991-1469».a47, «sfs-1991-1469».a48, «sfs-1991-1469».a49, «sfs-1991-1469».a50, «sfs-1991-1469».a51, «sfs-1991-1469».a52, «sfs-1991-1469».a53, «sfs-1991-1469».a54, «sfs-1991-1469».a55, «sfs-1991-1469».a56, «sfs-1991-1469».a57, «sfs-1991-1469».a58, «sfs-1991-1469».a59, «sfs-1991-1469».a60, «sfs-1991-1469».a61, «sfs-1991-1469».a62, «sfs-1991-1469».a63, «sfs-1991-1469».a64, «sfs-1991-1469».a65, «sfs-1991-1469».a66, «sfs-1991-1469».a67, «sfs-1991-1469».a68, «sfs-1991-1469».a69, «sfs-1991-1469».a70, «sfs-1991-1469».a71, «sfs-1991-1469».a72, «sfs-1991-1469».a73, «sfs-1991-1469».a74, «sfs-1991-1469».a75, «sfs-1991-1469».a76, «sfs-1991-1469».a77, «sfs-1991-1469».a78, «sfs-1991-1469».a79, «sfs-1991-1469».a80, «sfs-1991-1469».a81, «sfs-1991-1469».a82, «sfs-1991-1469».a83, «sfs-1991-1469».a84, «sfs-1991-1469».a85, «sfs-1991-1469».a86, «sfs-1991-1469».a87, «sfs-1991-1469».a88, «sfs-1991-1469».a89, «sfs-1991-1469».a90, «sfs-1991-1469».a91, «sfs-1991-1469».a92, «sfs-1991-1469».a93, «sfs-1991-1469».a94, «sfs-1991-1469».a95, «sfs-1991-1469».a96, «sfs-1991-1469».a97, «sfs-1991-1469».a98, «sfs-1991-1469».a99, «sfs-1991-1469».a100, «sfs-1991-1469».a101, «sfs-1991-1469».a102, «sfs-1991-1469».a103, «sfs-1991-1469».a104]⟩

noncomputable def «sfs-1991-1472».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1472».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce), ("st-1/p-8", .inForce), ("st-1/p-9", .inForce), ("st-1/p-10", .inForce), ("st-1/p-11", .inForce), ("st-1/p-12", .inForce), ("st-1/p-13", .inForce), ("st-1/p-14", .inForce), ("st-1/p-15", .inForce), ("st-1/p-16", .inForce), ("st-1/p-17", .inForce), ("st-1/p-18", .inForce), ("st-1/p-19", .inForce), ("st-1/p-20", .inForce), ("st-1/p-21", .inForce), ("st-1/p-22", .inForce), ("st-1/p-23", .inForce)]⟩
noncomputable def «sfs-1991-1472».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1472».a3 : Art := ⟨"4", .repealed, []⟩
noncomputable def «sfs-1991-1472».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1472».a5 : Art := ⟨"6", .repealed, []⟩
noncomputable def «sfs-1991-1472».a6 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1472».a7 : Art := ⟨"8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1472».a8 : Art := ⟨"9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1472».a9 : Art := ⟨"10", .repealed, []⟩
noncomputable def «sfs-1991-1472».a10 : Art := ⟨"11", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1472».a11 : Art := ⟨"11a", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1472».a12 : Art := ⟨"11b", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1472».a13 : Art := ⟨"12", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1472».a14 : Art := ⟨"13", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1472».a15 : Art := ⟨"14", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1472».a16 : Art := ⟨"15", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1472».a17 : Art := ⟨"16", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1472».a18 : Art := ⟨"17", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1472».a19 : Art := ⟨"18", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1472».a20 : Art := ⟨"19", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1472».a21 : Art := ⟨"20", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1472».a22 : Art := ⟨"21", .repealed, []⟩
noncomputable def «sfs-1991-1472».a23 : Art := ⟨"22", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1472».act : Act := ⟨"sfs-1991-1472", .inForce, 1991, [«sfs-1991-1472».a0, «sfs-1991-1472».a1, «sfs-1991-1472».a2, «sfs-1991-1472».a3, «sfs-1991-1472».a4, «sfs-1991-1472».a5, «sfs-1991-1472».a6, «sfs-1991-1472».a7, «sfs-1991-1472».a8, «sfs-1991-1472».a9, «sfs-1991-1472».a10, «sfs-1991-1472».a11, «sfs-1991-1472».a12, «sfs-1991-1472».a13, «sfs-1991-1472».a14, «sfs-1991-1472».a15, «sfs-1991-1472».a16, «sfs-1991-1472».a17, «sfs-1991-1472».a18, «sfs-1991-1472».a19, «sfs-1991-1472».a20, «sfs-1991-1472».a21, «sfs-1991-1472».a22, «sfs-1991-1472».a23]⟩

noncomputable def «sfs-1991-1481».act : Act := ⟨"sfs-1991-1481", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1482».act : Act := ⟨"sfs-1991-1482", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1483».act : Act := ⟨"sfs-1991-1483", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1488».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1488».a1 : Art := ⟨"2", .repealed, []⟩
noncomputable def «sfs-1991-1488».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1488».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce), ("st-9", .inForce), ("st-10", .inForce)]⟩
noncomputable def «sfs-1991-1488».act : Act := ⟨"sfs-1991-1488", .inForce, 1991, [«sfs-1991-1488».a0, «sfs-1991-1488».a1, «sfs-1991-1488».a2, «sfs-1991-1488».a3]⟩

noncomputable def «sfs-1991-1492».act : Act := ⟨"sfs-1991-1492", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1498».act : Act := ⟨"sfs-1991-1498", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1499».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce), ("st-9", .inForce), ("st-10", .inForce), ("st-11", .inForce), ("st-12", .inForce), ("st-13", .inForce), ("st-14", .inForce), ("st-15", .inForce), ("st-16", .inForce), ("st-17", .inForce), ("st-18", .inForce), ("st-19", .inForce), ("st-20", .inForce), ("st-21", .inForce)]⟩
noncomputable def «sfs-1991-1499».act : Act := ⟨"sfs-1991-1499", .inForce, 1991, [«sfs-1991-1499».a0]⟩

noncomputable def «sfs-1991-1510».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1510».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1510».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce)]⟩
noncomputable def «sfs-1991-1510».act : Act := ⟨"sfs-1991-1510", .inForce, 1991, [«sfs-1991-1510».a0, «sfs-1991-1510».a1, «sfs-1991-1510».a2]⟩

noncomputable def «sfs-1991-1512».act : Act := ⟨"sfs-1991-1512", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1515».act : Act := ⟨"sfs-1991-1515", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1516».act : Act := ⟨"sfs-1991-1516", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1518».act : Act := ⟨"sfs-1991-1518", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1520».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1520».act : Act := ⟨"sfs-1991-1520", .inForce, 1991, [«sfs-1991-1520».a0]⟩

noncomputable def «sfs-1991-1524».act : Act := ⟨"sfs-1991-1524", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1525».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1525».act : Act := ⟨"sfs-1991-1525", .inForce, 1991, [«sfs-1991-1525».a0]⟩

noncomputable def «sfs-1991-1559».a0 : Art := ⟨"1:1", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce), ("st-1/p-8", .inForce), ("st-1/p-9", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a1 : Art := ⟨"1:2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a2 : Art := ⟨"2:1", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce)]⟩
noncomputable def «sfs-1991-1559».a3 : Art := ⟨"2:2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-2/p-4", .inForce), ("st-2/p-5", .inForce), ("st-2/p-6", .inForce), ("st-2/p-7", .inForce)]⟩
noncomputable def «sfs-1991-1559».a4 : Art := ⟨"2:3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a5 : Art := ⟨"2:4", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a6 : Art := ⟨"2:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a7 : Art := ⟨"2:6", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a8 : Art := ⟨"2:7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a9 : Art := ⟨"2:8", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a10 : Art := ⟨"2:9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a11 : Art := ⟨"2:10", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a12 : Art := ⟨"2:11", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a13 : Art := ⟨"3:1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1559».a14 : Art := ⟨"3:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a15 : Art := ⟨"3:3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a16 : Art := ⟨"3:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a17 : Art := ⟨"3:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a18 : Art := ⟨"3:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a19 : Art := ⟨"3:6a", .repealed, []⟩
noncomputable def «sfs-1991-1559».a20 : Art := ⟨"3:6b", .repealed, []⟩
noncomputable def «sfs-1991-1559».a21 : Art := ⟨"3:6c", .repealed, []⟩
noncomputable def «sfs-1991-1559».a22 : Art := ⟨"3:6d", .repealed, []⟩
noncomputable def «sfs-1991-1559».a23 : Art := ⟨"3:7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1559».a24 : Art := ⟨"3:8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a25 : Art := ⟨"3:9", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a26 : Art := ⟨"3:10", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a27 : Art := ⟨"3:11", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a28 : Art := ⟨"3:12", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a29 : Art := ⟨"3:13", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a30 : Art := ⟨"3:14", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a31 : Art := ⟨"3:15", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a32 : Art := ⟨"3:16", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a33 : Art := ⟨"3:17", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a34 : Art := ⟨"3:18", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1559».a35 : Art := ⟨"3:19", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1559».a36 : Art := ⟨"3:20", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a37 : Art := ⟨"3:21", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1559».a38 : Art := ⟨"3:22", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a39 : Art := ⟨"3:23", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a40 : Art := ⟨"3:24", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a41 : Art := ⟨"3:25", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a42 : Art := ⟨"3:26", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a43 : Art := ⟨"3:27", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce)]⟩
noncomputable def «sfs-1991-1559».a44 : Art := ⟨"3:28", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a45 : Art := ⟨"3:29", .repealed, []⟩
noncomputable def «sfs-1991-1559».a46 : Art := ⟨"3:30", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1559».a47 : Art := ⟨"4:1", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1559».a48 : Art := ⟨"4:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a49 : Art := ⟨"4:3", .repealed, []⟩
noncomputable def «sfs-1991-1559».a50 : Art := ⟨"5:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a51 : Art := ⟨"5:2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1559».a52 : Art := ⟨"5:3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1559».a53 : Art := ⟨"5:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a54 : Art := ⟨"5:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a55 : Art := ⟨"5:6", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1559».a56 : Art := ⟨"5:7", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a57 : Art := ⟨"5:8", .repealed, []⟩
noncomputable def «sfs-1991-1559».a58 : Art := ⟨"5:9", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a59 : Art := ⟨"6:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a60 : Art := ⟨"6:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a61 : Art := ⟨"6:3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a62 : Art := ⟨"7:1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a63 : Art := ⟨"7:2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1559».a64 : Art := ⟨"7:3", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a65 : Art := ⟨"7:3a", .repealed, []⟩
noncomputable def «sfs-1991-1559».a66 : Art := ⟨"7:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a67 : Art := ⟨"7:5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a68 : Art := ⟨"7:6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a69 : Art := ⟨"7:7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1559».a70 : Art := ⟨"7:7a", .repealed, []⟩
noncomputable def «sfs-1991-1559».a71 : Art := ⟨"7:8", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a72 : Art := ⟨"7:9", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a73 : Art := ⟨"8:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a74 : Art := ⟨"8:2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a75 : Art := ⟨"8:3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a76 : Art := ⟨"8:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a77 : Art := ⟨"8:5", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a78 : Art := ⟨"8:6", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a79 : Art := ⟨"8:7", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a80 : Art := ⟨"9:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a81 : Art := ⟨"9:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a82 : Art := ⟨"9:3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a83 : Art := ⟨"9:4", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a84 : Art := ⟨"9:5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a85 : Art := ⟨"9:6", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a86 : Art := ⟨"9:7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1559».a87 : Art := ⟨"10:1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».a88 : Art := ⟨"10:2", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1559».a89 : Art := ⟨"10:3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1559».a90 : Art := ⟨"10:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a91 : Art := ⟨"11:1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a92 : Art := ⟨"11:2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a93 : Art := ⟨"11:3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a94 : Art := ⟨"11:4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1559».a95 : Art := ⟨"11:5", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-3", .inForce), ("st-3/p-1", .inForce), ("st-3/p-2", .inForce), ("st-3/p-3", .inForce), ("st-3/p-4", .inForce), ("st-4", .inForce), ("st-4/p-1", .inForce), ("st-4/p-2", .inForce)]⟩
noncomputable def «sfs-1991-1559».act : Act := ⟨"sfs-1991-1559", .inForce, 1991, [«sfs-1991-1559».a0, «sfs-1991-1559».a1, «sfs-1991-1559».a2, «sfs-1991-1559».a3, «sfs-1991-1559».a4, «sfs-1991-1559».a5, «sfs-1991-1559».a6, «sfs-1991-1559».a7, «sfs-1991-1559».a8, «sfs-1991-1559».a9, «sfs-1991-1559».a10, «sfs-1991-1559».a11, «sfs-1991-1559».a12, «sfs-1991-1559».a13, «sfs-1991-1559».a14, «sfs-1991-1559».a15, «sfs-1991-1559».a16, «sfs-1991-1559».a17, «sfs-1991-1559».a18, «sfs-1991-1559».a19, «sfs-1991-1559».a20, «sfs-1991-1559».a21, «sfs-1991-1559».a22, «sfs-1991-1559».a23, «sfs-1991-1559».a24, «sfs-1991-1559».a25, «sfs-1991-1559».a26, «sfs-1991-1559».a27, «sfs-1991-1559».a28, «sfs-1991-1559».a29, «sfs-1991-1559».a30, «sfs-1991-1559».a31, «sfs-1991-1559».a32, «sfs-1991-1559».a33, «sfs-1991-1559».a34, «sfs-1991-1559».a35, «sfs-1991-1559».a36, «sfs-1991-1559».a37, «sfs-1991-1559».a38, «sfs-1991-1559».a39, «sfs-1991-1559».a40, «sfs-1991-1559».a41, «sfs-1991-1559».a42, «sfs-1991-1559».a43, «sfs-1991-1559».a44, «sfs-1991-1559».a45, «sfs-1991-1559».a46, «sfs-1991-1559».a47, «sfs-1991-1559».a48, «sfs-1991-1559».a49, «sfs-1991-1559».a50, «sfs-1991-1559».a51, «sfs-1991-1559».a52, «sfs-1991-1559».a53, «sfs-1991-1559».a54, «sfs-1991-1559».a55, «sfs-1991-1559».a56, «sfs-1991-1559».a57, «sfs-1991-1559».a58, «sfs-1991-1559».a59, «sfs-1991-1559».a60, «sfs-1991-1559».a61, «sfs-1991-1559».a62, «sfs-1991-1559».a63, «sfs-1991-1559».a64, «sfs-1991-1559».a65, «sfs-1991-1559».a66, «sfs-1991-1559».a67, «sfs-1991-1559».a68, «sfs-1991-1559».a69, «sfs-1991-1559».a70, «sfs-1991-1559».a71, «sfs-1991-1559».a72, «sfs-1991-1559».a73, «sfs-1991-1559».a74, «sfs-1991-1559».a75, «sfs-1991-1559».a76, «sfs-1991-1559».a77, «sfs-1991-1559».a78, «sfs-1991-1559».a79, «sfs-1991-1559».a80, «sfs-1991-1559».a81, «sfs-1991-1559».a82, «sfs-1991-1559».a83, «sfs-1991-1559».a84, «sfs-1991-1559».a85, «sfs-1991-1559».a86, «sfs-1991-1559».a87, «sfs-1991-1559».a88, «sfs-1991-1559».a89, «sfs-1991-1559».a90, «sfs-1991-1559».a91, «sfs-1991-1559».a92, «sfs-1991-1559».a93, «sfs-1991-1559».a94, «sfs-1991-1559».a95]⟩

noncomputable def «sfs-1991-1583».act : Act := ⟨"sfs-1991-1583", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1712».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1712».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1712».act : Act := ⟨"sfs-1991-1712", .inForce, 1991, [«sfs-1991-1712».a0, «sfs-1991-1712».a1]⟩

noncomputable def «sfs-1991-1736».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1736».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1736».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1736».act : Act := ⟨"sfs-1991-1736", .inForce, 1991, [«sfs-1991-1736».a0, «sfs-1991-1736».a1, «sfs-1991-1736».a2]⟩

noncomputable def «sfs-1991-1742».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-1742».act : Act := ⟨"sfs-1991-1742", .inForce, 1991, [«sfs-1991-1742».a0]⟩

noncomputable def «sfs-1991-1749».act : Act := ⟨"sfs-1991-1749", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1750».act : Act := ⟨"sfs-1991-1750", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1751».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1751».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1751».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1751».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1751».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1751».act : Act := ⟨"sfs-1991-1751", .inForce, 1991, [«sfs-1991-1751».a0, «sfs-1991-1751».a1, «sfs-1991-1751».a2, «sfs-1991-1751».a3, «sfs-1991-1751».a4]⟩

noncomputable def «sfs-1991-1754».act : Act := ⟨"sfs-1991-1754", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1782».act : Act := ⟨"sfs-1991-1782", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1783».act : Act := ⟨"sfs-1991-1783", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1803».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1803».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1803».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1803».act : Act := ⟨"sfs-1991-1803", .inForce, 1991, [«sfs-1991-1803».a0, «sfs-1991-1803».a1, «sfs-1991-1803».a2]⟩

noncomputable def «sfs-1991-1809».act : Act := ⟨"sfs-1991-1809", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1812».act : Act := ⟨"sfs-1991-1812", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1817».act : Act := ⟨"sfs-1991-1817", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1824».act : Act := ⟨"sfs-1991-1824", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1867».act : Act := ⟨"sfs-1991-1867", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1870».act : Act := ⟨"sfs-1991-1870", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1876».act : Act := ⟨"sfs-1991-1876", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1877».act : Act := ⟨"sfs-1991-1877", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1881».act : Act := ⟨"sfs-1991-1881", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1886».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1886».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1886».a2 : Art := ⟨"3", .repealed, []⟩
noncomputable def «sfs-1991-1886».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1886».act : Act := ⟨"sfs-1991-1886", .inForce, 1991, [«sfs-1991-1886».a0, «sfs-1991-1886».a1, «sfs-1991-1886».a2, «sfs-1991-1886».a3]⟩

noncomputable def «sfs-1991-1919».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1919».act : Act := ⟨"sfs-1991-1919", .inForce, 1991, [«sfs-1991-1919».a0]⟩

noncomputable def «sfs-1991-1923».act : Act := ⟨"sfs-1991-1923", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1924».act : Act := ⟨"sfs-1991-1924", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1926».act : Act := ⟨"sfs-1991-1926", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1931».act : Act := ⟨"sfs-1991-1931", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1933».act : Act := ⟨"sfs-1991-1933", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1934».act : Act := ⟨"sfs-1991-1934", .repealed, 1991, []⟩

noncomputable def «sfs-1991-1969».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce)]⟩
noncomputable def «sfs-1991-1969».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-1/p-1", .inForce), ("st-1/p-2", .inForce), ("st-1/p-3", .inForce), ("st-1/p-4", .inForce), ("st-1/p-5", .inForce), ("st-1/p-6", .inForce), ("st-1/p-7", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-1969».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1969».a3 : Art := ⟨"3a", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1969».a4 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-1969».a5 : Art := ⟨"5", .repealed, []⟩
noncomputable def «sfs-1991-1969».a6 : Art := ⟨"6", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-1969».act : Act := ⟨"sfs-1991-1969", .inForce, 1991, [«sfs-1991-1969».a0, «sfs-1991-1969».a1, «sfs-1991-1969».a2, «sfs-1991-1969».a3, «sfs-1991-1969».a4, «sfs-1991-1969».a5, «sfs-1991-1969».a6]⟩

noncomputable def «sfs-1991-1999».act : Act := ⟨"sfs-1991-1999", .repealed, 1991, []⟩

noncomputable def «sfs-1991-2013».act : Act := ⟨"sfs-1991-2013", .repealed, 1991, []⟩

noncomputable def «sfs-1991-2014».act : Act := ⟨"sfs-1991-2014", .repealed, 1991, []⟩

noncomputable def «sfs-1991-2027».act : Act := ⟨"sfs-1991-2027", .repealed, 1991, []⟩

noncomputable def «sfs-1991-2040».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce), ("st-5", .inForce), ("st-6", .inForce), ("st-7", .inForce), ("st-8", .inForce), ("st-9", .inForce)]⟩
noncomputable def «sfs-1991-2040».act : Act := ⟨"sfs-1991-2040", .inForce, 1991, [«sfs-1991-2040».a0]⟩

noncomputable def «sfs-1991-2041».a0 : Art := ⟨"1", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-2041».a1 : Art := ⟨"2", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-2041».a2 : Art := ⟨"3", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-2041».a3 : Art := ⟨"4", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-2/p-1", .inForce), ("st-2/p-2", .inForce), ("st-2/p-3", .inForce), ("st-2/p-4", .inForce), ("st-2/p-5", .inForce)]⟩
noncomputable def «sfs-1991-2041».a4 : Art := ⟨"5", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-2041».a5 : Art := ⟨"6", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-2041».a6 : Art := ⟨"7", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce), ("st-4", .inForce)]⟩
noncomputable def «sfs-1991-2041».a7 : Art := ⟨"7a", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-2041».a8 : Art := ⟨"8", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-2041».a9 : Art := ⟨"9", .inForce, [("st-1", .inForce), ("st-2", .inForce)]⟩
noncomputable def «sfs-1991-2041».a10 : Art := ⟨"10", .inForce, [("st-1", .inForce)]⟩
noncomputable def «sfs-1991-2041».act : Act := ⟨"sfs-1991-2041", .inForce, 1991, [«sfs-1991-2041».a0, «sfs-1991-2041».a1, «sfs-1991-2041».a2, «sfs-1991-2041».a3, «sfs-1991-2041».a4, «sfs-1991-2041».a5, «sfs-1991-2041».a6, «sfs-1991-2041».a7, «sfs-1991-2041».a8, «sfs-1991-2041».a9, «sfs-1991-2041».a10]⟩

noncomputable def «sfs-1991-2046».a0 : Art := ⟨"ingress", .inForce, [("st-1", .inForce), ("st-2", .inForce), ("st-3", .inForce)]⟩
noncomputable def «sfs-1991-2046».act : Act := ⟨"sfs-1991-2046", .inForce, 1991, [«sfs-1991-2046».a0]⟩

noncomputable def «sfs-1991-2047».act : Act := ⟨"sfs-1991-2047", .repealed, 1991, []⟩

end SweLaw.S.y1991
