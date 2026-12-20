#!/usr/bin/env bash
# Checks run on each Renovate pull request by the Repair Renovate workflow, on macos-15 (Node from
# the caller). Same as .github/workflows/ci.yml: Swift build and tests, the Python contracts, the
# public site parser, the web export build. The dogfood job is left out (it runs this repository's
# own action).
set -euo pipefail
root=$PWD
swift build
swift test
python3 -m unittest discover -s Tests/continuity -v
python3 Scripts/sourcing-check.py
python3 Scripts/contract-golden.py
python3 -m unittest discover -s Tests/site -v
cd "$root/web"
npm ci
npm run build
