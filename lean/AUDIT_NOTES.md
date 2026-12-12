# Reading the claim map

The source is [The spherical zone–inradius conjecture holds for up to four
zones](https://doi.org/10.5281/zenodo.25108767), version 1.00. The first
column of [CLAIM_MAP.tsv](CLAIM_MAP.tsv) gives line ranges in the
[TeX source](https://github.com/david44hello/paper_spherical-zone-inradius/blob/v1.00/Goel_Spherical_Zone_Inradius.tex).
Each row points to a Lean module and a declaration. The two rows marked
`compared` are the full geometric conclusions of Theorem 1.1. All other
rows are supporting statements. They include different proofs of some
steps, so the row count is not a count of independent results in the paper.

## Hypotheses

- `TwoPairBound` names the signed two-pair theorem. The library proves it
  as `two_pairs_proof`. The proof of `up_to_four` passes this theorem
  through `two_pair_bound` to `four_sign_bound`.
- `Four.Selected` describes a hypothetical four-zone violation with a
  global minimum, six live signs and maximal squared-width sum at the
  chosen poles among minima. The last condition serves as a tie-break.
  `selection` establishes those properties from any putative violation
  with up to four zones. `MinimumSix.four_ghost_pairs` only needs
  minimality in widths at fixed poles, six live signs, positive widths,
  unit poles, dimension at least two and the same strict violation.
- `Four.Circuit` adds a strictly positive pole relation after reorienting
  signs. `Four.Frame` packages its face contacts. Statements about such
  objects are implications inside the contradiction argument. They do
  not assert the existence of a counterexample. The separate
  `Four.Inscribed` condition on a tetrahedron has an explicit witness.
- `MatchingAngles.inverse` gives the matrix identity for the three
  matching parameters satisfying the sine relation. The deletion proof
  obtains the needed matrix and weight properties directly from face
  contacts. Neither the geometric endpoints nor the planar lemma require
  a trigonometric parametrization of an arbitrary tetrahedron.
- The regular tetrahedron example uses a common half-width b. Set
  t = arcsin(1/3) and q = arcsin(1/√3). The three pieces of the objective
  are 4t + 3q − 3b up to t, 3q + b from t to q, then 4b.
  The signed counts 14, 6 and 0 correspond to 7, 3 and 0 antipodal pairs.

The dependency report checks axioms of exactly the statements in the map.
It does not drop hypotheses of intermediate implications. No numerical
certificate, additional axiom or unproved prior mathematical result is
assumed by either geometric endpoint. The general case for at least five
zones and at least three pairs in higher dimension remains open.

Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0. See [LICENSE](LICENSE).
