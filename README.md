# Malleable plugin for Claude

[Malleable](https://www.usemalleable.com) is AI built for the work your team repeats.

It can qualify a new lead before it reaches sales, catch duplicate payments before they go out,
chase a supplier for missing documents, or check forms against your SOP.

This plugin lets Claude build, test, and improve Agent Plans like these for you, and look into how they're running.

## Install

You'll need a Malleable account. [Start free](https://www.usemalleable.com/signup), no credit card required.

In Claude Code:

```
/plugin marketplace add malleable-inc/malleable-plugin
/plugin install malleable@malleable
```

Then sign in to Malleable from `/mcp`.

## What's inside

- **Skill**: `build-workflow` turns a process, including one you do by hand in other tools today, into an Agent Plan.
- **MCP server**: Malleable's hosted server at `https://www.usemalleable.com/mcp`,
  with the tools and instructions to change, test, publish and run Agent Plans, and to see why a run went wrong.
  It signs in with OAuth, and this repo holds no credentials.
