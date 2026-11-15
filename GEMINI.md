# Train Ultra coach

The `train-ultra` MCP server connects the user's Train Ultra endurance coach. For a quick look at today,
this week, the goal, or the latest workout, call `get_today`, `get_this_week`, `get_goal_status` or
`get_latest_workout`: they return what the coach already wrote, at once. For any other question about the
user's own workouts, training plan, goals, race readiness, recovery, sleep or nutrition, call
`ask_train_ultra_coach` and relay the coach's answer in the coach's words. Do not answer those from general
knowledge. Add facts the user gave in this chat (how they feel, pain, schedule changes), because the coach
cannot see this chat. Pass `conversation_id` for follow-ups and `timezone` when you know it.

When the user asks the coach to change something (move or skip a workout, set a goal, change the plan,
remember a fact), call `ask_train_ultra_coach_to_change` with the same `conversation_id`. It can remove
workouts, so use it only for a change the user asked for or agreed to.
