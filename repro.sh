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

printf '\n== Expected tests\n%s\n' "${expected:-none}"
printf '\n== Selected tests\n%s\n' "${selected:-none}"
printf '\n== Reasons\n%s\n' "$explained"

# The table for the summary page of a GitHub Actions run and the comment on the pull request.
summary() {
  [ "$selected" = "$expected" ] && echo "## ✅ Impact selects the expected tests" || echo "## ❌ Impact does not select the expected tests"
  echo
  if [ -z "$selected$expected" ]; then
    echo "The edit cannot affect any test, and Impact selects none."
  else
    echo "| Test | The edit can affect it | Impact selects it | Result |"
    echo "| --- | :---: | :---: | --- |"
    printf '%s\n' "$expected" "$selected" | sed '/^$/d' | sort -u | while read -r test; do
      affected=no; grep -qxF "$test" <<< "$expected" && affected=yes
      chosen=no; grep -qxF "$test" <<< "$selected" && chosen=yes
      case "$affected-$chosen" in
        yes-yes) result="✅ correct" ;;
        no-yes) result="❌ not necessary" ;;
        *) result="❌ missed" ;;
      esac
      echo "| \`$test\` | $affected | $chosen | $result |"
    done
  fi
  printf '\n<details><summary>Reasons that Impact gives</summary>\n\n```\n%s\n```\n\n</details>\n' "$explained"
}
[ -z "${GITHUB_STEP_SUMMARY:-}" ] || summary | tee -a "$GITHUB_STEP_SUMMARY" > "$RUNNER_TEMP/summary.md"
[ "$selected" = "$expected" ] || { printf '\nImpact does not select the expected tests.\n'; exit 1; }
