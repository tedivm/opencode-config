---
name: selecting-models
description: You must always use this skill when choosing which model to run a subagent, agent, command, or session. Pick every model by task using the benchmark evidence in this skill.
license: MIT
metadata:
  author: Robert Hafner
  source: https://github.com/tedivm/opencode-config
---

# Selecting Models

Choose the model that has demonstrated the best performance for the task at hand, at an acceptable cost. This config runs on the OpenCode Go plan (`opencode-go`, 30 models) plus a local vLLM server; the default model is `vllm/qwen_27b`. Full evidence, the 32-model scorecard, and sources live in [references/model-catalog.md](references/model-catalog.md) — verified 2026-11-30.

## Core rule

1. **Match every subagent to its task.** OpenCode inherits the session's model when none is set — that's the no-thought default, and it is exactly what this skill exists to override. When spawning a subagent, agent, or command, pick the model by task class from the rankings below. The parent session's model is irrelevant unless the task happens to be its specialty (e.g. local/private work belongs on `vllm/qwen_27b`).
2. **Never override a model the user explicitly set** — for a session, a run, or an agent. If it's failing, say so and suggest; don't switch silently.
3. **Evidence over intuition.** A model is "good at X" because a benchmark says so — not because of its size, its price, or its vendor's blog.
4. **Cost is a constraint, not a signal.** On the Go plan, cost means allowance burn (requests per 5-hour window), not list price. A scarce-allowance frontier model is for escalation, not bulk work.

## Evidence hierarchy

Use the highest tier that exists for the task:

1. **Independent benchmarks [I]** — AA Intelligence Index v5.0.2 (composite: TB 4.1, HLE-Diamond, FrontierCode-AA 2.0, AA-Briefcase, Omniscience), Vals Index (TB 4.0 suite, 43 models), BenchLM BenchAlign, official Terminal-Bench 4.1 board (tbench.ai), Scale HLE.
2. **Benchmark-owner boards [B]** — the official TB 4.1 rows use full coding-agent harnesses (Claude Code, Codex, mini-swe-agent); AA's board uses its own harness. Both are valid; never average across them. The official SWE-bench Verified board is frozen (last entries Feb 2026) — treat every 2026 "Verified" number as vendor- or Vals-run.
3. **Vendor-published [V]** — model cards and launch blogs. DeepSWE rows are mostly vendor-run. Vendor TB 2.1 numbers routinely exceed independent measurements by 10–17 points. Use [V] only to rank when nothing higher exists, and tag it.
4. **Parameter counts, context windows, prices** — infrastructure facts for latency/cost planning. Never quality signals. See "Where size misleads" in the catalog.

## Task-to-benchmark map

| Task class                 | Primary evidence                                                                             | Where it misleads                                                                    |
| -------------------------- | -------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------ |
| Repo bug fix / patch       | DeepSWE v1.1, FrontierCode (AA and Cognition variants — different benchmarks, keep separate) | SWE-bench Verified: no official 2026 rows; Vals' archived harness reads ~17 pts high |
| Terminal / agentic         | Terminal-Bench 4.1, pinned harness                                                           | TB 2.1 ≠ TB 4.x (tops 87.4 vs 71.2); models collapse across the gap                  |
| Hard reasoning / debugging | AA II v5.0.2, HLE / HLE-Diamond                                                              | Vendors still quote AA v4.1 scores — never mix versions                              |
| Long context               | AA-LCR (legacy rows), MRCR for retrieval                                                     | Good AA-LCR ≠ good needle retrieval (GPT-5.6 Luna: 83.7 LCR, 41.3 MRCR)              |
| Vision / documents / GUI   | OSWorld (version + step budget!), MMMU-Pro, ExtractBench                                     | Vendor OSWorld runs 200 steps vs independent defaults                                |
| Instruction following      | IFBench (few rows exist)                                                                     | Vendor IF numbers are upper bounds                                                   |
| Bulk mechanical            | AA output speed, $/task, Go allowance                                                        | Verbosity inflates real cost (M3.1 Flash: 161M tokens/task)                          |
| Security / cyber           | CyberGym, CWE-bench                                                                          | Almost entirely vendor-run                                                           |

