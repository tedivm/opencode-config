---
name: selecting-models
description: You must always use this skill when choosing which model to run a subagent, agent, command, or session. Pick every model by task using the benchmark evidence in this skill.
license: MIT
metadata:
  author: Robert Hafner
  source: https://github.com/tedivm/opencode-config
---

# Selecting Models

Choose the model that has demonstrated the best performance for the task at hand, at an acceptable cost. This config runs on the OpenCode Go plan (`opencode-go`, 30 served ids) plus a free local vLLM server; the default model is `vllm/qwen_27b` (currently Qwen3.8 27B, with a Qwen4 refresh expected). Full evidence, the scorecard, and sources live in [references/model-catalog.md](references/model-catalog.md) — verified 2026-12-16.

## Core rule

1. **Match every subagent to its task.** OpenCode inherits the session's model when none is set — that's the no-thought default, and it is exactly what this skill exists to override. When spawning a subagent, agent, or command, pick the model by task class from the rankings below. The parent session's model is irrelevant unless the task happens to be its specialty (e.g. local/private work belongs on `vllm/qwen_27b`).
2. **Never override a model the user explicitly set** — for a session, a run, or an agent. If it's failing, say so and suggest; don't switch silently.
3. **Evidence over intuition.** A model is "good at X" because a benchmark says so — not because of its size, its price, or its vendor's blog. New models without independent rows are unranked until evaluated.
4. **Right-size cost to stakes.** Pick the lowest tier that can reliably finish the task, then escalate only on a concrete failure or when the stakes clearly justify it. Cost on Go means allowance burn (shared requests per 5-hour window and monthly dollar caps), not just list price. A scarce-allowance frontier model is for high-stakes work and escalation, not routine research or small fixes.
5. **Spend the free local capacity first.** `vllm/qwen_27b` is free, private, and off the Go allowance. Route bounded, mechanical work there by default. Its server handles **2 concurrent requests well and 4 at most** — never fan a wide parallel batch onto it.
6. **Never use Grok models.** `grok-*` (xAI/SpaceXSI) is banned from every role — subagent, session, agent, command, and fallback — regardless of benchmark score, price, or availability. `grok-4.7` is still listed by `opencode models`; ignore it. If a task, default, or config asks for Grok, substitute an evidence-backed model from this skill and say so.
7. **`deepseek-v4.1-flash-fast` is opt-in only.** Never select it unless the user explicitly asks for the fast variant. Use standard `deepseek-v4.1-flash` for every default, research task, escalation, and fallback; never choose the fast id "for latency" on your own.
8. **All actual prose goes to `glm-5.3-flash` via subagents.** Whenever a task is to draft or rewrite user-facing prose—documentation pages, explanations, tutorials, how-to narrative, reference narrative, gateway/docs-home copy, release notes, summaries, or prose edits—delegate it to a `general` subagent with `model: opencode-go/glm-5.3-flash` (or the harness's model override). Keep `deepseek-v4.1-flash` for research, source verification, code, tests, technical analysis, troubleshooting, and structural work. The prose subagent rewrites verified source material; it does not invent facts. Never silently let DeepSeek (or the parent session) write final prose.

## Right-sizing (start here)

Pick the **lowest tier that can reliably finish the task**, then escalate only on a concrete failure or when the stakes clearly justify it. A model topping a benchmark is not a reason to use it for routine work. **The default middle ground for non-prose work is `deepseek-v4.1-flash`; all actual human-facing prose goes to `glm-5.3-flash` via a subagent.**

| Tier                       | Use for                                                                                                                                                         | Default choices                                                                                                                                         |
| -------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 0 — Local / mechanical     | bounded chores, narrow lookups, archiving, formatting, extraction, classification, simple summaries                                                             | `vllm/qwen_27b` (≤2 concurrent); overflow `beam-contributor`                                                                                            |
| 1 — Everyday non-prose     | **research with web/docs**, small and medium fixes, routine code review, tests, scripts, exploration, clear-scope refactors                                     | `deepseek-v4.1-flash` (1214); alternatives `hy4`, `step-5`, `mimo-v2.6-pro` (long context)                                                              |
| 1 — Prose default          | **all human-facing prose** (docs pages, explanations, tutorials, how-tos, reference narrative, gateway/home copy, release notes, summaries, prose edits)        | `glm-5.3-flash` via `general` subagent; if Flash fails/unavailable, stop and ask the user—never auto-escalate or silently use DeepSeek                  |
| 2 — Hard                   | hard debugging, complex multi-file changes, long autonomous runs, deep synthesis, security-sensitive review — after Tier 1 fails or the task clearly demands it | `qwen4-max`, `kimi-k3.1-pro`, `glm-5.3`; `minimax-m4`/`glm-5.4` only with their caveats in mind                                                         |
| 3 — Frontier / high-stakes | **architecture-heavy work**, **critical OpenSpec or design reviews**, novel cross-cutting problems, high cost of error                                          | `gemini-4-argon` or `qwen4-max` (Argon for all-round/multimodal; Qwen4 Max for reasoning/factuality); `kimi-k3.1-pro` for long autonomous terminal work |

Rules that make this stick:

- **Research is Tier 1 by default.** Use `deepseek-v4.1-flash` for research, library comparisons, bug investigation, and synthesis. Use `vllm/qwen_27b` for narrow/local lookups. Do not assign `gemini-4-argon`, `kimi-k3.1-pro`, `qwen4-max`, `glm-5.4`, or `minimax-m4` to routine research; escalate only when the research feeds an architecture decision or critical OpenSpec review.
- **Prose is a separate task class routed to a subagent.** Drafting or rewriting actual user-facing prose goes to a `general` subagent on `opencode-go/glm-5.3-flash`. Do not have DeepSeek draft final docs prose, and do not let the parent session write prose inline when a prose subagent can handle it.
- **Small fixes are Tier 0–1.** Bug fixes with clear scope, test updates, technical doc structure/source notes, and routine reviews go to `vllm/qwen_27b` or `deepseek-v4.1-flash`, not a frontier model. Actual docs prose and prose edits go to the `glm-5.3-flash` prose subagent.
- **Expensive models when it counts.** `gemini-4-argon` and `qwen4-max` are for architecture-heavy work and critical OpenSpec/design reviews (plus the hardest debugging when Tier 1/2 fail). That is a deliberate spend, not a default.
- **Escalate on evidence, not vibes.** Move up one tier only after a concrete failure (failing test, incomplete answer, scope grew) or when the task is explicitly high-stakes. De-escalate when done.
- **Fallbacks stay in the same tier.** If a frontier model errors or exhausts allowance, use a near-peer (`gemini-4-argon` ↔ `qwen4-max` ↔ `kimi-k3.1-pro`), never a cheap/budget model like `claude-haiku-5-5` or `gpt-6-luna`. If no peer is available, report the tradeoff instead of silently downgrading.
- **Never use Grok**, and **never use `deepseek-v4.1-flash-fast` unless the user explicitly asks for it.**

## Free local capacity (vLLM)

The local server is the default choice for anything small, bounded, and non-critical: archiving OpenSpec changes, title and summary generation, commit messages, changelogs, renames, formatting, extraction, classification, and boilerplate. It is also the default model for the title and other maintenance agents.

- **Concurrency:** 2 in flight is ideal; 4 is the hard ceiling. Batch more than four subagents by queuing them, or send the overflow to `beam-contributor` or `gpt-6-luna#low`. A wide fan-out on vLLM makes every request slower and risks timeouts.
- **Not for:** terminal autonomy, hard debugging, long-horizon refactors, or anything where a wrong answer is expensive. It patches repos and reads documents well; it is not an agent.
- **Upgrade path:** the server currently serves Qwen3.8 27B. A Qwen4 refresh is expected; confirm the served id and limits with `opencode models` before relying on the model id after the upgrade.

## Listing models

Run `opencode models` in the shell to see every model this project can actually select. That command is the only way to list them — there is no model-list tool, so don't look for one and don't guess at provider/model ids. The same command is authoritative for valid ids; models.dev carries the served limits and pricing (see the catalog).

As of 2026-12-16 `opencode models` returns **32 ids**: 30 `opencode-go` entries plus two local `vllm` aliases for the same Qwen3.8 27B. One Go entry, `grok-4.7`, is banned by the core rule above. Recently added: `muse-ember-1.1`, `glm-5.4`, `minimax-m4`, `subq-savant-1.4-free`, `deepseek-v4.1-flash-fast`, and `beam-contributor` (same underlying Beam model as the old `beam-free`). Removed: `muse-spark-1.2/1.3-contributor`, `hy3`, `hy4-preview`, `kimi-k2.7-code`. `deepseek-v4.1-flash` is now the **1214** build (Dec 14).

## Evidence hierarchy

Use the highest tier that exists for the task:

1. **Independent benchmarks [I]** — AA Intelligence Index v5.0.2 (9 evals: AA-Briefcase v1.1, AutomationBench-AA, Terminal-Bench 4.1, FrontierCode-AA 2.0, AA-Omniscience v1.1, GDP.pdf, HLE-Diamond, CritPt v2 Hard, TB-Science 0.1), Vals Index / Vals TB 4.1 (updated Dec 14, 44 models), BenchLM BenchAlign v6.0, Benchmark-owner DeepSWE (frozen at 2026-09-22) and Cognition FrontierCode 2.0, Scale HLE.
2. **Benchmark-owner boards [B]** — official Terminal-Bench 4.1 (tbench.ai, pinned harness) and Cognition's FrontierCode 2.0. AA's TB 4.1 uses its own harness; both are valid; **never average across harnesses**.
3. **Vendor-published [V]** — model cards and launch blogs. Vendor TB 4.1 claims routinely exceed independent rows (DeepSeek 1214: vendor 61.1 vs AA 53.0). Use [V] only to rank when nothing higher exists, and tag it.
4. **Parameter counts, context windows, prices** — infrastructure facts for latency/cost planning. Never quality signals. See "Where size misleads" in the catalog.

## Task-to-benchmark map

| Task class                 | Primary evidence                                                                                                             | Where it misleads                                                                                                        |
| -------------------------- | ---------------------------------------------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------ |
| Research / synthesis       | `deepseek-v4.1-flash` default (Tier 1); `vllm/qwen_27b` for narrow local lookups                                             | Frontier rankings don't justify Argon/Kimi/Qwen4 for routine research; this is source work, not prose drafting           |
| Human-facing prose / edits | `glm-5.3-flash` via `general` subagent; EQ-Bench Creative Writing v3 as external proxy (GLM-5.3-Flash 1975 vs DeepSeek 1540) | Creative-writing Elo is LLM-judged and not technical accuracy; verify facts/links and edit only verified source material |
| Repo bug fix / patch       | DeepSWE v1.1 (frozen Sep 22), FrontierCode (AA 2.0 and Cognition 2.0 are different runs)                                     | SWE-bench Verified: official board frozen; Vals archived harness reads old-era high                                      |
| Terminal / agentic         | Official Terminal-Bench 4.1 [B], pinned harness; AA/Vals TB 4.1 as secondary [I]                                             | TB 2.1 ≠ TB 4.x (tops 87.4 vs 71.2); vendor vs official/AA harness gaps of 8–16 pts                                      |
| Hard reasoning / debugging | AA II v5.0.2 (integer-rounded on the live board), HLE / HLE-Diamond, AA-Omniscience                                          | Vendors still quote AA v4.1 scores — never mix index versions                                                            |
| Long context               | AA-LCR (legacy rows still current where published), MRCR for retrieval                                                       | AA-LCR n/a for several new models; vendor RULER claims (SubQ) are unverified                                             |
| Vision / documents / GUI   | OSWorld (check version + step budget), MMMU-Pro, ExtractBench                                                                | Vendor OSWorld runs use different versions/steps; AA dropped OSWorld from pages                                          |
| Instruction following      | IFBench (few rows exist)                                                                                                     | Vendor IF numbers are upper bounds; AA has deprecated legacy suite                                                       |
| Bulk mechanical            | AA output speed, $/task, Go allowance                                                                                        | Verbosity inflates real cost (DeepSeek 1214 ~208k output tokens/task)                                                    |
| Security / cyber           | CyberGym, CWE-bench (check version), CyberBench, prompt-injection robustness                                                 | Almost entirely vendor-run; most new models have no security row                                                         |

## Scorecard

Condensed; the full scorecard with provenance is in the catalog. AA II is v5.0.2 as displayed (integers; decimals from AA pages where noted). TB 4.1 shows official [B] / AA [I] where both exist. `grok-4.7` is excluded (banned).

| Model               | AA II | TB 4.1                         | DeepSWE           | AA-LCR | tok/s | $/task |
| ------------------- | ----- | ------------------------------ | ----------------- | ------ | ----- | ------ |
| gemini-4-argon      | 51    | 55.5 [B] / 58.1 [I]            | 77.9 [V]          | 79.7   | 72    | $7.06  |
| kimi-k3.1-pro       | 47    | 59.7 [B] / 68.2 [I]            | 75.5 [V]          | 86.3   | 32    | $3.68  |
| minimax-m4          | 47    | 56.1 [I] (no official)         | —                 | —      | 81    | $1.74  |
| qwen4-max           | 43    | 45.2 [B] / 47.5 [I]            | —                 | —      | 92    | $3.27  |
| glm-5.4             | 42    | 44.2 [B] / 46.5 [I]            | —                 | —      | 99    | $5.08  |
| deepseek-v4.1-flash | 41    | 53.0 [I] (1214; 1017 38.5 [B]) | — (1017 77.0 [V]) | —      | 230   | $0.86  |
| muse-ember-1.1      | 41    | 47.3 [B] / 54.0 [I]            | —                 | —      | 160   | $0.08  |
| step-5              | 40    | 44.4 [I] (no official)         | —                 | —      | 123   | $1.48  |
| claude-haiku-5-5    | 37    | 40.0 [B] / 33.3 [I]            | —                 | 82.7   | 253   | $1.87  |
| hy4                 | 35    | 37.9 [B] / 37.9 [I]            | 74.9 [V]          | —      | 95    | $1.03  |
| qwen3.8-max         | 34    | 27.0 [B] / 38.9 [I]            | 57 [B]            | 80.3   | 67    | $10.03 |
| glm-5.3             | 32    | 41.2 [B] / 40.9 [I]            | 69 [B]            | 79.7   | 95    | $5.01  |
| mimo-v2.6-pro       | 30    | 27.0 [B] / 35.4 [I]            | 71.9 [V]          | 86.3   | 45    | $0.26  |
| minimax-m3.1-flash  | 29    | 25.8 [I] (no official)         | 73.7 [V]          | 79.7   | 136   | $0.49  |
| glm-5.3-flash       | 28    | 37.0 [B] / 32.8 [I]            | 63 [B]            | 80.0   | 62    | $0.58  |
| gpt-6-luna          | 28    | 15.2 [B] / 12.6 [I]            | —                 | 83.3   | 151   | $0.20  |
| mimo-v2.6-flash     | 27    | 16.1 [B] / 23.7 [I]            | —                 | 74.3   | 41    | $0.13  |
| gpt-5.6-luna        | 24    | 17.6 [B] / 11.6 [I]            | 67 [B]            | 83.7   | 108   | $0.34  |
| deepseek-v4-pro     | 23    | 6.7 [B] / 14.1 [I]             | 63 [B]            | 80.3   | 94    | $1.77  |
| vllm/qwen_27b       | 20    | 5.6 [I] (no official)          | 42.2 [V]          | 82.0   | 64    | free   |
| minimax-m3          | 19    | 7.6 [B] / 2.0 [I]              | —                 | 83.0   | 159   | $1.29  |
| beam-contributor    | 18    | 6.4 [B] / 3.0 [I]              | 43.3 [V]          | 78.0   | 390   | free   |
| kimi-k3             | 17    | 23.0 [B] / 12.6 [I]            | 69 [B]            | 88.7   | 45    | $2.37  |

$/task = AA's current cost per Intelligence-Index task (price × speed × verbosity). Not on this board: `qwen3.8-flash` (no independent rows; AA only tracks the different Flash-Next snapshot as a labeled proxy, II 28), `qwen3.7-plus` (no AA II row), `longcat-2.5` (no independent rows), `iceman-contributor-free` (no public rows), `subq-savant-1.4-free` (vendor claims only), and `deepseek-v4.1-flash-fast` (same 1214 weights on faster capacity at 2× Go price; no separate benchmark or published 5h request estimate). See the catalog for their rows, evidence gaps, and why they rank where they do.

## What the evidence says

**Prose and line editing.** Route all actual user-facing prose to a `general` subagent on `glm-5.3-flash`: documentation pages, explanations, tutorials, how-tos, reference narrative, gateway/docs-home copy, release notes, summaries, and prose rewrites/edits. External proxy evidence: EQ-Bench Creative Writing v3 (29 Dec 2026) scores GLM-5.3-Flash 1975 vs DeepSeek V4.1 Flash 1540, GLM-5.3 2078, Kimi K3.1 Pro 2170, Gemini 4 Argon 1755, local Qwen3.8 27B 1670. GLM-5.3-Flash costs $0.15/$0.50 per 1M, $0.58/task, 6,320 req/5h, $60/mo, 62 tok/s, 1M ctx/131k max out. It is slower and lower on reasoning (AA II 28), so it edits or drafts from verified source material; keep research, fact gathering, code, and technical analysis on `deepseek-v4.1-flash`. EQ-Bench is LLM-judged creative writing, not technical-doc accuracy; run a local prose comparison when changing this default. If `glm-5.3-flash` fails or is unavailable, stop and ask the user; do not silently switch prose to `glm-5.3`, DeepSeek, or another model.

**Research and everyday work.** `deepseek-v4.1-flash` (1214) is the default middle ground for non-prose work: AA II 41, AA TB 4.1 53.0 [I], 230 tok/s, $0.86/task, 43,300 req/5h · $100/mo. Use it for research, small/medium fixes, routine reviews, and general execution (verify facts — AA-Omniscience flags 64.2% hallucination). Reserve `gemini-4-argon` and `qwen4-max` for architecture-heavy work and critical OpenSpec/design reviews. `claude-haiku-5-5` is a fast quality option for bounded edits, not a like-for-like fallback for a frontier model.

**Terminal and agentic execution.** Kimi K3.1 Pro remains the strongest official row (TB 4.1 59.7 [B], AA 68.2 [I], Vals 64.14 [I]) but is slow (32 tok/s) with a 588 req/5h, $60/mo allowance. **MiniMax-M4** is the strongest new reasoning model (AA II 47, AA TB 4.1 56.1 [I], Vals 44.95 [I]) but has no official TB row, takes 30.7 min/task, and has a high hallucination rate (41.6% at max); its weights are promised but not yet released. Gemini 4 Argon is the frontier all-rounder (AA II 51, TB 4.1 55.5 [B]) and the only Go entry exposing audio input; its introductory pricing ended Dec 1, so it now burns 142 req/5h at $15/mo and $7.06/task — escalation only. **Qwen4 Max** (AA II 43, official TB 45.2 [B]) leads budget-sensitive hard reasoning (HLE-Diamond 44.9 [I], best factuality). **GLM-5.4** (AA II 42, official TB 44.2 [B]) is capable but expensive ($5.08/task, 198 req/5h) and Vals shows its Index below GLM-5.3. **Muse Ember 1.1** is the efficiency pick: AA II 41, official TB 47.3 [B], 160 tok/s, $0.08/task, 41,200 req/5h — but it is weak on knowledge (vendor admits it; AA-Omniscience accuracy 25%) and region-limited. **DeepSeek V4.1 Flash 1214** jumped to AA II 41 (from 32.4) with AA TB 53.0 [I] and Vals 44.95 at $0.86/task and a huge 43,300 req/5h, $100/mo allowance — the default workhorse, but verify facts (64.2% hallucination on AA-Omniscience). Step 5 (AA II 40, AA TB 44.4 [I], no official row) and Claude Haiku 5.5 (AA II 37, official TB 40.0 [B], 253 tok/s) follow. Hy4 is the budget workhorse (35 / 37.9 [B], $1.03).

**Repo patching.** No official SWE-bench Verified rows exist for 2026 models — the board is frozen; Vals' archived harness is legacy. DeepSWE's official board was last updated 2026-09-22 and has no rows for the new models: leaders there are GLM-5.3 69 [B], Kimi K3 69 [B], GPT-5.6 Luna 67 [B], GLM-5.3 Flash 63 [B], DeepSeek V4 Pro 63 [B], Qwen3.8 Max 57 [B]; vendor-reported DeepSWE rows (Kimi K3.1 Pro 75.5, Hy4 74.9, Minimax M3.1 Flash 73.7, MiMo Pro 71.9) remain [V]. For sober repo-merge evidence use Cognition FrontierCode 2.0: Haiku 5.5 28.9, Argon 27.6, GPT-6 Luna 22.7, DeepSeek 1017 20.2, GLM-5.3 20.2, Kimi K3.1 Pro 19.9, Kimi K3 18.9, GLM-5.3 Flash 14.9, Beam 3.4 — no rows yet for DeepSeek 1214, GLM-5.4, MiniMax-M4, Muse Ember 1.1, Qwen4 Max, Step 5, or Hy4. AA's separate FrontierCode-AA 2.0 ranks MiniMax-M4 32.9, Hy4 31.2, Muse Ember 29.7, DeepSeek 1214 28.4, GLM-5.4 28.2, Qwen4 Max 26.5, Kimi K3.1 Pro 25.5, Argon 25.7, Step 5 25.1 — never mix the two.

**Fast edits and first-pass review.** `beam-contributor` is the same free Beam 1.0 as the old `beam-free`: 390 tok/s, 1.5 min/task, free/unlimited but requires training-data permission and is unavailable in many regions; single-shot patch claims are real (SWE-bench ~81 [V]) while terminal depth is not (AA II 18, TB 4.1 3.0 [I]/6.4 [B], FrontierCode 3.4). **Muse Ember 1.1** is the paid step up ($0.08/task, 160 tok/s, AA II 41, TB 47.3 [B]) for bounded high-volume execution — verify anything factual. **Claude Haiku 5.5** high/xhigh is the quality option (253 tok/s, AA II 37, TB 40.0 [B], $1.87/task). **GPT-6 Luna** low is cheap and fast ($0.20/task) but flagged for ~79% AA-Omniscience hallucination — never for factual work.

**Hard reasoning and debugging.** AA II v5.0.2: Gemini 4 Argon 51 > Kimi K3.1 Pro 47 ≈ MiniMax-M4 47 > Qwen4 Max 43 > GLM-5.4 42 > DeepSeek V4.1 Flash 41 ≈ Muse Ember 1.1 41 > Step 5 40 > Claude Haiku 5.5 37 > Hy4 35 > Qwen3.8 Max 34 > GLM-5.3 32 > MiMo Pro 30 > MiniMax M3.1 Flash 29 > GPT-6 Luna 28 ≈ GLM-5.3 Flash 28 > MiMo Flash 27 > GPT-5.6 Luna 24 > DeepSeek V4 Pro 23 > Qwen 27B 20 > MiniMax M3 19 > Beam 18 > Kimi K3 17 (low only). HLE-Diamond: Qwen4 Max 44.9 [I] > MiniMax-M4 43.7 [I] > Step 5 43.5 [I] > GLM-5.4 36.9 [I] > DeepSeek 1214 33.1 [I] > Hy4 32.7 [I] > Haiku 5.5 29.6 [I] > Muse Ember 29.0 [I]. Factuality matters: GLM-5.4 has the lightest new-model hallucination page (11.9% at max), MiniMax-M4 41.6% (60%+ at lower efforts), DeepSeek 1214 64.2%, Muse Ember 24.2% with only 25% Omniscience accuracy (GPT-6 Luna is still the worst at ~79%). Qwen4 Max remains the best factuality pick.

**Long context.** Everything on Go serves 1M except `iceman-contributor-free` (262k) and the two vllm aliases (262k); `subq-savant-1.4-free` claims 4M but has vendor-only evidence (beta, limited regions, unpublished daily cap). AA-LCR current rows: Kimi K3 88.7 (low) > Kimi K3.1 Pro 86.3 ≈ MiMo-V2.6-Pro 86.3 > GPT-5.6 Luna 83.7 > GPT-6 Luna 83.3 > MiniMax M3 83.0 > Haiku 5.5 82.7 > Qwen 27B 82.0 > Qwen3.8 Max 80.3 ≈ DeepSeek V4 Pro 80.3 > GLM-5.3 Flash 80.0 > Gemini 4 Argon 79.7 ≈ GLM-5.3 79.7 ≈ MiniMax M3.1 Flash 79.7 > Qwen3.8-Flash-Next 79.7 > Beam 78.0 > MiMo Flash 74.3 > Qwen3.7 Plus 73.0. No AA-LCR row for DeepSeek 1214, GLM-5.4, MiniMax-M4, Muse Ember 1.1, or Qwen4 Max. Watch pricing tiers: GPT-5.6/6 Luna 2× above 272k, Haiku 5.5 5× above 100k, MiniMax M3 2× above 512k, Qwen3.7 Plus 3× above 256k, and DeepSeek (V4 Pro, Flash 1214, Flash Fast) a 2× peak-time multiplier on Go. Flat at 1M: DeepSeek Flash, Hy4 family, MiMo pair, Kimi family, GLM pair, MiniMax M4/M3.1 Flash, Qwen4 Max, Argon, Muse Ember.

**Vision, documents, GUI.** The local `vllm/qwen_27b` is the specialist: OSWorld-Verified 84.3 [V], OmniDocBench 91.1 [V], ExtractBench 89.75 [B], MMMU-Pro 83.9 [I Vals] — free and private. New: MiniMax-M4 (MMMU-Pro 81.4 [I], video input), GLM-5.4 (MMMU-Pro 79.4 [I], PDF input), and Muse Ember 1.1 (text/image/video/PDF; $0.08/task; vendor OSWorld 2.1 75.7 partial/39.1 binary [V]) are cheap multimodal options but lack independent GUI/document depth; verify factual extraction. Previous picks stand: MiMo Pro (OSWorld 82.0 [V], omni input), Hy4 (OSWorld 78.9 [V]), GLM-5.3-Flash (MMMU-Pro 86.0 [I Vals]), Hy4-Flash for easy docs (ExtractBench 76 [B], fails ExtractBench Pro 3%). Gemini 4 Argon is the only Go model exposing audio input (plus video/PDF).

**Bulk mechanical work.** Start with the free local `vllm/qwen_27b` for bounded chores (archive, titles, changelogs, renames, extraction) and keep it to 2 concurrent requests (4 max). Beam Contributor (free/unlimited, 390 tok/s) or **Muse Ember 1.1** ($0.08/task, 160 tok/s, 41,200 req/5h) handle high-volume throughput; GPT-6 Luna low (hallucination flag), Hy4-Flash (60,700 req/5h, $100/mo), and MiMo Flash are paid fallbacks. SubQ Savant 1.4 Free is beta/free but fully unverified (vendor claims only) and region-limited with an unpublished daily cap. `deepseek-v4.1-flash-fast` is opt-in only: never select it unless the user explicitly asks for the fast variant — use standard `deepseek-v4.1-flash` (same 1214 weights, cheaper, larger $100/mo cap).

**Security and cyber.** GLM-5.4 posts CWE-bench v2 49.6% [B] but 0.0% ExploitBench PLUS [I]; GLM-5.3 remains the tested pick (CyberGym 84.5 [V], CWE-bench 44 [B], real-world disclosure record). MiMo-V2.6-Flash is cheap and strong (CyberGym 95.1 [V], CyberBench 75.4 [I Vals], $0.14/$0.28). Gemini 4 Argon leads prompt-injection robustness (Gray Swan IPI 0.7% [V]) and CWE-bench v1 68% [B]. MiniMax-M4 adds CyberBench v1.1 71.96% [I] but 0.0% ExploitBench PLUS [I] and no CyberGym/CWE row; MiniMax M3.1 Flash claims CyberGym 82% [V]. No security rows exist for DeepSeek 1214, Muse Ember 1.1, or SubQ.

**Unverified and unranked.** `iceman-contributor-free`, `qwen3.8-flash`, `longcat-2.5`, and `subq-savant-1.4-free` have no independent evidence — treat claims about them as unverified and route their task types to models with evidence. `subq-savant-1.4-free` (4M context; vendor AA-LCR 84.5, DeepSWE 66.4, RULER 92.6 at 4M [V]) is beta, free, region-limited, with an unpublished daily request cap. `deepseek-v4.1-flash-fast` has no separate measurements.

**Removed / deprecated on-platform.** `muse-spark-1.2/1.3-contributor` were removed Dec 16 (API returns 410; use `muse-ember-1.1`); `hy3`, `hy4-preview`, and `kimi-k2.7-code` were deprecated/removed; `beam-free` was renamed to `beam-contributor` (same model); `muse-ember-1.1-free` is an opencode Zen free model, not a Go model. Still served but prefer successors: `gpt-5.6-luna` → `gpt-6-luna`; `kimi-k3` → `kimi-k3.1-pro`; `qwen3.8-max` → `qwen4-max`; `minimax-m3` / `minimax-m3.1-flash` → `minimax-m4` (mind its slow speed/hallucination). `grok-4.7` is still served but **banned** — never select it.

## Decision procedure

1. **Right-size first.** Name the tier (0–3) and stakes before naming a model. Default to Tier 0 for bounded chores and Tier 1 (`deepseek-v4.1-flash`) for research and routine non-prose work; Tier 2/3 need a concrete failure or an explicitly high-stakes task (architecture-heavy, critical OpenSpec/design review).
2. **Is this human-facing prose?** If the task is drafting or rewriting documentation, explanations, tutorials, how-tos, gateway/home copy, release notes, summaries, or prose edits, delegate it to a `general` subagent on `opencode-go/glm-5.3-flash` (see [Where to set the model](#where-to-set-the-model)). Prepare a verified source brief first on DeepSeek/research. Do not write final prose on DeepSeek.
3. **What does the task actually require** — research, terminal autonomy, repo patching, reasoning, vision, bulk throughput, privacy? Name the class before naming a model.
4. **Find the models with independent evidence on that class's primary benchmark.** No row = no evidence, not average quality. New models (GLM-5.4, MiniMax-M4, Muse Ember 1.1) have partial rows; SubQ, Iceman, Qwen3.8 Flash, LongCat 2.5 have none.
5. **Filter by hard constraints:** modality (Argon exposes audio/video/PDF; Muse Ember lists text/image/video/PDF; MiniMax-M4 video; only vllm is private/free), context (1M normally; SubQ 4M vendor-only; vllm 262k), output headroom (DeepSeek Flash 384k, Muse Ember 270k, Qwen4 Max 262k), latency tolerance (MiniMax-M4 30.7 min/task, MiMo Pro 44.5 min, Kimi slow; Muse Ember 10 min, DeepSeek 15 min, Step 5 7 min, Beam 1.5 min).
6. **Default bounded mechanical work to the free local model.** If the task is small, self-contained, and a wrong answer is cheap to catch — archive, summarize, rename, classify, extract — start at `vllm/qwen_27b` and keep concurrency at 2 (4 max). Escalate only if it fails.
7. **Check Go allowance burn for high-volume work.** The Go allowance is shared (5h cap = 20% of monthly, weekly 50%, monthly 100%). Good burn: DeepSeek Flash (43,300/$100), Hy4-Flash (60,700/$100), Muse Ember (41,200/$60), MiMo Flash (30,100/$60), GLM-5.3-Flash (6,320/$60), LongCat (11,400/$60). Rationed: Kimi K3 (98/$15), Argon (142/$15), Qwen3.8 Max (162/$15), GLM-5.4 (198/$15), Kimi K3.1 Pro (588/$60), Qwen4 Max (463/$15), MiniMax-M4 (790/$15), Step 5 (1,700/$60 promo — regular limits were 426/$15). Free tiers (Beam Contributor, Iceman, SubQ) have unpublished daily caps and region limits.
8. **Prefer the successor.** If the shortlist contains a served-but-deprecated model, move up its lineage — usually equal or lower cost (GPT-6 Luna ≤ GPT-5.6 Luna; Qwen4 Max ≥ Qwen3.8 Max at a third of the task cost; K3.1 Pro vs K3; MiniMax-M4 vs M3.1 Flash if latency/hallucination are acceptable). Remember `beam-free` is now `beam-contributor`.
9. **Ties go to the cheaper/faster model.** A gap smaller than ~2× the confidence interval is noise; do not treat AA's 1-point integer rounding as a real move.
10. **Never select Grok, and never select `deepseek-v4.1-flash-fast` unless the user explicitly asks for it.** Fall back within the same tier, never to a banned model or a much cheaper tier. For prose, never auto-fallback: if `glm-5.3-flash` fails or is unavailable, stop and ask the user.

## Where to set the model

- **Subagent:** `model` field in the subagent call, or the agent's `agents/<name>.md` frontmatter.
- **Session/run:** `opencode run --model <id>`, the `/models` picker, or `model` in `opencode.jsonc`.
- **Effort variants:** append `#low` / `#medium` / `#high` / `#xhigh` / `#max` (or `#none` where supported) — e.g. `opencode-go/claude-haiku-5-5#high`, `opencode-go/gpt-6-luna#low`, `opencode-go/muse-ember-1.1#max`. **Qwen tops out at `#xhigh`** — `qwen4-max` (toggle + low/high/xhigh + budget), `qwen3.8-max` and `qwen3.8-flash` (toggle + low/medium/xhigh + budget), and `qwen3.7-plus` (toggle + budget only) have no `#max`. Effort coverage on Go: DeepSeek Flash 1214 / Fast (toggle + low/high/max), DeepSeek V4 Pro (high/max), Argon (low/medium/high), GLM-5.3 / 5.3-Flash / 5.4 (low/high/max), Haiku 5.5 (toggle→max), GPT-5.6/6 Luna (none→max), Kimi K3 (max only), Kimi K3.1 Pro (low/high/max, default max; think always-on and need reasoning-history replay), MiniMax-M3 (toggle only), M3.1 Flash (low→max), M4 (low→max, default max cannot disable), Hy4 / Hy4-Flash (none/high), MiMo-V2.6 Pro/Flash (no named variants), LongCat-2.5 (toggle only), Beam Contributor (low→max), Muse Ember 1.1 (minimal→max, default max), Step 5 (low→max), SubQ Savant 1.4 (low/high/max, default high, reasoning always on), Iceman (no named variants). Toggle+budget means indirect thinking controls, not named `#` variants.
- **All actual prose (default):** launch a `general` subagent with `model: opencode-go/glm-5.3-flash` for documentation, explanations, tutorials, how-tos, reference narrative, gateway/docs-home copy, release notes, summaries, and prose rewrites/edits. Supply verified source notes/outline; tell it to preserve facts, code, commands, and links. If Flash fails or is unavailable, stop and ask the user; do not auto-escalate to `glm-5.3` or switch to DeepSeek.
- **Research / routine technical work:** `deepseek-v4.1-flash` (default middle ground for non-prose work); narrow/local lookups `vllm/qwen_27b`. DeepSeek gathers sources, checks claims, writes code/tests, and structures material before the GLM Flash prose pass.
- **Architecture-heavy / critical OpenSpec or design reviews:** `gemini-4-argon` or `qwen4-max`; `kimi-k3.1-pro` for long autonomous terminal work. This is where the frontier models belong.
- **Flash fast:** never set `deepseek-v4.1-flash-fast` unless the user explicitly asks for it; use `deepseek-v4.1-flash`.
- **Maintenance agents** (title, compaction, summaries): a fast, cheap, reliable model — this config uses `vllm/qwen_27b` for the title agent.
- **Small chores** (OpenSpec archive, changelogs, renames, formatting): `vllm/qwen_27b`. Run at most 2 concurrently (4 hard ceiling); queue or overflow to `beam-contributor` rather than fanning out.
- **Default model:** `vllm/qwen_27b` (local, free, private). Escalate deliberately, not by editing the default.

## Escalation and fallback

Escalate within the task class, one rung at a time, and only on a concrete failure or when the task is clearly high-stakes. De-escalate on success. Never use Grok models or `deepseek-v4.1-flash-fast` at any rung.

```text
Tier 0 — local / mechanical:
  small chores:            vllm/qwen_27b (≤2 concurrent) → beam-contributor → gpt-6-luna#low
  bulk mechanical:         vllm/qwen_27b (≤2 concurrent) → beam-contributor → muse-ember-1.1 | gpt-6-luna#low | hy4-flash
  fast edits / first pass: beam-contributor → muse-ember-1.1 | claude-haiku-5-5#high → deepseek-v4.1-flash (if depth needed)

Tier 1 — everyday default (research, small/medium fixes, routine reviews):
  research / general:      deepseek-v4.1-flash → hy4 | step-5 → qwen4-max (only if still failing and work matters)
  repo bug fix:            deepseek-v4.1-flash → hy4 | glm-5.3 → qwen4-max (if critical)
  long-context analysis:   deepseek-v4.1-flash → mimo-v2.6-pro
  vision / docs / GUI:     vllm/qwen_27b → glm-5.3-flash | hy4 → qwen4-max | gemini-4-argon (audio/video/PDF)

Tier 1 — prose default (all actual user-facing writing and prose edits):
  prose / docs / copy:     glm-5.3-flash (general subagent) → if Flash fails/unavailable: stop and ask user (no auto-fallback)

Tier 2 — hard (after Tier 1 fails or the task clearly demands it):
  hard debugging:          deepseek-v4.1-flash → qwen4-max → kimi-k3.1-pro | gemini-4-argon
  terminal / autonomous:   deepseek-v4.1-flash → kimi-k3.1-pro | gemini-4-argon
  security review:         mimo-v2.6-flash | glm-5.3 → glm-5.4 | gemini-4-argon

Tier 3 — frontier / high-stakes (architecture-heavy, critical OpenSpec/design reviews):
  gemini-4-argon | qwen4-max (kimi-k3.1-pro for long autonomous terminal work)
```

**Fallback rules:**

- **Stay in the same tier.** If a model errors or its allowance is exhausted, switch to a near-peer in that tier: `gemini-4-argon` ↔ `qwen4-max` ↔ `kimi-k3.1-pro`; `deepseek-v4.1-flash` ↔ `hy4` / `step-5` / `glm-5.3`; `vllm/qwen_27b` → `beam-contributor` → `gpt-6-luna#low`.
- **Prose has no automatic fallback.** If `glm-5.3-flash` fails or is unavailable, stop and ask the user whether to retry, use a different prose model, or proceed differently. Never auto-escalate to `glm-5.3` and never silently reroute prose to DeepSeek or another task class's model.
- **Never drop from a frontier model to a budget model.** Argon → Haiku is not a fallback; it is a different tier. If no same-tier peer is available, stop and report the tradeoff rather than silently downgrading.
- **Never fall back to Grok or `deepseek-v4.1-flash-fast`**, and never sideways to an unranked model. Report every switch.

## Caveats

- **TB 2.1 vs 4.x are different benchmarks.** Never compare them; models that look strong on 2.1 (Kimi K3 88.3 [V], MiMo Flash 87.6 [V], Beam 80.1 [V]) collapse on 4.x (23.0, 16.1, 6.4 [B]).
- **Harness effects swamp model choice and can invert direction.** Qwen4 Max: AA 47.5 [I] vs official 45.2 [B]; Kimi K3.1 Pro 68.2 [I AA] vs 59.7 [B]; Muse Ember 1.1 54.0 [I] vs 47.3 [B] vs Vals 44.95; DeepSeek 1214 AA 53.0 [I] vs vendor 61.1 [V]. Pin the harness; quote it with the number.
- **SWE-bench Verified rows for 2026 models are vendor- or Vals-run.** The official board is frozen; Vals archived its SWE-bench page Sep 1. DeepSWE is official but frozen at Sep 22 and lacks the new models — tag vendor DeepSWE rows.
- **Never mix AA index versions.** v5.0.2 is still current (not bumped since Nov 30); the live board now rounds II to integers — decimals here come from AA model pages. Old vendor-quoted v4.1 scores remain inflation.
- **OSWorld versions and step budgets vary.** MiniMax M3: 70.1 [V] at 200 steps vs OSWorld 2.0 4.6 [B]; Muse Ember vendor OSWorld 2.1 is 75.7 partial / 39.1 binary. AA has dropped OSWorld from its model pages.
- **$/task blends price, speed, and verbosity.** DeepSeek 1214 emits ~208k output tokens per task; MiniMax M3.1 Flash and GLM-5.3-Flash are verbose slow-at-max models; Beam is concise $0.28, and Muse Ember $0.08 despite 160 tok/s.
- **Go allowances are the real budget and are shared.** 5-hour cap = 20% of the monthly allowance, weekly = 50% (Monday 00:00 UTC reset), monthly = 100%. Switching models drains the same pool. The per-model numbers in the catalog are maximums if you use only that model. DeepSeek models have a 2× peak-hour multiplier (weekdays 01:00–04:00 and 06:00–10:00 UTC) and Go/Zen/vendor list prices differ.
- **New-model evidence is thin.** GLM-5.4 and MiniMax-M4 are labelled open-weight by some evaluators but no weights are published (both promise a later release); MiniMax-M4 has no official TB row, 30.7 min/task, 41.6% AA hallucination, and BenchLM only 11 rows. Muse Ember 1.1 is weak on knowledge/factuality (25% Omniscience accuracy) and region-limited; Go caps output at 270k vs Meta's 524k. DeepSeek 1214's jump is AA-only; no official tbench row yet, 64.2% hallucination, and vendor 61.1 TB is unverified. GLM-5.4's $5.08/task and 198 req/5h make it an escalation pick, not a workhorse.
- **`deepseek-v4.1-flash-fast` is opt-in only.** Same 1214 canonical weights on OpenCode's fast capacity, 2× unit price, $20/mo Go cap, no published 5h estimate, no separate benchmark. Never select it unless the user explicitly asks for the fast variant; use standard `deepseek-v4.1-flash`.
- **Prose routing is a proxy, not a universal truth.** The GLM-5.3-Flash prose default is based on EQ-Bench Creative Writing v3 (29 Dec 2026: Kimi K3.1 Pro 2170, GLM-5.3 2078, GLM-5.3-Flash 1975, DeepSeek V4.1 Flash 1540). EQ-Bench is LLM-judged creative writing, not technical-doc accuracy. GLM-5.3-Flash is slower (62 tok/s) and has lower AA II (28), so it must edit verified source material and preserve facts, links, code, and commands. DeepSeek owns the research/fact-gathering side; run a local blind eval when changing the prose default.
- **Free isn't unconstrained.** Beam Contributor requires allowing training on your requests and is blocked in many regions; Iceman Contributor is stealth/closed, training-on, non-ZDR; SubQ Savant 1.4 Free is beta, region-limited, retained/reviewable, with unpublished daily cap; vLLM is free but narrow (2 concurrent ideal, 4 ceiling).
- **Parameter counts predict nothing.** A 27B dense model (local Qwen 27B) out-patches a 1.6T MoE (DeepSeek V4 Pro) on archived SWE-bench while 501B Beam fails terminal tasks; 2.74T MiniMax-M4 is a strong reasoner but unproven as an operator.
- **Unranked ≠ average.** `iceman-contributor-free`, `qwen3.8-flash`, `longcat-2.5`, and `subq-savant-1.4-free` lack independent evidence — assign them nothing; route their task types to models that have evidence. Also treat `deepseek-v4.1-flash-fast` as the underlying 1214 model only.

## Examples

```text
"Research X and compare the options"                   → deepseek-v4.1-flash (default middle ground; 230 tok/s, $0.86/task)
                                                          narrow local lookup → vllm/qwen_27b; architecture-critical → qwen4-max | gemini-4-argon
"Write/rewrite a docs page from these verified notes"  → glm-5.3-flash via general subagent (prose; preserve facts/links)
                                                          if Flash fails/unavailable → stop and ask user; no auto-fallback
"Research and draft the explanation page"               → deepseek-v4.1-flash prepares verified source notes → glm-5.3-flash subagent writes prose
"Critical OpenSpec review / architecture-heavy design" → gemini-4-argon | qwen4-max (Tier 3 frontier spend is justified here)
                                                          long autonomous review → kimi-k3.1-pro
"Fix the failing test in src/auth/session.ts"          → deepseek-v4.1-flash (1214: AA 41, AA TB 53.0 [I]; 43,300/$100)
                                                          local & private → vllm/qwen_27b (SWE-bench 86.0 [I Vals])
"Run the migration script and fix what breaks"         → deepseek-v4.1-flash (default middle ground)
                                                          stuck → qwen4-max | kimi-k3.1-pro (do not jump straight to a frontier model)
"Hunt this intermittent race condition for an hour"    → deepseek-v4.1-flash first; escalate → qwen4-max (HLE-D 44.9 [I])
                                                          argon only if the system is critical/architecture-heavy (scarce)
"Review this 900-line diff, first pass"                → beam-contributor (free, 390 tok/s, 1.5 min/task; training-on)
                                                          better quality → muse-ember-1.1 ($0.08) | claude-haiku-5-5#high; deep review → deepseek-v4.1-flash
"Summarize these 40 files (~350k tokens)"              → deepseek-v4.1-flash (1M ctx, $0.86/task)
                                                          cheap → beam-contributor (free); best fidelity → mimo-v2.6-pro (86.3 [I])
"Extract every invoice total from these 200 PDFs"      → vllm/qwen_27b (ExtractBench 89.75 [B], local, free)
                                                          overflow → hy4-flash (ExtractBench 76 [B], 60,700/5h)
"Automate this spreadsheet → SaaS workflow"            → qwen4-max (AutomationBench 72.6 [I]) or deepseek-v4.1-flash (73.4 [I])
                                                          value → minimax-m3.1-flash (62.2 [V])
"Classify 5,000 support tickets"                       → beam-contributor (free, unlimited) → muse-ember-1.1 ($0.08)
                                                          gpt-6-luna#low only if facts don't matter; small batches → vllm/qwen_27b
"Read this screenshot and find the misaligned dialog"  → vllm/qwen_27b (OSWorld-Verified 84.3 [V], MMMU-Pro 83.9 [I])
                                                          rich multimodal → gemini-4-argon (also the only audio input)
"Audit this codebase for injection risks"              → glm-5.3 (CyberGym 84.5 [V], CWE-bench 44 [B]) | glm-5.4 (CWE v2 49.6 [B])
                                                          cheap → mimo-v2.6-flash
"Watch this recorded meeting and summarize decisions"  → gemini-4-argon — the only Go entry exposing audio input
"Multi-hour refactoring run, minimize babysitting"     → kimi-k3.1-pro (official TB 59.7 [B], slow) | gemini-4-argon
                                                          open-weights → hy4 (37.9 [B], $1.03) | deepseek-v4.1-flash
"4M-token log analysis, vendor claims acceptable"      → subq-savant-1.4-free (beta, vendor-only RULER 92.6 [V])
                                                          verified 1M → deepseek-v4.1-flash | mimo-v2.6-pro (AA-LCR 86.3)
"Generate titles for these 300 PRs"                   → vllm/qwen_27b (this config's title agent, free)
"Archive the completed OpenSpec change"                → vllm/qwen_27b (mechanical file move, free; ≤2 concurrent)
"Classify 50 support tickets"                          → vllm/qwen_27b (free, private); 5,000 → beam-contributor
```

## References

- [references/model-catalog.md](references/model-catalog.md) — the full scorecard with provenance tags, task rankings, current Go allowances, served catalog, banned/removed models, benchmark caveats, and sources. Verified 2026-12-16.
