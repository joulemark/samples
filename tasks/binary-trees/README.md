# binary-trees

Origin: Computer Language Benchmarks Game, `binary-trees`.

## Input and output

The maximum depth `n`, from 0 to 26, is the only command line argument. The depth parameters are read from standard input. The output format is shown in `S/expected.txt`; fields are separated by a tab and a space, and lines end with a line feed.

## Input format

ASCII text with exactly three lines; every line ends with a line feed.

| Line | Content |
|---|---|
| 1 | Minimum depth `min` |
| 2 | Depth step `step` |
| 3 | Stretch depth offset `offset` |

A number is `[1-9][0-9]?`, so every value is from 1 to 99. `max` is `n`, or `min + step` if that is larger, and `max + offset` is at most 27. This bounds the recursion and the memory use. A program rejects any other input with a non-zero exit code.

The values are part of the input so that no program embeds a value that determines the workload.

## Files

Both sizes use the same values and differ only in `n`.

| Size | `min`, `step`, `offset` | SHA-256 of the input |
|---|---|---|
| S | 4, 2, 1 | `f69230f958bfc1d5a9cede70a9f39fc29ce04084d6f406618d26a2217ec94c92` |
| L | 4, 2, 1 | `f69230f958bfc1d5a9cede70a9f39fc29ce04084d6f406618d26a2217ec94c92` |

## Algorithm

A tree of depth `d` is a perfect binary tree with `2^(d+1) - 1` nodes. The check of a tree is its node count, obtained by walking the tree.

1. Build a tree of depth `max + offset`, print its check, and release it.
2. Build a long lived tree of depth `max` and keep it.
3. For every depth `d` from `min` to `max` in steps of `step`: build, check, and release `2^(max - d + min)` trees of depth `d`, one after another, and print the sum of the checks.
4. Print the check of the long lived tree.

Every node is allocated individually with the language's usual allocation. Custom memory pools are not permitted in `standard` programs. Releasing is left to the garbage collector where the language has one.

## Deviation from the original

The Benchmarks Game program contains the minimum depth, the depth step, and the stretch depth offset in its source code. Here they are read from standard input, so a compiler cannot evaluate them at build time. Results are therefore comparable only to a limited extent with published studies that use the original. The algorithm, the values, and the output are unchanged.

## Expected output

Computed with an independent C implementation (GCC, `-O2`).
