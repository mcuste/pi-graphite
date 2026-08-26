#!/usr/bin/env bash
set -euo pipefail

project_root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)
sandbox="$project_root/docs/demo/.sandbox"

for command in git gt omp; do
  command -v "$command" >/dev/null || {
    printf 'Missing required command: %s\n' "$command" >&2
    exit 1
  }
done

# The demo runs real branch operations, so it never touches this repository.
rm -rf "$sandbox"
mkdir -p "$sandbox"
cd "$sandbox"

git init --quiet --initial-branch=main
git config user.name "Pi Graphite Demo"
git config user.email "pi-graphite@example.invalid"
git config commit.gpgsign false

printf 'demo\n' >README.md
git add README.md
git commit --quiet -m "Add README"
gt init --trunk main --no-interactive >/dev/null

printf 'export function parseConfig() {}\n' >config.ts
git add config.ts
gt create feature/config-parser -m "Add config parser" >/dev/null

printf 'export function loadConfig() {}\n' >>config.ts
git add config.ts
gt create feature/config-loader -m "Add config loader" >/dev/null

# The demo asks for a branch, not for an edit, so the change is staged up front.
printf 'export function cacheConfig() {}\n' >>config.ts
git add config.ts

clear
omp \
  --extension "$project_root/src/index.ts" \
  --auto-approve \
  --no-session
