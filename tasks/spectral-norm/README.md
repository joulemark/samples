# spectral-norm

Origin: Computer Language Benchmarks Game, `spectral-norm`.

## Input and output

The dimension `n` is the only command line argument. The number of repetitions and the start value are read from standard input. The program prints the approximated spectral norm with nine decimals on one line, ending with a line feed.

## Input format

ASCII text with exactly two lines; every line ends with a line feed.

| Line | Content |
|---|---|
| 1 | Number of repetitions, `[1-9][0-9]{0,2}`, at most 100 |
| 2 | Start value of every element of `u` |

The start value is a number `[0-9]+(\.[0-9]+)?(e[+-]?[0-9]+)?`, read as an IEEE 754 double, greater than 0 and at most 1000000. A line has at most 32 characters. A program rejects any other input with a non-zero exit code.

The values are part of the input so that no program embeds a value that determines the workload.

## Files

Both sizes use the same values and differ only in `n`.

| Size | Repetitions, start value | SHA-256 of the input |
|---|---|---|
| S | 10, 1 | `13105421007a786f47c8d79bbb4c37453333cb928e3f62d0a6cb272a23d1c0d0` |
| L | 10, 1 | `13105421007a786f47c8d79bbb4c37453333cb928e3f62d0a6cb272a23d1c0d0` |

## Matrix

`A` is the upper left `n x n` part of an infinite matrix. With row `i` and column `j` counted from 0:

`A(i, j) = 1 / ((i + j) * (i + j + 1) / 2 + i + 1)`

The division by 2 is exact, as one of the two factors is even. The denominator is an integer that fits into 32 bits for `n <= 5500`; the reciprocal uses IEEE 754 double precision, as does all other floating point arithmetic.

Elements are computed each time they are used. The matrix must not be stored or cached.

## Algorithm

1. Set every element of the vector `u` to the start value.
2. For the given number of repetitions: `v = At (A u)`, then `u = At (A v)`, where `At` is the transpose of `A`. Each of the four products is a separate matrix-vector multiplication with an intermediate vector of `n` elements; `At A` is never formed.
3. Print `sqrt(sum(u[i] * v[i]) / sum(v[i] * v[i]))`, both sums over all `i`.

The iteration converges early. Programs must still run all repetitions.

## Deviation from the original

The Benchmarks Game program contains the number of repetitions and the start vector of ones in its source code. Here they are read from standard input, so a compiler cannot evaluate them at build time. Results are therefore comparable only to a limited extent with published studies that use the original. The algorithm, the values, and the output are unchanged.

## Expected output

Computed with an independent C implementation (GCC, `-O2 -ffp-contract=off`). `S/` matches the output published by the Benchmarks Game for `n = 100`.
