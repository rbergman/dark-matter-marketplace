---
name: narrative-design
description: "Design quests, narrative state, choices, branches, storylets and re-entry. Use when story consequences are weak, branching costs grow, or narrative contradicts gameplay."
---

# Narrative Design

Owns narrative state, choice architecture, quests, and delivery. **game-narrative-craft** owns sentences and passages; register skills own tone; **encounter-design** owns spatial execution.

## Start with player knowledge and action

State what the player can know, choose, and change. Separate authored protagonist behavior from decisions reserved for the player. Agency may be expressive, local, strategic, or interpretive; it does not require every option to create a different ending.

For a quest, define the situation, interested parties, available approaches, completion/failure conditions, world changes, and how those changes become perceptible. A checklist can be appropriate routine work; do not disguise one as a consequential dilemma.

## Select an architecture

| Structure | Useful when | Cost to expose |
|---|---|---|
| Branching tree | Paths should remain different | Content and testing grow with divergence |
| Diamond / foldback | Local choices reconverge | Consequences need acknowledgment beyond the shared destination |
| Hub | Player orders several threads | Re-entry and dependency management |
| Quality-based storylets | State selects available content | Eligibility, repetition, starvation and contradictory combinations |
| Salience selection | The most applicable response should fire | Priority rules and tie handling |

Track only state that supports a consequence, eligibility rule, or useful acknowledgment. Record ownership, persistence and reset behavior. Budget unique scenes and reachable combinations before writing branches.

## Deliver through the game

Let space, objects, behavior and dialogue carry different parts of the story. **show-dont-tell** chooses which. An environmental clue must be encounterable and interpretable; existence in a level does not establish that it was communicated. Put essential reorientation in logs or reminders rather than repeatedly recapping inside prose.

Write failure as a possible continuation where the game supports it. Reconnection, abandoned quests, skipped scenes and out-of-order discovery need explicit behavior.

## Verify

Exercise reachable paths, contradictory flags, re-entry and repeated visits. Trace every consequential choice to state and visible acknowledgment. Automated reachability finds impossible transitions, not whether a choice feels consequential. Ask players what changed and what they believe happened.

## Practitioner grounding

[Emily Short, Beyond Branching (2016)](https://emshort.blog/2016/04/12/beyond-branching-quality-based-and-salience-based-narrative-structures/) distinguishes quality-based, salience-based and waypoint structures. These alternatives prevent treating a branching tree as the default narrative model.
