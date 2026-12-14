# Moved: `results/ai_verification/` → [`results/ai_read/`](../ai_read/)

This folder was renamed in PR #23 so the folder name says what the data is:
AI-read results that are **not proved**. Nothing in it is a Lean proof.

| Old path | New path |
|---|---|
| `results/ai_verification/verdicts.csv` | [`results/ai_read/verdicts_ai_read_unproved.csv`](../ai_read/verdicts_ai_read_unproved.csv) |
| `results/ai_verification/summary.json` | [`results/ai_read/summary.json`](../ai_read/summary.json) |

See [`AI_READ_UNPROVED.md`](../../AI_READ_UNPROVED.md) for what these results mean.
The tools that produced them moved to [`tools/ai_read/`](../../tools/ai_read/).
