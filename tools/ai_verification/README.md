# Moved: `tools/ai_verification/` → [`tools/ai_read/`](../ai_read/)

This folder was renamed in PR #23. The scripts produce AI-read results that are
**not proved**, so the old name "verification" was dropped.

| Old path | New path |
|---|---|
| `tools/ai_verification/haiku_instructions.md` | [`tools/ai_read/haiku_instructions.md`](../ai_read/haiku_instructions.md) |
| `tools/ai_verification/make_batches.py` | [`tools/ai_read/make_batches.py`](../ai_read/make_batches.py) |
| `tools/ai_verification/prefetch_paragraphs.py` | [`tools/ai_read/prefetch_paragraphs.py`](../ai_read/prefetch_paragraphs.py) |

Their output moved from `results/ai_verification/` to
[`results/ai_read/`](../../results/ai_read/) (`verdicts.csv` →
`verdicts_ai_read_unproved.csv`). See [`AI_READ_UNPROVED.md`](../../AI_READ_UNPROVED.md).
