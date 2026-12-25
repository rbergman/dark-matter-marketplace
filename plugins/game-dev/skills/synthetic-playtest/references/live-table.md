# Live table setup

One long-lived process per seat keeps that seat's memory and avoids a restart per turn. With Claude Code, run each seat in a new empty folder:

```sh
claude -p --model "$MODEL" --effort low \
  --input-format stream-json --output-format stream-json --verbose \
  --tools "" --setting-sources "" --strict-mcp-config \
  --disable-slash-commands --no-session-persistence \
  --system-prompt "$RULES_AND_SECRET_ROLE"
```

- Write one JSON line per turn: `{"type":"user","message":{"role":"user","content":"..."}}`. Wait for the line with `"type":"result"`. Skip lines that are not JSON. If `is_error` is true, stop the game: a usage limit is not a move.
- Without the isolation flags a seat can load project notes, including your design documents and the hidden setup. Check that the `init` line lists no tools and no MCP servers.
- Confirm flags with `claude --help`. They change between versions. Other clients need the same three things: a persistent session, no tools, a private system prompt.

## Turn protocol

Ask for one JSON object per turn, holding only `say` or the action. Leave out reasoning fields. Reject missing or unknown fields and never default them to a pass. Then validate the action with the rules module. On an illegal move, return the reason and ask again, at most three times. After the third failure or a timeout, stop the game, save it and mark it as a harness failure. Never substitute a move. Count the retries: many mean the rules text is unclear.

- **Simultaneous choices** (secret bids, votes): ask all seats at once.
- **Talk**: go around the table in turn and pass each line to every other seat before the next one speaks. Rotate who starts and randomize the first speaker. Two passes before a decision are enough for a plan and a challenge.
- Queue news for a seat and send it with its next question. Mark private news clearly, for example `ONLY YOU HEAR THIS`.
- Cap spoken lines at about 30 words, or the seats write essays. Have the harness put the speaker's name before each line, keep it to one line, and reject talk that contains the private-news marker.

## Rules text

State the rules, the odds of each hidden setup, the seat's secret and exactly what wins. Do not describe strategy, mood or what you hope to see. If the rules allow lying, say so.

## Cost and record

Measure one game before running several. A four-seat, six-round game with two talk passes took about 120 turns and 13 minutes at low effort. Set a time limit per answer. Run games in parallel. Save every event with its round, seat, words and hidden action, then render a readable transcript. Save it when a game breaks too. Close the sessions and delete their folders even when a game fails.