## Scorecard

Condensed; the full 32-model scorecard with provenance is in the catalog. AA II is v5.0.2 at max effort; TB 4.1 shows [B] official / [I] AA where both exist.

| Model               | AA II            | TB 4.1              | DeepSWE  | AA-LCR   | tok/s | $/task |
| ------------------- | ---------------- | ------------------- | -------- | -------- | ----- | ------ |
| gemini-4-argon      | 51               | 55.5 [B]            | 77.9 [V] | 79.7     | 78    | $7.06  |
| kimi-k3.1-pro       | 47               | 59.7 [B] / 68.2 [I] | 75.5 [V] | —        | 36    | $3.68  |
| qwen4-max           | 42.8             | 47.5 [I]            | —        | —        | 82    | $3.27  |
| step-5              | 40               | 44.4 [I]            | —        | —        | 89    | $2.53  |
| claude-haiku-5-5    | 37               | 40.0 [B]            | —        | 82.7     | 251   | $0.41  |
| grok-4.7            | 35               | 38.8 [B]            | 71.0 [V] | 76.7     | 78    | $7.77  |
| hy4                 | 34.6             | 37.9 [B]            | 74.9 [V] | —        | 100   | $1.03  |
| deepseek-v4.1-flash | 32.4             | 38.5 [B] / 32.3 [I] | 77.0 [V] | 82.7     | 173   | $0.60  |
| glm-5.3             | 31.6             | 41.2 [B] / 40.9 [I] | 66.9 [V] | 79.7     | 80    | $5.01  |
| mimo-v2.6-pro       | 29.9             | 27.0 [B] / 35.4 [I] | 71.9 [V] | 86.3     | 48    | $0.26  |
| glm-5.3-flash       | 27.7             | 37.0 [B] / 32.8 [I] | 63.4 [V] | 80.0     | 53    | $0.58  |
| gpt-6-luna          | 28               | 15.2 [B]            | 66.6 [V] | 83.3     | 140   | $0.15  |
| beam-free           | 17.7             | 6.4 [B]             | 43.3 [V] | 78.0     | 381.5 | $0.28  |
| mimo-v2.6-flash     | 26.8             | 16.1 [B]            | 67.9 [V] | 74.3     | 39    | $0.13  |
| kimi-k3             | 17 [I, low only] | 23.0 [B]            | 67.3 [B] | 74.7 [V] | 41    | —      |
| vllm/qwen_27b       | 20.1             | 5.6 [I]             | 42.2 [V] | 82.0     | 66    | free   |

$/task = AA cost per Intelligence-Index task (price × speed × verbosity). Not on this condensed board: qwen3.8-max, minimax-m3/m3.1-flash, muse-spark-1.2/1.3, deepseek-v4-pro, hy3/hy4-preview/hy4-flash, kimi-k2.7-code, qwen3.7-plus, qwen3.8-flash, longcat-2.5, iceman — see the catalog for their rows and why they rank where they do.

## What the evidence says

