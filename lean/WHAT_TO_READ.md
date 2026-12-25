# A guide to both ranges of Theorem 1.1

Start with [the two statements](RegistryChallenge.lean). They use only
Euclidean space, spherical angle, connected components, suprema and finite
sums. A point belongs to the complement exactly when it lies strictly
outside every closed zone. A component is a connected component in that
complement. Its inradius is the supremum of the radii of open spherical
balls contained in it, with zero included.

The common conclusion `componentBound` first asserts finiteness. It then
gives an inequality for every finite set listing the components exactly
once. This handles a covering and ensures that the finite-sum assertion
has an instance. Both theorems assume at least one zone, unit poles and
positive half-widths at most π/2 in ambient dimension at least two.

| Theorem in SphericalZones | Additional hypothesis |
|---|---|
| `up_to_four` | There are at most four zones. |
| `at_most_two_pairs` | There are at most four individual complementary components. |

Both conclusions count all components. Negation pairs them without fixed
points and preserves their inradii. Thus the bound π is twice the bound
π/2 obtained by summing the half-widths and one radius per antipodal pair.
These two results leave open the general higher-dimensional conjecture.

## From components to signs

[Definitions](SphericalZones/Definitions.lean) gives both the geometric
and signed formulations. [Cells](SphericalZones/Cells.lean) connects two
points with the same signs by a normalized chord. A continuous scalar
product cannot change sign inside a component. [Cap](SphericalZones/Cap.lean)
uses an extended meridian to recover the sharp angular allowance from
containment of an open ball. [Bridge](SphericalZones/Bridge.lean) relates
the finite image of the live signs to the sum over components.
[Antipodes](SphericalZones/Antipodes.lean) also proves equality for one zone.

## Any positive number of zones with at most two pairs

[SignedSums](SphericalZones/SignedSums.lean) and [Merge](SphericalZones/Merge.lean)
implement the merging argument. A minimal strict violation combines at
least two zones. The new sign map is injective and preserves fitting balls,
so the count and the sum cannot increase. [Active](SphericalZones/Active.lean)
reduces the intersection of translated balls to constraints whose boundaries
contain a spherical open patch. Each such patch gives a live cell.

The endpoint uses a direct two-pair argument. Write the four centers as
±v and ±w. The half-sum and half-difference of v and w are signed sums
on complementary sets of indices. The corresponding two cap constraints
control a third, opposite constraint by the [Gram estimate](SphericalZones/Gram.lean).
[Plane](SphericalZones/Plane.lean) transfers a cap test in their span to
the whole sphere. [PairGeometry](SphericalZones/PairGeometry.lean) bounds
the two inscribed radii by fitting centers on joining arcs.
[TwoPairs](SphericalZones/TwoPairs.lean) adds these bounds and applies the
merge reduction.

The stronger planar lemma has a separate proof. [PlanarExit](SphericalZones/PlanarExit.lean)
finds the first exit along the great circle of active centers. A jump to
the next facet costs at most twice the sum of half-widths on indices whose
signs change. [Walk](SphericalZones/Walk.lean) treats a target inside a
corner and uses induction on the remaining sign differences. The first
jump fixes a coordinate, so the rest of the walk counts at most one sign
from each pair. [ActiveRank](SphericalZones/ActiveRank.lean) states the
result in terms of the dimension of the active span.

## Up to four zones

[Four](SphericalZones/Four.lean) takes the proved two-pair inequality as a
parameter. [Statements](SphericalZones/Statements.lean) supplies its proof.
Neither geometric theorem assumes any external result.

1. Equal widening and deletion of zero widths settle up to three zones.
   Any strict failure yields a four-zone minimum with three live pairs.
   The proof stays in the original ambient dimension. At fixed minimizing
   poles it breaks ties by maximizing the sum of squared half-widths.
2. [Ghosts](SphericalZones/Four/Ghosts.lean) uses separating linear forms
   for the convex width domains to force four pairs of zero-clearance
   cells, called ghosts. A separate [proof](SphericalZones/StableWidth.lean)
   gives this count for any violating width minimum with six live signs.
3. [Rank](SphericalZones/Four/Rank.lean) uses normalized tangent
   perturbations of the poles and Mathlib's Birkhoff theorem for a
   completed doubly stochastic matrix. The dependence and sign count
   identify the singleton ghosts and the three live splits.
4. The face equations give symmetric weights with equal opposite entries.
   Their normalization makes the matrix product with the face Gram matrix
   equal to minus the identity. Restoring a deleted wall and comparing
   shifted products rules out an improvement on two parent cells.
   The main proof shifts certificates in the all-tight case.
   [Deletion](SphericalZones/Four/Deletion.lean) pays for the remaining
   pair by the cut bound. The resulting three-zone lower bound contradicts
   the selected failure.

## Further results and verification

[Companions](SphericalZones/Companions.lean) supplies the two-pair input to
the separate two-wall, three-tight-wall and narrowest-wall statements.
The stronger uniqueness proof uses first-order estimates under tangent
displacements. Several lemmas describe a hypothetical violating minimum.
Their assumptions and place in the contradiction are documented in the
[notes](AUDIT_NOTES.md). Additional results include the tetrahedron
construction and exact equal-width example, compression, the circle case
and a four-dimensional example of a nonplanar active span.

The [map](CLAIM_MAP.tsv) distinguishes the two compared theorems from the
supporting declarations. [PrintAxioms.lean](PrintAxioms.lean) shows the
two geometric signatures and a short dependency check. The command in
[README.md](README.md) checks every mapped declaration, permitting only
`propext`, `Classical.choice` and `Quot.sound`. The only two deliberate
proof placeholders are in the independent comparison statements.
[RegistrySolution](RegistrySolution.lean) imports the proved statements.
In an environment with Lean Comparator installed, run

```sh
lake comparator --config=comparator.json
lake comparator --paranoid --config=comparator.json
```

Comparator compares the proofs with independently stated Lean propositions.
The mathematical interpretation of those propositions is explained above.
The separate `scripts/kernel_replay.sh` script requires the replay and
export tools it lists. These are outside the basic build.

## Verification results

The Lean 4.35.0 project built from an empty project build directory using
the pinned Mathlib dependencies. All 136 mapped declarations passed the
axiom check. The native replay accepted 75 modules and confirmed that the
remaining library module, the root, declares no constants. The export
covered all 966 requested name entries (957 distinct names) and contained
38,302 declaration records including dependencies.

All seven export checker runs passed. They used the default and paranoid
Lean kernels, lean4lean, con-leche, con-ron, the bundled NanoDa and
standalone NanoDa 0.4.32. The two NanoDa runs use the same implementation.
Each reported zero type-checking errors and a formatting warning that it
could not print the axiom list. Lean's dependency reports and the export
inventory listed only the three standard axioms.

Both comparison targets passed standard Comparator, Comparator with
external NanoDa 0.4.32 and paranoid Comparator. For the separate NanoDa
run, the configuration added an `external_kernels` entry mapping
`nanoda` to the one-element list containing the executable path and set
`enable_nanoda` to false. The other two runs used the supplied
`comparator.json` unchanged.

Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0. See [LICENSE](LICENSE).
