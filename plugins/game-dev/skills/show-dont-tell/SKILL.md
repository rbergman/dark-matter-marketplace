---
name: show-dont-tell
description: "Turn story facts into things the player does, sees or works out. Use when a game explains its story through lore dumps, narration or expository dialogue, for environmental storytelling, or when planning a story opening, villain, plant and payoff, or ending."
---

# Show, Don't Tell

Owns the step between a story fact and its delivery: what the player learns from play, behavior or place, and what is left for words. **narrative-design** owns branches and state. **game-narrative-craft** owns the sentences that survive this pass.

**Sources:** The beats adapt Joanna Wiebe, [The Psychology of Storytelling](https://youtu.be/oCnxnaVg0bY) (2026), a talk about marketing copy. The evidence rules come from Harvey Smith and Matthias Worch, [What Happened Here? Environmental Storytelling](http://www.worch.com/2010/03/11/gdc-2010/) (GDC 2010). The "therefore or but" test is Trey Parker and Matt Stone's, from an [NYU class](https://nofilmschool.com/2015/04/tony-zhou-storytelling-video-essay-f-fake-therefore-but-and-then). The ladder and the ledger are this skill's own construction.

## The ladder

Write each story fact as one plain sentence. Start at the top and stop at the first rung that can carry it. A rung carries the fact when someone new can restate it without help.

| Rung | The player | Example: "The bridge guards take bribes" |
|---|---|---|
| 1. Do | performs it, or pays its cost | The sign says the crossing is free. The guard opens the gate only after the player hands him a coin. |
| 2. Behavior | watches someone act on it | The merchant ahead drops a purse in the guard's helmet and passes unsearched. |
| 3. Place | reads what was left behind | Purses with different merchants' marks are hidden under the guard's bunk. The search log is blank. |
| 4. Overhear | hears people who already know it | "Is Hob on the gate?" "Bring two coins, then." |
| 5. Told | reads or hears it stated | "The guards on this bridge take bribes." |

- **Do not then say it.** If a line repeats what a higher rung showed, cut the line. Required facts and access channels are exempt. See "When to tell".
- **Show the cause and the effect, and let the player work out the event between them.** One odd prop is decoration. Two that connect are a story. If the order of events cannot be worked out, add a clue.
- **Use objects that already mean something,** and draw them from the game's premise. An anonymous crate says nothing.
- **Watch for scenes that break the game's own rules.** A corpse crushed by a door jars when the player uses doors all the time and none of them can crush anyone. Evidence of actions the game never suggests, such as a page cut from a book, is fine.
- **Let the player's own traces stay.** A mess they made and later walk past is story that nobody had to write.

## When to tell

Showing fails silently: the player misses it and nobody finds out. State a fact in words when missing it would block progress, hide a rule or make a choice unfair. Put it in the slot built for it, such as an objective, log or reminder, even if a scene also shows it. Leave interpretation open only where a wrong reading costs the player nothing. A clue that is only visual or only audible needs a second channel. See **accessibility-design**.

## Beats

Attach each beat to an action or a place, not to a minute. Film beat sheets assume the author controls time. Here the player does.

| Beat | Show it by | It fails when |
|---|---|---|
| **Open question** | Breaking one expectation in the first thing the player sees or does, then answering it soon with a turn they did not predict | It is strange but points at nothing, so there is no question to hold |
| **Orientation** | Answering where, who, what mood and what to look at through framing, light and the first available verb | A paragraph of setting comes before the first input |
| **Concrete image** | One object the player could draw from memory for each fact that matters | The most vivid thing in the scene is not the thing that matters, so that is what they may keep |
| **Threat with a record** | Consequences that stack up, and the remains of people who tried an answer that did not work | A character announces that the threat is dangerous |
| **Plant and payoff** | Emphasis (light, camera, a unique asset, a prompt) that the game later honors | An emphasized detail leads nowhere, or the payoff needs a plant the player could skip |
| **Needed fact inside conflict** | Two characters who want different things arguing over it, or a problem it solves right now | It arrives while nothing is at stake |
| **Changed return** | The opening's place, object or verb coming back with a new meaning | Removing it changes nothing, or it lands exactly as predicted |

The threat beat also teaches. A failed barricade shows what the enemy ignores, so the evidence must match the real rules.

Read the story events in order and join them with "therefore" or "but". Where only "and then" fits, the story has a list, not a cause.

Each stage answers one question and opens the next. A stage that opens none is a place to stop playing, unless it is the ending. Use **story-beats** to check a whole mission or act stage by stage.

## The ledger

Keep one row per story fact beside the design:

| Fact | Rung | Where | What the player perceives | Also told in | Payoff | If missed |
|---|---|---|---|---|---|---|

An empty **Payoff** on an emphasized detail means de-emphasize it or pay it off. A required fact needs an entry in **Also told in**. Background dressing needs no row.

Do not rely on an open thread to make players remember. A 2025 [meta-analysis](https://doi.org/10.1057/s41599-025-05000-w) found no memory advantage for unfinished tasks, only a tendency to resume them. An open thread can bring a player back, but the log still has to remind them. The talk also gives percentages for recall and comprehension without naming the studies. Do not reuse them.

## Verify

1. **Silent pass.** Hide dialogue and text. Can someone new say where they are, who is there, what the mood is and what to look at?
2. **"What happened here?"** Let the run finish, then ask it over a still or replay of each staged scene, without hints. Asking during play teaches people to hunt for clues. Mark every ledger fact as inferred, missed or wrong. Fix the wrong ones first, because a missed clue costs less than a false one.
3. **Cut pass.** For every remaining line, name what it adds that the screen does not, or the required fact or access need it serves. No answer means cut it.
4. **What do you still see?** Ask a day later. If the answer is not what mattered, move the emphasis.

An agent can check the ledger, the payoffs and the cut pass. It cannot tell whether a player noticed, or cared. Use **playtest-design** for that.
