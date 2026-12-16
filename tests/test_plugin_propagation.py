import json
import sys
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch

sys.path.insert(0, str(Path(__file__).resolve().parents[1] /
                       "plugins/workflow/skills/plugin-propagation/scripts"))
import propagate as p


class Propagation(unittest.TestCase):
    def test_catalog_scope(self):
        root = Path(__file__).resolve().parents[1]
        catalog = json.loads((root / ".claude-plugin/marketplace.json").read_text())
        self.assertEqual(sorted(p.NAMES), sorted(item["name"] for item in catalog["plugins"]))
        for folder, skill in (("game-dev", "pixi-engine"), ("language-pro", "cpp-pro")):
            self.assertTrue((root / "plugins" / folder / "skills" / skill / "SKILL.md").is_file())

    def test_scope(self):
        for client in ("codex", "claude"):
            self.assertIsNone(p.action(client, "id", None, "2", False))
            self.assertIsNone(p.action(client, "id", {"enabled": False}, "2", True))
            row = {"enabled": True, "version": "1"}
            self.assertIsNone(p.action(client, "id", row, "1", True))
            self.assertEqual(p.action(client, "id", row, "2", False)[2],
                             "update" if client == "claude" else "add")
            self.assertEqual(p.action(client, "id", None, "2", True)[2],
                             "install" if client == "claude" else "add")

    def test_payload(self):
        with tempfile.TemporaryDirectory() as folder, patch.object(p, "CLAUDE", Path(folder)):
            root = Path(folder) / "plugins/cache" / p.MARKET / "dm-work/1"
            root.mkdir(parents=True)
            hook = root / "hook"
            hook.write_text("ok")
            expected = p.digest(root)
            row = {"enabled": True, "version": "1", "installPath": str(root)}

            def status():
                return p.verify("claude", "dm-work", row, "1", expected)

            (root / ".in_use").mkdir()
            (root / ".in_use/session").touch()
            self.assertEqual(status(), "verified")
            hook.chmod(0o755)
            self.assertEqual(status(), "payload mismatch")
            hook.chmod(0o644)
            hook.write_text("edited")
            self.assertEqual(status(), "payload mismatch")
            hook.unlink()
            self.assertEqual(status(), "payload mismatch")
            hook.symlink_to(root)
            with self.assertRaises(ValueError):
                status()

    def test_preflight_refuses_drift_before_install(self):
        with patch.object(p, "run", side_effect=["https://" + p.REPO, "b" * 40]) as run:
            with self.assertRaisesRegex(ValueError, "revision"):
                p.snapshot(Path.cwd(), "a" * 40)
            self.assertTrue(all(c.args[0] == "git" for c in run.call_args_list))
        with patch.object(p, "run", return_value="https://example.org/other"):
            with self.assertRaisesRegex(ValueError, "origin"):
                p.snapshot(Path.cwd(), "a" * 40)


if __name__ == "__main__":
    unittest.main()
