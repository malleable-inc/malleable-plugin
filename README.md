# Malleable plugin for Claude

Hand your team's repetitive work to Claude, and have it done the same way every time.

You and Claude write the steps together as an Agent Plan, and you approve it before it runs.
Then Claude does the work, or [Malleable](https://www.usemalleable.com) runs it in the background.
Either way, teammates are asked where they need to approve or answer, and Malleable keeps the plan, tracks where the work stands while it waits, and saves what happened.

Teams use Agent Plans to qualify a new lead before it reaches sales, catch duplicate payments before they go out,
chase a supplier for missing documents, or check forms against an SOP.

## Install

You'll need a Malleable account. [Start free](https://www.usemalleable.com/signup), no credit card required.

In Claude Code:

```
/plugin marketplace add malleable-inc/malleable-plugin
/plugin install malleable@malleable
```

Then sign in to Malleable from `/mcp`.

## What's inside

- **Skill**: `build-workflow` helps Claude spot work worth an Agent Plan, learn how you do it today, and write the plan with you.
- **MCP server**: Malleable's hosted server at `https://www.usemalleable.com/mcp`,
  with the tools to change, test, publish and run Agent Plans, and to see why a run went wrong.
  It signs in with OAuth, and this repo holds no credentials.
