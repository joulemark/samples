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
- [`fannkuch-redux`](tasks/fannkuch-redux/README.md)
- [`spectral-norm`](tasks/spectral-norm/README.md)

## Does not contain

- Benchmark programs: `language-<name>` repositories
- Results: [`results`](https://github.com/joulemark/results)
- Real personal or customer data

## Status

The three pilot tasks and two further original tasks are defined in sizes S and L. Size M and the validation tool are missing.

## License

MIT, see [LICENSE](https://github.com/joulemark/samples/blob/main/LICENSE).

The Joulemark name and logo are all rights reserved, see [NOTICE](https://github.com/joulemark/.github/blob/main/NOTICE.md).
