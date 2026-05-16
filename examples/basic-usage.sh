#!/usr/bin/env bash
set -Eeuo pipefail
cd "$(dirname "$0")/.."
./bin/secuaudit --help >/dev/null
./bin/secuaudit --version
./bin/secuaudit --dry-run
