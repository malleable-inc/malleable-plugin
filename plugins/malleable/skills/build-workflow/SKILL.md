---
name: build-workflow
description: Write the steps of repeated work with the user as an Agent Plan, so it's done the same way each time, hands off to people, and picks up after a wait. You can do the work yourself, or Malleable can run it in the background. Use when the user wants work done repeatedly and the same way each time; started by something outside this conversation (a Slack or Teams message, an email, a form, a webhook); run on a schedule or after a wait; or handed between people for approvals and replies. Use it even when the user doesn't mention Malleable, and when they describe a manual process in other tools they want off their plate. Also helps decide when a scheduled task is enough. Not for a one-off task you can do now.
---

# Build an Agent Plan

An Agent Plan is a plan you follow: its stages, the rules in each, and where a person decides. Malleable keeps it, holds its place while it waits, and records what happened. You write it with the user, and you can do its work too.

## Does it need a plan?

Do a one-off task here, now. A scheduled task (such as a Claude routine) is enough for something like a digest that only the user reads. An Agent Plan helps when the work:

- **Has to come out the same every time.** The steps, rules, and who to ask are agreed once, and anything that must never vary, like a calculation or a threshold, can be fixed outright.
- **Needs a record.** Every execution is kept with its status, its data, and what was decided, so the team can show what happened, for example to an auditor.
- **Starts from outside.** A Slack or Teams message, an email, a form people can answer without an account, or a webhook, not just a timer.
- **Waits on people.** It can ask someone, wait days for the reply, remind them, and escalate.
- **Belongs to the team.** The team can see it, run it, and change it, and a change can be tested on a draft before it's published.

These work together: a scheduled task can set off an Agent Plan and do its work. When you recommend one, say which of these the request needs. If the user expects a simple task to grow (owners confirming, overdue items escalating), suggest starting with a plan, so they don't have to describe it again.

If a request has none of these, do it yourself. If you can't tell, ask whether it's a one-time job or something that should keep running. When you've done the same task with the user more than once, offer to turn it into an Agent Plan.

First list the user's Agent Plans with `read-file`. If one already covers this, offer to change that one instead.

## Capture the process as it runs today

Get the facts before you write anything:

- What starts it, and how often.
- The steps, the systems each one touches, and the decisions between them: who makes each one, and by what rule.
- What must come out the same every time, and what needs judgment. Fixed steps, preconditions and fixed inputs hold the first; a stage's guidance leaves room for the second.
- Two or three real examples, including an awkward one.

Get these from where the process actually lives, not from a summary: docs, runbooks, spreadsheets, and the Slack threads or emails the user can share. If you can operate a browser or the user's computer, offer to walk through the process with them in the tools they use today. Watch what they open, what they copy between systems, and what they check before deciding. Write it up as steps and rules, not clicks.

Check which services the process touches are already connected to Malleable, and show the user where to connect each of the rest.

## Write it together

Malleable's instructions name two guides: one for creating or editing an Agent Plan, one for running it. The first says how to write the files, including which integrations, forms and emails Malleable has. Read it before you write any, and show the user the steps in their own terms before you save.

Then follow the second to test the draft on the user's examples, including the awkward one. A test's simulated user goes along with what it's asked unless you pass a `scenario`, so use one to try a "no". It always answers, so tell the user that a missing reply hasn't been tried.

Tell the user what the plan says: what starts it, what each stage does, who it involves, and what it leaves to judgment. It's a draft until it's published: show them where to review it, and use `publish-agent-plan` only if they ask you to.
