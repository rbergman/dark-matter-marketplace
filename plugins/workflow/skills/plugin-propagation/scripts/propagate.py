"""Reconcile the four Dark Matter plugins on one Mac. Python 3.9+."""
import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import subprocess
import sys

MARKET = "dark-matter-marketplace"
NAMES = {"dm-game", "dm-lang", "dm-pixi", "dm-work"}
HOME = Path.home()
CODEX = Path(os.environ.get("CODEX_HOME", HOME / ".codex"))
CLAUDE = Path(os.environ.get("CLAUDE_CONFIG_DIR", HOME / ".claude"))
REPO = "github.com/rbergman/" + MARKET


def run(*cmd):
    # CLI output can contain private configuration. Never echo it on failure.
    result = subprocess.run(cmd, cwd=HOME, capture_output=True, text=True,
                            stdin=subprocess.DEVNULL, timeout=180)
    if result.returncode:
        raise ValueError(f"{cmd[0]} {cmd[1]} failed (exit {result.returncode})")
    return result.stdout


def inventory(client):
    if client == "codex":
        rows = json.loads(run("codex", "plugin", "list", "--marketplace", MARKET, "--json"))["installed"]
        return {r["pluginId"]: r for r in rows if r["installed"]}
    rows = json.loads(run("claude", "plugin", "list", "--json"))
    return {r["id"]: r for r in rows if r["scope"] == "user"}


def digest(root, claude_cache=False):
    if root.is_symlink() or not root.is_dir():
        raise ValueError("missing or linked plugin directory")
    h = hashlib.sha256()
    for path in sorted(root.rglob("*")):
        relative = path.relative_to(root)
        if path.is_symlink():
            raise ValueError("unexpected symlink")
        if claude_cache and relative.parts[0] == ".in_use" and (root / ".in_use").is_dir():
            continue  # Claude's live session markers
        if path.is_dir():
            continue
        if not path.is_file():
            raise ValueError("unexpected file type")
        h.update(relative.as_posix().encode() + b"\0")
        h.update(b"x" if path.stat().st_mode & 0o111 else b"-")
        h.update(hashlib.sha256(path.read_bytes()).digest())
    return h.hexdigest()


def snapshot(root, revision):
    def git(*args):
        return run("git", "-C", str(root), *args).strip()

    origin = git("remote", "get-url", "origin").removesuffix(".git")
    if origin not in ("https://" + REPO, "git@" + REPO.replace("/", ":", 1)):
        raise ValueError("unexpected marketplace origin")
    if git("rev-parse", "HEAD") != revision:
        raise ValueError("marketplace revision differs, refresh and recheck")
    catalog = ".claude-plugin/marketplace.json"
    if git("status", "--porcelain", "--ignored", "--untracked-files=all", "--", catalog, "plugins"):
        raise ValueError("modified marketplace payload")
    config = json.loads((root / catalog).read_text())
    if config["name"] != MARKET or sorted(p["name"] for p in config["plugins"]) != sorted(NAMES):
        raise ValueError("unexpected plugin catalog")
    expected = {}
    for entry in config["plugins"]:
        name = entry["name"]
        if not re.fullmatch(r"\./plugins/[a-z-]+", entry["source"]):
            raise ValueError("unexpected plugin source")
        folder = root / entry["source"]
        manifest = json.loads((folder / ".claude-plugin/plugin.json").read_text())
        if manifest["name"] != name or not re.fullmatch(r"\d+\.\d+\.\d+", manifest["version"]):
            raise ValueError("unexpected plugin manifest")
        expected[name] = manifest["version"], digest(folder)
    return expected


def marketplaces(revision):
    codex = json.loads(run("codex", "plugin", "marketplace", "list", "--json"))["marketplaces"]
    claude = json.loads(run("claude", "plugin", "marketplace", "list", "--json"))
    results = []
    for client, rows, field in (("codex", codex, "root"), ("claude", claude, "installLocation")):
        roots = [Path(r[field]) for r in rows if r["name"] == MARKET]
        if len(roots) != 1:
            raise ValueError(f"{client}: expected one registered Dark Matter marketplace")
        results.append(snapshot(roots[0], revision))
    if results[0] != results[1]:
        raise ValueError("marketplace files differ")
    return results[0]


def action(client, key, row, version, install_missing):
    if row is None:
        if not install_missing:
            return None
        return (("codex", "plugin", "add", key) if client == "codex" else
                ("claude", "plugin", "install", key, "--scope", "user"))
    if not row["enabled"] or row["version"] == version:
        return None
    return (("codex", "plugin", "add", key) if client == "codex" else
            ("claude", "plugin", "update", key, "--scope", "user"))


def verify(client, name, row, version, checksum):
    if row is None:
        return "missing"
    if not row["enabled"]:
        return "disabled"
    if row["version"] != version:
        return "stale"
    base = CODEX if client == "codex" else CLAUDE
    path = base / "plugins/cache" / MARKET / name / version
    if client == "claude" and Path(row["installPath"]) != path:
        return "unexpected install path"
    if digest(path, client == "claude") != checksum:
        return "payload mismatch"
    return "verified"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("revision", help="full approved Git commit")
    parser.add_argument("--apply", action="store_true", help="update stale enabled installs")
    parser.add_argument("--install-missing", action="store_true", help="also install missing plugins")
    args = parser.parse_args()
    if not re.fullmatch("[0-9a-f]{40}", args.revision) or (args.install_missing and not args.apply):
        parser.error("use a full SHA and pair --install-missing with --apply")
    expected = marketplaces(args.revision)
    print("revision", args.revision)
    failed = False
    for client in ("codex", "claude"):
        rows = inventory(client)
        if args.apply:
            for name, (version, _) in expected.items():
                key = name + "@" + MARKET
                cmd = action(client, key, rows.get(key), version, args.install_missing)
                if cmd:
                    print(client, name, cmd[2], flush=True)
                    run(*cmd)
            rows = inventory(client)
        for name, (version, checksum) in sorted(expected.items()):
            try:
                status = verify(client, name, rows.get(name + "@" + MARKET), version, checksum)
            except (ValueError, OSError):
                status = "unreadable or invalid payload"
            print(client, name, version, status, checksum if status == "verified" else "-")
            failed |= status != "verified"
    if args.apply and marketplaces(args.revision) != expected:
        raise ValueError("source changed during update")
    return int(failed)


if __name__ == "__main__":
    try:
        sys.exit(main())
    except (OSError, subprocess.TimeoutExpired, KeyError, TypeError, ValueError) as error:
        sys.exit(f"Propagation stopped: {error}" if type(error) is ValueError else
                 f"Propagation stopped: {type(error).__name__}. Check local CLI access and schema.")
