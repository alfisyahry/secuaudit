#!/usr/bin/env bash
set -Eeuo pipefail
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
CMD="$PROJECT_DIR/bin/secuaudit"
fail_test() { echo "Expected failure: $*" >&2; exit 1; }
"$CMD" --output "" --dry-run >/dev/null 2>&1 && fail_test "empty output accepted"
"$CMD" --source / --dry-run >/dev/null 2>&1 && fail_test "root source accepted"
if grep -RIE '(AKIA[0-9A-Z]{16}|-----BEGIN (RSA|OPENSSH|EC|DSA) PRIVATE KEY-----|xox[baprs]-|ghp_[A-Za-z0-9]{20,}|AIza[0-9A-Za-z_-]{35})' "$PROJECT_DIR"; then
  fail_test "hardcoded secret-like value found"
fi
echo "safety-test PASS: secuaudit"
