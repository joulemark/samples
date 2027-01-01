<picture>
  <source media="(prefers-color-scheme: dark)" srcset="https://raw.githubusercontent.com/joulemark/.github/main/assets/logo/lockup-horizontal-on-dark.svg">
  <img src="https://raw.githubusercontent.com/joulemark/.github/main/assets/logo/lockup-horizontal-on-light.svg" alt="Joulemark" width="280">
</picture>

Task definitions, inputs, and expected output of the Joulemark benchmarks.

## Contains

- [Task schema](schemas/task.schema.json) and [its checks](schemas/README.md)
- [`n-body`](tasks/n-body/README.md)
- [`binary-trees`](tasks/binary-trees/README.md)
- [`json-transform`](tasks/json-transform/README.md), synthetic data only

## Does not contain

- Benchmark programs: `language-<name>` repositories
- Results: [`results`](https://github.com/joulemark/results)
- Real personal or customer data

## Usage

Requires Linux x86_64, `just` 1.60.0, and `curl`.

- `just install`: download the pinned tools into `.toolchains/`. Run it first.
- `just validate-task`: check all tasks against the schema, their referenced files, and the recorded checksums.
- `just validate-task n-body`: check one task.
- `just lint`: check the scripts with `shellcheck`.
- `just test`: run the tests of the task validation.
- `just ci`: run all of the above for all tasks, as CI does.

## Status

The three pilot tasks are defined in sizes S and L. Size M is missing.

## License

MIT, see [LICENSE](https://github.com/joulemark/samples/blob/main/LICENSE).

The Joulemark name and logo are all rights reserved, see [NOTICE](https://github.com/joulemark/.github/blob/main/NOTICE.md).
