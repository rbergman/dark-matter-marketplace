"""Run with python3 -B tests/test_game_skills.py from a checkout."""
import json
import re
import sys
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SKILLS = ROOT / "plugins/game-dev/skills"
sys.path.insert(0, str(SKILLS / "game-ai/scripts"))
from archive import search


class GameSkills(unittest.TestCase):
    def test_discovery(self):
        routing = (SKILLS / "game-design/references/routing-map.md").read_text()
        catalog = (ROOT / "README.md").read_text()
        entries = set()
        for skill in SKILLS.glob("*/SKILL.md"):
            name = skill.parent.name
            entries.add(name)
            self.assertIn(f"name: {name}\n", skill.read_text().split("---", 2)[1])
            self.assertIn(f"**{name}**", routing)
        self.assertEqual(entries, set(re.findall(r"`dm-game:([a-z-]+)`", catalog)))
        for ref in SKILLS.glob("*/references/*"):
            if ref.is_file():
                self.assertIn(ref.name, (ref.parent.parent / "SKILL.md").read_text(), ref)
        for doc in SKILLS.rglob("*.md"):
            for link in re.findall(r"\]\(([^)# ]+\.md)(?:#[^)]*)?\)", doc.read_text()):
                if "://" not in link:
                    path = (doc.parent / link).resolve()
                    self.assertTrue(SKILLS in path.parents and path.is_file(), (doc, link))

    def test_manifest(self):
        for item in json.loads((ROOT / ".claude-plugin/marketplace.json").read_text())["plugins"]:
            plugin = json.loads((ROOT / item["source"] / ".claude-plugin/plugin.json").read_text())
            self.assertEqual(item["name"], plugin["name"])
            self.assertEqual(item["description"], plugin["description"])

    def test_archive_against_exhaustive_oracle(self):
        # Negative qualities, collisions, ties, invalid starts, distinct behaviors.
        values = [None, 2, 4, 3, 1, 5, 1]
        stream = iter(values)
        def evaluate(x):
            return None if x is None else ((x % 2,), -x)
        archive, rejected = search(lambda rng: next(stream), None, evaluate,
                                   seed=8, initial=len(values), attempts=len(values))
        self.assertEqual(archive, {(0,): (-2, 2), (1,): (-1, 1)})
        self.assertEqual(rejected, 1)

    def test_route_search_against_enumeration(self):
        # A courier can wait up to its threshold before taking a longer detour.
        # Bin by actual detours, penalize elapsed time, then change conditions.
        def trial(limit, closures):
            elapsed = detours = 0
            for delay in closures:
                waited = 0
                while waited < min(limit, delay):
                    waited += 1
                reroute = waited < delay
                detours += int(reroute)
                elapsed += waited + (4 if reroute else 1)
            return (detours,), -elapsed

        def evaluate(limit):
            return trial(limit, [0, 2, 4])

        oracle = {}
        for limit in range(6):
            cell, score = evaluate(limit)
            oracle[cell] = max(score, oracle.get(cell, -float("inf")))
        archive, invalid = search(lambda rng: 0,
                                  lambda parent, rng: (parent + rng.choice([1, 2])) % 6,
                                  evaluate, seed=17, initial=1, attempts=100)
        self.assertEqual(invalid, 0)
        self.assertEqual({k: v[0] for k, v in archive.items()}, oracle)
        # Re-bin the zero-detour incumbent on unseen closures.
        self.assertEqual(trial(archive[(0,)][1], [1, 6])[0], (1,))

    def test_replay_and_mutation(self):
        def run():
            return search(lambda rng: 0, lambda x, rng: x + rng.choice([1, 2]),
                          lambda x: ((0,), x), seed=4, initial=1, attempts=8)
        self.assertEqual(run(), run())
        self.assertGreaterEqual(run()[0][(0,)][0], 7)
        with self.assertRaises(ValueError):
            search(lambda rng: 0, None, lambda x: ((0,), float("nan")),
                   seed=0, initial=1, attempts=1)


if __name__ == "__main__":
    unittest.main()
