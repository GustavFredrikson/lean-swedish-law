"""Tests for tools/sfs_refs.py. Run: python3 -m unittest discover -s tools/tests"""
import json, os, subprocess, sys, tempfile, unittest

TOOLS = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SCRIPT = os.path.join(TOOLS, "sfs_refs.py")


def act(sfs, title, status="inForce", arts=()):
    return {"sfs": sfs, "id": "sfs-" + sfs.replace(":", "-"), "status": status, "title": title,
            "chaptered": False, "chapters": {}, "complete": True, "arts": list(arts)}


def art(aid, stycken, kap=None):
    subs = [[f"st-{i}"] for i in range(1, len(stycken) + 1)]
    return {"id": aid, "kap": kap, "par": aid, "status": "inForce", "stycken": stycken, "subs": subs}


def run_refs(acts):
    with tempfile.TemporaryDirectory() as d:
        inp, out = os.path.join(d, "structure.jsonl"), os.path.join(d, "refs.jsonl")
        with open(inp, "w", encoding="utf-8") as fh:
            for a in acts:
                fh.write(json.dumps(a, ensure_ascii=False) + "\n")
        subprocess.run([sys.executable, "-I", SCRIPT, inp, out], check=True, capture_output=True)
        with open(out, encoding="utf-8") as fh:
            return [json.loads(line) for line in fh]


class NamedActAfterParagraph(unittest.TestCase):
    """Issue #35: an act named with its number earlier in the stycke must not swallow a § reference that names
    its own act right after it (2007:979 1 g §, point c)."""

    STYCKE = ("1. det finns en påtaglig risk för brottslig verksamhet som innefattar\n\n"
              "b) synnerligen grovt narkotikabrott enligt 3 § andra stycket narkotikastrafflagen (1968:64),\n\n"
              "c) synnerligen grovt vapenbrott enligt 9 kap. 1 a § andra stycket vapenlagen (1996:67),")

    def setUp(self):
        self.refs = run_refs([
            act("2007:979", "Lag (2007:979) om åtgärder för att förhindra vissa särskilt allvarliga brott",
                arts=[art("1g", [self.STYCKE])]),
            act("1996:67", "Vapenlag (1996:67)", status="repealed"),
            act("1968:64", "Narkotikastrafflag (1968:64)", arts=[art("3", ["a", "b"])]),
        ])

    def test_full_reference_kept(self):
        vapen = [r for r in self.refs if r["dst"][0] == "sfs-1996-67"]
        self.assertEqual([r["words"] for r in vapen], ["9 kap. 1 a § andra stycket vapenlagen (1996:67)"])
        self.assertEqual(vapen[0]["scope"], "sfs")
        self.assertEqual(vapen[0]["result"], "actInactive")

    def test_earlier_reference_unchanged(self):
        narko = [r for r in self.refs if r["dst"][0] == "sfs-1968-64"]
        self.assertEqual([r["words"] for r in narko], ["3 § andra stycket narkotikastrafflagen (1968:64)"])
        self.assertEqual(narko[0]["result"], "ok")


class ActNamedBeforeStillSkipped(unittest.TestCase):
    """The lookback still holds when nothing after the § names an act: the § belongs to the act named before it."""

    def test_skipped(self):
        refs = run_refs([
            act("2020:1", "Lag (2020:1) om prov",
                arts=[art("1", ["Bestämmelserna i lagen (2011:1244) gäller, med undantag av 5 § om ränta."])]),
            act("2011:1244", "Skatteförfarandelag (2011:1244)", arts=[art("5", ["a"])]),
        ])
        self.assertEqual([r["words"] for r in refs], ["lagen (2011:1244)"])


if __name__ == "__main__":
    unittest.main()
