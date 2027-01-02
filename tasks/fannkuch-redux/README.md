# fannkuch-redux

Origin: Computer Language Benchmarks Game, `fannkuch-redux`.

## Input and output

The number of elements `n` is the only command line argument. The program prints two lines, each ending with a line feed: the checksum, then `Pfannkuchen(n) = m`, where `m` is the largest number of flips of any permutation. `S/expected.txt` shows the format.

## Flips

Take a copy of the permutation. While its first element `k` is not 0, reverse the order of its first `k + 1` elements. The number of reversals is the flip count of the permutation.

## Permutation order

The checksum depends on the order of the permutations, which is not the lexicographic order. Every permutation has an index, counted from 0.

The permutation with index 0 is `0, 1, ..., n - 1`. Keep an array `count` of `n` zeros. To get the next permutation, start with `i = 1`:

1. Rotate the first `i + 1` elements of the current permutation one position to the left, so that the first element moves to position `i`.
2. Add 1 to `count[i]`.
3. If `count[i] <= i`, the current permutation is the next one. Otherwise set `count[i]` to 0, add 1 to `i`, and continue with step 1. If `i` reaches `n`, all permutations have been visited.

For `n = 3` the order is `012`, `102`, `120`, `210`, `201`, `021`.

## Checksum

Add the flip count of every permutation with an even index and subtract the flip count of every permutation with an odd index.

## Algorithm

Visit all `n!` permutations and count the flips of each by actually reversing the elements. Flip counts must not be cached or derived from other permutations. A program may compute a permutation directly from its index, for example to split the work, as long as every index gets the same permutation as above.

All values fit into 32-bit signed integers for `n <= 12`.

## Expected output

Computed with an independent C implementation (GCC, `-O2`). `S/` matches the output published by the Benchmarks Game for `n = 7`.
