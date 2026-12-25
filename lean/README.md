<!-- LIVE-LINKS-START -->
**Checked by three separate proof checkers: Lean 4, nanoda and con-ron. Statements compared with Comparator. Registered on Palomar: [PALOMAR-2026-12-14-000031](https://palomar-registry.org/entry?id=PALOMAR-2026-12-14-000031&version=1).**

All main theorems of the paper are proved using only Lean's three standard axioms, with no external results assumed.

| Check | What it tells the reader | Result |
|---|---|---|
| Lean 4 | every step of the proofs is correct | passed |
| nanoda and con-ron | two other proof checkers, written independently, agree with Lean | passed |
| Comparator | the theorems that are proved are exactly the ones we state | passed |
| Palomar | a public registry of Lean proofs, which ran these checks again | registered December 14, 2026 |

Blog & proof news: https://mathpreprints.org/u/davegoel/lean/repo/paper_spherical-zone-inradius/
<!-- LIVE-LINKS-END -->

# The spherical zone–inradius inequality in Lean

The paper's link is on the [front page of this repository](../README.md).

On the unit sphere in real Euclidean space of dimension at least two,
take one or more closed equatorial zones of angular half-widths in (0, π/2].
The sum of the full widths and the inradii of all remaining connected
components is at least π in each of the following cases.

- **At most four zones.** The number of components is unrestricted.
- **At most four components.** Any positive number of zones is allowed.
  This includes a covering.

Both geometric results use only the standard Lean axioms.
The [proof guide](WHAT_TO_READ.md) explains the definitions, the two proof
routes and the additional library results. The general conjecture remains open.

## How to verify

Install [Lean via elan](https://lean-lang.org/install/), Git, Bash, Python 3
and GNU coreutils. In this directory run

```sh
bash scripts/check.sh
```

Lake uses the toolchain and dependencies pinned in this directory. The
command checks the statement hashes, builds the project and prints the
axioms of each declaration in the map. The two open proof warnings in
`RegistryChallenge.lean` are deliberate. The proof library is separate.
A successful run ends with

```text
Verified 136 mapped declarations, including both comparison targets.
```

Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0. See [LICENSE](LICENSE).
