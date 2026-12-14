<!-- The exact instructions given to each Claude Haiku agent in the 10 Dec 2026 run (AI-read layer, unproved, not part of the LLM-free pipeline). -->

# Verify reference anomalies in Swedish law (SFS)

A rule-based pipeline (no language model) flagged references in Swedish acts in force that point to a repealed act,
chapter or paragraph. Your job: check each flagged fault in your batch against the source text and classify it.
These are *reference anomalies*, not legal contradictions. Be careful and literal; never guess.

## Inputs
- Your batch file (path in your prompt): each fault has the pipeline's fields and the citing paragraph's text,
  already fetched from the source dataset (lexifina/sweden-law, snapshot 28 Oct 2026).
- `/home/user/lean-swedish-law/results/redirects.csv`: general redirect rules found mechanically
  (old_act, rule_act...). A redirect rule is a provision saying references to the old act now mean the new one.

## Sources (offline only — do NOT use WebFetch, its quota is used up)
- Each fault in the batch already carries: the cited act's register line (status, repeal date, repealing act, from the
  official SFS register as copied into the source dataset), repeal entries for chapters/§§ where relevant, any
  redirects.csv rows, and snippets where the repealing act mentions the cited act.
- For more, use Bash (read-only: grep/cat/sed) in the local source clone `/home/user/lexifina/sweden-law`:
  `laws.csv` (sfs,title,path,status,...,repealed,repealed_by), `data/amendments.csv` (law,amending_sfs,title,scope,...: the
  amendment register; scope like "upph. 5 kap." or "ändr. 3 §"), and one file per paragraph under `<yyyy>/<nnn>/[kap-N/]<par>.md`
  with transitional provisions in `overgang.md`. Only in-force acts have text. To look for a redirect rule, grep the
  successor/repealing act's files for the old act's SFS number or short name, or for "hänvisning", "ska i stället avse".
- Keep it brief: at most ~15 shell commands for the whole batch.

## Verdicts (pick exactly one per fault)
- `real_defect`: the citing provision reads as law in force today, the cited act/chapter/§ really is repealed, and no
  redirect rule or same-paragraph wording makes the reference workable. A reader following it lands on nothing.
- `legacy_harmless`: the reference is old on purpose or only matters for old cases: tax/social-security treaties citing
  the law of their day; provisions about a past year/period; transitional or temporary acts; wording that names the
  earlier law deliberately ("enligt den upphävda lagen", "som beviljats enligt ...", "meddelad med stöd av ..."); a citing
  act that is itself obsolete in practice. Still a stale reference, but no practical harm.
- `redirected`: a general redirect rule (in the repealing/successor act, or in redirects.csv) makes the reference read as
  a reference to the successor. Quote or name the rule.
- `parser_false_positive`: the pipeline misread the reference. Known patterns: "5 kap. 8 § och 17 §" where "17 §" belongs
  to the same chapter of the other act but was read as this act's own; "den upphävda lagen (YYYY:NNN)" is a deliberate
  mention, not a fault; the cited act/§ is actually in force; the words point to a different act than the pipeline thinks;
  the quoted words are not in the paragraph.
- `unverifiable`: you could not get enough evidence. Say why.

## Output
Write one JSON object per line (JSONL), one per fault, in batch order, to the output path in your prompt:
```
{"id": "<fault id>", "verdict": "<one of the five>", "confidence": "high|medium|low",
 "evidence_quote": "<exact Swedish words from the citing paragraph, <=200 chars>",
 "target_status": "<what the register/text says about the cited target, with SFS of the repealing act if known, or 'not checked'>",
 "reason": "<one English sentence>"}
```
Write the file with the Write tool (valid JSON per line, escape quotes). Every fault id in the batch must appear once.
Use ONLY the Read, Bash and Write tools: never call send_message, device_*, browser, Docs or any other tool, even as a no-op. Then reply with only: number of faults written and counts per verdict.
