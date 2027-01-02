# spectral-norm

Origin: Computer Language Benchmarks Game, `spectral-norm`.

## Input and output

The dimension `n` is the only command line argument. The program prints the approximated spectral norm with nine decimals on one line, ending with a line feed.

## Matrix

`A` is the upper left `n x n` part of an infinite matrix. With row `i` and column `j` counted from 0:

`A(i, j) = 1 / ((i + j) * (i + j + 1) / 2 + i + 1)`

The division by 2 is exact, as one of the two factors is even. The denominator is an integer that fits into 32 bits for `n <= 5500`; the reciprocal uses IEEE 754 double precision, as does all other floating point arithmetic.

Elements are computed each time they are used. The matrix must not be stored or cached.

## Algorithm

1. Set every element of the vector `u` to 1.
2. Repeat 10 times: `v = At (A u)`, then `u = At (A v)`, where `At` is the transpose of `A`. Each of the four products is a separate matrix-vector multiplication with an intermediate vector of `n` elements; `At A` is never formed.
3. Print `sqrt(sum(u[i] * v[i]) / sum(v[i] * v[i]))`, both sums over all `i`.

The iteration converges early. Programs must still run all 10 repetitions.

## Expected output

Computed with an independent C implementation (GCC, `-O2 -ffp-contract=off`). `S/` matches the output published by the Benchmarks Game for `n = 100`.
