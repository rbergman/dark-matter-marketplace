#!/usr/bin/env bash
# Requires mise, uv, just, rg and network; installs only inside a disposable directory.
set -euo pipefail
repo=$(cd "$(dirname "$0")/.." && pwd)
scratch=$(mktemp -d "${TMPDIR:-/tmp}/dm-python-smoke.XXXXXX")
trap 'rm -rf "$scratch"' EXIT
export MISE_DATA_DIR="$scratch/mise" MISE_CACHE_DIR="$scratch/mise-cache"
export UV_CACHE_DIR="$scratch/uv-cache" UV_PYTHON_INSTALL_DIR="$scratch/uv-python"
version=${PYTHON_SMOKE_VERSION:-3.15.3}
mise install "python@$version"
python="$MISE_DATA_DIR/installs/python/$version/bin/python3"
mkdir -p "$scratch/fixture/src/projectname" "$scratch/fixture/tests"
cp "$repo/plugins/language-pro/skills/python-pro/references/pyproject-template.toml" "$scratch/fixture/pyproject.toml"
cp "$repo/plugins/language-pro/skills/python-pro/references/pyrightconfig.json" "$scratch/fixture/pyrightconfig.json"
cp "$repo/plugins/language-pro/skills/just-pro/references/package-python.just" "$scratch/fixture/justfile"
cd "$scratch/fixture"
printf '"""Smoke fixture."""\n\n\ndef double(value: int) -> int:\n    """Double a value."""\n    return value * 2\n' > src/projectname/__init__.py
printf 'from projectname import double\n\n\ndef test_double() -> None:\n    assert double(2) == 4\n' > tests/test_core.py
uv python pin "$python"
uv lock --python "$python"
just setup
just check
just doctor
expect_failure() {
    local expected=$1
    shift
    if "$@" > "$scratch/failure.log" 2>&1; then
        echo "Expected failure: $*" >&2
        exit 1
    fi
    if ! rg -F "$expected" "$scratch/failure.log"; then
        cat "$scratch/failure.log" >&2
        exit 1
    fi
}
printf 'def unsafe(value: str) -> object:\n    return eval(value)\n' > src/projectname/bad.py
expect_failure S307 just lint
printf 'import time\n\nasync def block() -> None:\n    time.sleep(1)\n' > src/projectname/bad.py
expect_failure ASYNC251 just lint
printf 'def oversized(a: int, b: int, c: int, d: int, e: int) -> int:\n    return a + b + c + d + e\n' > src/projectname/bad.py
expect_failure PLR0913 just lint
printf 'def wrong() -> int:\n    return "bad"\n' > src/projectname/bad.py
expect_failure reportReturnType just typecheck
printf 'def uncovered(value: int) -> int:\n    if value > 0:\n        return value + 1\n    return value - 1\n' > src/projectname/bad.py
expect_failure 'FAIL Required test coverage' just coverage-check
rm -f src/projectname/bad.py
just check
echo "Python starter smoke passed on $version; scratch removed on exit."
