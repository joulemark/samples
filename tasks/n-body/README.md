# n-body

Origin: Computer Language Benchmarks Game, `n-body`.

## Input and output

The number of steps is the only command line argument. The start values and constants are read from standard input. The program prints the total energy before the first and after the last step, each on its own line with nine decimals.

## Input format

ASCII text; every line ends with a line feed.

| Line | Content |
|---|---|
| 1 | Time step `dt` |
| 2 | `pi` |
| 3 | Days per year |
| 4 to end | One body per line, the Sun first: `x y z vx vy vz mass`, separated by single spaces |

A number is `-?[0-9]+(\.[0-9]+)?(e[+-]?[0-9]+)?` and is read as an IEEE 754 double; it must be finite. `dt`, `pi`, days per year, and every mass are greater than 0. There are at least 2 and at most 100 bodies, and a line has at most 256 characters. A program rejects any other input with a non-zero exit code.

The values are part of the input so that no program embeds a value that determines the workload. The number of bodies follows from the input.

## Files

Both sizes use the same bodies and differ only in the number of steps.

| Size | Bodies | SHA-256 of the input |
|---|---|---|
| S | 5 | `6d37098aab8c1f6c20f15a84f8cf16fc755909866b60b3a213779489fb1a6658` |
| L | 5 | `6d37098aab8c1f6c20f15a84f8cf16fc755909866b60b3a213779489fb1a6658` |

## Constants

`SOLAR_MASS = 4 * pi * pi`. All arithmetic uses IEEE 754 double precision.

Positions are used as given. Velocities are multiplied by days per year, masses by `SOLAR_MASS`.

## Deviation from the original

The Benchmarks Game program contains the start values and constants in its source code. Here they are read from standard input, so a compiler cannot evaluate them or rely on the number of bodies at build time. Results are therefore comparable only to a limited extent with published studies that use the original. The algorithm, the values, and the output are unchanged.

## Algorithm

1. Offset the momentum: set the Sun's velocity to minus the sum of `velocity * mass` of all bodies, divided by `SOLAR_MASS`.
2. Print the energy: the kinetic energy `0.5 * m * v^2` of every body, minus `m_i * m_j / distance` for every pair `i < j`.
3. For each step with the time step `dt`:
   1. For every pair `i < j`: `d2 = dx^2 + dy^2 + dz^2`, `mag = dt / (d2 * sqrt(d2))`; subtract `d * m_j * mag` from the velocity of `i` and add `d * m_i * mag` to the velocity of `j`, where `d = position_i - position_j`.
   2. Add `dt * velocity` to the position of every body.
4. Print the energy again.

## Expected output

`S/` and `L/` were computed with an independent C implementation (GCC, `-O2 -ffp-contract=off`).
