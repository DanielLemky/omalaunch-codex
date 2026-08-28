#!/bin/bash
set -euo pipefail
root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
jq -e '.schemaVersion == 1 and .id == "daniellemky.omalaunch-codex" and .omalaunch.extensions == ["omalaunch.json"]' "$root/manifest.json" >/dev/null
jq -e '.schemaVersion == 1 and .mode == "prefix" and .prefixes == ["codex"] and .requires == ["codex"] and (.command | type == "array")' "$root/omalaunch.json" >/dev/null
echo "ok - Codex extension is valid"
