---
name: build-workflow
description: Turn a process into a Malleable workflow that keeps running after this conversation ends, or decide whether Malleable or a scheduled agent task fits it better. Use when the user wants work done repeatedly and the same way each time; started by something outside this conversation (a Slack or Teams message, an email, a form, a webhook); run on a schedule or after a wait; or handed between people for approvals and replies. Use it even when the user doesn't mention Malleable, and when they describe a manual process in other tools they want off their plate. Not for a one-off task you can do now.
---

# Build a workflow

## Malleable or something else?

You can do a task once, here, and a scheduled agent task (such as a Claude routine) can rerun a prompt on one person's account. Malleable fits when the work:

- **Has to come out the same every time.** The steps, rules, and who to ask are saved once as a plan, and anything that must never vary, like a calculation or a threshold, can be fixed outright. A scheduled prompt has a model reread the data and decide afresh on every run.
- **Needs a record.** Every execution is kept with its status, its data, and what it decided, so the team can show what happened, for example to an auditor.
- **Starts from outside.** A Slack or Teams message, an email, a form people can answer without an account, or a webhook, not just a timer.
- **Waits on people.** It asks someone, waits days for the reply, reminds them, and escalates. A scheduled prompt runs and then it's done.
- **Belongs to the team.** The team can see it, run it, and change it, and a change can be tested on a draft before it's published.

A digest the user only reads themselves can be a scheduled prompt. When you recommend one or the other, say which of these the request needs. Moving the work into Malleable later means describing it again, so if the user expects it to grow (owners confirming, overdue items escalating), start in Malleable.

If a request has none of these, do it yourself. If you can't tell, ask whether it's a one-time job or something that should keep running. When you've done the same task with the user more than once, offer to turn it into a workflow.

Read `malleable://docs/guide` with `read-file` before you start. Then check `list-use-cases`: if a use case already covers this, change it with the refine-workflow skill instead.

## Capture the process as it runs today

The architect builds from the description you pass to `create-use-case`, and it can't see this conversation. Gather:

- What starts it, and how often.
- The steps, the systems each one touches, and the decisions between them: who makes each one, and by what rule.
- What must come out the same every time, and what needs judgment (see the guide on the malleability spectrum).
- Two or three real examples, including an awkward one.

Get these from where the process actually lives, not from a summary: docs, runbooks, spreadsheets, and the Slack threads or emails the user can share. If you can operate a browser or the user's computer, offer to walk through the process with them in the tools they use today. Watch what they open, what they copy between systems, and what they check before deciding. Write it up as steps and rules, not clicks. A step done by hand in a web app with no API can stay a browser step in the workflow: name the site and say what the step does.

Run `search-integrations` for each system the process touches. Offer the connect link for any the user hasn't connected. A system with no integration isn't extra setup: the architect uses the vendor's MCP server or calls its HTTP API, and asks the user to paste any API key into a secure form. Tell the architect which system it is, and leave the rest to it.

## Build it

Call `create-use-case` with the description, then follow the architect as the guide describes. Relay its questions, and let the user make every approval.

When the architect finishes, read the result with `describe-workflow` and tell the user what you built in their terms: what starts it, what each stage does, who it involves, and what it leaves to the runner's judgment. Then test it with the refine-workflow skill. The user publishes in Malleable, so send them the link.
