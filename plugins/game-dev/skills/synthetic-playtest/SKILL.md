---
name: synthetic-playtest
description: "Choose or repair the rules of an unbuilt or early game with simulated players. Search strategies with scripted bots, then seat live language models to test talk, bluffing and trust. Use to test card, board, co-op, negotiation or hidden-role rules, or when a paper test is not practical."
---

# Synthetic playtest

Two instruments find different faults. Scripted bots find broken numbers and dominant strategies over thousands of games. Live models find what talk, trust and bluffing do to the rules, over a handful. Neither can say the game is fun.

Use this while the **rules** are still the question. For strategies inside fixed rules use **game-ai**. For the runner use **simulation-first-design**. For people use **playtest-design**. To tune numbers in rules that are settled, use **game-balance**.

## 1. One rules module

Write the rules once as pure, seeded state changes that refuse illegal moves. Add `observe(state, seat)`, which returns only what that seat may know. Bots, live models and the later prototype all use both. Pass the hidden setup in as its own input, separate from the random seed, so you can replay it. Test that two states differing only in a hidden fact give the same observation.

## 2. Search the rules with bots

1. Write down what each rule is for and what result would remove it.
2. Evolve both sides in turn, each against a panel of the other's best. A one-sided search makes a hidden-role game look safe. Use the MAP-Elites loop in **game-ai**, with observed styles as the bins: spends early or late, calls often or never. Freeze the panel within a pass. When it changes, start a new archive or rescore every occupant, because old scores were earned against other opponents. Keep some earlier champions in the panel so the search doesn't cycle. In pure co-op, evolve the team against many setups and deck seeds instead.
3. Vary the rules in a small grid. Rerun the search for each rule set. A strategy tuned for the old rules says nothing about the new ones. [Evolving the Hearthstone Meta](https://arxiv.org/abs/1907.01623) searches card changes against fixed decks. Here, let the strategies adapt too.
4. Switch each mechanic off and search again, following **mechanic-ablation**. If results hold, it is decoration, or the bots cannot use it. Section 3 helps you tell which.
5. Repeat finalists on three or more search seeds and report the range. Score them on game seeds the search never saw. Give random search the same number of games.

Check the harness before believing a number. Each of these has produced confident, wrong results:

| Fault | Check that catches it |
|---|---|
| Ties always go to the lowest seat | Put the special role in every seat and compare |
| Index arithmetic picks the same opponent every time | Give one panel member an extreme strategy and confirm its share |
| A random comparator inside `sort` | Shuffle a small deck 10,000 times and count where each card lands. Use a seeded Fisher-Yates shuffle |
| Bots share one plan that real players would have to talk out | Decide per seat from `observe` |
| A bot acts twice in one phase | Count actions per seat and phase |
| A move is lost and looks like a pass | Send a malformed answer and an accusation, and find both in the game record |

## 3. Seat live models

Give each seat its own session, with no tools and no project files. The [live table reference](references/live-table.md) has the setup. Models can bluff and form plans in communication games ([Werewolf study](https://arxiv.org/abs/2309.04658)), though that study added retrieval and reflection on past games. Don't assume your seats play like people. They may cooperate, trust and calculate differently, and seats on the same model share habits.

- Compare what each seat said with what it did. The game record already holds both. Do not ask for private reasoning each turn: a model provider may refuse it as reasoning extraction and end the game.
- Cover the hidden states on purpose: with and without a traitor, each secret cause.
- Before revealing the truth, ask every seat: what were you up to, as you would tell friends afterward, what do you think is hidden, what did you do differently because you suspected something, what was the best moment, what was the dullest?
- Read whole transcripts. Look for the round where the result became certain, votes that cost nothing, promises nobody had a reason to break, and a rule used in a way you did not plan.
- When everyone agrees on the right move but cannot afford it, look at the price before the players.
- When bots and models disagree about a mechanic, play it again before cutting it. Bots only use what their parameters can express.

Change the rules, then replay the same hidden setups on new seeds. Three or four games per version can expose a fault. They cannot measure a win rate.

## 4. Report

For each rule: kept, changed or cut, and the evidence. Label every claim bot, model or human. State the instrument's blind spot beside its number. Keep the seeds, the rules version and the transcripts. Hand the open questions about feel to **playtest-design**.
