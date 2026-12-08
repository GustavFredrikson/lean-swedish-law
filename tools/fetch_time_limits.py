"""Fetch the "tidsbestämd" (time-limited until) date of every SFS act in force from Riksdagen open data.

The consolidated texts in lexifina/sweden-law do not carry this field, but Riksdagen's dokumentstatus record does
(dokuppgift kod "tidsbestamd"). An act whose date has passed is no longer law, even if the register has no repeal.

    python3 tools/fetch_time_limits.py ../sweden-law data/time_limits.csv

Writes sfs,tidsbestamd,status for every act listed as in force in laws.csv. Needs network access to
data.riksdagen.se; this is the only step that does. The output is committed, so the rest of the pipeline is offline.
"""
import csv, json, os, sys, time, urllib.request
from concurrent.futures import ThreadPoolExecutor

SRC, OUT = sys.argv[1], sys.argv[2]


def doc_id(row):
    # source is https://data.riksdagen.se/dokument/sfs-1988-972.html
    return row["source"].rstrip("/").split("/")[-1].rsplit(".", 1)[0]


def fetch(row):
    url = f"https://data.riksdagen.se/dokumentstatus/{doc_id(row)}.json"
    for attempt in range(5):
        try:
            with urllib.request.urlopen(url, timeout=60) as r:
                d = json.loads(r.read().decode("utf-8"))["dokumentstatus"]
            up = {}
            for k in ("dokuppgift", "dokumentuppgift"):
                u = (d.get(k) or {}).get("uppgift") or []
                for x in (u if isinstance(u, list) else [u]):
                    up.setdefault(x.get("kod"), x.get("text") or "")
            return row["sfs"], (up.get("tidsbestamd") or "")[:10], "ok"
        except Exception as e:  # noqa: BLE001
            err = type(e).__name__
            time.sleep(2 * (attempt + 1))
    return row["sfs"], "", "error:" + err


def main():
    rows = [r for r in csv.DictReader(open(os.path.join(SRC, "laws.csv"), encoding="utf-8"))
            if r["status"].startswith("in force") and r["source"]]
    with ThreadPoolExecutor(6) as ex:
        res = list(ex.map(fetch, rows))
    res.sort()
    os.makedirs(os.path.dirname(OUT) or ".", exist_ok=True)
    with open(OUT, "w", newline="", encoding="utf-8") as fh:
        w = csv.writer(fh, lineterminator="\n")
        w.writerow(["sfs", "tidsbestamd", "fetch"])
        w.writerows(res)
    print(len(res), "acts;", sum(1 for r in res if r[1]), "time-limited;", sum(1 for r in res if r[2] != "ok"), "errors")


if __name__ == "__main__":
    main()
