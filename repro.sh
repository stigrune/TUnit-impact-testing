#!/usr/bin/env bash
# Compares the tests that TUnit Impact selects for the edit on the current branch with expected.txt.
set -euo pipefail
cd "$(dirname "$0")"
base=origin/main
case="$(git diff --name-only "$base...HEAD" | cut -d/ -f1 | sort -u)"
[ -d "$case" ] || { echo "Switch to the branch of a case first, such as: git switch edit/comment-only-edit"; exit 1; }

projects=("$case"/*.Tests/*.csproj)
dotnet tool restore
for project in "${projects[@]}"; do dotnet build "$project" -v q -clp:ErrorsOnly -nologo; done
dotnet tunit-impact index --no-build --project "${projects[@]}"
explained="$(dotnet tunit-impact explain --base "$base" --semantic --reachable --project "${projects[@]}")"
# "  Shop.Tests.CartTests.1.1.Adds.1.1.0 <- reason" becomes "Shop.Tests.CartTests.Adds".
selected="$(sed -nE 's/^  (.+)\.1\.1\.([^.]+)\.1\.1\.0 <- .*/\1.\2/p' <<< "$explained" | sort)"
expected="$(cat "$case/expected.txt")"

report() {
  printf '\n== Expected tests\n%s\n' "${expected:-none}"
  printf '\n== Selected tests\n%s\n' "${selected:-none}"
  printf '\n== Reasons\n%s\n' "$explained"
}
report
[ -z "${GITHUB_STEP_SUMMARY:-}" ] || { echo '```'; report; echo '```'; } >> "$GITHUB_STEP_SUMMARY"
[ "$selected" = "$expected" ] || { printf '\nImpact selects more or other tests than expected.\n'; exit 1; }
