# Model Catalog Reference

Verified 2026-12-16 against `opencode models` (30 `opencode-go` ids + 2 local `vllm` aliases), the live Go catalog `https://opencode.ai/inference/go/v1/models`, models.dev `opencode-go` metadata, the OpenCode Go console/docs, Artificial Analysis (AA, Intelligence Index v5.0.2), the official Terminal-Bench 4.1 leaderboard, Vals AI (TB 4.1 and Vals Index, Dec 14–15), BenchLM (BenchAlign v6.0), Cognition FrontierCode 2.0, and DeepSWE v1.1 (board last updated 2026-09-22). Benchmark evidence leads this document; context limits, weights, pricing, and Go allowances follow as infrastructure facts — not quality signals.

## Contents

- [Refresh](#refresh)
- [How to read the scores](#how-to-read-the-scores)
- [Right-sizing tiers](#right-sizing-tiers)
- [Banned and opt-in models](#banned-and-opt-in-models)
- [Benchmark scorecard](#benchmark-scorecard)
- [Task rankings](#task-rankings)
- [Where size misleads](#where-size-misleads)
- [Served catalog](#served-catalog)
- [Removed and deprecated on-platform](#removed-and-deprecated-on-platform)
- [Stealth and unranked models](#stealth-and-unranked-models)
- [Benchmark caveats](#benchmark-caveats)
- [Local eval protocol](#local-eval-protocol)
- [Sources](#sources)

## Refresh

List the models this project can actually select:

```bash
opencode models
```

As of 2026-12-16 that returns **32 ids**: 30 on `opencode-go` plus `vllm/qwen_27b` and `vllm/qwen3.8-27b` (same local Qwen3.8 27B server). One Go id, `grok-4.7`, is **banned** (see below), leaving 29 usable Go models.

Read served limits, pricing, and canonical ids from models.dev (opencode-go provider):

```bash
curl -sL https://models.dev/api.json \
  | jq '.["opencode-go"].models | to_entries[] | select(.value.status != "deprecated") | {id: .key, limit: .value.limit, cost: .value.cost, modalities: .value.modalities, open_weights: .value.open_weights, release_date: .value.release_date, canonical: .value.canonical_model_id}'
```

Read the live Go serving catalog (authoritative when console HTML lags):

```bash
curl -sL https://opencode.ai/inference/go/v1/models | jq '.data[] | {id, pricing, limits, go: .go}'
```

Read Go-tier request allowances and monthly caps:

```text
https://opencode.ai/console/go
https://opencode.ai/docs/console/go
```

`opencode models` is authoritative for what can be selected. models.dev carries served metadata; the live Go endpoint adds multipliers, training/ZDR flags, and region constraints. AA, Vals, BenchLM, DeepSWE, Cognition, and tbench.ai carry benchmark rows. The `vllm/*` models come from `opencode.jsonc` plus vLLM auto-discovery. The Console pay-as-you-go provider (`opencode`, not `opencode-go`) has different prices — do not mix its pricing or the Zen free-tier pricing into Go-tier cost math.

## How to read the scores

Provenance tags: **[I]** independent evaluator (AA, Vals, BenchLM, Scale, Cognition, ARC Prize, LlamaIndex, Epoch, StealthMark) · **[B]** benchmark owner/official leaderboard (tbench.ai, deepswe.datacurve.ai, swebench.com, cognition.com) · **[V]** vendor model card, blog, or self-reported run. A dash means no published row exists — not zero.

Six rules keep these numbers honest:

1. **Terminal-Bench 2.1 and 4.x are different benchmarks.** The 2.1 top is 87.4% (GPT-6 Astra); the 4.1 top is 71.2% (Copilot Fusion). Models collapse across the gap: Kimi K3 88.3 → 23.0, MiMo Flash 87.6 → 16.1, Beam 80.1 → 6.4. Never quote a 2.1 number next to a 4.x number.
2. **Harness and effort effects swamp model choice and can invert direction.** Qwen4 Max: AA's TB 4.1 47.5 [I] vs official 45.2 [B] vs Vals 49.49 [I]. Kimi K3.1 Pro: 68.2 [I AA] vs 59.7 [B official] vs 64.14 [I Vals]. Muse Ember 1.1: 54.0 [I AA] vs 47.3 [B Muse Code xhigh] vs 44.95 [I Vals]. Pin the harness and effort; quote them with the number.
3. **The official SWE-bench Verified leaderboard is frozen** (last new entries Feb 2026). No 2026 model has an official row; all Verified scores are vendor-run or Vals-run, and Vals archived its SWE-bench page Sep 1, 2026. Within-Vals comparisons only.
4. **AA's Intelligence Index is still v5.0.2** (9 evals: AA-Briefcase v1.1, AutomationBench-AA, Terminal-Bench 4.1, FrontierCode-AA 2.0, AA-Omniscience v1.1, GDP.pdf, HLE-Diamond, CritPt v2 Hard, TB-Science 0.1). The live leaderboard now **rounds scores to integers**; decimals below are from AA model pages. `grok-4.7` was hidden/removed from the current board; it remains banned regardless. No index version bump occurred by Dec 16.
5. **DeepSWE v1.1 is frozen at 2026-09-22 and has no rows for any model released after that**, including DeepSeek 1214, GLM-5.4, MiniMax-M4, Muse Ember 1.1, SubQ Savant, GLM-5.3-adjacent refreshes, and the new OpenAI/Google models. Vals TB 4.1 and Vals Index _are_ current (Dec 14–15, Mini-SWE-agent avgs).
6. **Vals runs Terminal-Bench 4.1 with its own harness** (Mini-SWE-agent, avg@3), separate from official tbench.ai rows. Keep both; never average across harnesses.

## Right-sizing tiers

Use the lowest tier that can reliably finish the task; escalate only on a concrete failure or when the stakes clearly justify it. **Default middle ground for non-prose work — including research — is `deepseek-v4.1-flash`. All actual user-facing prose goes to `glm-5.3-flash` via a `general` subagent.** Ranking at the top of a benchmark does not justify a frontier model for routine work.

| Tier                       | Use for                                                                                                                                                         | Default choices                                                                                                                                 |
| -------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------- |
| 0 — Local / mechanical     | bounded chores, narrow lookups, archiving, formatting, extraction, classification, simple summaries                                                             | `vllm/qwen_27b` (≤2 concurrent); overflow `beam-contributor`                                                                                    |
| 1 — Everyday non-prose     | research with web/docs, small/medium fixes, routine code review, tests, scripts, exploration, clear-scope refactors                                             | `deepseek-v4.1-flash` (1214); alternatives `hy4`, `step-5`, `mimo-v2.6-pro` (long context)                                                      |
| 1 — Prose default          | **all human-facing prose** (docs, explanations, tutorials, how-tos, reference narrative, gateway/home copy, release notes, summaries, rewrites/edits)           | `glm-5.3-flash` via `general` subagent; if Flash fails/unavailable, stop and ask the user—no auto-escalation or DeepSeek fallback               |
| 2 — Hard                   | hard debugging, complex multi-file changes, long autonomous runs, deep synthesis, security-sensitive review — after Tier 1 fails or the task clearly demands it | `qwen4-max`, `kimi-k3.1-pro`, `glm-5.3`; `minimax-m4` / `glm-5.4` only with their caveats                                                       |
| 3 — Frontier / high-stakes | architecture-heavy work, critical OpenSpec/design reviews, novel cross-cutting problems, high cost of error                                                     | `gemini-4-argon` or `qwen4-max` (Argon all-round/multimodal; Qwen4 Max reasoning/factuality); `kimi-k3.1-pro` for long autonomous terminal work |

- **Research is Tier 1 by default:** `deepseek-v4.1-flash`; `vllm/qwen_27b` for narrow/local lookups. Do not assign Argon, Kimi K3.1 Pro, Qwen4 Max, GLM-5.4, or MiniMax-M4 to routine research; escalate only when the research feeds an architecture decision or critical OpenSpec review.
- **Prose is separate:** route drafting/rewriting of user-facing prose to a `general` subagent on `opencode-go/glm-5.3-flash`. DeepSeek produces verified source notes, code, tests, and technical analysis; it does not write final prose.
- **Small fixes are Tier 0–1:** `vllm/qwen_27b` or `deepseek-v4.1-flash` for code/test/technical work, not a frontier model. Actual docs prose/edits go to the `glm-5.3-flash` prose subagent.
- **Expensive models when it counts:** Argon and Qwen4 Max belong on architecture-heavy work and critical OpenSpec/design reviews (plus hardest debugging after lower tiers fail).
- **Fallbacks stay in the same tier:** `gemini-4-argon` ↔ `qwen4-max` ↔ `kimi-k3.1-pro`; `deepseek-v4.1-flash` ↔ `hy4` / `step-5` / `glm-5.3`; `vllm/qwen_27b` → `beam-contributor` → `gpt-6-luna#low`. Prose has no automatic fallback: if `glm-5.3-flash` fails/unavailable, stop and ask the user; never auto-escalate or silently reroute prose to DeepSeek. Never drop from Argon to Haiku or another budget model; if no same-tier peer is available, report the tradeoff.

## Banned and opt-in models

- **All Grok models (`grok-*`, xAI/SpaceXSI) — banned by policy.** `grok-4.7` is still served on `opencode-go` (500k ctx/out, $2/$6, 169 req/5h, $15/mo) and still has live benchmark rows (AA II 35, official TB 4.1 38.8 [B], DeepSWE 71.0 [V], FrontierCode-AA 28.9 [I], Cognition FrontierCode 28.9 [B]). **Never select it** for a subagent, session, agent, command, or fallback, no matter the benchmark, cost, or task. Do not route to it, cite it as a recommendation, or use it as a last resort. If a default or config points at it, replace it with a model chosen by this skill and say so.
- **`deepseek-v4.1-flash-fast` — opt-in only.** Same canonical 1214 weights as `deepseek-v4.1-flash`, on OpenCode's faster capacity at 2× unit price ($0.30/$1.20 vs $0.15/$0.60), a smaller $20/mo Go cap (vs $100), no published 5h estimate, and no separate benchmark. **Never select it unless the user explicitly asks for the fast variant** — not by default, for research, for latency, or as a fallback. Use standard `deepseek-v4.1-flash`.

## Benchmark scorecard

`AA II` is v5.0.2 as displayed on the live board (integers). `Official TB 4.1` is tbench.ai [B] with pinned harness; `AA TB` and `Vals TB` are independent [I] runs. DeepSWE is [B] where the Datacurve board has the row, [V] where only the vendor reported it. FrontierCode column shows `FrontierCode-AA 2.0 [I] / Cognition FrontierCode 2.0 [B]` — two different benchmarks with similar names. Swe-bench Verified is archived Vals [I] (old harness; within-Vals only). Grok is excluded.

### Coding and agentic

| Model                      | AA II | Official TB 4.1 [B]          | AA TB 4.1 [I] | Vals TB 4.1 [I] | DeepSWE v1.1 | FrontierCode AA / Cognition | SWE-bench Verified (archived) |
| -------------------------- | ----- | ---------------------------- | ------------- | --------------- | ------------ | --------------------------- | ----------------------------- |
| gemini-4-argon             | 51    | 55.5 (Antigravity CLI, high) | 58.1          | —               | 77.9 [V]     | 25.7 / 27.6                 | —                             |
| kimi-k3.1-pro              | 47    | 59.7 (Claude Code, max)      | 68.2          | 64.14           | 75.5 [V]     | 25.5 / 19.9                 | —                             |
| minimax-m4                 | 47    | —                            | 56.1          | 44.95           | —            | 32.9 / —                    | —                             |
| qwen4-max                  | 43    | 45.2 (mini-swe-agent, xhigh) | 47.5          | 49.49           | —            | 26.5 / —                    | —                             |
| glm-5.4                    | 42    | 44.2 (Claude Code, max)      | 46.5          | 39.90           | —            | 28.2 / —                    | —                             |
| deepseek-v4.1-flash (1214) | 41    | —¹                           | 53.0          | 44.95           | —²           | 28.4 / —                    | —                             |
| muse-ember-1.1             | 41    | 47.3 (Muse Code, xhigh)      | 54.0          | 44.95           | —            | 29.7 / —                    | —                             |
| step-5                     | 40    | —                            | 44.4          | 31.31³          | —            | 25.1 / —                    | —                             |
| claude-haiku-5-5           | 37    | 40.0 (Claude Code, max)      | 33.3          | 35.86           | —            | 34.9 / 28.9                 | —                             |
| hy4                        | 35    | 37.9 (Claude Code, max)      | 37.9          | 38.38           | 74.9 [V]     | 31.2 / —                    | —                             |
| qwen3.8-max                | 34    | 27.0 (Claude Code, max)      | 38.9          | 37.88           | 57 [B]       | 23.6 / —                    | 85.6 [I]                      |
| glm-5.3                    | 32    | 41.2 (Claude Code, max)      | 40.9          | —               | 69 [B]       | 21.6 / 20.2                 | 95.4 [I]                      |
| mimo-v2.6-pro              | 30    | 27.0 (mini-swe-agent, none)  | 35.4          | —               | 71.9 [V]     | 24.0 / —                    | —                             |
| minimax-m3.1-flash         | 29    | —                            | 25.8          | 25.76           | 73.7 [V]     | 20.8 / —                    | —                             |
| gpt-6-luna                 | 28    | 15.2 (Codex, max)            | 12.6          | —               | —            | 25.2 / 22.7                 | —                             |
| glm-5.3-flash              | 28    | 37.0 (Claude Code, max)      | 32.8          | 37.37           | 63 [B]       | 17.2 / 14.9                 | 92.0 [I]                      |
| mimo-v2.6-flash            | 27    | 16.1 (mini-swe-agent, none)  | 23.7          | —               | —            | 21.6 / —                    | —                             |
| gpt-5.6-luna               | 24    | 17.6 (Codex, max)            | 11.6          | —               | 67 [B]       | 17.6 / —                    | 93.0 [I]                      |
| deepseek-v4-pro            | 23    | 6.7 (Claude Code, max)       | 14.1          | —               | 63 [B]       | 17.1 / —                    | 96.4 [I]                      |
| vllm/qwen_27b              | 20    | —                            | 5.6           | —               | 42.2 [V]     | 14.9 / —                    | 86.0 [I]                      |
| minimax-m3                 | 19    | 7.6 (mini-swe-agent, none)   | 2.0           | —               | —            | 23.0 / —                    | 75.0 [I]                      |
| beam-contributor           | 18    | 6.4 (mini-swe-agent, none)   | 3.0           | 4.04            | 43.3 [V]     | 5.1 / 3.4                   | 81.6 [V]                      |
| kimi-k3                    | 17⁴   | 23.0 (Claude Code, max)      | 12.6          | 16.67           | 69 [B]       | 10.9 / 18.9                 | 93.4 [I]                      |

¹ The 1214 build has **no official tbench.ai row yet**; the previous 1017 build is listed at 38.5 [B]. DeepSeek's vendor claim for 1214 is 61.1 [V] (Claude Code harness) — 8 points above AA and not board-verified.
² DeepSWE has no 1017 or 1214 row on the official board; 1017's 77.0 was vendor-reported.
³ Vals lists "Step 5 Preview" at 31.31; the GA build's AA run is 44.4 [I] and there is no official row.
⁴ Kimi K3's 17 is AA's low-effort-only entry; its official TB 4.1 row is 23.0 [B] at Claude Code max.

Models with no independent coding row: `qwen3.8-flash` (AA tracks only the different Qwen3.8-Flash-Next snapshot: II 28, AA TB 24.2 [I], FrontierCode-AA 27.1 [I], DeepSWE none), `qwen3.7-plus` (AA TB 1.0 [I], SWE-bench 66.7 [I Vals]), `longcat-2.5` (no independent rows; vendor TB 4.0 38.5 [V]), `iceman-contributor-free`, `subq-savant-1.4-free` (vendor DeepSWE 66.4 [V]), and `deepseek-v4.1-flash-fast` (same 1214 weights; no separate measurement).

### Reasoning, long context, vision, and operations

AA figures below are from AA model pages, Dec 16. `first ans` is AA's time to first answer token at that effort.

| Model                      | HLE          | HLE-Diamond  | GPQA Diamond | AA-LCR   | MMMU-Pro                  | IFBench  | tok/s | first ans               | $/task                    |
| -------------------------- | ------------ | ------------ | ------------ | -------- | ------------------------- | -------- | ----- | ----------------------- | ------------------------- |
| gemini-4-argon             | 57.1 [I]     | 56.7 [I]     | —            | 79.7     | 88 [I]                    | —        | 72    | 40.24s                  | $7.06                     |
| kimi-k3.1-pro              | 52.5 [I]     | 37.3 [I]     | —            | 86.3     | 84 [I]                    | —        | 32    | 179.15s                 | $3.68                     |
| minimax-m4                 | —            | 43.7 [I]     | —            | —        | 81.4 [I]                  | —        | 81    | 124.03s                 | $1.74                     |
| qwen4-max                  | —            | 44.9 [I]     | —            | —        | —                         | —        | 92    | 79.37s                  | $3.27                     |
| glm-5.4                    | —            | 36.9 [I]     | —            | —        | 79.4 [I]                  | —        | 99    | 42.49s                  | $5.08                     |
| deepseek-v4.1-flash (1214) | —            | 33.1 [I]     | —            | —        | —                         | —        | 230   | 27.39s                  | $0.86                     |
| muse-ember-1.1             | —            | 29.0 [I]     | —            | —        | —                         | —        | 160   | 22.49s                  | $0.08                     |
| step-5                     | —            | 43.5 [I]     | —            | —        | 76 [I]                    | —        | 123   | 32.54s                  | $1.48                     |
| claude-haiku-5-5           | 44.4 [I]     | 29.6 [I]     | —            | 82.7     | —                         | —        | 253   | 193.51s (max)           | $1.87                     |
| hy4                        | —            | 32.7 [I]     | —            | —        | 78.6 [V]                  | —        | 95    | 58.69s                  | $1.03                     |
| qwen3.8-max                | 43.1 [I]     | 24.0 [I]     | 92.8 [I]     | 80.3     | 83 [I]                    | —        | 67    | 123.16s                 | $10.03                    |
| glm-5.3                    | 42.3 [I]     | 17.9 [I]     | 91.7 [I]     | 79.7     | —                         | —        | 95    | 40.36s                  | $5.01                     |
| mimo-v2.6-pro              | 49.4 [I]     | 15.2 [I]     | —            | 86.3     | —                         | —        | 45    | 43.23s                  | $0.26                     |
| minimax-m3.1-flash         | 48.0 [I]     | 28.1 [I]     | —            | 79.7     | 79 [I]                    | —        | 136   | 69.21s                  | $0.49                     |
| gpt-6-luna                 | 38.5 [I]     | 22.2 [I]     | —            | 83.3     | 80 [I]                    | —        | 151   | 64.36s                  | $0.20                     |
| glm-5.3-flash              | 39.9 [I]     | 18.2 [I]     | 91.2 [I]     | 80.0     | —                         | —        | 62    | 105.35s                 | $0.58                     |
| mimo-v2.6-flash            | 35.1 [I]     | 13.7 [I]     | —            | 74.3     | 73 [I]                    | —        | 41    | 26.57s                  | $0.13                     |
| gpt-5.6-luna               | 39.5 [I]     | 20.9 [I]     | 91.1 [I]     | 83.7     | 79 [I]                    | —        | 108   | 65.81s                  | $0.34                     |
| deepseek-v4-pro            | 41.0 [I]     | 19.5 [I]     | 92.8 [I]     | 80.3     | —                         | —        | 94    | 62.50s                  | $1.77                     |
| vllm/qwen_27b              | 33.9 [I]     | 15.3 [I]     | 90.5 [I]     | 82.0     | 76 [I AA] / 83.9 [I Vals] | 79.5 [V] | 64    | 129.18s xhigh / 14s low | $3.53 hosted · free local |
| minimax-m3                 | 39.0 [I]     | 16.0 [I]     | 92.9 [I]     | 83.0     | 79 [I]                    | 82.9 [I] | 159   | 53.12s                  | $1.29                     |
| beam-contributor           | 34.7 [I]     | 12.8 [I]     | 90.6 [V]     | 78.0     | —                         | 79.6 [V] | 390   | 5.18s                   | $0.28 hosted · free Go    |
| kimi-k3                    | 46.9 [I low] | 26.9 [I low] | 93.5 [V]     | 88.7 low | 81 [I]                    | —        | 45    | 14.28s                  | $2.37                     |
| qwen3.7-plus               | 35.6 [I]     | 13.9 [I]     | 90.0 [I]     | 73.0     | 80.5 [I]                  | 78.0 [I] | 57    | 50.84s                  | n/a                       |
| qwen3.8-flash-next (proxy) | 38.0 [I]     | 16.3 [I]     | 92.3 [I]     | 79.7     | 79 [I]                    | —        | 90    | 68.06s                  | $0.57                     |

Local model extras: `vllm/qwen_27b` also posts OmniDocBench 91.1 [V], ExtractBench 89.75 [B] (best in this catalog), AndroidWorld 81.9 [V], WebArena-Verified 64.8 [V], LiveCodeBench 84.0 [I Vals] / 90.3 [V], and fails ProgramBench 0.00 [I Vals] / TB-Science 0.00 [I Vals] — a document/GUI/repo-patch specialist, not a from-scratch builder or terminal agent.

AA no longer lists OSWorld on its model pages. Vendor OSWorld claims for the new models: Muse Ember 1.1 75.7 partial / 39.1 binary on OSWorld 2.1 [V]; DeepSeek 1214 83.3 on an offline 82-task subset [V]. These are not comparable to older OSWorld-Verified rows.

Factuality and hallucination flags (AA-Omniscience): GLM-5.4 has the lightest new-model page (11.9% hallucination, 26% accuracy); MiniMax-M4 is high (41.6% at max; 60%+ at lower efforts); DeepSeek 1214 is high (64.2% hallucination, accuracy 38.8%); Muse Ember 1.1 is weak on knowledge (25% accuracy, 24.2% hallucination — Meta itself says pair it with a stronger model); Beam 1.1 41.0% hallucination (accuracy 30.7%); GPT-6 Luna remains the worst in the catalog (~79% hallucination; non-hallucination 20.65%). Qwen4 Max has the best factuality among the active picks (AA-Omniscience accuracy 43.7%, non-hallucination 71.6%).

## Task rankings

### Human-facing prose and line editing

**Default: `glm-5.3-flash` via a `general` subagent.** Use it for all actual user-facing prose: documentation pages, explanations, tutorials, how-tos, reference narrative, gateway/docs-home copy, release notes, summaries, and prose rewrites/edits. Supply verified source notes, outline, voice guide, and preservation requirements (facts, links, code, commands). If Flash fails or is unavailable, stop and ask the user; never auto-escalate to `glm-5.3` or silently use DeepSeek for prose.

External prose proxy: **EQ-Bench Creative Writing v3** (LLM-judged pairwise Elo, 29 Dec 2026): Kimi K3.1 Pro 2170 > GLM-5.3 2078 > GLM-5.3-Flash 1975 > Gemini 4 Argon 1755 > Qwen3.8 27B 1670 > DeepSeek V4.1 Flash 1540. GLM-5.3-Flash costs $0.15/$0.50 per 1M, $0.58/task, 6,320 req/5h, $60/mo, 62 tok/s, 1M ctx/131k out. It is slower and lower on reasoning (AA II 28 vs DeepSeek 41), so it edits verified source material rather than doing research or fact generation. EQ-Bench measures creative prose, not technical accuracy; run a local blind prose evaluation on real docs pages when changing the prose default.

### Research and everyday work

**Default: `deepseek-v4.1-flash` (Tier 1) for non-prose work.** AA II 41, AA TB 4.1 53.0 [I], Vals TB 44.95 [I], 230 tok/s, $0.86/task, 43,300 req/5h · $100/mo, 1M ctx + image, 384k output. Use it for web/doc research, library comparisons, bug investigation, small/medium fixes, routine code review, and general execution; verify factual claims (64.2% AA-Omniscience hallucination flag). Narrow or local-only lookups: `vllm/qwen_27b` (free, local, ≤2 concurrent). Same-tier alternatives: `hy4` (35 / 37.9 [B], $1.03), `step-5` (40 / 44.4 [I], $1.48, limited-time allowance), `mimo-v2.6-pro` for long-context analysis (AA-LCR 86.3, $0.26, slow), `glm-5.3-flash` for cheap vision ($0.58, slow). Do **not** use `gemini-4-argon`, `kimi-k3.1-pro`, `qwen4-max`, `glm-5.4`, or `minimax-m4` for routine research or small fixes. Frontier models (`gemini-4-argon` | `qwen4-max`; `kimi-k3.1-pro` for long autonomous runs) are for architecture-heavy work and critical OpenSpec/design reviews, or as escalation after a concrete Tier 1/2 failure. `claude-haiku-5-5` is a fast quality option for bounded edits/reviews, not a fallback for a frontier model. `deepseek-v4.1-flash-fast` is never selected unless the user explicitly asks for it.

### Terminal and agentic execution

Ranked by official TB 4.1 [B] where a row exists, then AA/Vals independent runs; harness and effort are mandatory when quoting.

1. **kimi-k3.1-pro** — 59.7 [B, Claude Code max] / 68.2 [I AA #1 of evaluated set] / 64.14 [I Vals]. Highest open-weights AA II (47). DeepSWE 75.5 [V]. Slow (32 tok/s, 141s first answer, 37.9 min/II task) and 588 req/5h, $60/mo, $3.68/task. Escalation for hard, long autonomous runs.
2. **gemini-4-argon** — official 55.5 [B] / AA 58.1 [I] / Vals —. AA II 51 (highest active); HLE 57.1 [I], HLE-D 56.7 [I]; DeepSWE 77.9 [V]. Only Go entry exposing audio input plus video/PDF. The 50% intro discount ended Dec 1: now 142 req/5h, $15/mo (was 566/$30), $7.06/task, 27.1 min/task. Scarce; spend on hardest tasks.
3. **muse-ember-1.1** — official 47.3 [B, Muse Code xhigh] / AA 54.0 [I] / Vals 44.95 [I]. AA II 41; $0.077/task; 160 tok/s; 41,200 req/5h, $60/mo; 1M ctx + text/image/video/PDF. But weak knowledge (25% Omni accuracy, 24.2% hallucination), no deep repo evidence, Go output cap 270k, and region-limited by Meta policy. Fast cheap executor, not a knowledge worker.
4. **qwen4-max** — official 45.2 [B] / AA 47.5 [I] / Vals 49.49 [I]. AA II 43; HLE-D 44.9 [I] (best single-problem reasoning in catalog); best factuality; AutomationBench 72.6 [I]; 463 req/5h, $15/mo; $3.27/task, 19.1 min/task.
5. **glm-5.4** — official 44.2 [B] / AA 46.5 [I] / Vals 39.90 [I]. AA II 42; HLE-D 36.9 [I]; lowest new-model hallucination (11.9%); 99 tok/s, $5.08/task, only 198 req/5h and $15/mo; weights promised but not released; Vals Index 56.09 below GLM-5.3's 58.40. Capable escalation, expensive for what it delivers.
6. **deepseek-v4.1-flash (1214)** — no official 1214 row yet (1017 is 38.5 [B]); AA 53.0 [I] / Vals 44.95 [I]; AA II 41 (up from 32.4); HLE-D 33.1 [I]; 230 tok/s, $0.86/task, 43,300 req/5h, $100/mo; 1M ctx + image, 384k output. 208k output tokens/task and 64.2% AA-Omniscience hallucination are the catches. The default workhorse; verify factual output.
7. **glm-5.3** — official 41.2 [B] / AA 40.9 [I]; AA II 32; DeepSWE 69 [B]; CyberGym 84.5 [V], CWE-bench 44 [B]; $5.01/task, 95 tok/s; huge $200/mo, 2,640 req/5h allowance — the most plentiful strong legacy agent.
8. **claude-haiku-5-5** — official 40.0 [B] / AA 33.3 [I]; AA II 37; AA-LCR 82.7; $1.87/task; 253 tok/s (fastest capable decode). First answer 193.5s at max vs ~6s low — prefer high/xhigh for bounded loops. 3,850 req/5h, $15/mo.
9. **hy4** — 37.9 [B] / 37.9 [I] / Vals 38.38 [I]. AA II 35; DeepSWE 74.9 [V]; OSWorld 78.9 [V]; $1.03/task, 95 tok/s; 2,710 req/5h, $60/mo.
10. **glm-5.3-flash** — 37.0 [B] / 32.8 [I] / Vals 37.37 [I]. AA II 28; DeepSWE 63 [B]; $0.58/task but slow (62 tok/s, 36 min/task); 6,320 req/5h, $60/mo.
11. **minimax-m4** — no official row; AA 56.1 [I] / Vals 44.95 [I]; AA II 47; HLE-D 43.7 [I]; AA FrontierCode 32.9 [I]. But 30.7 min/task, 124s first answer, 41.6% hallucination at max, weights not released, 790 req/5h, $15/mo. Strong reasoner, unproven as a terminal operator.
12. **step-5** — no official row; AA 44.4 [I] / Vals 31.31 [I "Step 5 Preview"]. AA II 40; HLE-D 43.5 [I]; $1.48/task, 7.2 min/task (fastest serious agent); 1,700 req/5h, $60/mo **limited-time promo** (regular limits were 426/$15); closed weights; AA single-source.
13. **qwen3.8-max** — official 27.0 [B] / AA 38.9 [I] / Vals 37.88 [I]. AA II 34; DeepSWE 57 [B]; $10.03/task, 67 tok/s; 162 req/5h, $15/mo. Superseded by qwen4-max at a third of task cost.
14. **mimo-v2.6-pro** — official 27.0 [B] / AA 35.4 [I]. AA II 30; AA-LCR 86.3 (best in catalog); $0.26/task but 44.5 min/task; 3,260 req/5h, $15/mo. Long-context analyst, not a terminal agent.
15. **kimi-k3** — official 23.0 [B] / AA 12.6 [I] / Vals 16.67 [I]. AA II 17 (low effort only); DeepSWE 69 [B]; superseded by K3.1 Pro.
16. **gpt-5.6-luna** — official 17.6 [B] / AA 11.6 [I]; AA II 24; superseded by GPT-6 Luna.
17. **mimo-v2.6-flash** — official 16.1 [B] / AA 23.7 [I]; AA II 27; $0.13/task, 41 tok/s; 30,100 req/5h, $60/mo; cheap but weak.
18. **gpt-6-luna** — official 15.2 [B] / AA 12.6 [I]; AA II 28; $0.20/task, 151 tok/s; 77%+ hallucination flag; 4,230 req/5h, $15/mo.
19. **minimax-m3** — official 7.6 [B] / AA 2.0 [I]; AA II 19; old model, no current advantage.
20. **deepseek-v4-pro** — official 6.7 [B] / AA 14.1 [I]; AA II 23; old high-parameter reasoner, not an operator.
21. **beam-contributor** — official 6.4 [B] / AA 3.0 [I] / Vals 4.04 [I]; AA II 18; free but not a terminal agent.

Not credible as autonomous terminal agents on current evidence (no official row or low independent TB 4.1): minimax-m3.1-flash (AA 25.8 [I], Vals 25.76), vllm/qwen_27b (AA 5.6 [I], Vals lists old Qwen runs), qwen3.7-plus (AA 1.0 [I]), qwen3.8-flash (no row), longcat-2.5 (no independent row), iceman-contributor-free (no row), subq-savant-1.4-free (no row).

### Repo patching and bug fixing

No official SWE-bench Verified rows exist for any 2026 model (board frozen). Vals archived its SWE-bench page Sep 1. DeepSWE v1.1 is official but frozen at Sep 22 — use it plus FrontierCode, and keep the harnesses apart.

- **DeepSWE v1.1 official [B] (Sep 22 snapshot, mini-swe-agent):** GLM-5.3 69, Kimi K3 69, GPT-5.6 Luna 67, GLM-5.3 Flash 63, DeepSeek V4 Pro 63, Qwen3.8 Max 57. No row for DeepSeek 1017/1214, GLM-5.4, MiniMax-M4, Muse Ember 1.1, Qwen4 Max, Step 5, Hy4, MiMo, GPT-6 Luna.
- **Vendor DeepSWE v1.1 claims [V]:** Gemini 4 Argon 77.9, DeepSeek V4.1 Flash 1017 77.0, Kimi K3.1 Pro 75.5, Hy4 74.9, MiniMax M3.1 Flash 73.7, MiMo-V2.6-Pro 71.9, GLM-5.3 66.9, GPT-6 Luna 66.6, Beam 43.3; SubQ Savant 1.4 66.4 (preview). Always tag [V].
- **Vals SWE-bench archived [I, old harness]:** DeepSeek V4 Pro 0813 96.4, GLM-5.3 95.4, Kimi K3 93.4, GPT-5.6 Luna 93.0, GLM-5.3 Flash 92.0, Qwen3.8 Max 85.6, Qwen 27B 86.0, Kimi K2.7 Code 78.2 (removed), MiniMax M3 75.0, Qwen3.7 Plus 66.7. None of the new models has a row.
- **FrontierCode-AA 2.0 [I AA harness]:** Haiku 5.5 34.9, MiniMax-M4 32.9, Hy4 31.2, Muse Ember 1.1 29.7, DeepSeek 1214 28.4, GLM-5.4 28.2, Qwen4 Max 26.5, Gemini 4 Argon 25.7, Kimi K3.1 Pro 25.5, GPT-6 Luna 25.2, Step 5 25.1, MiMo Pro 24.0, Qwen3.8 Max 23.6, GLM-5.3 21.6, MiniMax M3.1 Flash 20.8, GPT-5.6 Luna 17.6, GLM-5.3 Flash 17.2, DeepSeek V4 Pro 17.1, Qwen27B 14.9, Kimi K3 10.9, Beam 5.1. (Numbers as reported Dec 16; some rows overlap older vendor figures — use as independent composite.)
- **Cognition FrontierCode 2.0 [B, different harness]:** Haiku 5.5 28.9, Gemini 4 Argon 27.6, GPT-6 Luna 22.7, DeepSeek 1017 20.2, GLM-5.3 20.2, Kimi K3.1 Pro 19.9, Kimi K3 18.9, GLM-5.3 Flash 14.9, Beam 1.0 3.4. No rows for 1214, GLM-5.4, MiniMax-M4, Muse Ember 1.1, Qwen4 Max, Step 5, or Hy4. Never mix with AA's run.
- **Long-run repo endurance (sweMarathon, vendor):** Step 5 preview 72.7 [V], Kimi K3.1 Pro 51.7 [V], Hy4 43.8 [V], GLM-5.3 42.5 [V]; no refresh for new models.
- Beam 1.0 is a legitimate single-shot patcher in vendor tests (SWE-bench Verified 81.6 [V]; 80.9 on its own card) despite failing as a terminal agent (AA II 17.7, official TB 6.4). MiniMax-M4 and DeepSeek 1214 have strong scores but no repo-patch board row yet.

### Fast edits and first-pass review

1. **beam-contributor** — free and unlimited on Go (renamed from `beam-free`; same Beam 1.0 canonical id). 390 tok/s, 0.66s TTFT / 5.18s first answer, 1.46 min/task, concise reasoning. Single-shot patch quality is real (SWE-bench ~81 [V], LiveCodeBench 88.3 [V]); depth is not (AA II 18, official TB 6.4 [B], FrontierCode 3.4 [B]). Requires allowing training on request data and unavailable in many regions.
2. **muse-ember-1.1** — $0.077/task, 160 tok/s, 10 min/task; AA II 41, official TB 47.3 [B] (Muse Code xhigh), Vals 44.95; 41,200 req/5h, $60/mo. The paid step up from Beam for bounded execution, but weak factual knowledge (25% Omni accuracy, 24.2% hallucination), region-limited, Go output cap 270k. Verify anything factual.
3. **gpt-6-luna** (low effort) — $0.20/task, 151 tok/s, 8.3 min/II task at max. Hallucination flag (~79% AA-Omniscience) — only for non-factual or verified work.
4. **claude-haiku-5-5** (high/xhigh) — $1.87/task, 253 tok/s. The quality option for bounded edits and reviews; TB 40.0 [B], AA-LCR 82.7, FrontierCode-AA 34.9 [I].
5. **hy4-flash** — $0.07/$0.28, 1M ctx + vision, 60,700 req/5h, $100/mo. Cheap doc parsing: ExtractBench 76.0 [B], ParseBench-2 72.3 [B]; fails ExtractBench Pro 3% [B] and TB 4.1 11.8 [B]. Easy docs only.
6. **vllm/qwen_27b** (low/medium effort) — free and local; low effort answers ~14s vs 129s at xhigh. First choice for bounded private chores; keep to 2 concurrent, 4 max.

### Hard reasoning and debugging

- **AA II v5.0.2 (integers on live board):** Gemini 4 Argon 51 > Kimi K3.1 Pro 47 ≈ MiniMax-M4 47 > Qwen4 Max 43 > GLM-5.4 42 > DeepSeek V4.1 Flash 41 ≈ Muse Ember 1.1 41 > Step 5 40 > Claude Haiku 5.5 37 > Hy4 35 > Qwen3.8 Max 34 > GLM-5.3 32 > MiMo-V2.6-Pro 30 > MiniMax M3.1 Flash 29 > GPT-6 Luna 28 ≈ GLM-5.3 Flash 28 > MiMo-V2.6-Flash 27 > GPT-5.6 Luna 24 > DeepSeek V4 Pro 23 > Qwen 27B 20 > MiniMax M3 19 > Beam 18 > Kimi K3 17 (low only). Grok 4.7 (35) remains excluded by policy.
- **HLE [I]:** Argon 57.1, K3.1 Pro 52.5, MiMo-Pro 49.4, MiniMax M3.1 Flash 48.0, Kimi K3 46.9 (low), Haiku 5.5 44.4, Qwen3.8 Max 43.1, GLM-5.3 42.3, DeepSeek V4 Pro 41.0, GLM-5.3 Flash 39.9, GPT-5.6 Luna 39.5, GPT-6 Luna 38.5, Qwen3.8-Flash-Next 38.0, Qwen3.7 Plus 35.6, MiMo-Flash 35.1, Beam 34.7, Qwen 27B 33.9. No AA HLE row for DeepSeek 1214, GLM-5.4, MiniMax-M4, Muse Ember 1.1, Qwen4 Max, or Step 5.
- **HLE with tools [V, older]:** Kimi K3.1 Pro 70.0, LongCat 2.5 63.1, GLM-5.3 62.5, DeepSeek V4 Pro 60.0, Hy4 59.1, Kimi K3 56.0, Hy4-Flash 55.2.
- **HLE-Diamond [I]:** Qwen4 Max 44.9, MiniMax-M4 43.7, Step 5 43.5, Kimi K3.1 Pro 37.3, GLM-5.4 36.9, DeepSeek 1214 33.1, Hy4 32.7, Haiku 5.5 29.6, Muse Ember 1.1 29.0, MiniMax M3.1 Flash 28.1, Kimi K3 26.9, Qwen3.8 Max 24.0, GPT-6 Luna 22.2, GPT-5.6 Luna 20.9, DeepSeek V4 Pro 19.5, GLM-5.3 Flash 18.2, GLM-5.3 17.9, MiniMax M3 16.0, Qwen 27B 15.3, MiMo-Pro 15.2, MiMo-Flash / Qwen3.7 13.9, Beam 12.8.
- **GPQA Diamond (legacy independent rows):** MiniMax M3 92.9 > Qwen3.8-Max / DeepSeek V4 Pro 92.8 > Qwen3.8-Flash-Next 92.3 > GLM-5.3 91.7 > GLM-5.3-Flash 91.2 > GPT-5.6 Luna 91.1 > Qwen 27B 90.5 > Qwen3.7 Plus 90.0; vendor: Kimi K3 93.5, MiMo-Pro? n/a. AA no longer lists GPQA for newer models.
- **Factuality:** see the scorecard footnote — GLM-5.4 has the least hallucination among new models but low accuracy; MiniMax-M4 is high-hallucination; DeepSeek 1214 is 64.2%; Muse Ember 1.1 is weak on knowledge; GPT-6 Luna is worst; Qwen4 Max is the best factuality pick.

### Long context (prompts over ~200k)

Everything on Go serves 1M except `iceman-contributor-free` (262k) and the two vllm aliases (262k). `subq-savant-1.4-free` claims **4,194,304 ctx/out** [V] — beta, vendor-only evidence, limited regions, unpublished daily cap.

- **Reasoning over long context (AA-LCR, current rows):** Kimi K3 88.7 (low) > Kimi K3.1 Pro 86.3 ≈ MiMo-V2.6-Pro 86.3 > GPT-5.6 Luna 83.7 > GPT-6 Luna 83.3 > MiniMax M3 83.0 > Haiku 5.5 82.7 > Qwen 27B 82.0 > Qwen3.8 Max 80.3 ≈ DeepSeek V4 Pro 80.3 > GLM-5.3 Flash 80.0 > Gemini 4 Argon 79.7 ≈ GLM-5.3 79.7 ≈ MiniMax M3.1 Flash 79.7 ≈ Qwen3.8-Flash-Next 79.7 > Beam 78.0 > MiMo-Flash 74.3 > Qwen3.7 Plus 73.0. No AA-LCR row for DeepSeek 1214, GLM-5.4, MiniMax-M4, Muse Ember 1.1, or Qwen4 Max. SubQ claims AA-LCR 84.5 [V] and RULER 92.6 at 4M [V] — unverified.
- **Retrieval:** Muse Spark's old MRCR 98.5 [V] is gone (model removed); GPT-5.6 Luna's MRCR 41.3 [V] remains a warning that AA-LCR (reasoning) ≠ needle retrieval. No updated MRCR data for the new models.
- **Pricing tiers:** GPT-5.6 / GPT-6 Luna 2× input above 272k; Claude Haiku 5.5 5× above 100k ($0.50/$2.50); MiniMax M3 higher rate above 512k; Qwen3.7 Plus 3× above 256k; DeepSeek V4 Pro / V4.1 Flash / Fast have a 2× **time-of-day peak** multiplier on Go (weekdays 01:00–04:00 and 06:00–10:00 UTC), not a length tier. Flat at 1M: DeepSeek Flash, Hy4 family, MiMo pair, Kimi family, GLM pair, MiniMax M4/M3.1 Flash, Qwen4 Max, Argon, Muse Ember 1.1, Step 5, SubQ.

### Vision, documents, and GUI

1. **vllm/qwen_27b** — OSWorld-Verified 84.3 [V], OmniDocBench 91.1 [V], ExtractBench 89.75 [B], MMMU-Pro 83.9 [I Vals], AndroidWorld 81.9 [V]. Local and free; document/GUI specialist.
2. **gemini-4-argon** — only Go model exposing audio input (also video/PDF); MMMU-Pro 88 [I medium], vendor Chartography 71.6 [V], LVBench 91.7 [V]; weak on Vals CUA-bench 4.8 [I]. Scarce after promo ended.
3. **mimo-v2.6-pro** — old OSWorld 82.0 [V], omni input (text+image+audio+video), $0.26/task; slow.
4. **mimo-v2.6-flash** — OSWorld 80.8 [V], cheap omni input, 41 tok/s.
5. **hy4** — OSWorld 2.1 78.9 [V], MMMU-Pro 78.6 [V], 2,710 req/5h, $60/mo.
6. **glm-5.3-flash** — MMMU-Pro 86.0 [I Vals], cheapest strong vision ($0.15/$0.50), slow.
7. **new multimodal options (verify depth):** GLM-5.4 (MMMU-Pro 79.4 [I], text+image+PDF), MiniMax-M4 (MMMU-Pro 81.4 [I], text+image+video, no official GUI row), Muse Ember 1.1 (text/image/video/PDF on Go; Meta docs add audio; vendor OSWorld 2.1 75.7 partial / 39.1 binary [V], $0.08/task, weak factual accuracy, region-limited). They are cheap ingestion candidates, not proven GUI agents.
8. **hy4-flash** — cheap doc parsing: ExtractBench 76.0 [B], ParseBench-2 72.3 [B]; fails ExtractBench Pro 3% [B]. Easy docs only.
9. **qwen3.7-plus** — MMMU-Pro 80.5 [I], IFBench 78.0 [I], GUI claims [V], but TB 4.1 1.0 [I]: document engine only, never an agent.

OSWorld trap: MiniMax M3's 70.1 [V] is OSWorld-Verified at 200 steps; OSWorld 2.0 measures it 4.6 [B]. Different versions/step budgets — never quote 70.1 without both. AA has dropped OSWorld from its pages; vendor OSWorld claims for new models are not independently verified.

### Instruction following

Rows are scarce since AA deprecated the legacy suite. Published: `minimax-m3` IFBench 82.9 [I], `qwen3.7-plus` 78.0 [I], `beam-contributor` 79.6 [V], `vllm/qwen_27b` 79.5 [V]. New models have no independent IFBench row. For strict format/policy compliance, run the [local eval protocol](#local-eval-protocol); treat vendor IF numbers as upper bounds.

### Bulk mechanical work

Ranked by effective cost under this plan:

1. **vllm/qwen_27b** — free, local, private, off the Go allowance. Default for bounded mechanical chores (OpenSpec archive, titles, changelogs, renames, extraction, classification). Concurrency 2 ideal, 4 hard ceiling — queue wider batches.
2. **beam-contributor** — free, unlimited Go allowance, 390 tok/s, concise outputs; renamed from `beam-free`, same model. Requires training permission; many regions blocked.
3. **muse-ember-1.1** — $0.08/task, 160 tok/s, 10 min/task, 41,200 req/5h, $60/mo. Cheap paid throughput; weak factual knowledge and region-limited. Verify facts or pair with a stronger model.
4. **gpt-6-luna** (low) — $0.20/task, 151 tok/s; hallucination flag applies.
5. **hy4-flash** — $0.07/$0.28, 60,700 req/5h, $100/mo.
6. **mimo-v2.6-flash** — $0.13/II task, 30,100 req/5h, $60/mo, cheap omni input.
7. **minimax-m3.1-flash** — $0.49/task, but very verbose (161M II output tokens) and 17 min/task.
8. **subq-savant-1.4-free** — free beta, 4M context, but vendor-only evidence, region-limited, retained/reviewable, unpublished daily request cap — do not rely on it for production bulk work.

`deepseek-v4.1-flash-fast` is **opt-in only** and never a bulk option: same 1214 weights, 2× Go unit price ($0.30/$1.20 vs $0.15/$0.60), $20/mo Go cap vs $100, and 2× peak multiplier. Never select it unless the user explicitly asks for the fast variant; use standard `deepseek-v4.1-flash` (also 2× during peak hours).

### Security and cyber

- **glm-5.3** — CyberGym 84.5 [V] (claimed SOTA at release), CWE-bench 44 [B], ExploitGym 105/130 [V], real-world disclosure program (2,436 vulnerabilities / 269 projects [V]). Older but the tested pick.
- **glm-5.4** — CWE-bench v2 49.6% [B, rank 19]; ExploitBench PLUS 0.0% [I]; no CyberGym row. Mixed; benchmark version differs from GLM-5.3's CWE-bench number.
- **mimo-v2.6-flash** — CyberGym 95.1 [V], CyberBench 75.4 [I Vals #7], $0.14/$0.28.
- **gemini-4-argon** — CWE-bench v1 68% [B] tied #1, Gray Swan IPI 0.7% [V] (prompt-injection robustness), positioned for cyber defense.
- **minimax-m3.1-flash** — CyberGym 82% [V] at $0.15/$0.60.
- **minimax-m4** — Vals CyberBench v1.1 71.96% [I] but ExploitBench PLUS 0.0% [I]; no CyberGym/CWE row.
- **No security rows found** for DeepSeek 1214 / Flash Fast, Muse Ember 1.1, SubQ Savant 1.4, or Beam Contributor beyond Reflection's internal Iris safety report (not comparable benchmark lanes).

### Office, spreadsheet, and SaaS automation

- **deepseek-v4.1-flash (1214)** — AutomationBench-AA 73.4 [I].
- **qwen4-max** — AutomationBench 72.6 [I AA], Finance Agent 66.7 [I Vals #9].
- **muse-ember-1.1** — AutomationBench-AA partial 71.6% [I] (vendor claims lower at 42.2); cheap but knowledge-limited.
- **minimax-m4** — AutomationBench-AA 70.6 [I]; slow.
- **glm-5.4** — AutomationBench 69.4 [I].
- **hy4** — AutomationBench 65.6 [I AA] (vendor 56.2 at a different version — cite [I]).
- **minimax-m3.1-flash** — AutomationBench 62.2 [V] (vendor).

## Where size misleads

| Model                      | Size                                          | What size advertises                                    | What the evidence says                                                                                                                                                       |
| -------------------------- | --------------------------------------------- | ------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| vllm/qwen_27b              | 27B dense                                     | SWE-bench 86.0 [I Vals], ExtractBench 89.75 [B]         | AA TB 4.1 5.6 [I], ProgramBench 0.00, TB-Science 0.00 — repo/document specialist, not terminal agent or from-scratch builder.                                                |
| beam-contributor           | 501.3B / 23.4B active                         | SWE-bench ~81 [V], LiveCodeBench 88.3 [V], 390 tok/s    | Official TB 4.1 6.4 [B], AA 3.0 [I], Vals 4.04, FrontierCode 3.4 [B], AA II 18 — half a trillion parameters don't buy terminal competence.                                   |
| deepseek-v4-pro            | 1.6T / 49B active                             | GPQA 92.8 [I], 1M ctx                                   | Official TB 4.1 6.7 [B] — reasoner, not operator.                                                                                                                            |
| qwen3.8-max                | 2.4T MoE                                      | GPQA 92.8 [I], HLE 43.1 [I]                             | Official TB 4.1 27.0 [B], $10.03/task — flagship scale doesn't buy terminal competence; successor qwen4-max scores 45.2 [B] at a third of the cost.                          |
| minimax-m4                 | 2.74T / 66B active                            | AA II 47, HLE-D 43.7 [I], AA TB 56.1 [I]                | No official TB row, 30.7 min/task, 124s first answer, 41.6% hallucination at max, weights not yet released — strong reasoner, unproven operator.                             |
| kimi-k3                    | 2.8T / 104B active                            | TB 2.1 88.3 [V], older SWE-bench                        | Official TB 4.1 23.0 [B] — old-benchmark strength doesn't transfer to 4.x. Superseded by K3.1 Pro.                                                                           |
| glm-5.4                    | ~750B-scale Loop Transformer                  | AA II 42, official TB 44.2 [B], "comparable to 2–3T"    | $5.08/task, 99 tok/s, 198 req/5h, 11.9% hallucination + 26% accuracy, weights not released, Vals Index 56.09 below GLM-5.3 — expensive escalation, not a workhorse.          |
| muse-ember-1.1             | params unpublished                            | Official TB 47.3 [B], $0.08/task, 160 tok/s, multimodal | 25% Omni accuracy / 24.2% hallucination; Meta admits weak knowledge; region-limited; no independent repo/security rows — fast cheap executor, not a knowledge/coding expert. |
| deepseek-v4.1-flash (1214) | 552B total / 16B active (AA); 763B checkpoint | AA II 41, AA TB 53.0 [I], 230 tok/s, $0.86/task         | No official 1214 row; 64.2% hallucination; 208k output tokens/task; vendor TB 61.1 unverified — verify factual output.                                                       |
| hy4-flash                  | 220B / 12B active                             | WorkIndex ≈ Haiku 5.5 in blind eval [V], 1/13 Hy4 cost  | ExtractBench Pro 3% [B], TB 4.1 11.8 [B] — cheap quality on easy tasks, hard ceiling on hard ones.                                                                           |
| mimo-v2.6-pro              | 1.02T / 42B active                            | AA-LCR 86.3 [I], TB 4.1 27–35                           | 45 tok/s, 44.5 min/II task — scale delivers quality, not speed.                                                                                                              |
| step-5                     | closed weights                                | AA II 40, AA TB 44.4 [I], 7.2 min/task                  | No official TB row; Vals 31.31; single-source AA; limited-time 1,700/$60 promo — verify before relying.                                                                      |

## Served catalog

The 29 usable `opencode-go` models (the 30th Go id, `grok-4.7`, is **banned** — kept out of the table) plus the two local vllm aliases (31 rows total). Prices are per 1M tokens (input / output; cache read in parentheses where listed). Go allowance columns are requests per 5-hour window and monthly dollar cap for the **Go $10/mo** plan; Go Plus and Teams scale these (see notes).

| Model                    | Context / Max out                  | Input                      | Weights (license)                    | $/1M in–out (cache)                       | Go req/5h · $/mo                   | Released (Go)             |
| ------------------------ | ---------------------------------- | -------------------------- | ------------------------------------ | ----------------------------------------- | ---------------------------------- | ------------------------- |
| beam-contributor         | 1,048,576 / 131,072                | text                       | open (Apache-2.0)                    | $0 / $0                                   | ∞ · ∞                              | 2026-12-01                |
| claude-haiku-5-5         | 1,000,000 / 128,000                | text+image+pdf             | closed                               | $0.10 / $0.50 ($0.01); >100k: $0.50/$2.50 | 3,850 · $15                        | 2026-10-07                |
| deepseek-v4-pro          | 1,000,000 / 384,000                | text                       | open (MIT)                           | $0.66 / $1.98 ($0.022); 2× peak           | 1,040 · $15                        | 2026-04-24                |
| deepseek-v4.1-flash      | 1,000,000 / 384,000                | text+image                 | open (MIT)                           | $0.15 / $0.60 ($0.003); 2× peak           | 43,300 · $100                      | 2026-12-14                |
| deepseek-v4.1-flash-fast | 1,000,000 / 384,000                | text+image                 | open (MIT)                           | $0.30 / $1.20 ($0.006); 2× peak           | not published · $20                | 2026-12-15                |
| gemini-4-argon           | 1,048,576 / 65,536                 | text+image+video+audio+pdf | closed                               | $4 / $20 ($0.20); audio in $4             | 142 · $15 (Plus 566 · $60)         | 2026-10-13                |
| glm-5.3                  | 1,000,000 / 131,072                | text                       | open (license n/l)                   | $1.40 / $4.40 ($0.26)                     | 2,640 · $200                       | 2026-08-14                |
| glm-5.3-flash            | 1,000,000 / 131,072                | text+image+video           | open (license n/l)                   | $0.15 / $0.50 ($0.03)                     | 6,320 · $60                        | 2026-08-26                |
| glm-5.4                  | 1,000,000 / 131,072                | text+image+pdf             | closed (weights promised)            | $1.40 / $4.40 ($0.26)                     | 198 · $15                          | 2026-12-03                |
| gpt-5.6-luna             | 1,050,000 (input 922k) / 128,000   | text+image+pdf             | closed                               | $0.20 / $1.20 ($0.02); 2× >272k           | 2,050 · $15                        | 2026-07-09                |
| gpt-6-luna               | 1,050,000 (input 922k) / 128,000   | text+image+pdf             | closed                               | $0.10 / $0.50 ($0.01); 2× >272k           | 4,230 · $15                        | 2026-09-22                |
| hy4                      | 1,048,576 (input 983,040) / 65,536 | text+image                 | open (Tencent Hy License v1.0)       | $0.834 / $2.501 ($0.042)                  | 2,710 · $60                        | 2026-11-04                |
| hy4-flash                | 1,048,576 (input 983,040) / 65,536 | text+image                 | open (Tencent Hy License v1.0)       | $0.07 / $0.281 ($0.003)                   | 60,700 · $100                      | 2026-11-30                |
| iceman-contributor-free  | 262,144 / 131,072                  | text                       | closed (stealth)                     | $0 / $0                                   | ∞ · ∞                              | 2026-10-24                |
| kimi-k3                  | 1,048,576 / 1,048,576              | text+image+video           | open (Kimi K3 License)               | $3 / $15 ($0.30)                          | 98 · $15                           | 2026-07-16                |
| kimi-k3.1-pro            | 1,048,576 / 1,048,576              | text+image+video           | open (Kimi K3.1 Pro License)         | $2 / $10 ($0.20)                          | 588 · $60                          | 2026-10-23                |
| longcat-2.5              | 1,000,000 / 262,144                | text+image                 | open (MIT)                           | $0.30 / $1.20 ($0.006)                    | 11,400 · $60                       | 2026-11-02                |
| mimo-v2.6-flash          | 1,048,576 / 131,072                | text+image+audio+video     | open (license n/l)                   | $0.14 / $0.28 ($0.0028)                   | 30,100 · $60                       | 2026-09-22                |
| mimo-v2.6-pro            | 1,048,576 / 131,072                | text+image+audio+video     | open (license n/l)                   | $0.435 / $0.87 ($0.0036)                  | 3,260 · $15                        | 2026-09-22                |
| minimax-m3               | 1,000,000 / 131,072                | text+image+video           | open (license n/l)                   | $0.30 / $1.20 ($0.06); 2× >512k           | 3,210 · $60                        | 2026-06-01                |
| minimax-m3.1-flash       | 1,000,000 / 524,288                | text+image+video           | open (license n/l)                   | $0.15 / $0.60 ($0.015)                    | 3,880 · $20                        | 2026-10-19                |
| minimax-m4               | 1,000,000 / 262,144                | text+image+video           | closed (weights promised; 2.74T/66B) | $0.80 / $3.10 ($0.05)                     | 790 · $15                          | 2026-12-03                |
| muse-ember-1.1           | 1,048,576 / 270,000                | text+image+video+pdf       | closed                               | $0.07 / $0.35 ($0.002)                    | 41,200 · $60                       | 2026-12-16 (launch Dec 8) |
| qwen3.7-plus             | 1,000,000 / 65,536                 | text+image+video           | closed                               | $0.40 / $1.60 ($0.04); >256k: $1.20/$4.80 | 4,310 · $60                        | 2026-06-02                |
| qwen3.8-flash            | 1,000,000 / 131,072                | text+image+video           | closed                               | $0.15 / $0.47 ($0.016)                    | 5,400 · $30                        | 2026-08-26                |
| qwen3.8-max              | 1,000,000 / 131,072                | text+image+video           | closed (2.4T params)                 | $2 / $6 ($0.25)                           | 162 · $15                          | 2026-08-03                |
| qwen4-max                | 1,000,000 / 262,144                | text+image+video           | closed                               | $1.50 / $4.50 ($0.075)                    | 463 · $15                          | 2026-11-16                |
| step-5                   | 1,000,000 / 65,536                 | text+image+video           | closed (GA weights unpublished)      | $1 / $2.70 ($0.10)                        | 1,700 · $60 (promo; was 426 · $15) | 2026-12-01 (GA Nov 30)    |
| subq-savant-1.4-free     | 4,194,304 / 4,194,304              | text+image+pdf             | closed (preview/beta)                | $0 / $0                                   | ∞ · ∞                              | 2026-12-06                |
| vllm/qwen_27b            | 262,144 / 20,000                   | text+image                 | open (Apache-2.0, Qwen3.8 27B)       | local · free                              | —                                  | 2026-08-14                |
| vllm/qwen3.8-27b         | 262,144 / (auto)                   | text+image                 | open (Apache-2.0, same model)        | local · free                              | —                                  | 2026-08-14                |

Notes:

- **Model count:** `opencode models` lists 32 ids: 30 Go entries (29 usable Go models above + banned `grok-4.7`, 500k/500k, text+image, closed, $2/$6, >200k 2×, 169/$15, 2026-09-21) plus 2 vllm aliases for one local model. The table above has 31 active rows (29 Go + 2 vllm). `deepseek-v4.1-flash-fast` and its standard sibling share canonical `deepseek/deepseek-v4.1-flash-1214`; the "fast" id runs on OpenCode's own faster capacity at 2× price and a separate $20/mo Go cap, with no published 5h estimate and no separate benchmark. It is **opt-in only** — never selected unless the user explicitly asks for the fast variant. Its 2× peak multiplier matches the standard model.
- **Go allowance mechanics:** the paid-item allowance is pooled across all paid Go models. 5-hour limit = 20% of monthly allowance (window starts on first use), weekly = 50% of monthly (resets Monday 00:00 UTC), monthly = 100% per billing cycle. Switching models draws the same pool. Per-model figures above are maximums if you use only that model. Go Plus ($40/mo) and Go Teams ($20/member/mo; Go + $5/model) have higher caps; prices per token are identical across tiers. Overages use the account balance or a pay-as-you-go provider (`opencode`, different pricing — don't mix its prices into Go math).
- **Free-tier/day limits:** `beam-contributor`, `iceman-contributor-free`, and `subq-savant-1.4-free` show ∞ requests / ∞ monthly cap but are subject to an **unpublished daily request limit** for free models; SubQ has "its own daily request limit". Free access is limited-time in several cases and subject to region/workspace settings.
- **Pricing changes this window:** Gemini 4 Argon's 50% intro discount ended Dec 1 (now $4/$20, allowance 142/$15 on Go — previously listed 566/$30); DeepSeek peak multiplier applies to V4 Pro, V4.1 Flash, and Flash Fast (weekdays 01:00–04:00 and 06:00–10:00 UTC, 2×); all other Go prices unchanged. models.dev and the Go endpoint differ from vendor pages for DeepSeek (Go $0.15/$0.60 vs vendor list $0.30/$1.20); Go/Zen pricing also differs.
- **Regions/privacy:** Beam Contributor is free but requires enabling "Allow paid endpoints that train on request data", trains on prompts/completions, and is blocked in many regions (Angola, Belarus, Cambodia, China incl. HK/Macau, Cuba, DRC, Equatorial Guinea, Iran, Iraq, Laos, Libya, Nigeria, North Korea, Russia, Syria, Turkmenistan, Uzbekistan, Venezuela, Crimea/Donetsk/Luhansk). Muse Ember 1.1 is limited to Meta Geographic Use Policy regions. SubQ Savant 1.4 Free is limited-regions beta with requests retained/reviewed for misuse. Iceman Contributor Free trains on prompts and is non-ZDR. LongCat 2.5 is hosted in China and needs Global region. DeepSeek 1214 may need Global region enabled in privacy settings; its ZDR agreement is valid through 2026-12-31. All Go models require a validated client/session id.
- **Release-date discrepancies:** Muse Ember 1.1 launched Dec 8 (Meta) but entered Go Dec 16; GLM-5.4 launched Nov 23 (Z.ai) / Dec 2 (AA/TB), Go Dec 3; MiniMax-M4 Dec 3; DeepSeek 1214 Dec 14; SubQ Savant 1.4 Dec 2 (vendor) / Dec 6 (Go); Beam Contributor Go Dec 1 for a model publicly released Oct 16; Step 5 GA Nov 30 / Go Dec 1.
- **Limits conflicts:** Muse Ember Meta max output 524,288 vs Go clamp 270,000 (use 270k); qwen3.7-plus 65,536 on Go; step-5 65,536 on Go despite preview cards; DeepSeek 1214 384k on Go/AA vs HF ≥256K; minimax-m4 262k on Go; `vllm/qwen3.8-27b` is auto-discovered alias of `qwen27b` — verify served limits after any vLLM upgrade. The server currently serves Qwen3.8 27B; a **Qwen4 refresh is expected** — confirm the served id and limits with `opencode models` after the upgrade.
- **License gaps:** GLM-5.3, GLM-5.3-Flash, MiMo-V2.6-Flash/Pro, MiniMax-M3, MiniMax-M3.1-Flash have `open_weights: true` but no license string on models.dev. GLM-5.4 is labeled open-weight by Vals but AA/OpenCode say not open and Z.ai only "plans" to open-source; MiniMax-M4 says it will open-source "within weeks" but no HF repo exists; treat both as closed for planning. Muse Ember 1.1, SubQ Savant 1.4, Iceman, and all Qwen/Claude/Gemini/GPT entries are closed.
- **Effort variants:** as listed in the skill — Qwen tops out at `#xhigh` (qwen4-max low/high/xhigh + toggle/budget; qwen3.8-max and qwen3.8-flash low/medium/xhigh + toggle/budget; qwen3.7-plus toggle/budget only); DeepSeek V4.1 Flash/Fast toggle + low/high/max; DeepSeek V4 Pro high/max; GLM-5.3/5.3-Flash/5.4 low/high/max; Haiku toggle→max; GPT-5.6/6 none→max; Kimi K3 max only, K3.1 Pro low/high/max (default max, always-on reasoning, replay reasoning history); MiniMax-M3 toggle only, M3.1 Flash low→max, M4 low→max (default max cannot disable); Hy4/Flash none/high; MiMo pair no named variants; LongCat toggle only; Beam Contributor low→max; Muse Ember minimal→max (default max); Step 5 low→max; SubQ low/high/max (default high, reasoning always on); Iceman no named variants.

## Removed and deprecated on-platform

Between 2026-11-30 and 2026-12-16:

- **`beam-free` → `beam-contributor`** (Dec 1): same underlying `reflection/beam-1.0-501b-a23b`; free access moved to the Contributor id with training-permission/region constraints. (Beam 2.0 is in pretraining per Reflection [V] — watch for a successor.)
- **`muse-spark-1.2-contributor` and `muse-spark-1.3-contributor` removed** (Dec 16): API returns 410 ModelDeprecated ("Use muse-ember-1.1 instead"). Old BenchLM/AA rows (Spark 1.2/1.3) remain historical only. `muse-ember-1.1-free` is an `opencode` Zen free model, not Go, and was deprecated Dec 16 when the free period ended.
- **`kimi-k2.7-code`** removed from Go/Zen Dec 1 (no longer in models.dev).
- **`hy3`** and **`hy4-preview`** deprecated Dec 7; **`hungerg-free`**, `hy4-flash-free`, `step-5-preview-free`, `minimax-m3.1-flash-free`, `longcat-2.5-free`, `longcat-2.5-preview-free`, `gemini-4-argon-contributor`, `cat-jam-free`, `crouton-alpha-free`, `space-bunny`, `glm-5.2`, `mimo-v2.5`/`-pro`, `minimax-m2.7` are already deprecated or not enabled.
- **Still served, prefer successor** (not removed): `gpt-5.6-luna` → `gpt-6-luna`; `kimi-k3` → `kimi-k3.1-pro`; `qwen3.8-max` → `qwen4-max`; `minimax-m3` / `minimax-m3.1-flash` → `minimax-m4` (mind its slowness/hallucination); `glm-5.3` → `glm-5.4` (but 5.4 costs more and is rationed).
- **Banned, not removed:** `grok-4.7` remains served on Go and is excluded by policy — never select it.

## Stealth and unranked models

- **`iceman-contributor-free`** — free, 262k/131k, text, closed stealth, training-on/non-ZDR. No AA, tbench, Vals, BenchLM, or FrontierCode row. StealthMark (Nov 10) places it 63/71 at 23.2/100, General Intelligence 20.1, Visual 30.5, ~46 tok/s — weak proxy, not an independent standard benchmark. Treat as unranked.
- **`qwen3.8-flash`** — no independent rows for this build. AA's only nearby entry is **Qwen3.8-Flash-Next** (different build: II 28, AA TB 24.2 [I], FrontierCode-AA 27.1 [I], AA-LCR 79.7, GPQA 92.3 [I], BenchLM #65 59.7) — usable only as a labeled proxy. Vendor GUI/desktop claims unverified. Do not assign production defaults until evaluated.
- **`longcat-2.5`** — no independent rows as of Dec 16 (AA page 404, no tbench/Vals/DeepSWE/FrontierCode overall). All published rows are vendor-run; the 2.0 → 2.5 delta is large (vendor TB 4.0 38.5 [V]). BenchLM hosts a page with 25 rows but no overall score. Treat as unranked.
- **`subq-savant-1.4-free`** — newly free beta (Dec 2/6), no AA entry at all, no tbench, no official DeepSWE, no Vals, no BenchLM score. Vendor-only claims: RULER 92.6% at 4M, AA-LCR 84.5, LongBench V2 68, DeepSWE 66.4, 4M ctx/out, always-on reasoning at low/high/max; list price $0.10/$0.50 (free on Go for a limited time). Limited regions, non-ZDR/reviewable, unpublished daily limit. Treat as unranked/unverified until a local eval or independent rows exist.
- **`deepseek-v4.1-flash-fast`** — same canonical 1214 weights as `deepseek-v4.1-flash`; no separate AA/benchmark measurement; 2× Go price, $20/mo cap, faster dedicated capacity. **Opt-in only:** never selected unless the user explicitly asks for the fast variant; use standard `deepseek-v4.1-flash`.
- **New ranked-but-thin models:** GLM-5.4, MiniMax-M4, Muse Ember 1.1 have AA/TB/Vals rows but no DeepSWE/FrontierCode(some)/security rows and unresolved weight-release status; see gaps in the caveats above. `qwen3.8-flash` and SubQ also lack any standard board coverage.

## Benchmark caveats

1. **TB 2.1 vs 4.x are different generations (tops 87.4 vs 71.2).** Collapse examples: Kimi K3 88.3 → 23.0; MiMo Flash 87.6 → 16.1; Beam 80.1 → 6.4; Hy4 preview 85.4 → 19.1; MiniMax M3 66.0 → 7.6.
2. **Harness and effort effects dominate.** Same model: Kimi K3.1 Pro 68.2 (AA mini-swe-agent) vs 59.7 (official Claude Code); Qwen4 Max 47.5 (AA) vs 45.2 (official mini-swe-agent) vs 49.49 (Vals); Muse Ember 1.1 54.0 (AA) vs 47.3 (official Muse Code xhigh) vs 44.95 (Vals); DeepSeek 1214 53.0 (AA) vs 44.95 (Vals) vs 61.1 vendor (Claude Code) with no official row; Qwen 27B TB 2.1 = 58.4 (Vals) / 73.0 (Terminus, V) / 79.8 (AA). Pin the harness and effort; official rows for open models often ran lower efforts while frontier rows ran max — read the harness before the score.
3. **Official SWE-bench Verified is frozen** (last entries Feb 2026). All Verified numbers here are vendor-run or Vals-run (Vals archived Sep 1); old-era comparisons only. DeepSWE is official but frozen at Sep 22 and has no rows for anything released after (no DeepSeek 1214, GLM-5.4, MiniMax-M4, Muse Ember, etc.). SWE-bench and live agentic results can diverge enormously (Beam: ~81 [V] patching vs TB 4.1 3.0/6.4 live).
4. **AA index version mixing** — AA II is v5.0.2 (still current), now rounded to integers on the live board; decimals are from AA pages. Vendor-quoted v4.1 scores (e.g. GPT-5.6 Luna "51.2", GLM-5.3-Flash "57") are inflation; never mix. Kimi K3's AA II 17 is low-effort-only; Muse 1.2's old "39.6" predates v5.0.2.
5. **AA removed/hid many models from the Current leaderboard** (GLM-5.3, MiniMax-M3, GPT-5.6 Luna, Qwen3.8 Max, Kimi K3, Qwen3.7 Plus, LongCat, Qwen3.8 27B, DeepSeek 1017, Grok 4.7); their individual AA pages remain live and were used here. 139 models on the current default board. Don't treat disappearance from the ranked list as a performance drop — but Grok's disappearance and policy are unrelated to quality.
6. **AA dropped OSWorld from model pages.** Vendor OSWorld claims for new models (Muse Ember 75.7 partial/39.1 binary OSWorld 2.1; DeepSeek 1214 83.3 offline subset; MiniMax M4 none) are not comparable to OSWorld-Verified/2.0 rows. Older trap: MiniMax M3 70.1 [V] at 200 steps vs OSWorld 2.0 4.6 [B].
7. **FrontierCode-AA 2.0 and Cognition FrontierCode 2.0 are different benchmarks.** AA's run: Haiku 34.9, MiniMax-M4 32.9, Hy4 31.2, Muse Ember 29.7, DeepSeek 1214 28.4, GLM-5.4 28.2, Qwen4 26.5, Argon 25.7, K3.1 Pro 25.5, Step 5 25.1, GLM-5.3 21.6. Cognition's run: Haiku 28.9, Grok 28.9 (banned), Argon 27.6, GPT-6 22.7, DeepSeek 1017 20.2, GLM-5.3 20.2, K3.1 19.9, K3 18.9, GLM-5.3 Flash 14.9, Beam 3.4. Never mix. SWE-bench Pro v1 vs v2-Hard likewise (Beam 66.1 vs 76.5).
8. **Vals runs TB 4.1 and Index with its own harness.** Updated Dec 14–15; 44/35 models. Use for relative comparisons (Vals TB 4.1: Kimi K3.1 64.14, Qwen4 49.49, DeepSeek 1214 44.95, MiniMax-M4 44.95, GLM-5.4 39.90, Hy4 38.38, Qwen3.8 Max 37.88, GLM-5.3 Flash 37.37, Haiku 35.86, Step 5 Preview 31.31, MiniMax M3.1 25.76, Kimi K3 16.67, Beam 4.04). Vals Index 61.46 DeepSeek 1214, 61.90 MiniMax-M4, 61.15 Kimi K3.1, 56.09 GLM-5.4, 57.18 Haiku, 53.28 Step 5, 51.88 MiniMax M3.1, 41.65 Beam. Note Vals labels GLM-5.4/MiniMax-M4 “open-weight” where AA/OpenCode/HF do not.
9. **Vendor appendix rows:** Tencent instruct-model rows (Hy3/Hy4/Hy4-flash/Hy4-preview) were published as images, BenchLM transcription is indirect; treat as [V]. SubQ, GLM-5.4, MiniMax-M4, Muse Ember vendor claims are directionally useful only.
10. **Parameter-count conflicts** (vendor vs independent): Hy4 770B/49B [V] vs 774B/50.2B [I]; DeepSeek V4.1 Flash 552B/16B (AA) vs 763B HF checkpoint; MiniMax-M4 2.74T/66B active (vendor/OpenCode); GLM-5.4 ~750B-scale Loop Transformer; Beam 501.3B/23.4B; Qwen3.8 Max 2.4T; Muse Ember unpublished. Mid-2026 counts still mentioned in older docs (Kimi K3 2.8T, MiMo Pro 1.02T, Beam 501B, Hy4 770B) are for context only; parameters never decide selection.
11. **Price conflicts:** Go vs Zen vs vendor list (DeepSeek 1214 Go $0.15/$0.60 vs AA/vendor $0.30/$1.20; Zen $0.12/$0.48; fast Go $0.30/$1.20 vs Zen $0.60/$2.40). Use Go prices for allowance math; note 2× peak multiplier 01:00–04:00 and 06:00–10:00 UTC weekdays for all DeepSeek items. Gemini Argon intro discount ended Dec 1. Step 5 promo allowance is limited-time (regular ~426/$15). Free models have unpublished daily caps.
12. **Thinking-history and effort defaults:** Kimi K3/K3.1 Pro think always-on (default max; drop to low for speed) and require the harness to replay `reasoning_content`; hot-swapping mid-session is unstable. MiniMax-M4 and SubQ cannot disable reasoning (default max/high). Qwen tops out at xhigh; the three Qwen budget models expose toggle/size rather than `#max`.
13. **Hallucination flags:** GPT-6 Luna worst (~79% AA-Omniscience), DeepSeek 1214 64.2%, MiniMax-M4 41.6% at max (60%+ lower efforts), Beam 41%, Muse Ember 24.2% with 25% accuracy, MiniMax M3.1 Flash tiny non-hallucination (6.31%), GPT-5.6 Luna 7.67%, Hy4 family low non-hallucination despite strong agentic scores. GLM-5.4 is the best new-model page (11.9% hallucination) but accuracy only 26%. Qwen4 Max is the best active factuality pick. For anything factual, verify or pair with a factuality model.
14. **Verbosity inflates wall time and cost:** DeepSeek 1214 ~208k output tokens/task and 15.1 min; MiniMax-M4 30.7 min/task (124s first answer); Step 5 7.2 min; Claude Haiku 5.5 first answer 193.5s at max vs ~6s low; Beam concise (53.7M tokens, 1.46 min); Muse Ember cheap $0.077/task at 10 min. A cheap verbose model can cost more per finished task than a pricier concise one.
15. **Successors watch:** GLM-5.4's successor is being teased by Z.ai; MiniMax-M4 is the new line (M3/M3.1 still served); DeepSeek V4.1 Flash 1214 superseded 1017; Muse Ember 1.1 superseded the Muse Spark line (Muse Spark removed from Go); Beam 2.0 is in pretraining and will likely replace Beam Contributor later; Gemini 4 Argon is now the only Go-audio model but its promo is over — watch Google's Gemini 4 Titanium/Decision 2 releases on other providers.

## Local eval protocol

Public benchmarks rank models; they do not rank models _on your tasks_. A 2-point benchmark gap is noise; a 2× local gap is a decision.

**Scope:** user-initiated only — the user asks for this (vetting a new default, ranking a stealth model, settling a dispute); day-to-day selection uses the published scorecard above. Re-run when a successor ships.

1. **Collect 40 real cases from this repo's history** — 8 per task class: repo-level bug fixes, terminal/scripted tasks, fast edits and reviews, hard debugging, document/vision work (adjust classes to your workload; the model under test must not have trained on the cases — recent commits beat old ones).
2. **Run each case 3 times, per candidate model, at a pinned effort setting.** Agentic variance is real; single runs mislead.
3. **Pin the harness, effort, prompts, and token budgets.** The single largest source of benchmark error is comparing a model on one harness to the same model on another. Pinning removes it.
4. **Score by outcome, then by cost.** Outcome = task completed within the budget without hand-holding. Cost = wall time and tokens per completed task, not per request. On the Go plan, also burn-test the allowance: a model that exhausts a 5-hour window in an afternoon (or a DeepSeek model during peak hours) is the wrong default regardless of quality.
5. **Adopt only on a real margin.** Candidate must beat the incumbent by more than 2× the 95% confidence interval across at least two task classes. Narrow wins don't survive harness variance.
6. **For unranked models (`iceman-contributor-free`, `qwen3.8-flash`, `longcat-2.5`, `subq-savant-1.4-free`, and separately `deepseek-v4.1-flash-fast`) this is the only ranking that exists** — they stay unrouted until the user commissions this protocol. When it runs: steps 1–5, then write the numbers into the scorecard with a `[local]` tag.

## Sources

Independent evaluation:

- EQ-Bench Creative Writing v3 — <https://eqbench.com/creative_writing.html> (external prose proxy, data as of 2026-12-29: GPT-6 Astra 2175, Kimi K3.1 Pro 2170, GLM-5.3 2078, GLM-5.3-Flash 1975, Gemini 4 Argon 1755, Qwen3.8 27B 1670, DeepSeek V4.1 Flash 1540; LLM-judged creative writing, not technical accuracy)
- Artificial Analysis — <https://artificialanalysis.ai/leaderboards/models> and model pages, accessed 2026-12-16: `/models/gemini-4-argon`, `/models/kimi-k3-1-pro`, `/models/minimax-m4`, `/models/qwen4-max`, `/models/glm-5-4`, `/models/deepseek-v4-1-flash`, `/models/muse-ember-1-1`, `/models/step-5`, `/models/claude-haiku-5-5`, `/models/tencent-hy4`, `/models/qwen3-8-max`, `/models/glm-5-3`, `/models/mimo-v2-6-pro`, `/models/minimax-m3-1-flash`, `/models/gpt-6-luna`, `/models/glm-5-3-flash`, `/models/mimo-v2-6-flash`, `/models/gpt-5-6-luna`, `/models/deepseek-v4-pro`, `/models/qwen3-8-27b`, `/models/minimax-m3`, `/models/reflection-beam`, `/models/kimi-k3`, `/models/qwen3-7-plus`, `/models/qwen3-8-flash-next`, `/models/grok-4-7` (banned; not used) · TB 4.1 evaluation: <https://artificialanalysis.ai/evaluations/terminalbench-4-1> · IFBench: <https://artificialanalysis.ai/evaluations/ifbench> · Intelligence Index methodology: <https://artificialanalysis.ai/evaluations/artificial-analysis-intelligence-index>
- Terminal-Bench 4.1 official — <https://www.tbench.ai/leaderboard/terminal-bench/4.1> · <https://www.tbench.ai> (pinned harness/effort rows; accessed 2026-12-16)
- Vals AI — <https://www.vals.ai> · TB 4.1: <https://www.vals.ai/benchmarks/terminal-bench-4-1> (Dec 14) · Vals Index: <https://www.vals.ai/benchmarks/vals_index> (Dec 15) · archived SWE-bench: <https://www.vals.ai/benchmarks/swebench> (Sep 1) · Harness benchmark: <https://www.vals.ai/benchmarks/harness-benchmark>
- BenchLM — <https://benchlm.ai> · model pages `/models/<slug>` (MiniMax-M4, GLM-5.4, Muse Ember 1.1, DeepSeek 1214, Beam 1.0, SubQ Savant 1.4) · BenchAlign v6.0 (225 models, Dec 16) · Terminal-Bench mirror <https://benchlm.ai/benchmarks/terminal-bench>
- DeepSWE v1.1 (Datacurve) — <https://deepswe.datacurve.ai/> (last updated 2026-09-22) · <https://huggingface.co/datasets/datacurve/deep-swe>
- Cognition FrontierCode 2.0 — <https://cognition.com/frontiercode> · <https://cognition.com/blog/frontier-code-2.0>
- StealthMark — <https://stealthmodels.com/benchmarks/models/iceman-contributor> · <https://stealthmodels.com/benchmarks/models/tinsel-alpha>
- Scale HLE — <https://scale.com/leaderboard/humanitys_last_exam> · ARC Prize — <https://arcprize.org/leaderboard> · LlamaIndex ParseBench / ExtractBench · Epoch FrontierMath v2 · OSWorld 2.0 (arXiv 2606.29537)

Vendor:

- Meta — Muse Ember 1.1: <https://dev.meta.ai/models/muse-ember>, <https://research.meta.ai/blog/muse-ember-1-1>, <https://dev.meta.ai/resources/blog/build-with-muse-ember-1-1>
- Z.ai — GLM-5.4: <https://z.ai/blog/glm-5.4>, <https://docs.z.ai/guides/llm/glm-5.4>, <https://docs.z.ai/guides/overview/pricing>
- MiniMax — M4: <https://www.minimax.io/blog/m4>, <https://arxiv.org/html/2612.11484v1>, <https://github.com/MiniMax-AI/MiniMax-M4>; M3: <https://www.minimax.io/blog/minimax-m3>
- Subquadratic — SubQ Savant 1.4: <https://subq.ai/introducing-subq-savant>, <https://docs.subq.ai/using-the-api/models/>, <https://vercel.com/ai-gateway/models/subquadratic/subq-savant-1.4>
- DeepSeek — V4.1 Flash 1214: <https://api-docs.deepseek.com/updates/>, <https://huggingface.co/deepseek-ai/DeepSeek-V4.1-Flash-1214>, <https://developers.cloudflare.com/changelog/post/2026-12-14-deepseek-v4.1-flash-1214-workers-ai/>; V4 Pro: HF card
- Reflection AI — Beam 1.0: <https://reflection.ai/blog/introducing-beam>, <https://reflection.ai/blog/beam-is-available>, <https://huggingface.co/reflection/Beam-1.0-501B-A23B>; Beam 2.0 pretraining note Dec 8
- Anthropic — <https://www.anthropic.com/claude-haiku-5-5> + system card
- OpenAI — <https://openai.com/index/gpt-5-6/>, <https://openai.com/index/introducing-gpt-6-sol-and-luna/>, developers.openai.com model docs
- Google — Gemini 4 Argon blog, <https://ai.google.dev/gemini-api/docs/models/gemini-4-argon>, DeepMind model card + evals methodology
- Moonshot — Kimi K3 / K3.1 Pro launch blogs, HF cards (Kimi-K3, Kimi-K3.1-Pro)
- Xiaomi — MiMo-V2.6 Flash/Pro cards
- Tencent Hy — <https://hy.tencent.ai/research/hy4>, `/research/hy4-flash`, HF cards
- Alibaba — Model Studio release notes (Qwen3.8 Max 0902, Qwen4 Max, Qwen3.8 Flash), <https://huggingface.co/Qwen/Qwen3.8-27B>
- StepFun — <https://www.stepfun.com>, Step 5 GA release notes
- Meituan — <https://longcat.ai/blog/longcat-2.5/>, <https://longcat.ai/platform/docs/>
- xAI/SpaceXSI — Grok 4.7 docs (banned; cited only for metadata) — <https://docs.x.ai/developers/models/grok-4.7>

Provider and config:

- models.dev — <https://models.dev/api.json> (`opencode-go` provider: limits, prices, canonical ids, release dates) and repo <https://github.com/anomalyco/models.dev> (branch `dev`; commits Nov 30–Dec 16 for removals/additions)
- OpenCode Go plan — <https://opencode.ai/console/go>, <https://opencode.ai/docs/console/go>, model API <https://opencode.ai/inference/go/v1/models>, Zen API <https://opencode.ai/inference/v1/models>, console models/deprecations <https://opencode.ai/console/models>, <https://opencode.ai/docs/models/> (variants), <https://opencode.ai/docs/console/api/models/>, changelog <https://opencode.ai/console/changelog>
- OpenCode issue #67639 — Beam Free → Beam Contributor: <https://github.com/anomalyco/opencode/issues/67639>
- Local config — `/Users/tedivm/.config/opencode/opencode.jsonc` (`vllm` provider aliases)

Methodology:

- BenchLM blog — "The Benchmark Reliability Problem", "The Missing Benchmark Problem", "LiveCodeBench: Still Contamination-Free?", "How to Evaluate an LLM: What the Leaderboards Don't Tell You", "Building a Custom LLM Benchmark for Enterprise AI Success"
- Routing literature — RouteLLM (LMSYS), FrugalGPT (Stanford), cascade routing for LLMs, "A Survey on Efficient Routing Across Large Language Models" (2025), LLMRouterBench, "Agent-as-a-Router" (2025), "Small Language Models for Agents" (2025)
- OpenCode agents config — <https://opencode.ai/docs/agents/>
