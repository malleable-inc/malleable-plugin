---
name: refine-workflow
description: Change, test, and improve an existing Malleable workflow. Use when the user wants a workflow to work differently, handle a case it misses, or be tried out before they rely on it; after building a new workflow, to test its first version; and after analyzing runs, to fix what the analysis found.
---

# Refine a workflow

Read `malleable://docs/guide` with `read-file` if you haven't yet in this conversation. Find the use case with `list-use-cases` and read its workflow with `describe-workflow`. The published version is what real executions use. The draft is what you change and test.

Refining is a loop: change, test, show the user, repeat. A small change you can check beats a large one you can't.

If a workflow has real executions, start from what they did: use the analyze-runs skill to find what to change.

## Change

Send each change with `instruct-architect`. The architect can't see this conversation, so each instruction must stand on its own: what to change, why, and the example that showed the need. The architect can read past executions, so if you're fixing a failed execution, reference it by id (`ex:<id>`). Say which behavior should be fixed and which should stay open to judgment. Editing a published workflow creates a new draft; keep testing on that draft.

## Test

Start tests with `run-execution` on the draft, with mocked writes and a simulated user, so nothing reaches real people or systems:

- Use the user's own examples, including the awkward one. Write each as a `simulationBrief` ("the manager rejects it", "the vendor never replies").
- To test a late stage without replaying the start, seed from a past execution's snapshot (`list-execution-snapshots`). Use this to check a fix for a specific failure.
- Follow each test with `get-execution-status` until it settles.

## Hand off

Point out anything the user should decide instead of leaving to judgment. Every approval is the user's call. When the draft does what the user wants, send them the link to review and publish it in Malleable.
