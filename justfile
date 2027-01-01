# just recipe contract 0.2.0 (joulemark/pipelines docs/just-contract.md).
set positional-arguments

# Install the pinned tools into .toolchains/
install:
    bash scripts/bootstrap.sh

# Check the scripts with shellcheck
lint:
    .toolchains/shellcheck/shellcheck -x scripts/*.sh tests/*.sh

# Test the task validation
test:
    bash tests/test_validate_task.sh

# Validate all task definitions, referenced files, and recorded checksums, or only one task
validate-task task="":
    bash scripts/validate-task.sh "$1"

# Run everything that CI runs for a pull request
ci: install lint test validate-task
