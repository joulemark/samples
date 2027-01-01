# n-body

Origin: Computer Language Benchmarks Game, `n-body`.

## Input and output

The number of steps is the only command line argument. The program prints the total energy before the first and after the last step, each on its own line with nine decimals.

## Constants

`SOLAR_MASS = 4 * pi * pi`, `DAYS = 365.24`, `pi = 3.141592653589793`. All arithmetic uses IEEE 754 double precision.

Positions are used as given. Velocities are multiplied by `DAYS`, masses by `SOLAR_MASS`.

| Body | x | y | z | vx | vy | vz | mass |
|---|---|---|---|---|---|---|---|
| Sun | 0 | 0 | 0 | 0 | 0 | 0 | 1 |
| Jupiter | 4.84143144246472090230e+00 | -1.16032004402742838667e+00 | -1.03622044471123109046e-01 | 1.66007664274403694446e-03 | 7.69901118419740425324e-03 | -6.90460016972063023101e-05 | 9.54791938424326608520e-04 |
| Saturn | 8.34336671824457987394e+00 | 4.12479856412430479406e+00 | -4.03523417114321381049e-01 | -2.76742510726862411508e-03 | 4.99852801234917238300e-03 | 2.30417297573763929095e-05 | 2.85885980666130812415e-04 |
| Uranus | 1.28943695621391309888e+01 | -1.51111514016986304036e+01 | -2.23307578892655723434e-01 | 2.96460137564761618235e-03 | 2.37847173959480950905e-03 | -2.96589568540237561939e-05 | 4.36624404335156298450e-05 |
| Neptune | 1.53796971148509165022e+01 | -2.59193146099879641042e+01 | 1.79258772950371181309e-01 | 2.68067772490389322440e-03 | 1.62824170038242295068e-03 | -9.51592254519715870471e-05 | 5.15138902046611451319e-05 |

## Algorithm

1. Offset the momentum: set the Sun's velocity to minus the sum of `velocity * mass` of all bodies, divided by `SOLAR_MASS`.
2. Print the energy: the kinetic energy `0.5 * m * v^2` of every body, minus `m_i * m_j / distance` for every pair `i < j`.
3. For each step with `dt = 0.01`:
   1. For every pair `i < j`: `d2 = dx^2 + dy^2 + dz^2`, `mag = dt / (d2 * sqrt(d2))`; subtract `d * m_j * mag` from the velocity of `i` and add `d * m_i * mag` to the velocity of `j`, where `d = position_i - position_j`.
   2. Add `dt * velocity` to the position of every body.
4. Print the energy again.

## Expected output

`S/` and `L/` were computed with an independent C implementation (GCC, `-O2 -ffp-contract=off`).
