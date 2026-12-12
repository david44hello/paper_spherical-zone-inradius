# The spherical zone–inradius inequality

For closed equatorial zones on a unit sphere, add all the zone widths and the
inradii of all connected components left uncovered. The sum is at least π
when there are one to four zones. It is also at least π for any positive
number of zones if at most four individual components remain. A covering
counts as zero components. Both results hold in every ambient dimension
at least two, for positive angular half-widths at most π/2.

This repository contains the Lean formalization of both ranges of Theorem 1.1
in Dave Goel’s [paper](https://doi.org/10.5281/zenodo.25108767).
The general conjecture remains open.

## Contents

- [Lean project and verification instructions](lean/README.md)
- [Geometric statements for comparison](lean/RegistryChallenge.lean)
- [Proof guide](lean/WHAT_TO_READ.md)
- [Source-to-theorem map](lean/CLAIM_MAP.tsv)
- [Automated preflight workflow](.github/workflows/palomar-preflight.yml)

Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0. See [LICENSE](LICENSE).
