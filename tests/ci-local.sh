#!/usr/bin/env bash
# tests/ci-local.sh — Heartbeat's CI. It runs on this machine before a merge; there is no GitHub CI.
#
# The three suites: the Node suite (tests/run-tests.sh), the Python suite (pytest, from
# $PYTHON, default python3, which needs `pip install -e py pytest`) and cross-runtime parity.
# Prints one line per step and exits non-zero if any failed.
set -u
cd "$(cd "$(dirname "$0")/.." && pwd)"
FAILED=0
step() { local name="$1"; shift; echo "── $name"; if "$@"; then echo "✓ $name"; else echo "✗ $name"; FAILED=1; fi; }
PY="${PYTHON:-python3}"
step "Node suite" bash tests/run-tests.sh
pyt() { (cd py && PYTHONPATH=src "$PY" -m pytest -q); }
step "Python suite (pytest)" pyt
step "cross-runtime parity" bash tests/parity.sh

exit $FAILED
