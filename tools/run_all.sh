#!/bin/sh
# Rebuild everything from a clone of lexifina/sweden-law. No network beyond the clone, no language model.
#   tools/run_all.sh /path/to/sweden-law
set -e
SRC=${1:?path to a clone of lexifina/sweden-law}
HERE=$(cd "$(dirname "$0")/.." && pwd)
python3 -I "$HERE/tools/sfs_parse.py" "$SRC" "$HERE/build/structure.jsonl"
python3 -I "$HERE/tools/sfs_refs.py" "$HERE/build/structure.jsonl" "$HERE/build/refs.jsonl"
python3 -I "$HERE/tools/gen_lean.py" "$HERE"
python3 -I "$HERE/tools/redirects.py" "$SRC" "$HERE"
python3 -I "$HERE/tools/classify.py" "$HERE" "$SRC"
python3 -I "$HERE/tools/sfs_defs.py" "$HERE"
python3 -I "$HERE/tools/audit_def_conflicts.py" "$HERE"
python3 -I "$HERE/tools/terms_several_meanings.py" "$HERE"
python3 -I "$HERE/tools/sfs_time.py" "$SRC" "$HERE"
python3 -I "$HERE/tools/bemyndigande.py" "$SRC"
python3 -I "$HERE/tools/constitutional_audit.py"
python3 -I "$HERE/tools/sanctions.py"
python3 -I "$HERE/tools/stale_after_change.py" "$SRC"
python3 -I "$HERE/tools/build_site.py" "$HERE"
python3 -I "$HERE/tools/build_graph.py" "$HERE" "$SRC"
if command -v node >/dev/null 2>&1; then node "$HERE/tools/graph_layout.mjs"; fi
cd "$HERE" && lake build
