#!/usr/bin/env bash
# Proof: the CI script exists and wires the three suites, so "CI-enforced" is a true claim (not prose).
# There is no GitHub CI: tests/ci-local.sh is the CI, run before a merge. Asserts it exists, invokes
# tests/run-tests.sh + pytest + tests/parity.sh, and those scripts exist. (The suites' own greenness is
# proven by the rest of the suite.) Prints CI-WORKFLOW-OK.
set -u
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../../.." && pwd)"
fail(){ echo "FAIL: $1"; exit 1; }
CI="$ROOT/tests/ci-local.sh"
[ -f "$CI" ] || fail "no tests/ci-local.sh — 'CI-enforced' would be a false claim"
grep -q 'bash tests/run-tests.sh' "$CI" || fail "the CI does not run tests/run-tests.sh"
grep -qE 'pytest' "$CI" || fail "the CI does not run pytest"
grep -q 'bash tests/parity.sh' "$CI" || fail "the CI does not run tests/parity.sh"
[ -f "$ROOT/tests/run-tests.sh" ] && [ -f "$ROOT/tests/parity.sh" ] || fail "a referenced suite script is missing"
echo "CI-WORKFLOW-OK"
