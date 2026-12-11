# traceability-matrix.md — Harness Scripts

> Template-internal (`APPLY_TEMPLATE.md` class X; removed in `SETUP.md`). Traces every script
> in `.claude/hooks/` to where it runs, what it costs, why it exists, and how it is tested.
> The project's own requirement ↔ use case ↔ code ↔ test matrix is
> `docs/rcid/traceability-matrix.md` (rebuilt by `/regenerate-traceability`, which never
> touches this file).
> Update the rows in the same commit that adds or changes a script.

## Scripts

| Script | Role | Runs from | How often | Cost per run | Decision | Test |
|---|---|---|---|---|---|---|
| `agent-guard.sh` | Stops `tdd-implementer` from writing `tests/` / `docs/product/`, the cycle's record (`logs/`, the approved snapshot) and from git commands that change the index; per Gate 4 approval, refuses a third implementer run (S5) and implementer writes / commands past 60 (S9) | PreToolUse hook in `.claude/settings.json` (Write, Edit, MultiEdit, NotebookEdit, Bash, PowerShell, Agent, Task) | Every matching tool call, in every session | ~70 ms (≈40 ms of it is bash startup); prints nothing when it allows. The 2026-10-07 evidence lock and the 2026-10-13 S5 / S9 counters measured no slower than before (same-machine A/B) | ADR-0016 Stage 1 item 3 (+ 2026-10-07 amendment); ADR-0019, `meta/design/stretch-chaining-limits.md` | `meta/tests/agent-guard.test.sh` |
| `tdd-snapshot.sh` | Copies `tests/` + `docs/product/` at Gate 4 approval; diffs them after Green; prints the implementer's blocked attempts since approval from `logs/audit.jsonl`, and warns when `agent-guard.sh` counted no implementer call (the hook may no longer see them). After Green, copies the application files and later stops on risky changes (permissions, destructive, security, secrets, outside effects, dependencies, integrity), listing the rest | `/tdd` Step 2 (`record`), Step 4 (`verify`, `mark-green`), Step 7 and after any fix (`verify-green`) | Four times per `/tdd` cycle | `record` 0.6–0.9 s, `verify` 0.4–0.5 s (100–500 test files); the denial report adds ≈0.2 s to `verify` (2,000-line log, 2026-10-07); `mark-green` ≈2.6 s, `verify-green` ≈3.8 s incl. finding the project's role predicates (real project, 206 application files, 2026-10-12) | ADR-0016 Stage 1 item 5 (+ 2026-10-07 and 2026-10-12 amendments); `meta/design/s7-user-facing-stop.md` | `meta/tests/tdd-snapshot.test.sh` |
| `fixture-literal-check.sh` | Finds application code that compares against a quoted value that only the approved tests contain (the test's data hard-coded to make it pass) | `/tdd` Step 4, after `tdd-snapshot.sh verify` | Once per `/tdd` cycle | 0.2 s (lab app); 1.1 s (real project, 86 app files, 2026-10-08) | ADR-0017 outcome, prerequisite 1; `meta/design/fixture-literal-check.md` | `meta/tests/fixture-literal-check.test.sh` |
| `review-score.sh` | Scores the branch diff: review level + pre-merge tier | `/review` Step 0; `prepare-merge` step 2 | Each `/review` and each merge | ~1.1 s | ADR-0009; ADR-0015 | `meta/tests/review-score.test.sh` |
| `domain-boundary-check.sh` | Flags Controllers that cross the Domain Boundary | `/review` Step 0; `prepare-merge` step 2; `/onboard-existing-codebase` (`--audit-all`) | Each `/review`, each merge, once at onboarding | ~0.4 s per branch; ~2.9 s per 54,000 lines with `--audit-all` | ADR-0010 (+ 2026-10-03 notes); ADR-0015 note | `meta/tests/domain-boundary-check.test.sh` |
| `spec-lint.sh` | Structure check of requirements / use cases / mockups (EN and JP templates) | The AI, before Gate 1 / Gate 2 / the Gate 0-3 sign-off (`CLAUDE.md`, `AGENTS.md`, `SETUP.md` Steps 2 / 2B, `/onboard-existing-codebase`) | A few times per project | ~1 s | ADR-0018 | `meta/tests/spec-lint.test.sh` |
| `ui-design-reminder.sh` | Adds a one-line pointer to `.claude/rules/16-ui-design.md` and `docs/product/ui-guidelines.md` when a prompt looks like UI / UX work; prints nothing otherwise, never blocks | UserPromptSubmit hook in `.claude/settings.json` | Every prompt, in every session | Bash builtins only (bash startup plus a few ms); ~60 tokens when it fires | `PLAN.md` "UI / UX standard" (2026-11-18), ported from `common-data-model` | `meta/tests/ui-design-reminder.test.sh` |

Costs: Windows Git Bash, measured 2026-10-05. None of these scripts calls an AI model, so
none costs tokens except the lines it prints.

## Sync

Byte-identical (ignoring line endings) across the sibling repositories, checked 2026-10-05;
the first three rows re-checked 2026-10-08.
JP = `ai-driven-development-setting-files`, Company = `ai-driven-development-setting-files-en-company`.

| Script | Added (EN) | Last change (EN) | JP | Company |
|---|---|---|---|---|
| `agent-guard.sh` | `6c9921b` | `783ff32` | Identical (ported 2026-10-13, JP `0fb2785`) | Identical (checked 2026-10-24) |
| `tdd-snapshot.sh` | `6c9921b` | `4c9766b` | Behind EN (S7 not ported) | Identical (checked 2026-10-24) |
| `fixture-literal-check.sh` | `8dc6e13` | `5b858ca` | Not ported | Identical (ported 2026-10-24, `03bd480`) |
| `review-score.sh` | `550a640` | `3b0216a` | Identical | Identical |
| `domain-boundary-check.sh` | `37457db` | `a5c2029` | Identical | Identical |
| `spec-lint.sh` | `434adb7` | `eceb033` | Identical | Identical |
| `ui-design-reminder.sh` | (this change) | (this change) | Not ported | Identical (ported 2026-11-18) |
