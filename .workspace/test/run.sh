#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/../.."
lua .workspace/test/logging.lua
lua .workspace/test/catches.lua "${1:-client/fishing.lua}"
lua .workspace/test/breakdown.lua
