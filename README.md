# Malleable plugin for Claude

[Malleable](https://www.usemalleable.com) is AI built for the work your team repeats.

It can qualify a new lead before it reaches sales, catch duplicate payments before they go out,
chase a supplier for missing documents, or check forms against your SOP.

This plugin lets Claude build, test, and improve workflows like these for you, and look into how they're running.

## Install

You'll need a Malleable account. [Start free](https://www.usemalleable.com/signup), no credit card required.

In Claude Code:

```
/plugin marketplace add malleable-inc/malleable-plugin
/plugin install malleable@malleable
```

Then sign in to Malleable from `/mcp`.

## What's inside

- **Skills**
  - `build-workflow` turns a process, including one you do by hand in other tools today, into a workflow.
  - `refine-workflow` changes and tests a workflow.
  - `analyze-runs` explains why a run went wrong, or how a workflow's runs are going overall.
- **MCP server**: Malleable's hosted server at `https://www.usemalleable.com/mcp`.
  It signs in with OAuth, and this repo holds no credentials.
