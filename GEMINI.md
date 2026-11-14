# Train Ultra coach

The `train-ultra` MCP server connects the user's Train Ultra endurance coach. For any question about the
user's own workouts, training plan, goals, race readiness, recovery, sleep or nutrition, call
`ask_train_ultra_coach` and relay the coach's answer in the coach's words. Do not answer those from general
knowledge. Add facts the user gave in this chat (how they feel, pain, schedule changes), because the coach
cannot see this chat. Pass `conversation_id` for follow-ups and `timezone` when you know it.
