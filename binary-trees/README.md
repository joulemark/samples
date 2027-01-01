# binary-trees

Origin: Computer Language Benchmarks Game, `binary-trees`.

## Input and output

The maximum depth `n` is the only command line argument. The output format is shown in `S/expected.txt`; fields are separated by a tab and a space, and lines end with a line feed.

## Algorithm

`min = 4`, `max = n`, or `min + 2` if that is larger. A tree of depth `d` is a perfect binary tree with `2^(d+1) - 1` nodes. The check of a tree is its node count, obtained by walking the tree.

1. Build a tree of depth `max + 1`, print its check, and release it.
2. Build a long lived tree of depth `max` and keep it.
3. For every depth `d` from `min` to `max` in steps of 2: build, check, and release `2^(max - d + min)` trees of depth `d`, one after another, and print the sum of the checks.
4. Print the check of the long lived tree.

Every node is allocated individually with the language's usual allocation. Custom memory pools are not permitted in `standard` programs. Releasing is left to the garbage collector where the language has one.

## Expected output

Computed with an independent C implementation (GCC, `-O2`).
