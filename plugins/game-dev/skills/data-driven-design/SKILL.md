---
name: data-driven-design
description: "Instrument game telemetry, diagnose funnels and cohort shifts, or evaluate an A/B test for balance, retention or UX."
---

# Game telemetry

Start with a decision and a result that would reverse it. If both outcomes call for the same work, skip the event. For a practitioner example see [Mega Crit on Slay the Spire](https://www.gdcvault.com/play/1025731/-Slay-the-Spire-Metrics).

## Trace an opportunity

For “nobody picks this upgrade”, record eligible → offered → inspected → selected → applied → outcome. Compare selections per offer, not per run. Separate unavailable, declined, failed application and missing observations. Include losses and quits. Winners see more offers.

Use a versioned schema with event ID, build, scoped run ID, tick, opportunity ID and relevant context (difficulty, choices, resource balance). Minimize collection, avoid free text and personal identifiers, respect consent and retention settings. Validate a known run against raw events including retry, duplicate delivery, offline flush and out-of-order arrival. Check sample loss by platform before interpreting a drop.

## Read the result

- Specify unit, denominator and observation window. Compare equally mature install cohorts for return rates. Distinguish active time from menus and idle time. Show distributions and counts alongside rates.
- Break down by prior skill, version, platform and mode. A changing mix can reverse an aggregate trend (Simpson’s paradox). Conditioning on a later achievement can select away failures. Richer players playing longer does not establish which caused which.
- For economies reconcile opening stock + inflows − outflows against closing stock. Trace discrepancies before adjusting rewards. Check concentration and affordability for new and veteran players separately.
- For causal claims randomize at an independent unit (possibly a whole lobby), persist assignment, check exposure and allocation, predefine primary effect, guardrails, meaningful effect size, power and stopping rule. Analyze at the assignment unit with uncertainty. Avoid repeated peeking and selecting winners across many slices.
- When traffic is too sparse, use replays and targeted **playtest-design** sessions. Report what remains uncertain. Recheck the original player goal after optimizing a proxy (Goodhart’s law). Longer sessions can mean players are stuck.
