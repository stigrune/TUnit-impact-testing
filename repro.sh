#!/usr/bin/env bash
# Prints the tests that TUnit Impact selects for the edit on the current branch.
set -euo pipefail
cd "$(dirname "$0")"
base=origin/main
case="$(git diff --name-only "$base...HEAD" | cut -d/ -f1 | sort -u)"
[ -d "$case" ] || { echo "Switch to the branch of a case first, such as: git switch edit/comment-only-edit"; exit 1; }

projects=("$case"/*.Tests/*.csproj)
dotnet tool restore
for project in "${projects[@]}"; do dotnet build "$project" -v q -clp:ErrorsOnly -nologo; done
dotnet tunit-impact index --no-build --project "${projects[@]}"
echo
echo "== Selected tests"
dotnet tunit-impact explain --base "$base" --semantic --reachable --project "${projects[@]}"
