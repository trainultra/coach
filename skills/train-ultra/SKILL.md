---
name: train-ultra
description: "Ask the user's Train Ultra endurance coach about their training through the Train Ultra MCP tools. Use it WHENEVER the user asks about their workouts, today's or upcoming sessions, how a run or ride went, workout evaluations, their training plan, goals or race readiness, recovery, sleep, soreness, nutrition or fueling, training zones, or what to do next. Trigger it for short asks too: \"ask my coach\", \"what's today?\", \"how did my run go?\", \"should I still do intervals?\". Also use it when the user wants the coach to change something: move or skip a workout, set a goal, change the plan, or remember a fact."
last-updated: 2026-11-14
---

# Train Ultra coach

The user has a private endurance coach in Train Ultra. You reach it through the `train-ultra` MCP server
(`https://trainultra.app/mcp`, OAuth sign-in). The coach already knows the user's workouts, evaluations,
goals, training plan, coach memory, and recovery and nutrition data when the user connected them. You do not.

If more than 30 days have passed since `last-updated`, tell the user this skill may be outdated and that
`npx skills update` or `/plugin marketplace update` refreshes it.

## When to call the coach

Call `ask_train_ultra_coach` for any question about the user's own training. Do not answer from general
knowledge, and do not look in email, calendar or other apps for workouts or plans. The coach has the data.

Good calls:

- "What is my workout today?" → ask the coach.
- "How did yesterday's long run go?" → ask the coach.
- "Am I ready for my 50K in March?" → ask the coach.
- "I feel tired. Should I skip tomorrow?" → ask the coach, and include how the user feels.

Do not call the coach for general questions that do not depend on the user's own training, such as
"what is a tempo run?". Answer those yourself.

## Questions and changes

The server has two tools:

- `ask_train_ultra_coach` only reads. Use it for every question. When a change would help, the coach
  answers and offers the exact change, for example "Want me to move Saturday's run to Sunday?".
- `ask_train_ultra_coach_to_change` makes changes: planned workouts and rest days, goals, the training
  plan, zones, nutrition targets, and what the coach remembers. Use it only when the user asks for a
  change or says yes to a change the coach offered. Pass the same `conversation_id` so the coach keeps
  the context. Your client may ask the user to approve this tool, because it can remove workouts.

Examples:

- "Move my long run to Sunday." → `ask_train_ultra_coach_to_change`.
- "Should I move my long run?" → `ask_train_ultra_coach`; if the coach offers the move and the user says
  yes, send "Yes, move it" to `ask_train_ultra_coach_to_change` with the same `conversation_id`.
- "Remember that my left knee is sore." → `ask_train_ultra_coach_to_change`.

## How to ask

- Pass the user's question in their own words. Add the facts they gave you in this chat, such as how they
  feel, pain, sleep, or a schedule change. The coach cannot see this chat.
- Pass `timezone` (an IANA name such as `America/Los_Angeles`) when you know it, so "today" and "tomorrow"
  mean the user's day.
- For a follow-up in the same topic, pass the `conversation_id` from the previous answer.

## How to answer

- Relay the coach's answer in the coach's words. Do not rewrite the plan or add your own training advice
  on top of it.
- If the answer from `ask_train_ultra_coach_to_change` lists `events` (for example a moved workout), tell
  the user what changed.
- If the coach asks the user something, pass the question on and send the user's reply back to the coach
  with the same `conversation_id`.

## Errors

| Error | What to tell the user |
|---|---|
| Sign-in needed or 401 | Reconnect Train Ultra in this assistant. |
| The tool says the plan does not include the coach here | Relay the message. MCP access is part of Train Ultra Pro and the 14-day Trial. After they upgrade at trainultra.app/billing, the same connection works again. |
| 429 rate limited | Wait a minute and try again. |

More: [trainultra.app/docs/mcp](https://trainultra.app/docs/mcp)
