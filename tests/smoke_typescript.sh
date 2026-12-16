#!/usr/bin/env bash
# Isolated registry-backed regression test; requires Node 26, npm and just.
set -euo pipefail
root=$(cd "$(dirname "$0")/.." && pwd)
[[ $(node -p 'process.versions.node.split(".")[0]') == 26 ]] || {
  echo 'Run with Node 26 on PATH' >&2; exit 1;
}
command -v just >/dev/null
scratch=$(mktemp -d "${TMPDIR:-/tmp}/dm-typescript.XXXXXX")
trap 'rm -rf "$scratch"' EXIT
ref="$root/plugins/language-pro/skills/typescript-pro/references"
cp "$ref/eslint.config.js" "$ref/vitest.config.js" "$ref/tsconfig.build.json" "$scratch/"
cp "$ref/tsconfig.strict.json" "$scratch/tsconfig.json"
cp "$root/plugins/language-pro/skills/just-pro/references/package-ts.just" "$scratch/justfile"
cd "$scratch"
mkdir src
npm init -y >/dev/null
npm pkg set type=module
npm install -D --save-exact eslint@10.17.0 @eslint/js@10.0.1 typescript@6.0.3 \
  typescript-eslint@8.76.0 eslint-plugin-sonarjs@4.2.3 \
  @eslint-community/eslint-plugin-eslint-comments@4.8.1 \
  vitest@5.1.2 @vitest/coverage-v8@5.1.2
cat > src/index.ts <<'SOURCE'
export function double(value: number): number {
  return value * 2;
}
SOURCE
cat > src/index.test.ts <<'SOURCE'
import { expect, test } from 'vitest';
import { double } from './index.js';
test('doubles input', () => {
  expect(double(3)).toBe(6);
});
SOURCE
just setup
just check
just build
[[ -f dist/index.js && ! -e dist/index.test.js ]]
cat > src/bad.ts <<'SOURCE'
/* eslint-disable @typescript-eslint/no-explicit-any -- must be rejected */
export const unsafe: any = 1;
SOURCE
if just lint > lint.log 2>&1; then
  echo 'ERROR: lint suppression unexpectedly passed' >&2; exit 1
fi
grep -q 'no-restricted-disable' lint.log
rm -f src/bad.ts
cat > src/untested.ts <<'SOURCE'
export function untested(value: number): number {
  if (value > 0) return 1;
  if (value < -1) return -1;
  return 0;
}
SOURCE
if just coverage-check > coverage.log 2>&1; then
  echo 'ERROR: unimported source escaped coverage' >&2; exit 1
fi
grep -q 'does not meet global threshold (70%)' coverage.log
rm -f src/untested.ts
just clean-build
just check
just build
echo 'TypeScript smoke passed: clean gates/build; suppression and coverage failures enforced.'