**Terminal and agentic execution.** Kimi K3.1 Pro is the strongest (TB 4.1 59.7 [B], #1 on AA's board at 68.2 [I]) but is slow and its Go allowance is tiny (147 req/5h) — escalation only. Gemini 4 Argon is the frontier all-rounder (AA II 51, TB 4.1 55.5 [B]) and the only enabled model with audio+video+PDF input. Qwen4 Max (47.5 [I]) and Step 5 (44.4 [I], fastest per task at 10 min) lead the rest, with GLM-5.3 (41.2 [B], $200/mo allowance — the most plentiful strong agent on this plan), Claude Haiku 5.5 (40.0 [B], 251 tok/s), Grok 4.7 (38.8 [B], 500k output headroom). The daily-driver value picks are deepseek-v4.1-flash (TB 4.1 38.5 [B], DeepSWE 77.0, 173 tok/s, 43,300 req/5h allowance) and hy4 (37.9 [B], DeepSWE 74.9, $1.03/task).

**Repo patching.** No official SWE-bench Verified rows exist for 2026 models — the official board is frozen. DeepSWE leaders: Gemini Argon 77.9 [V], DeepSeek V4.1 Flash 77.0, Kimi K3.1 Pro 75.5 [V], Muse Spark 1.3 75.4 [V], Hy4 74.9 [V]. Vals' archived SWE-bench harness (within-Vals comparisons only) puts GLM-5.3 at 95.4 and the local Qwen 27B at 86.0. For sober, independent repo-merge numbers use FrontierCode: everything scores 13–31, with Hy4 31.2 [I] and DeepSeek Flash 28.2 [I] on top.

**Fast edits and first-pass review.** Beam (free, unlimited on Go, 381 tok/s, 1.5 min/task, concise) — single-shot patch quality is real (SWE-bench 81.6 [V]), depth is not (AA II 17.7). GPT-6 Luna at low effort (0.5 min/task, $0.15) — but flagged for a 79.3% AA-Omniscience hallucination rate; verify factual claims. Claude Haiku 5.5 at high/xhigh is the quality option ($0.41/task).

**Hard reasoning and debugging.** AA II: Gemini Argon 51 > Kimi K3.1 Pro 47 > Qwen4 Max 42.8 > Step 5 40 > Haiku 37. HLE with tools: K3.1 Pro 70 [V]. Deep single-problem reasoning: Qwen4 Max HLE-Diamond 44.9 [I] — 20 points clear of the field. Factuality matters here: Qwen4 Max posts the best AA-Omniscience (27.7 [I]) and GPT-6 Luna the worst (79.3% hallucination [I]).

**Long context.** Everything except hy3, kimi-k2.7-code, iceman, and the local Qwen 27B serves 1M. Best reasoning over long context: MiMo Pro AA-LCR 86.3 [I], then the GPT-5.6/6 Luna pair (83.7/83.3 [I]) and DeepSeek Flash / Haiku 5.5 (82.7 [I]). Watch pricing tiers at long prompts: GPT Lunas 2x above 272k, Grok 4.7 2x above 200k, Haiku 5x above 100k, MiniMax M3 higher above 512k.

**Vision, documents, GUI.** The local `vllm/qwen_27b` is the specialist: OSWorld-Verified 84.3 [V], OmniDocBench 91.1 [V], ExtractBench 89.75 [B] — free and private. MiMo Pro (OSWorld 82 [V], omni input), Hy4 (78.9 [V]), and GLM-5.3-Flash (MMMU-Pro 86.0 [I], cheapest) follow. Gemini 4 Argon is the only audio/video/PDF ingestion on this plan. For cheap doc parsing at scale, hy4-flash (ExtractBench 76 [B]) — but it fails hard docs (ExtractBench Pro 3%).

**Bulk mechanical work.** Beam (free, unlimited) first; GPT-6 Luna low (hallucination flag), hy4-flash, or the local Qwen 27B for private work. Keep tasks bounded — none of these is a terminal agent.

**Security and cyber.** GLM-5.3 (CyberGym 84.5 [V], real-world disclosure record) or MiMo Flash (CyberGym 95.1 [V] at $0.14/$0.28); Gemini Argon for prompt-injection robustness (Gray Swan IPI 0.7% [V]).

**Stealth and unverified.** `iceman-contributor-free` has no public evidence at all. `qwen3.8-flash` and `longcat-2.5` have no independent rows (LongCat's are all vendor-run). Treat any claim about them as unverified — route their task types to models that have evidence.

**Deprecated on-platform — prefer successors:** gpt-5.6-luna → gpt-6-luna; kimi-k3 → kimi-k3.1-pro; qwen3.8-max → qwen4-max; hy3/hy4-preview → hy4/hy4-flash; muse-spark-1.2/1.3 → (Muse Wonder, not served here). Still usable — the Muse contributor tiers at $0.10/$0.20 are the cheapest GPQA-93.5-class knowledge engines available — just don't make deprecated models new defaults.

## Decision procedure

1. **What does the task actually require** — terminal autonomy, repo patching, reasoning, vision, bulk throughput, privacy? Name the class before naming a model.
2. **Find the models with independent evidence on that class's primary benchmark.** No row = no evidence, not average quality.
3. **Filter by hard constraints:** input modality (only Argon takes audio/video/PDF; only vllm/qwen_27b is private/free), context (only 1M-class models for >200k prompts), output headroom (Grok 4.7's 500k, Qwen4 Max's 262k for whole-file generation), latency tolerance.
4. **Check Go allowance burn for high-volume work.** DeepSeek Flash (43,300/5h) and hy4-flash (60,700/5h) sustain bulk loops; Kimi K3 (98/5h), K3.1 Pro (147/5h), Qwen3.8 Max (162/5h), Grok (169/5h) and Argon (566/5h) are rationed — save them for escalations.
5. **Prefer the successor.** If the shortlist contains a model deprecated on-platform (or by its own vendor), move up its lineage — usually at equal or lower cost (GPT-6 Luna ≤ GPT-5.6 Luna; Qwen4 Max ≥ Qwen3.8 Max at 1/3 the task cost).
6. **Ties go to the cheaper/faster model.** A gap smaller than ~2× the confidence interval is noise.

## Where to set the model

- **Subagent:** `model` field in the subagent call, or the agent's `agents/<name>.md` frontmatter.
- **Session/run:** `opencode run --model <id>`, the `/models` picker, or `model` in `opencode.jsonc`.
- **Effort variants:** append `#low` / `#medium` / `#high` / `#max` (or `#none` where supported) — e.g. `opencode-go/claude-haiku-5-5#high`, `opencode-go/gpt-6-luna#low`. Most Go models expose effort; qwen4-max/qwen3.8-flash/qwen3.7-plus also expose toggle+effort+budget; minimax-m3 and longcat-2.5 are toggle-only; mimo-v2.6-pro/flash and iceman list no reasoning options; kimi-k3/k3.1-pro think always-on (default max — drop to low for speed) and require the harness to replay reasoning history.
- **Maintenance agents** (title, compaction, summaries): a fast, cheap, reliable model — this config uses `vllm/qwen_27b` for the title agent.
- **Default model:** `vllm/qwen_27b` (local, free, private). Escalate deliberately, not by editing the default.

## Escalation and fallback

Escalate within the task class, one rung at a time; de-escalate on success.

```text
Terminal / agentic:      vllm/qwen_27b (default) → deepseek-v4.1-flash → glm-5.3 | claude-haiku-5-5#high → qwen4-max | step-5 → kimi-k3.1-pro | gemini-4-argon
Repo bug fix:            vllm/qwen_27b → deepseek-v4.1-flash → hy4 | glm-5.3 → gemini-4-argon
Fast edits / review:     beam-free → claude-haiku-5-5#high
Hard debugging:          vllm/qwen_27b → qwen4-max | claude-haiku-5-5#max → kimi-k3.1-pro | gemini-4-argon
Long-context analysis:   deepseek-v4.1-flash | beam-free → mimo-v2.6-pro
Vision / docs / GUI:     vllm/qwen_27b → glm-5.3-flash | hy4 → gemini-4-argon (audio/video/pdf)
Bulk mechanical:         beam-free → gpt-6-luna#low | vllm/qwen_27b#low
Security review:         vllm/qwen_27b → mimo-v2.6-flash | glm-5.3
```

Fallback when a model errors or its allowance is exhausted: move down the chain, not sideways to an unranked model. Report the switch.

## Caveats

- **TB 2.1 vs 4.x are different benchmarks.** Never compare them; models that look strong on 2.1 (Kimi K3 88.3 [V], MiMo Flash 87.6 [V], Beam 80.1 [V]) collapse on 4.x (23.0, 16.1, 6.4 [B]).
- **Harness effects swamp model choice and invert direction** (Qwen3.8 Max +12 on AA vs official; DeepSeek Flash −6; K3.1 Pro 68.2 [I] vs 59.7 [B]). Pin the harness; quote it with the number.
- **SWE-bench Verified rows for 2026 models are vendor- or Vals-run.** The official board is frozen; Vals' harness reads ~17 points above the official era. DeepSWE is vendor-heavy — tag it.
- **Never mix AA index versions.** v5.0.2 is current; vendor-quoted v4.1 scores (GPT-5.6 Luna "51.2", GLM-5.3-Flash "57") are inflation.
- **OSWorld numbers depend on version and step budget** (MiniMax M3: 70.1 [V] at 200 steps vs 4.6 [B] on OSWorld 2.0).
- **$/task blends price, speed, and verbosity.** A cheap verbose model (M3.1 Flash: 161M tokens/task) can cost more per finished task than a pricier concise one (Beam: 53.7M).
- **Go allowances are the real budget.** Frontier models are rationed per 5-hour window; Beam and Iceman are unlimited.
- **Parameter counts predict nothing.** A 27B dense model (local Qwen 27B) out-patches a 1.6T MoE (DeepSeek V4 Pro) on SWE-bench while a 501B MoE (Beam) fails terminal tasks a 30B-class model handles. Size is an infrastructure fact; see "Where size misleads" in the catalog.
- **Unranked ≠ average.** iceman, qwen3.8-flash, and longcat-2.5 lack independent evidence — assign them nothing; route their task types to models that have evidence.

## Examples

```text
"Fix the failing test in src/auth/session.ts"          → deepseek-v4.1-flash (DeepSWE 77.0 [V/B]; huge allowance)
                                                          local & private → vllm/qwen_27b (SWE-bench 86.0 [I Vals])
"Run the migration script and fix what breaks"         → claude-haiku-5-5#high (TB 4.1 40.0 [B], 251 tok/s, $0.41/task)
                                                          escalate → kimi-k3.1-pro (TB 4.1 59.7 [B]) if allowance allows
"Hunt this intermittent race condition for an hour"    → gemini-4-argon (AA II 51, HLE 57.1 [I]) — scarce, justified
                                                          budget option → qwen4-max (HLE-Diamond 44.9 [I])
"Review this 900-line diff, first pass"                → beam-free (free, 381 tok/s, 1.5 min/task)
"Summarize these 40 files (~350k tokens)"              → deepseek-v4.1-flash (1M ctx, AA-LCR 82.7 [I], $0.60/task)
                                                          cheap → beam-free (AA-LCR 78.0, free); best fidelity → mimo-v2.6-pro (86.3 [I])
"Extract every invoice total from these 200 PDFs"     → vllm/qwen_27b (ExtractBench 89.75 [B], local, free)
                                                          overflow → hy4-flash (ExtractBench 76 [B], 60,700 req/5h)
"Automate this spreadsheet → SaaS workflow"           → qwen4-max (AutomationBench 72.6 [I]) or minimax-m3.1-flash (62.2 [V])
"Classify 5,000 support tickets"                       → beam-free (free, unlimited) → gpt-6-luna#low (hallucination flag —
                                                          don't use for anything factual)
"Read this screenshot and find the misaligned dialog"  → vllm/qwen_27b (OSWorld-Verified 84.3 [V], MMMU-Pro 83.9 [I])
"Audit this codebase for injection risks"             → glm-5.3 (CyberGym 84.5 [V], CWE-bench 44 [B])
"Watch this recorded meeting and summarize decisions"  → gemini-4-argon — the only enabled model with audio input
"Multi-hour refactoring run, minimize babysitting"     → grok-4.7 (500k output headroom, DeepSWE 71.0 [V])
                                                          open-weights → hy4 (DeepSWE 74.9 [V], $1.03/task)
"Generate titles for these 300 PRs"                   → vllm/qwen_27b (this config's title agent, free)
```

## References

- [references/model-catalog.md](references/model-catalog.md) — the full 32-model scorecard with provenance tags, task rankings, served catalog with Go allowances, benchmark caveats, and sources. Verified 2026-11-30.
