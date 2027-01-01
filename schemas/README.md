# Task definition

Version 0.1.0 of `task.schema.json`.

## Checks

Every size lists one or more checks. All of them must pass. A non-zero exit code fails the validation, unless an `equals` check on `exit-code` expects it.

| Type | Compares | Fields |
|---|---|---|
| `equals` | The exit code | `value` |
| `text` | Bytes of the source with a file, exactly | `expected` |
| `numbers` | Line by line and token by token; numbers within the absolute tolerance, other tokens exactly | `expected`, `tolerance` |
| `json` | Parsed values; key order and whitespace do not matter. Numbers are compared as decimals, exactly unless `tolerance` is set | `expected`, `tolerance`, `ignore` (JSON Pointers) |
| `sha256` | Checksum of the source, for large or binary output | `value` |

`source` is `stdout`, `exit-code` (only for `equals`), or `file:<name>` for a file the program writes into its working directory.

Checks are declarative. Tasks do not ship validation scripts. A new type needs a new schema version.
