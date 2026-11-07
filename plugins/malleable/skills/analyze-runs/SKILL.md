---
name: analyze-runs
description: Investigate what a Malleable workflow's runs did. Use when the user asks why a run failed, stalled, or did something unexpected; wants to find a specific past run; or asks how a workflow is doing overall, such as how often it fails, where runs end up, and what keeps going wrong.
---

# Analyze executions

Read `malleable://docs/guide` with `read-file` if you haven't yet in this conversation. Find the use case with `list-use-cases`, and get its collected-data keys from `describe-workflow`: they're what you filter executions by.

## One execution

1. Find it with `list-executions`, filtering on the collected data the user mentions. If a filter guess finds nothing, use `tally-collected-data` to see which values actually occur.
2. Read why it ended the way it did with `read-execution-diagnostics`.
3. Read what the runner saw and decided with `read-file` on `malleable://ex:<id>/messages`. Grep for counts first; transcripts are long.

Then say what kind of problem it is, because each has a different fix:

- **The workflow**: guidance that didn't cover the case, or a rule the user thought was fixed that was left to judgment.
- **The input**: what a person or system sent wasn't what the workflow expected.
- **An integration**: a call failed, or an account needs reconnecting.
- **Working as intended**: a rejected execution is often the right outcome, such as a webhook or email the workflow is meant to filter out.

## Many executions

`tally-collected-data` counts, across the use case's real executions, how many carry each value of one key, for up to its 50 most common values. Use it for the numbers: where executions end up, which categories come in, how often a decision goes each way. It leaves out tests and executions that never set the key. `list-executions` returns at most 25, filtered by status or collected data, so use it to pull examples from each group and read a few closely. When you report, say which figures are counts and which come from a sample, and how big the sample was.

For anything else across executions, such as failure rates by week or how two values relate, run SQL with `read-file` on `malleable://uc:<id>/executions`. If the result has a `warning`, it covers only the newest executions, so say that when you report.

To see whether a change helped, scope `list-executions` to a workflow version from `list-workflow-versions` and compare before and after.

## Act on it

Turn a finding into a change with the refine-workflow skill. To test a fix, seed a test from a snapshot of the execution that went wrong.
