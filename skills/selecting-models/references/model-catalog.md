# Model Catalog Reference

Verified 2026-11-30 against `opencode models` (OpenCode v2.3.2), the models.dev `opencode-go` provider, the OpenCode Go plan, Artificial Analysis (AA, Intelligence Index v5.0.2), Vals AI, BenchLM (BenchAlign v6.0, data as of 2026-11-27), and the official Terminal-Bench 4.1 leaderboard. Benchmark evidence leads this document; context limits, weights, and Go-tier allowances follow as facts about latency, cost, and availability — not as quality signals.

## Contents

- [Refresh](#refresh)
- [How to read the scores](#how-to-read-the-scores)
- [Benchmark scorecard](#benchmark-scorecard)
- [Task rankings](#task-rankings)
- [Where size misleads](#where-size-misleads)
- [Served catalog](#served-catalog)
- [Stealth and unranked models](#stealth-and-unranked-models)
- [Benchmark caveats](#benchmark-caveats)
- [Local eval protocol](#local-eval-protocol)
- [Sources](#sources)

## Refresh

List the models this project can actually select:

```bash
opencode models
```

Read served limits, pricing, and canonical ids from models.dev (opencode-go provider):

```bash
curl -sL https://models.dev/api.json \
  | jq '.["opencode-go"].models[] | {id, limit, cost, modalities, open_weights, release_date, canonical_model_id}'
```

Read Go-tier request allowances (requests per 5-hour window, monthly dollar limits):

```text
https://opencode.ai/console/go
```

`opencode models` is authoritative for what can be selected. models.dev carries the served metadata. AA, Vals, BenchLM, and tbench.ai carry the benchmark rows. The `vllm/*` models come from `opencode.jsonc` plus vLLM auto-discovery. The Console pay-as-you-go provider (`opencode`, not `opencode-go`) has different prices — do not mix its promotional pricing into Go-tier cost math.

## How to read the scores

Provenance tags: **[I]** independent evaluator (AA, Vals, BenchLM, Scale, ARC Prize, Cognition, LlamaIndex, Epoch) · **[B]** benchmark owner (tbench.ai, swebench.com) · **[V]** vendor model card or blog. A dash means no published row exists — not zero.

Five rules keep these numbers honest:

1. **Terminal-Bench 2.1 and 4.x are different benchmarks.** The official 2.1 top is 87.4% (GPT-6 Astra); the 4.1 top is 71.2% (Copilot Fusion). Models collapse across the gap: Kimi K3 88.3 → 23.0, MiMo Flash 87.6 → 16.1, Beam 80.1 → 6.4, Hy4 preview 85.4 → 19.1. Never quote a 2.1 number next to a 4.x number.
2. **Harness effects swamp model choice and can invert direction.** Qwen3.8 Max scores +12 on AA's mini-swe-agent vs the official Claude Code run; DeepSeek V4.1 Flash scores −6; Kimi K3.1 Pro 68.2 [I AA] vs 59.7 [B official]. Pin the harness when comparing.
3. **The official SWE-bench Verified leaderboard is frozen** (last new entries Feb 2026). No 2026 model has an official row. Every Verified score below is vendor-run or Vals-run; Vals' archived harness reads roughly 17 points above the official-board era (their top: Claude Opus 5 at 97.0), so Vals SWE-bench numbers rank models within Vals only.
4. **AA's Intelligence Index is on v5.0.2.** The legacy suite (GPQA, HLE, AA-LCR, IFBench, MMMU-Pro, LiveCodeBench, MMLU-Pro) is deprecated on AA and null for models released after ~September 2026 — those rows survive only for older models. Vendor posts still cite old index versions (GLM-5.3-Flash's "57" is AA v4.1.1; GPT-5.6 Luna's "51.2" is AA v4.1); never mix index versions.
5. **Vals runs Terminal-Bench 4.0, not 4.1, and rebased its index in November** (43 models). Launch-era Vals ranks are not current ranks.

## Benchmark scorecard

Effort is max (or the model's default) unless noted. `$/task` is AA's cost per Intelligence-Index task — a blend of price, speed, and verbosity, not a token price. `first ans` is AA's time to first answer token.

### Coding and agentic

| Model                      | AA II v5                | TB 4.1              | TB 4.0 [I Vals] | DeepSWE v1.1         | SWE-bench Verified¹ |
| -------------------------- | ----------------------- | ------------------- | --------------- | -------------------- | ------------------- |
| gemini-4-argon             | 51                      | 55.5 [B]            | 57.6            | 77.9 [V]             | —                   |
| kimi-k3.1-pro              | 47                      | 59.7 [B] / 68.2 [I] | 63.6            | 75.5 [V]             | —                   |
| qwen4-max                  | 42.8                    | 47.5 [I]            | 48.5            | —                    | —                   |
| step-5 (GA)                | 40                      | 44.4 [I]            | —               | — (preview 67.7 [V]) | —                   |
| claude-haiku-5-5           | 37                      | 40.0 [B]            | 36.4            | —                    | —                   |
| grok-4.7                   | 35                      | 38.8 [B]            | 28.8            | 71.0 [V]             | —                   |
| hy4                        | 34.6                    | 37.9 [B] / 37.9 [I] | 39.4            | 74.9 [V]             | —                   |
| deepseek-v4.1-flash        | 32.4                    | 38.5 [B] / 32.3 [I] | 31.8            | 77.0 [V/B]           | —                   |
| qwen3.8-max                | 33.7                    | 27.0 [B] / 38.9 [I] | 38.9            | 56.6 [V]             | —                   |
| glm-5.3                    | 31.6                    | 41.2 [B] / 40.9 [I] | 38.9            | 66.9 [V]             | 95.4 [I Vals]       |
| minimax-m3.1-flash         | 29                      | —                   | 25.3            | 73.7 [V]             | —                   |
| gpt-6-luna                 | 28                      | 15.2 [B]            | 13.6            | 66.6 [V]             | —                   |
| glm-5.3-flash              | 27.7                    | 37.0 [B] / 32.8 [I] | 37.4            | 63.4 [V]             | 92.0 [I Vals]       |
| mimo-v2.6-pro              | 29.9                    | 27.0 [B] / 35.4 [I] | 31.3            | 71.9 [V]             | —                   |
| muse-spark-1.3-contributor | 37                      | 14.8 [B]            | 10.6            | 75.4 [V]             | —                   |
| minimax-m3                 | 19                      | 7.6 [B]             | —               | —                    | 80.5 [V]            |
| gpt-5.6-luna               | 24                      | 17.6 [B]            | —               | 67.2 [V]             | 93.0 [I Vals]       |
| kimi-k3                    | 17 [I, low effort only] | 23.0 [B]            | 17.2            | 67.3 [B]             | 93.4 [I Vals]       |
| hy4-preview                | no AA page              | 19.1 [B]            | 8.1             | 64.3 [V]             | —                   |
| muse-spark-1.2-contributor | 39.6²                   | —                   | 6.1             | 59.3 [V]             | 86.6 [I Vals]       |
| hy4-flash                  | no AA page              | 11.8 [B]            | 15.2            | 64.6 [V]             | —                   |
| mimo-v2.6-flash            | 26.8                    | 16.1 [B] / 23.7 [I] | 24.2            | 67.9 [V]             | —                   |
| beam-free                  | 17.7                    | 3.0 [I] / 6.4 [B]   | 4.0             | 43.3 [V]             | 81.6 [V]            |
| deepseek-v4-pro            | 23.1                    | 6.7 [B] / 14.1 [I]  | —               | 62.7 [V]             | —                   |
| hy3                        | deprecated on AA        | 0.5 [I]             | —               | —                    | —                   |
| kimi-k2.7-code             | no AA II row            | —                   | —               | 30.5 [B]             | 78.2 [I Vals]       |
| qwen3.7-plus               | no AA II row            | 1.0 [I]             | —               | —                    | 66.7 [I Vals]       |
| longcat-2.5                | no rows                 | —                   | 38.5 [V]        | 64.6 [V]             | —                   |
| qwen3.8-flash              | no rows³                | —                   | —               | —                    | —                   |
| vllm/qwen_27b              | 20.1                    | 5.6 [I]             | —               | 42.2 [V]             | 86.0 [I Vals]       |
| iceman-contributor-free    | no public rows          | —                   | —               | —                    | —                   |

¹ All non-official (board frozen). Vals-run rows use Vals' archived harness; vendor-run rows are flagged in [Task rankings](#task-rankings).
² Carried by BenchLM from an upstream AA page — predates index v5.0.2; do not compare directly.
³ AA tracks only the newer Qwen3.8-Flash-Next snapshot (II 28.5, TB 4.1 24.2 [I]) — a different build, usable only as a labeled proxy.

Terminal-Bench 2.1 rows exist for several of these (Kimi K2.7 Code 67.0 [I Vals], Qwen 27B 58.4–79.8 across three harnesses, MiniMax M3 66.0 [V], Kimi K3 88.3 [V], LongCat 88.4 [V]) but rule 1 forbids comparing them to 4.x — they are listed here only to say they exist, not to rank.

### Reasoning, long context, vision, and operations

| Model                      | HLE                         | HLE-Dia  | GPQA                | AA-LCR   | MMMU-Pro                    | OSWorld              | IFBench  | tok/s    | first ans           | $/task                    |
| -------------------------- | --------------------------- | -------- | ------------------- | -------- | --------------------------- | -------------------- | -------- | -------- | ------------------- | ------------------------- |
| gemini-4-argon             | 57.1 [I]                    | —        | —                   | 79.7     | —                           | 69.2 / 74.7 [V]      | —        | 78       | 38s                 | $7.06                     |
| kimi-k3.1-pro              | 51.1 [V] · 70 w/tools [V]   | 39.4 [V] | 94.2 [V]            | —        | 84.1 [V]                    | 79.6 [V]             | —        | 36       | 141s                | $3.68                     |
| qwen4-max                  | —                           | 44.9 [I] | —                   | —        | —                           | —                    | —        | 82       | 71s                 | $3.27                     |
| step-5 (GA)                | —                           | —        | —                   | —        | —                           | —                    | —        | 89       | 76s                 | $2.53                     |
| claude-haiku-5-5           | 44.4 [I] · Scale 30.1 [B]   | —        | —                   | 82.7     | —                           | 72.4 [V]             | —        | 251      | 198s max / 6s low   | $0.41                     |
| grok-4.7                   | 43.1 [I]                    | —        | —                   | 76.7     | —                           | —                    | —⁴       | 78       | 44s                 | $7.77                     |
| hy4                        | —                           | 32.7 [I] | —                   | —        | 78.6 [V]                    | 78.9 [V]             | —        | 100      | 92s                 | $1.03                     |
| deepseek-v4.1-flash        | 43.3 [I]                    | 25.3 [I] | 90.9 [V]            | 82.7     | 80.6 [I]                    | —                    | —        | 173      | 41s                 | $0.60                     |
| qwen3.8-max                | 43.1 [I]                    | 24.0 [I] | 92.8 [I]            | 80.3     | 82.8 [I]                    | 86.1 [V]⁵            | —        | 66       | 91s                 | $10.03                    |
| glm-5.3                    | 42.3 [I] · 62.5 w/tools [V] | 17.9 [I] | 91.7 [I]            | 79.7     | —                           | —                    | —        | 80       | 66s                 | $5.01                     |
| minimax-m3.1-flash         | 43.4 [V]                    | —        | —                   | —        | —                           | 61.7 [V]             | —        | 127      | 50s                 | $0.49                     |
| gpt-6-luna                 | 38.5 [I]                    | —        | —                   | 83.3     | 79.7 [I]                    | 48.9 [V]⁵            | —        | 140      | 54s                 | $0.15                     |
| glm-5.3-flash              | 39.9 [I]                    | 18.2 [I] | 91.2 [I]            | 80.0     | 86.0 [I Vals]               | —                    | —        | 53       | 85s                 | $0.58                     |
| mimo-v2.6-pro              | 49.4 [I]                    | 15.2 [I] | —                   | 86.3     | —                           | 82.0 [V]             | —        | 48       | 36s                 | $0.26                     |
| muse-spark-1.3-contributor | 48.7 [I]                    | —        | 93.5 [I]            | 83.0     | —                           | 66.9 [V]             | —        | 118      | 36s                 | $2.39                     |
| minimax-m3                 | —                           | —        | —                   | —        | 78.1 [V]                    | 70.1 [V] vs 4.6 [B]⁶ | —        | 107      | 73s                 | $1.29                     |
| gpt-5.6-luna               | 39.5 [I]                    | —        | 91.1 [I] / 92.3 [V] | 83.7     | 78.6 [I]                    | 45.6 [V]             | —        | 103      | 60s                 | $0.33                     |
| kimi-k3                    | 43.5 [V]                    | —        | 93.5 [V]            | 74.7 [V] | 81.6 [V]                    | 84.8 [V]             | —        | 41       | 66s                 | $2.31 blended             |
| muse-spark-1.2-contributor | 45.5 [I]                    | —        | 90.4 [I]            | 79.0     | 86.1 [I Vals]               | —                    | —        | 195      | 8.7s                | n/a                       |
| hy4-preview                | 43.4 [V]                    | —        | 92.3 [V]            | —        | —                           | —                    | —        | —        | —                   | n/a                       |
| hy4-flash                  | 55.2 w/tools [V]            | —        | —                   | —        | 75.8 [V]                    | 68.1 [V]             | —        | >150 [V] | —                   | n/a                       |
| mimo-v2.6-flash            | 35.1 [I]                    | 13.7 [I] | —                   | 74.3     | 73.1 [I]                    | 80.8 [V]             | —        | 39       | 28s                 | $0.13                     |
| hy3                        | 33.5 [I]                    | 11.6 [I] | 89.7 [I]            | 79.0     | —                           | —                    | —        | 76       | 40s                 | n/a                       |
| deepseek-v4-pro            | 41.0 [I]                    | 19.5 [I] | 92.8 [I]            | 80.3     | —                           | —                    | —        | 78       | 69s                 | $1.77                     |
| beam-free                  | 34.7 [I]                    | —        | 90.6 [V]            | 78.0     | —                           | —                    | 79.6 [V] | 381.5    | 4.6s                | $0.28                     |
| kimi-k2.7-code             | —                           | —        | —                   | —        | —                           | —                    | —        | 73       | 25s                 | n/a                       |
| qwen3.7-plus               | 35.6 [I]                    | 13.9 [I] | 90.0 [I]            | 73.0     | 80.5 [I]                    | —                    | 78.0 [I] | 56       | 43s                 | n/a                       |
| longcat-2.5                | 63.1 w/tools [V]            | —        | —                   | —        | —                           | —                    | —        | —        | —                   | n/a                       |
| qwen3.8-flash              | no rows                     | —        | —                   | —        | —                           | —                    | —        | —        | —                   | —                         |
| vllm/qwen_27b              | 33.9 [I]                    | —        | 88.9–90.5 [I]       | 82.0     | 76.3 [I AA] / 83.9 [I Vals] | 84.3 [V]             | 79.5 [V] | 66       | 96s xhigh / 14s low | $3.53 hosted · free local |
| iceman-contributor-free    | no public rows              | —        | —                   | —        | —                           | —                    | —        | —        | —                   | —                         |

⁴ Grok 4.20/4.3 top AA's IFBench (82.9 / 83.3 [I]) — family strength, but no 4.7 row exists.
⁵ OSWorld for Qwen3.8 Max is published for the open 2.4T-A95B sibling; GPT-6 Luna's 48.9 is Anthropic-published competitor data.
⁶ MiniMax M3's OSWorld-Verified 70.1 [V] (361 samples, 200 steps) vs OSWorld 2.0 4.6 [B] — different versions; do not quote 70.1 as OSWorld capability.

Local model extras: vllm/qwen_27b also posts OmniDocBench 91.1 [V], ExtractBench 89.75 [B] (best in this catalog), AndroidWorld 81.9 [V], WebArena-Verified 64.8 [V], LiveCodeBench 84.0 [I Vals] / 90.3 [V] — and ProgramBench 0.00 [I Vals], Terminal-Bench-Science 0.00 [I Vals]. A document/GUI specialist, not a from-scratch builder.

## Task rankings

### Terminal and agentic execution

Ranked by official TB 4.1 where a row exists, else AA's board; harness tags mandatory when quoting.

1. **kimi-k3.1-pro** — 59.7 [B, rank 11] / 68.2 [I AA, #1 of 29]. Highest-AA-II open-weights model (47). DeepSWE 75.5 [V]. The catch: slow (36 tok/s, 141s first answer, 33.7 min/task) and the Go allowance is tight (147 req/5h, $15/mo). The escalation model for hard, long autonomous runs.
2. **gemini-4-argon** — 55.5 [B]. AA II 51, highest of the enabled set; DeepSWE 77.9 [V]; HLE 57.1 [I]. $7.06/task, 24.9 min/task; Go 566 req/5h, $30/mo. Also the only enabled model with audio+video+PDF input. Frontier, but scarce — spend it on the hardest tasks.
3. **qwen4-max** — 47.5 [I AA] (no official row yet). AA II 42.8; HLE-Diamond 44.9 [I]; APEX-Agents 59.1 [I]; AutomationBench 72.6 [I]; TB-Science 23.3 [I]; Vals SWE legal-agent integrity HLAB 21.25 [I] (best in its cohort). New (2026-11-16) — rows will move.
4. **step-5** — 44.4 [I AA] (GA rows are launch-day only). 10.0 min/task — the fastest serious agent; $2.53/task. Closed weights; single-source evidence.
5. **glm-5.3** — 41.2 [B] / 40.9 [I]. DeepSWE 66.9 [V]; CyberGym 84.5 [V] (see Security); Vals SWE-bench 95.4. $5.01/task, 80 tok/s. Go allowance $200/mo, 2,640 req/5h — the most plentiful strong agent on this plan.
6. **claude-haiku-5-5** — 40.0 [B]. AA-LCR 82.7; $0.41/task; 251 tok/s — the fastest strong decode. First answer 198s at max, 6s at low: prefer high/xhigh for bounded agent loops.
7. **grok-4.7** — 38.8 [B]. DeepSWE 71.0 [V]; CursorBench 46.3–48.6 [B/V]; EEBench 64.0 [V]. 500k output headroom suits multi-hour trajectories. $7.77/task.
8. **deepseek-v4.1-flash** — 38.5 [B] / 32.3 [I]. DeepSWE 77.0 [V/B]. 173 tok/s; $0.60/task; 1M ctx + 384k output. Go allowance huge (43,300 req/5h, $100/mo). The default workhorse.
9. **hy4** — 37.9 [B]/[I]. DeepSWE 74.9 [V]; OSWorld 78.9 [V]; AA II 34.6 (#2 open-weights of its class). $1.03/task, 100 tok/s, 95% cache discount.
10. **glm-5.3-flash** — 37.0 [B] / 32.8 [I]. $0.58/task but the slowest decode of the capable tier (53 tok/s, 42.3 min/task at max).
11. **mimo-v2.6-pro** — 27.0 [B] / 35.4 [I]. AA-LCR 86.3 [I] (best in catalog); DeepSWE 71.9 [V]; OSWorld 82.0 [V]; omni input. $0.26/task. Weak TB-Science 2.86 [I Vals].
12. **kimi-k3** — 23.0 [B]. Superseded by K3.1 Pro; AA deprecates it. TB 4.0 17.2 [I Vals].

Not credible as autonomous terminal agents on current evidence (TB 4.1): qwen3.7-plus (1.0 [I]), hy3 (0.5 [I]), beam-free (6.4 [B]), deepseek-v4-pro (6.7 [B]), minimax-m3 (7.6 [B]), hy4-flash (11.8 [B]), muse-spark-1.3 (14.8 [B]), gpt-6-luna (15.2 [B]), mimo-v2.6-flash (16.1 [B]), gpt-5.6-luna (17.6 [B]), hy4-preview (19.1 [B]), vllm/qwen_27b (5.6 [I]).

### Repo patching and bug fixing

No official SWE-bench Verified rows exist for any 2026 model (board frozen). Use DeepSWE plus Vals' archived harness — and keep the two apart.

- **DeepSWE v1.1 leaders:** gemini-4-argon 77.9 [V], deepseek-v4.1-flash 77.0 [V/B], kimi-k3.1-pro 75.5 [V], muse-spark-1.3 75.4 [V], hy4 74.9 [V], minimax-m3.1-flash 73.7 [V], mimo-v2.6-pro 71.9 [V], grok-4.7 71.0 [V], step-5 preview 67.7 [V], glm-5.3 66.9 [V], gpt-6-luna 66.6 [V], kimi-k3 67.3 [B].
- **Vals SWE-bench (archived, within-Vals only):** glm-5.3 95.4, kimi-k3 93.4, gpt-5.6-luna 93.0, glm-5.3-flash 92.0, muse-spark-1.2 86.6, **vllm/qwen_27b 86.0**, kimi-k2.7-code 78.2, minimax-m3 75.0, qwen3.7-plus 66.7.
- **FrontierCode (real repo merges, independent):** hy4 31.2 [I AA FrontierCode-AA 2.0], deepseek-v4.1-flash 28.2 [I AA], claude-haiku-5-5 28.9 [B Cognition], grok-4.7 28.9 [B], gemini-4-argon 27.6 [B], qwen4-max 26.5 [I AA], gpt-6-luna 22.7 [B], kimi-k3.1-pro 19.9 [B]. All scores are low — this benchmark is hard; treat it as the sober view of "agentic coding" marketing. Note FrontierCode-AA 2.0 (AA harness) and Cognition's FrontierCode 2.0 are different benchmarks; never mix.
- **Long-run repo endurance (sweMarathon, vendor):** step-5 preview 72.7 [V] (best listed), kimi-k3.1-pro 51.7 [V], hy4 43.8 [V], glm-5.3 42.5 [V].
- Beam is a legitimate repo patcher in single-shot settings — SWE-bench Verified 81.6 [V] — despite failing as a terminal agent (see [Where size misleads](#where-size-misleads)).

### Fast edits and first-pass review

1. **beam-free** — free and unlimited on Go. 381.5 tok/s, 0.70s raw TTFT / 4.6s first answer, 1.5 min/task, concise reasoning (53.7M II tokens vs 106M median — its efficiency is the point). Single-shot patch quality is real (SWE-bench Verified 81.6 [V], LiveCodeBench 88.3 [V]); depth is not (AA II 17.7, Vals #39/43).
2. **gpt-6-luna** (low effort) — $0.15/task, 0.5 min/task at low, 140 tok/s. Red flag: 79.3% AA-Omniscience hallucination rate [I] — verify anything factual it says.
3. **claude-haiku-5-5** (high/xhigh) — $0.41/task, 251 tok/s. The quality option for bounded edits and reviews; AA-LCR 82.7.
4. **hy4-flash** — $0.07/$0.28, 1M ctx + vision; blind user rating 2.79/4 ≈ Haiku 5.5's 2.81 [V, 85 users]. Weak on hard terminal (TB 4.1 11.8) and hard docs (ExtractBench Pro 3% [B]).
5. **vllm/qwen_27b** (low/medium effort) — free and local; low effort answers in 13.8s [I AA] vs 96s at xhigh.

### Hard reasoning and debugging

- **AA II v5.0.2:** gemini-4-argon 51 > kimi-k3.1-pro 47 > qwen4-max 42.8 > step-5 40 > claude-haiku-5-5 37 ≈ muse-spark-1.3 37 > grok-4.7 35 ≈ hy4 34.6 > qwen3.8-max 33.7 > deepseek-v4.1-flash 32.4 > glm-5.3 31.6 > mimo-v2.6-pro 29.9 > minimax-m3.1-flash 29 > gpt-6-luna 28 > glm-5.3-flash 27.7 > mimo-v2.6-flash 26.8 > minimax-m3 19 > gpt-5.6-luna 24 > deepseek-v4-pro 23.1 > beam-free 17.7 > kimi-k3 17 (low effort only).
- **HLE with tools [V]:** kimi-k3.1-pro 70.0, longcat-2.5 63.1, glm-5.3 62.5, deepseek-v4-pro 60.0, hy4 59.1, kimi-k3 56.0, hy4-flash 55.2.
- **GPQA Diamond [I]:** muse-spark-1.3 93.5 > glm-5.3 91.7 > glm-5.3-flash 91.2 > gpt-5.6-luna 91.1 > qwen_27b 90.5 > qwen3.7-plus 90.0 > beam 90.6 [V] > deepseek-v4.1-flash 90.9 [V only — no independent row] ; kimi-k3.1-pro 94.2 [V], kimi-k3 93.5 [V], hy4-preview 92.3 [V], qwen3.8-max 92.8 [I], deepseek-v4-pro 92.8 [I].
- Deep reasoning over isolated hard problems: **qwen4-max HLE-Diamond 44.9 [I]** — best in catalog by ~20 points over deepseek-v4.1-flash 25.3 [I].

### Long context (prompts over ~200k)

Everything on Go serves 1M context except: hy3 (256k), kimi-k2.7-code (262k), iceman (262k), vllm/qwen_27b (262k).

- **Reasoning over long context (AA-LCR, legacy rows):** mimo-v2.6-pro 86.3 > gpt-5.6-luna 83.7 > gpt-6-luna 83.3 > muse-spark-1.3 83.0 > claude-haiku-5-5 82.7 ≈ deepseek-v4.1-flash 82.7 > qwen_27b 82.0 > deepseek-v4-pro 80.3 ≈ qwen3.8-max 80.3 > glm-5.3-flash 80.0 > glm-5.3 79.7 ≈ gemini-4-argon 79.7 > hy3 79.0 > muse-spark-1.2 79.0 > beam 78.0 > grok-4.7 76.7 > kimi-k3 74.7 [V] > mimo-v2.6-flash 74.3 > qwen3.7-plus 73.0.
- **Multimodal long-context retrieval:** muse-spark-1.3 MRCR v2 98.5 / 98.1 [V] — excellent. GPT-5.6 Luna MRCR 41.3 [V] — weak needle retrieval despite its AA-LCR 83.7; AA-LCR measures reasoning, MRCR measures retrieval. Know which failure mode you care about.
- **Long-context pricing tiers:** gpt-5.6-luna / gpt-6-luna 2x input above 272k; grok-4.7 2x above 200k; claude-haiku-5-5 5x input above 100k ($0.50/$2.50 tier); minimax-m3 higher rate above 512k. Flat at 1M: deepseek-v4.1-flash, hy4 family, mimo pair, kimi family, glm pair, beam, minimax-m3.1-flash, qwen4-max, gemini-4-argon (verify per provider).

### Vision, documents, and GUI

1. **vllm/qwen_27b** — OSWorld-Verified 84.3 [V], OmniDocBench 91.1 [V], ExtractBench 89.75 [B], MMMU-Pro 83.9 [I Vals], AndroidWorld 81.9 [V]. The document/GUI specialist, and it's local and free.
2. **kimi-k3** — OSWorld-Verified 84.8 [V]; expensive for vision duty.
3. **mimo-v2.6-pro** — OSWorld 82.0 [V], omni input (audio+video), $0.26/task.
4. **mimo-v2.6-flash** — OSWorld 80.8 [V], $0.14/$0.28, but 39 tok/s.
5. **hy4** — OSWorld 2.1 78.9 [V], MMMU-Pro 78.6 [V].
6. **glm-5.3-flash** — MMMU-Pro 86.0 [I Vals], the cheapest strong vision ($0.15/$0.50).
7. **gemini-4-argon** — the only enabled model that ingests audio+video+PDF natively; Chartography 71.6 [V], LVBench 91.7 [V]; weak on Vals' CUA-bench 4.8 [I].
8. **qwen3.8-max** — OSWorld 86.1 [V], published for the open 2.4T-A95B sibling; treat as family evidence.
9. **hy4-flash** — cheap doc parsing: ExtractBench 76.0 [B], ParseBench-2 72.3 [B]; fails ExtractBench Pro 3% [B]. Good for easy docs, not hard ones.
10. **qwen3.7-plus** — MMMU-Pro 80.5 [I], IFBench 78.0 [I], GUI/screen-operation claims [V] — but TB 4.1 1.0 [I]: use as a document engine, never as an agent.

OSWorld trap: MiniMax M3's 70.1 [V] is OSWorld-Verified with 200 steps; OSWorld 2.0 measures it at 4.6 [B]. Different versions, different step budgets — never quote the 70.1 without both.

### Instruction following

Rows are scarce since AA deprecated the legacy suite. Published: beam 79.6 [V], qwen_27b 79.5 [V], qwen3.7-plus 78.0 [I] (the only independent row), hy3 family-style IFBench coverage absent. Grok 4.20/4.3 lead AA's IFBench board (82.9 / 83.3 [I]) but no grok-4.7 row exists. For strict format/policy compliance, run the [local eval protocol](#local-eval-protocol); treat vendor IF numbers as upper bounds.

### Bulk mechanical work

Ranked by effective cost under this plan:

1. **beam-free** — free, unlimited Go allowance, 381.5 tok/s, concise outputs.
2. **gpt-6-luna** (low) — $0.15/task, 0.5 min/task; hallucination flag applies.
3. **vllm/qwen_27b** — free, local, private.
4. **hy4-flash** — $0.07/$0.28, Go allowance 60,700 req/5h.
5. **mimo-v2.6-flash** — $0.13/II task, cheap omni input.
6. **minimax-m3.1-flash** — $0.49/task, but 161M II output tokens [I] (extreme verbosity inflates its own cost and wall time).

Keep the tasks bounded — none of these is a terminal agent.

### Security and cyber

- **glm-5.3** — CyberGym 84.5 [V] (claimed SOTA at release), cwe-bench 44 [B], ExploitGym 105/130 [V], plus a real-world disclosure program (2,436 vulnerabilities across 269 projects [V]).
- **mimo-v2.6-flash** — CyberGym 95.1 [V], CyberBench 75.4 [I Vals #7], at $0.14/$0.28.
- **gemini-4-argon** — CWE-bench v1 68% [B] tied #1, Gray Swan IPI 0.7% [V] (prompt-injection robustness), positioned for cyber defense.
- **grok-4.7** — CWE-bench v1 68.0 [B], LatchBio 62.4% [V] top, best-calibrated refusal behavior in xAI's line.
- **minimax-m3.1-flash** — CyberGym 82% [V] at $0.15/$0.60.

### Office, spreadsheet, and SaaS automation

- **qwen4-max** — AutomationBench 72.6 [I AA] (cohort best), Finance Agent 66.7 [I Vals #9].
- **minimax-m3.1-flash** — AutomationBench 62.2 [V] (best listed at its release; K3 was 30.8).
- **hy4** — AutomationBench 65.6 [I AA] (vendor says 56.2 — different version, cite the [I]).

## Where size misleads

| Model           | Size                    | What size advertises                                     | What the evidence says                                                                                                                                                            |
| --------------- | ----------------------- | -------------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| vllm/qwen_27b   | 27B dense               | SWE-bench 86.0 [I Vals], ExtractBench 89.75 [B]          | TB 4.1 5.6 [I], ProgramBench 0.00 [I], TB-Science 0.00 [I] — a repo-patch and document specialist, not a terminal agent or from-scratch builder.                                  |
| beam-free       | 501B / 23B active       | SWE-bench 81.6 [V], LiveCodeBench 88.3 [V], 381 tok/s    | TB 4.1 3.0 [I] / 6.4 [B], Vals #39/43, AA II 17.7 — half a trillion parameters don't buy composite intelligence or terminal competence.                                           |
| deepseek-v4-pro | 1.6T / 49B active       | GPQA 92.8 [I], 1M ctx                                    | TB 4.1 6.7 [B] — a reasoner, not an operator.                                                                                                                                     |
| qwen3.8-max     | 2.4T MoE                | GPQA 92.8 [I], HLE 43.1 [I]                              | TB 4.1 27.0 [B], $10.03/task — flagship scale does not buy terminal competence; its successor qwen4-max scores 47.5 [I] at a third of the cost. Deprecated in favor of Qwen4 Max. |
| minimax-m3      | 428B / 23B active       | OSWorld-Verified 70.1 [V], SWE-bench 80.5 [V]            | TB 4.1 7.6 [B], OSWorld 2.0 4.6 [B] — vendor rows vs independent collapse.                                                                                                        |
| kimi-k3         | 2.8T / 104B active      | TB 2.1 88.3 [V], SWE-bench 93.4 [I Vals]                 | TB 4.1 23.0 [B] — old-benchmark strength does not transfer to 4.x task pools.                                                                                                     |
| hy4-flash       | 220B total / 12B active | WorkIndex ≈ Haiku 5.5 in blind eval [V], 1/13 Hy4's cost | ExtractBench Pro 3% [B], TB 4.1 11.8 [B] — cheap quality on easy tasks, hard ceiling on hard ones.                                                                                |
| mimo-v2.6-pro   | 1.02T / 42B active      | AA-LCR 86.3 [I], TB 4.1 27–35                            | 48 tok/s, 42.2 min/II task — scale here does deliver quality, but not speed.                                                                                                      |

## Served catalog

`opencode-go` subscription models (allowance: requests per 5-hour window, monthly dollar cap) plus local vLLM. Prices are opencode-go per 1M tokens; Console (`opencode`) pricing differs and does not apply here.

| Model                      | Context   | Max out   | Input                      | Weights (license)   | $/1M in–out     | Go allowance  | Released   |
| -------------------------- | --------- | --------- | -------------------------- | ------------------- | --------------- | ------------- | ---------- |
| beam-free                  | 1,048,576 | 131,072   | text                       | open (Apache-2.0)   | $0 / $0         | ∞ / unlimited | 2026-10-05 |
| iceman-contributor-free    | 262,144   | 131,072   | text                       | closed (stealth)    | $0 / $0         | ∞ / unlimited | 2026-10-24 |
| hy4-flash                  | 1,048,576 | 65,536    | text+image                 | open (Tencent Hy)   | $0.07 / $0.281  | 60,700 / $100 | 2026-11-30 |
| deepseek-v4.1-flash        | 1,000,000 | 384,000   | text+image                 | open (MIT)          | $0.15 / $0.60   | 43,300 / $100 | 2026-10-17 |
| muse-spark-1.2-contributor | 1,048,576 | 131,072   | text+image+video+pdf+audio | closed              | $0.10 / $0.20   | 45,300 / $60  | 2026-08-05 |
| muse-spark-1.3-contributor | 1,048,576 | 131,072   | text+image+video+pdf+audio | closed              | $0.10 / $0.20   | 45,300 / $60  | 2026-09-02 |
| mimo-v2.6-flash            | 1,048,576 | 131,072   | text+image+audio+video     | open (MIT)          | $0.14 / $0.28   | 30,100 / $60  | 2026-09-22 |
| longcat-2.5                | 1,000,000 | 262,144   | text+image                 | open (MIT)          | $0.30 / $1.20   | 11,400 / $60  | 2026-11-02 |
| glm-5.3-flash              | 1,000,000 | 131,072   | text+image+video           | open (MIT)          | $0.15 / $0.50   | 6,320 / $60   | 2026-08-26 |
| qwen3.8-flash              | 1,000,000 | 131,072   | text+image+video           | closed              | $0.15 / $0.47   | 5,400 / $30   | 2026-08-26 |
| qwen3.7-plus               | 1,000,000 | 65,536    | text+image+video           | closed              | $0.40 / $1.60   | 4,310 / $60   | 2026-06-02 |
| hy3                        | 262,144⁷  | 128,000   | text                       | open (Apache-2.0)   | $0.14 / $0.58   | 4,300 / $60   | 2026-07-06 |
| gpt-6-luna                 | 1,050,000 | 128,000   | text+image+pdf             | closed              | $0.10 / $0.50   | 4,230 / $15   | 2026-09-22 |
| minimax-m3.1-flash         | 1,000,000 | 512,000   | text+image+video           | open (MiniMax)      | $0.15 / $0.60   | 3,880 / $20   | 2026-10-19 |
| claude-haiku-5-5           | 1,000,000 | 128,000   | text+image+pdf             | closed              | $0.10 / $0.50⁸  | 3,850 / $15   | 2026-10-07 |
| mimo-v2.6-pro              | 1,048,576 | 131,072   | text+image+audio+video     | open (MIT)          | $0.435 / $0.87  | 3,260 / $15   | 2026-09-22 |
| minimax-m3                 | 1,000,000 | 131,072   | text+image+video           | open (MiniMax)      | $0.30 / $1.20⁹  | 3,210 / $60   | 2026-06-01 |
| hy4                        | 1,048,576 | 65,536    | text+image                 | open (Tencent Hy)   | $0.834 / $2.501 | 2,710 / $60   | 2026-11-04 |
| glm-5.3                    | 1,000,000 | 131,072   | text                       | open (GLM-5.3)      | $1.40 / $4.40   | 2,640 / $200  | 2026-08-14 |
| gpt-5.6-luna               | 1,050,000 | 128,000   | text+image+pdf             | closed              | $0.20 / $1.20   | 2,050 / $15   | 2026-07-09 |
| hy4-preview                | 1,048,576 | 65,536    | text                       | open (Apache-2.0)   | $0.834 / $2.501 | 1,350 / $30   | 2026-08-28 |
| deepseek-v4-pro            | 1,000,000 | 384,000   | text                       | open (MIT)          | $0.66 / $1.98¹⁰ | 1,040 / $15   | 2026-04-24 |
| kimi-k2.7-code             | 262,144   | 262,144   | text+image+video           | open (Modified MIT) | $0.95 / $4.00   | 994 / $60     | 2026-06-12 |
| gemini-4-argon             | 1,048,576 | 65,536    | text+image+video+audio+pdf | closed              | $4 / $20¹¹      | 566 / $30     | 2026-10-13 |
| qwen4-max                  | 1,000,000 | 262,144   | text+image+video           | closed              | $1.50 / $4.50   | 463 / $15     | 2026-11-16 |
| step-5                     | 1,000,000 | 65,536    | text+image+video           | closed¹²            | $1.00 / $2.70   | 426 / $15     | 2026-11-30 |
| qwen3.8-max                | 1,000,000 | 131,072   | text+image+video           | closed              | $2 / $6         | 162 / $15     | 2026-08-03 |
| grok-4.7                   | 500,000   | 500,000   | text+image                 | closed              | $2 / $6¹³       | 169 / $15     | 2026-09-21 |
| kimi-k3.1-pro              | 1,048,576 | 1,048,576 | text+image+video           | open (Kimi K3.1)    | $2 / $10        | 147 / $15     | 2026-10-23 |
| kimi-k3                    | 1,048,576 | 1,048,576 | text+image+video           | open (Kimi K3)      | $3 / $15        | 98 / $15      | 2026-07-16 |
| vllm/qwen_27b              | 262,144   | 20,000    | text+image                 | open (Apache-2.0)   | local · free    | —             | 2026-08-14 |
| vllm/qwen3.8-27b           | 262,144   | (auto)    | text+image                 | open (Apache-2.0)   | local · free    | —             | 2026-08-14 |

⁷ hy3 serves 256k; OpenRouter lists 262,144 in / 128,000 out.
⁸ Haiku 5.5 is tiered: >100k prompts bill at $0.50 / $2.50.
⁹ MiniMax M3 bills a higher long-context rate above 512k input.
¹⁰ models.dev/Go pricing; AA lists DeepSeek's native API at $1.32 / $3.96 — flag the conflict when quoting cost.
¹¹ Gemini 4 Argon's $2/$10 introductory price (Console) ends 2026-11-30; Go lists the post-intro $4/$20.
¹² Step 5 GA is closed-weights; the September preview was open (600B/27B, StepFun License 1.0).
¹³ Grok 4.7 bills $4/$12 once a prompt reaches 200k tokens (entire request).

Notes:

- **Local vLLM:** `vllm/qwen_27b` is the explicitly configured entry (262k ctx / 20k out); `vllm/qwen3.8-27b` is the same server discovered automatically — verify limits before relying on the alias.
- **Region limits:** LongCat 2.5, Muse Spark Contributor tiers, and Beam Free are limited to selected regions on Go; availability may vary.
- **Deprecated on-platform** (still served, prefer successors): gpt-5.6-luna → gpt-6-luna (same-or-lower price, better); kimi-k3 → kimi-k3.1-pro; qwen3.8-max → qwen4-max; hy3 → hy4 / hy4-flash; hy4-preview → hy4; muse-spark-1.2/1.3 → Muse Wonder (not served here — but the contributor pricing $0.10/$0.20 is cheap for GPQA-93.5-class knowledge work [I]); GLM-5.2 (on Go, not enabled here).
- **On Go but not enabled here:** GLM-5.2 (deprecated). **Stealth on opencode-go, not enabled:** cat-jam-free, crouton-alpha-free, hungerg-free, space-bunny — names hidden; excluded from evaluation, same policy as the old seaglass/tidepool entries.

## Stealth and unranked models

- **iceman-contributor-free** — free, unlimited on Go, 262k/131k, text. No public benchmark row exists anywhere (AA, Vals, BenchLM, tbench.ai, swebench, OpenRouter all lack it; no third-party measurements surfaced). Identity and capability are unverifiable from public sources; any attribution is speculation. Only a local eval can rank it — see the protocol below.
- **qwen3.8-flash** — no independent rows for this build anywhere. AA tracks only the newer Flash-Next snapshot (II 28.5, TB 4.1 24.2 [I]); it is a different model and usable only as a labeled proxy. Vendor claims GUI/desktop operation; zero verification.
- **longcat-2.5** — every published row is vendor-run; zero independent corroboration as of 2026-11-30. The 2.0 → 2.5 deltas are large (TB 4.0 3.0 → 38.5 [V]) but self-reported.
- **step-5** — GA released 2026-11-30; all rows are AA launch-day measurements (II 40, TB 4.1 44.4 [I], $2.53/task). Single-source; expect revision.
- **muse-spark-1.2/1.3-contributor** — deprecated upstream (Muse Wonder), still served at contributor pricing. GPQA 93.5 [I] (1.3) is the best knowledge-per-dollar in the catalog, but TB 4.1 14.8/— rules them out for terminal work.

## Benchmark caveats

1. **TB 2.1 vs 4.x** are different generations (tops 87.4 vs 71.2). Collapse examples: Kimi K3 88.3 → 23.0; MiMo Flash 87.6 → 16.1; Beam 80.1 → 6.4; Hy4 preview 85.4 → 19.1; MiniMax M3 66.0 → 7.6.
2. **Harness effects are the dominant error source.** Same model, same benchmark, different harness: Kimi K3.1 Pro TB 4.1 = 59.7 (official, Claude Code) vs 68.2 (AA, mini-swe-agent); Qwen 27B TB 2.1 = 58.4 (Vals) / 73.0 (Terminus, V) / 79.8 (AA); MiMo Pro TB 2.1 = 67.8 (Vals) / 89.9 (V). Official-board rows for open models often ran mini-swe-agent at "(none)" effort while frontier rows ran Claude Code/Codex at max — read the harness before reading the score.
3. **Official SWE-bench Verified is frozen** (last entries Feb 2026). All Verified numbers here are vendor-run (Beam 81.6; MiniMax M3 80.5 — overridden system prompt, 4-run averaging) or Vals-run (GLM-5.3 95.4, GLM-5.3-Flash 92.0, Kimi K3 93.4, GPT-5.6 Luna 93.0, Qwen 27B 86.0, Muse 1.2 86.6, Kimi K2.7 Code 78.2, Qwen3.7 Plus 66.7). Vendor SWE-bench and independent agentic results can diverge enormously (Beam: 81.6 patching vs TB 4.1 3.0 live) — they measure different things.
4. **AA index version mixing** — the classic 2026 trap. AA II is v5.0.2; vendor posts cite v4.1 (GPT-5.6 Luna "51.2", GLM-5.3-Flash "57 on v4.1.1 at $0.045/task"). Also: Kimi K3's AA II 17 is the low-effort variant only; Muse 1.2's "39.6" predates v5.0.2.
5. **OSWorld versions and step budgets** produce the largest single vendor/independent gap in this catalog: MiniMax M3 70.1 (OSWorld-Verified, 200 steps, V) vs 4.6 (OSWorld 2.0, B).
6. **FrontierCode-AA 2.0** (AA harness: Hy4 31.2, DeepSeek Flash 28.2, Qwen4 Max 26.5) and **Cognition's FrontierCode 2.0** (Haiku 28.9, Grok 28.9, Argon 27.6) are different benchmarks with similar names. Never mix. SWE-bench Pro v1 vs v2-Hard likewise (Beam 66.1 vs 76.5).
7. **Vendor appendix images:** all Tencent instruct-model rows (Hy3/Hy4/Hy4-flash/Hy4-preview) are published as images; BenchLM's Nov-27 transcription is the only machine-readable mirror. Treat as [V] with that indirection.
8. **Parameter-count conflicts** (vendor vs independent/metadata): Hy4 770B/49B [V] vs 774B/50.2B [I]; Hy3 295B+3.8B MTP [V] vs 299B [I]; MiMo Pro 1.02T [V] vs "1T" [I]; DeepSeek V4.1 Flash 552B backbone vs 763B checkpoint (includes Engram + ViT); LongCat 1.6T [V card] vs 1.8T [HF metadata]; Beam 501.3B/23.4B. Parameter counts never decide model choice anyway.
9. **Release-date and build conflicts:** deepseek-v4-pro (April preview vs Aug 0813 official), glm-5.3 (08-14 vs 08-18), qwen3.8-max (Aug 3 vs Sep 2 0902 snapshot), qwen4-max (Nov 15 Vals vs Nov 16 vendor), beam (Oct 5 serving vs Oct 16 public), step-5 (preview Sept vs GA Nov 30).
10. **Output-limit conflicts:** minimax-m3 131k served vs 128k–512k across resellers; qwen3.7-plus 65k (coding-plan serving) vs 131k (main listing); gemini-4-argon 65,536 default vs up to 1M with long-decode natively (Go serves 65,536); step-5 preview card claimed "up to 1M output" vs 65,536 served. Check the serving, not the card.
11. **Thinking-history sensitivity (Kimi K3 family):** harnesses must replay the full `reasoning_content` history or quality degrades sharply; hot-swapping models mid-session is unstable. K3 and K3.1 Pro default to max effort, which is where their latency cost lives.
12. **Verbosity inflates cost and wall time:** MiniMax M3.1 Flash 161M II output tokens (vs 106M median), GLM-5.3-Flash 42.3 min/task, GPT-6 Luna 110M, Hy4 160M. A "cheap" verbose model can cost more per finished task than an "expensive" concise one (Beam: 53.7M tokens, 1.5 min/task).
13. **Hallucination flags:** gpt-6-luna 79.3% AA-Omniscience [I] — the worst factuality signal in the catalog; claude-haiku-5-5 34.2% [I]; deepseek-v4-pro AA-Omniscience negative (−6.37). For anything factual, prefer qwen4-max (AA-Omniscience 27.7 [I], best in its cohort) or run verification.
14. **Supersession watch:** GLM-5.4 is already appearing on Z.ai coding plans; Muse Wonder superseded the Spark line; Qwen4 Max superseded Qwen3.8 Max. Check for successors before committing to a deprecated model.

## Local eval protocol

Public benchmarks rank models; they do not rank models _on your tasks_. A 2-point benchmark gap is noise; a 2× local gap is a decision.

**Scope:** user-initiated only — the user asks for this (vetting a new default, ranking a stealth model, settling a dispute); day-to-day selection uses the published scorecard above. Re-run when a successor ships.

1. **Collect 40 real cases from this repo's history** — 8 per task class: repo-level bug fixes, terminal/scripted tasks, fast edits and reviews, hard debugging, document/vision work (adjust classes to your workload; the model under test must not have trained on the cases — recent commits beat old ones).
2. **Run each case 3 times, per candidate model, at a pinned effort setting.** Agentic variance is real; single runs mislead.
3. **Pin the harness, effort, prompts, and token budgets.** The single largest source of benchmark error is comparing a model on one harness to the same model on another. Pinning removes it.
4. **Score by outcome, then by cost.** Outcome = task completed within the budget without hand-holding. Cost = wall time and tokens per completed task, not per request. On the Go plan, also burn-test the allowance: a model that exhausts a 5-hour window in an afternoon is the wrong default regardless of quality.
5. **Adopt only on a real margin.** Candidate must beat the incumbent by more than 2× the 95% confidence interval across at least two task classes. Narrow wins don't survive harness variance.
6. **For unranked models (iceman, qwen3.8-flash, longcat-2.5) this is the only ranking that exists** — which is exactly why they stay unrouted until the user commissions this protocol. When it runs: steps 1–5, then write the numbers into the scorecard with a `[local]` tag.

## Sources

Independent evaluation:

- Artificial Analysis — <https://artificialanalysis.ai/leaderboards/models> and model pages (`/models/gemini-4-argon`, `/models/claude-haiku-5-5`, `/models/gpt-5-6-luna`, `/models/gpt-6-luna`, `/models/grok-4-7`, `/models/muse-spark-1-2`, `/models/muse-spark-1-3`, `/models/deepseek-v4-pro`, `/models/deepseek-v4-1-flash-1017`, `/models/glm-5-3`, `/models/glm-5-3-flash`, `/models/qwen3-7-plus`, `/models/qwen3-8-max`, `/models/qwen4-max`, `/models/kimi-k2-7-code`, `/models/kimi-k3`, `/models/kimi-k3-1-pro`, `/models/minimax-m3`, `/models/minimax-m3-1-flash`, `/models/step-5`, `/models/step-5-preview`, `/models/tencent-hy4`, `/models/hy3`, `/models/mimo-v2-6-flash`, `/models/mimo-v2-6-pro`, `/models/qwen3-8-27b`, `/models/reflection-beam`, `/models/qwen3-8-flash-next`, `/models/qwen3-8-2-4t-a95b`) · TB 4.1 evaluation: <https://artificialanalysis.ai/evaluations/terminalbench-4-1> · IFBench: <https://artificialanalysis.ai/evaluations/ifbench>
- Terminal-Bench 4.1 / 2.1 — <https://www.tbench.ai/leaderboard/terminal-bench/4.1> · <https://www.tbench.ai/leaderboard/terminal-bench/2.1>
- SWE-bench — <https://www.swebench.com> · Verified: <https://www.swebench.com/verified.html>
- Vals AI — <https://www.vals.ai> · archived SWE-bench: <https://www.vals.ai/benchmarks/swebench>
- BenchLM — <https://benchlm.ai> · data API: `https://benchlm.ai/api/data/benchmarks?model=<slug>&format=csv` (BenchAlign v6.0, 2026-11-27)
- Scale HLE — <https://scale.com/leaderboard/humanitys_last_exam>
- ARC Prize — <https://arcprize.org/leaderboard>
- Cognition FrontierCode 2.0 · LlamaIndex ParseBench / ExtractBench · Epoch FrontierMath v2 · OSWorld 2.0 (arXiv 2606.29537) · Proximal FrontierSWE v2 · DeepSWE leaderboard (<https://huggingface.co/datasets/datacurve/deep-swe>) · Harbor terminal-bench-2.1 submissions

Vendor:

- Anthropic — <https://www.anthropic.com/claude-haiku-5-5> + Haiku 5.5 system card
- OpenAI — <https://openai.com/index/gpt-5-6/>, <https://openai.com/index/introducing-gpt-6-sol-and-luna/>, developers.openai.com model docs
- Google — Gemini 4 Argon blog, <https://ai.google.dev/gemini-api/docs/models/gemini-4-argon>, DeepMind model card + evals methodology
- xAI/SpaceXSI — <https://x.ai/news/grok-4-7>, <https://docs.x.ai/developers/models/grok-4.7>
- Meta — Muse Spark 1.2/1.3 posts on research.meta.ai, developer.meta.com model page
- Moonshot — Kimi K3 / K3.1 Pro launch blogs, HF cards (Kimi-K2.7-Code, Kimi-K3, Kimi-K3.1-Pro)
- MiniMax — <https://www.minimax.io/blog/minimax-m3>, `/blog/minimax-m31f`, HF cards
- Meituan — <https://longcat.ai/blog/longcat-2.5/>, <https://longcat.ai/platform/docs/>
- Tencent Hy — <https://hy.tencent.ai/research/hy4>, `/research/hy4-flash`, HF cards (Hy3, Hy4, Hy4-flash, Hy4-preview)
- Alibaba — Model Studio release notes (Qwen3.8 Max 0902, Qwen4 Max, Qwen3.8-2.4T-A95B), <https://huggingface.co/Qwen/Qwen3.8-27B>
- DeepSeek — HF cards (DeepSeek-V4-Pro-0813, DeepSeek-V4.1-Flash-1017), arXiv 2606.19348
- Z.ai — <https://docs.z.ai/guides/llm/glm-5.3>, <https://z.ai/blog/glm-5.3-flash>, arXiv 2602.15763
- StepFun — <https://www.stepfun.com>, HF `stepfun-ai/Step-5-Preview`
- Reflection AI — HF `reflection/Beam-1.0-501B-A23B`

Provider and config:

- models.dev — <https://models.dev/api.json> (opencode-go provider: limits, prices, canonical ids, release dates)
- OpenCode Go plan — <https://opencode.ai/console/go> (allowances per 5-hour window, monthly limits, region limits)
- OpenCode models docs — <https://opencode.ai/docs/models/> · Console models/deprecations — <https://opencode.ai/console/models>

Methodology:

- BenchLM blog — "The Benchmark Reliability Problem: How SWE-bench was solved (and what it means for other leaderboards)", "The Missing Benchmark Problem: From Static Leaderboards to Agentic Evaluation", "LiveCodeBench: Still Contamination-Free?", "How to Evaluate an LLM: What the Leaderboards Don't Tell You", "Building a Custom LLM Benchmark for Enterprise AI Success"
- Routing literature — RouteLLM (LMSYS), FrugalGPT (Stanford), cascade routing for LLMs, "A Survey on Efficient Routing Across Large Language Models" (2025), LLMRouterBench, "Agent-as-a-Router" (2025), "Small Language Models for Agents" (2025)
- OpenCode agents config — <https://opencode.ai/docs/agents/>
