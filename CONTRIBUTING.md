# Contributing to samples

This repository takes changes to the task definitions, inputs, and expected output of the Joulemark benchmarks.

All contributions follow the rules below, so that every Joulemark repository works the same way.

## Expectations

- Write code, comments, documentation, commit messages, issues, and pull requests in US English.
- Open or pick an issue before you start, and say that you work on it.
- Keep pull requests small and about one thing. Do not reformat unrelated code.
- Update the documentation when behavior or a public interface changes.
- Do not change repository settings, workflows, or shared configuration files unless the issue asks for it.
- Contributions are licensed under the license of this repository.

## Task inputs

Every value that determines the workload is an input: a command line argument in `task.yaml` or an input file. Implementations never embed it. This covers sizes, physical constants and start values, iteration counts, depth parameters, result limits, and filters. Fixed formulas and rules of an algorithm are part of its specification. The task README states the format and the bounds of every input.

## Repository layout

| Path | Content |
|---|---|
| `tasks/<task>/` | Definition, description, inputs, and expected output of one task |
| `schemas/` | Task schema and its checks |
| `.github/workflows/` | GitHub Actions workflows |

## Development workflow

1. Fork the repository, or create a branch if you have write access.
2. Branch from `main`. Keep the branch short-lived.
3. Make your change.
4. Open a pull request. There are no local checks yet. CI checks the pull request title and commit subjects.

Pin every version you add: toolchains, packages, actions, and container base images (by digest).

## Commit messages

Commit messages and pull request titles follow [Conventional Commits 1.0.0](https://www.conventionalcommits.org/en/v1.0.0/):

```text
<type>[optional scope]: <description>
```

| Type | Use for |
|---|---|
| `feat` | New behavior |
| `fix` | Bug fix |
| `perf` | Faster or leaner, with measurements |
| `refactor` | Restructuring without a change in behavior |
| `test` | Tests only |
| `docs` | Documentation only |
| `style` | Formatting only |
| `build` | Build system and dependencies |
| `ci` | Workflows and CI configuration |
| `chore` | Maintenance that fits no other type |
| `revert` | Reverts an earlier commit |

Mark a breaking change with `!` after the type or scope, or with a `BREAKING CHANGE:` footer.

## Pull requests

The description contains:

- What changes and why
- The issue: `Closes #<number>`, or `Refs #<number>` if the issue stays open
- The checks you ran and their results
- Tests for new behavior
- For performance changes: runtime and memory before and after, the environment, and the command to reproduce

## Review and merge

- `main` accepts changes through pull requests only.
- A pull request needs 1 approval from the code owners, `@joulemark/owners-samples`.
- New commits dismiss an earlier approval.
- All review threads are resolved before the merge.
- Pull requests are squash merged. The pull request title becomes the commit title.

## Data and security

- Never commit secrets, personal data, or customer data. Test data is synthetic.
- Code from a pull request does not run on the measurement machine.
- Do not report vulnerabilities in a public issue. Use "Report a vulnerability" under the "Security" tab of the repository.
