import SweLaw.Kernel.Fault
import SweLaw.S.y1990
import SweLaw.S.y1999
import SweLaw.S.y2002
import SweLaw.S.y2003
import SweLaw.S.y2004
import SweLaw.S.y2010
import SweLaw.S.y2016
import SweLaw.S.y2017
import SweLaw.S.y2018
import SweLaw.S.y2020
import SweLaw.S.y2021
import SweLaw.S.y2022
import SweLaw.S.y2023
import SweLaw.S.y2024
import SweLaw.S.y2025
import SweLaw.S.y2026

namespace SweLaw.F.F9
open SweLaw

noncomputable def faults : List Fault := [
  ⟨"ea2121ebbea8", .refToInactive, ⟨SweLaw.S.y2023.cat, 22, "sfs-2023-233", some 19, "20", "st-2", some 5⟩, "förordningen (2022:1872)", .actInactive SweLaw.S.y2022.cat 187 "sfs-2022-1872", "20 § SFS 2023:233 stycke 2 cites Förordning (2022:1872) om elstöd till konsumenter för oktober 2021-september 2022, which is time-limited until 2024-01-01."⟩,
  ⟨"d60e760eb6ed", .refToInactive, ⟨SweLaw.S.y2023.cat, 64, "sfs-2023-587", some 0, "1", "st-1", some 0⟩, "8 § lagen (2017:1200)", .actInactive SweLaw.S.y2017.cat 109 "sfs-2017-1200", "1 § SFS 2023:587 stycke 1 cites Lag (2017:1200) om skatt på flygresor, which is repealed."⟩,
  ⟨"2a3b9f5b234d", .refToInactive, ⟨SweLaw.S.y2023.cat, 5, "sfs-2023-66", some 18, "19", "st-1", some 0⟩, "förordningen (2022:1363)", .actInactive SweLaw.S.y2022.cat 130 "sfs-2022-1363", "19 § SFS 2023:66 stycke 1 cites Förordning (2022:1363) om statligt stöd för ökade bränslekostnader för yrkesfiskare, which is repealed."⟩,
  ⟨"691a35386550", .refToInactive, ⟨SweLaw.S.y2023.cat, 5, "sfs-2023-66", some 16, "17", "st-1", some 0⟩, "förordningen (2022:1363)", .actInactive SweLaw.S.y2022.cat 130 "sfs-2022-1363", "17 § SFS 2023:66 stycke 1 cites Förordning (2022:1363) om statligt stöd för ökade bränslekostnader för yrkesfiskare, which is repealed."⟩,
  ⟨"b8ba3cc4e85e", .refToInactive, ⟨SweLaw.S.y2023.cat, 5, "sfs-2023-66", some 20, "21", "st-1", some 0⟩, "förordningen (2022:1363)", .actInactive SweLaw.S.y2022.cat 130 "sfs-2022-1363", "21 § SFS 2023:66 stycke 1 cites Förordning (2022:1363) om statligt stöd för ökade bränslekostnader för yrkesfiskare, which is repealed."⟩,
  ⟨"2203eee16e93", .refToInactive, ⟨SweLaw.S.y2023.cat, 84, "sfs-2023-677", some 3, "4", "st-2", some 4⟩, "lagen (2002:444)", .actInactive SweLaw.S.y2002.cat 47 "sfs-2002-444", "4 § SFS 2023:677 stycke 2 cites Lag (2002:444) om straff för finansiering av särskilt allvarlig brottslighet i vissa fall, which is repealed."⟩,
  ⟨"c9c7ce367d95", .refToInactive, ⟨SweLaw.S.y2023.cat, 84, "sfs-2023-677", some 3, "4", "st-2", some 4⟩, "lagen (2003:148)", .actInactive SweLaw.S.y2003.cat 23 "sfs-2003-148", "4 § SFS 2023:677 stycke 2 cites Lag (2003:148) om straff för terroristbrott, which is repealed."⟩,
  ⟨"efd98afc9f02", .refToInactive, ⟨SweLaw.S.y2023.cat, 84, "sfs-2023-677", some 3, "4", "st-2", some 4⟩, "lagen (2010:299)", .actInactive SweLaw.S.y2010.cat 23 "sfs-2010-299", "4 § SFS 2023:677 stycke 2 cites Lag (2010:299) om straff för offentlig uppmaning, rekrytering och utbildning avseende terroristbrott och annan särskilt allvarlig brottslighet, which is repealed."⟩,
  ⟨"09416943b974", .refToInactive, ⟨SweLaw.S.y2023.cat, 91, "sfs-2023-713", some 0, "1", "st-1", some 0⟩, "16 § första stycket förordningen (1990:1361)", .actInactive SweLaw.S.y1990.cat 189 "sfs-1990-1361", "1 § SFS 2023:713 stycke 1 cites Förordning (1990:1361) om lån till hemutrustning för flyktingar och vissa andra utlänningar, which is repealed."⟩,
  ⟨"83ef98ee009d", .refToInactive, ⟨SweLaw.S.y2023.cat, 95, "sfs-2023-727", some 6, "7", "st-1", some 0⟩, "förordningen (2022:1363)", .actInactive SweLaw.S.y2022.cat 130 "sfs-2022-1363", "7 § SFS 2023:727 stycke 1 cites Förordning (2022:1363) om statligt stöd för ökade bränslekostnader för yrkesfiskare, which is repealed."⟩,
  ⟨"5d2b7a494867", .refToInactive, ⟨SweLaw.S.y2023.cat, 103, "sfs-2023-844", some 1, "2", "st-1", some 0⟩, "förordningen (2021:1205)", .actInactive SweLaw.S.y2021.cat 145 "sfs-2021-1205", "2 § SFS 2023:844 stycke 1 cites Förordning (2021:1205) om stöd för tidningsdistribution med anledning av övergången till utdelning av post varannan dag, which is time-limited until 2026-01-01."⟩,
  ⟨"bc104d5f0519", .refToInactive, ⟨SweLaw.S.y2023.cat, 103, "sfs-2023-844", some 20, "19", "st-1", some 0⟩, "förordningen (2021:1205)", .actInactive SweLaw.S.y2021.cat 145 "sfs-2021-1205", "19 § SFS 2023:844 stycke 1 cites Förordning (2021:1205) om stöd för tidningsdistribution med anledning av övergången till utdelning av post varannan dag, which is time-limited until 2026-01-01."⟩,
  ⟨"dfc63a7d1a0d", .refToInactive, ⟨SweLaw.S.y2023.cat, 108, "sfs-2023-909", some 31, "30", "st-5", some 10⟩, "16 § förordningen (1990:1361)", .actInactive SweLaw.S.y1990.cat 189 "sfs-1990-1361", "30 § SFS 2023:909 stycke 5 cites Förordning (1990:1361) om lån till hemutrustning för flyktingar och vissa andra utlänningar, which is repealed."⟩,
  ⟨"fc619fd0e4c3", .refToInactive, ⟨SweLaw.S.y2024.cat, 108, "sfs-2024-1124", some 0, "1", "st-1", some 0⟩, "16 § första stycket förordningen (1990:1361)", .actInactive SweLaw.S.y1990.cat 189 "sfs-1990-1361", "1 § SFS 2024:1124 stycke 1 cites Förordning (1990:1361) om lån till hemutrustning för flyktingar och vissa andra utlänningar, which is repealed."⟩,
  ⟨"5f5aec9534f7", .refToInactive, ⟨SweLaw.S.y2025.cat, 94, "sfs-2025-1249", some 0, "1", "st-1", some 0⟩, "16 § första stycket förordningen (1990:1361)", .actInactive SweLaw.S.y1990.cat 189 "sfs-1990-1361", "1 § SFS 2025:1249 stycke 1 cites Förordning (1990:1361) om lån till hemutrustning för flyktingar och vissa andra utlänningar, which is repealed."⟩,
  ⟨"275e81771907", .refToInactive, ⟨SweLaw.S.y2025.cat, 98, "sfs-2025-1257", some 0, "1", "st-1", some 0⟩, "19 § första stycket förordningen (2018:1118)", .actInactive SweLaw.S.y2018.cat 73 "sfs-2018-1118", "1 § SFS 2025:1257 stycke 1 cites Förordning (2018:1118) om körkortslån, which is repealed."⟩,
  ⟨"72938c57c4ef", .refToInactive, ⟨SweLaw.S.y2025.cat, 105, "sfs-2025-1334", some 9, "10", "st-1", some 0⟩, "lagen (2021:423)", .actInactive SweLaw.S.y2021.cat 48 "sfs-2021-423", "10 § SFS 2025:1334 stycke 1 cites Lag (2021:423) om särskild beräkning av vissa avgifter för arbetsgivare, which is time-limited until 2023-01-01."⟩,
  ⟨"c43be227b206", .refToInactive, ⟨SweLaw.S.y2025.cat, 105, "sfs-2025-1334", some 9, "10", "st-1", some 0⟩, "lagen (2016:1053)", .actInactive SweLaw.S.y2016.cat 128 "sfs-2016-1053", "10 § SFS 2025:1334 stycke 1 cites Lag (2016:1053) om särskild beräkning av vissa avgifter för växa-företag, which is repealed."⟩,
  ⟨"0fd7de1706db", .refToInactive, ⟨SweLaw.S.y2026.cat, 21, "sfs-2026-162", some 22, "6:1", "st-1", some 0⟩, "8 § andra stycket lagen (2004:1237)", .actInactive SweLaw.S.y2004.cat 123 "sfs-2004-1237", "6 kap. 1 § SFS 2026:162 stycke 1 cites Lag (2004:1237) om särskild sjukförsäkringsavgift, which is repealed."⟩,
  ⟨"66ffbe9b82a6", .refToInactive, ⟨SweLaw.S.y2026.cat, 21, "sfs-2026-162", some 53, "11:8", "st-1", some 0⟩, "förordningen (2021:273)", .actInactive SweLaw.S.y2021.cat 33 "sfs-2021-273", "11 kap. 8 § SFS 2026:162 stycke 1 cites Förordning (2021:273) om statligt stöd när vissa lokalhyresgäster fått rabatt på hyran under 2021, which is time-limited until 2022-01-01."⟩,
  ⟨"67a99b3af90b", .refToInactive, ⟨SweLaw.S.y2026.cat, 21, "sfs-2026-162", some 53, "11:8", "st-1", some 0⟩, "förordningen (2020:893)", .actInactive SweLaw.S.y2020.cat 90 "sfs-2020-893", "11 kap. 8 § SFS 2026:162 stycke 1 cites Förordning (2020:893) om omsättningsstöd till enskilda näringsidkare för mars-juli 2020, which is repealed."⟩,
  ⟨"9a4519532da4", .refToInactive, ⟨SweLaw.S.y2026.cat, 21, "sfs-2026-162", some 53, "11:8", "st-1", some 0⟩, "förordningen (2021:208)", .actInactive SweLaw.S.y2021.cat 25 "sfs-2021-208", "11 kap. 8 § SFS 2026:162 stycke 1 cites Förordning (2021:208) om omsättningsstöd till handelsbolag, which is repealed."⟩,
  ⟨"9edc0608d210", .refToInactive, ⟨SweLaw.S.y2026.cat, 21, "sfs-2026-162", some 23, "6:2", "st-1", some 0⟩, "47 kap. 11 b § inkomstskattelagen", .inactive ⟨SweLaw.S.y1999.cat, 152, "sfs-1999-1229", some 1436, "47:11b", "", none⟩, "6 kap. 2 § SFS 2026:162 stycke 1 cites 47 kap. 11b § SFS 1999:1229, a paragraph that har upphävts."⟩,
  ⟨"fa1e7ab024d0", .refToInactive, ⟨SweLaw.S.y2026.cat, 21, "sfs-2026-162", some 53, "11:8", "st-1", some 0⟩, "förordningen (2021:143)", .actInactive SweLaw.S.y2021.cat 19 "sfs-2021-143", "11 kap. 8 § SFS 2026:162 stycke 1 cites Förordning (2021:143) om omsättningsstöd till enskilda näringsidkare, which is repealed."⟩]

/-- Every fault here sits on a stycke that exists, and its evidence proves it from the structure. -/
theorem ok : faults.all Fault.ok = true := by decide +kernel

theorem proved : (faults.filter (·.evidence.proves)).length = 24 := by decide +kernel

end SweLaw.F.F9
