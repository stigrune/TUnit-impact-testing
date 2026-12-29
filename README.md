# TUnit Impact examples

Small examples of edits for which [TUnit Impact](https://github.com/thomhurst/TUnit/blob/main/docs/docs/execution/impact.md) selects more tests than necessary.
They use TUnit 1.96.0 and TUnit.Impact.Cli 1.96.0-beta on .NET 10.

Each folder on `main` is one case, and its `expected.txt` lists the tests that the edit can affect. The branch `edit/<folder>` has the edit, and nothing else.

GitHub Actions runs Impact on the pull request of each branch. The check fails when Impact selects other tests than expected, so a failed check shows the problem. A comment on the pull request shows the tests in a table.

| Branch | Edit | Expected | Actual |
| --- | --- | --- | --- |
| [`edit/ef-configurations`](https://github.com/stigrune/TUnit-impact-testing/compare/main...edit/ef-configurations) | A column length in `Billing` | The model test of `Billing` | Also the model test of `Catalog`, which does not use `Billing` |
| [`edit/comment-only-edit`](https://github.com/stigrune/TUnit-impact-testing/compare/main...edit/comment-only-edit) | A comment | No tests | Every test of `Pricing.Tests`, which has a hook. No test of `Pricing.NoHook.Tests` |
| [`edit/unawaited-call`](https://github.com/stigrune/TUnit-impact-testing/compare/main...edit/unawaited-call) | The body of `Job.Double` | `Doubles` in both test projects | Every test of `Jobs.Tests`, because Impact reports an error that the build does not report |
| [`edit/new-class-using`](https://github.com/stigrune/TUnit-impact-testing/compare/main...edit/new-class-using) | A new class, and the `using` for its interface | No tests | Every test |

The branch [`edit/new-class-full-name`](https://github.com/stigrune/TUnit-impact-testing/compare/main...edit/new-class-full-name) adds the same class as `edit/new-class-using`, but writes the full name of the interface. Impact then selects no tests, and the check passes.

## Run a case

You need a .NET 10 SDK or later, and Bash (Git Bash on Windows).

```bash
git clone https://github.com/stigrune/TUnit-impact-testing.git
cd TUnit-impact-testing
git switch edit/ef-configurations
./repro.sh
```

The script prints the expected tests, the selected tests and the reasons. It exits with code 1 when the selected tests differ from the expected tests.
