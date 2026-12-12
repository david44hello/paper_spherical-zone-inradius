/- Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0. -/
module
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Geometry.Euclidean.Angle.Unoriented.TriangleInequality
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Set.Card

/-! # The spherical zone–inradius inequality

For closed zones with positive half-widths at most π/2 in ambient dimension
at least two, the full widths plus the inradii of all components of the
complement sum to at least π. One theorem allows one to four zones. The
other allows any positive number of zones under the hypothesis of at most
four components, including the case of a covering. -/

@[expose] public section
noncomputable section
namespace SphericalZones

open Real Set InnerProductGeometry
open scoped RealInnerProductSpace BigOperators

abbrev Vec (d : ℕ) := EuclideanSpace ℝ (Fin d)
def L : ℝ := π / 2

variable {d n : ℕ} (u : Fin n → Vec d) (β : Fin n → ℝ)

/-- The complement on the unit sphere of the union of the closed zones. -/
def uncovered : Set (Vec d) :=
  {x | ‖x‖ = 1 ∧ ∀ i, sin (β i) < |⟪u i, x⟫|}

/-- The family of actual connected components, with no duplication. -/
def components : Set (Set (Vec d)) :=
  {C | ∃ x ∈ uncovered u β, connectedComponentIn (uncovered u β) x = C}

def openCap (x : Vec d) (r : ℝ) : Set (Vec d) :=
  {y | ‖y‖ = 1 ∧ angle x y < r}

/-- The supremum of radii of inscribed open spherical balls, allowing zero. -/
def inradius (C : Set (Vec d)) : ℝ :=
  sSup {r : ℝ | r = 0 ∨ (0 < r ∧ ∃ x : Vec d, ‖x‖ = 1 ∧ openCap x r ⊆ C)}

/-- The component formulation uses all components and doubles the sum of half-widths. -/
def componentBound : Prop :=
  (components u β).Finite ∧ ∀ C : Finset (Set (Vec d)), (C : Set (Set (Vec d))) = components u β →
    π ≤ 2 * (∑ i, β i) + ∑ c ∈ C, inradius c

/-- Theorem 1.1, first range. Count every component, so the lower bound is π. -/
theorem up_to_four (hd : 2 ≤ d) (hn : 1 ≤ n) (hn4 : n ≤ 4)
    (hu : ∀ i, ‖u i‖ = 1) (hb : ∀ i, 0 < β i) (hL : ∀ i, β i ≤ L) :
    componentBound u β := by
  sorry

/-- Theorem 1.1, second range. At most four components means at most two antipodal pairs. -/
theorem at_most_two_pairs (hd : 2 ≤ d) (hn : 1 ≤ n)
    (hu : ∀ i, ‖u i‖ = 1) (hb : ∀ i, 0 < β i) (hL : ∀ i, β i ≤ L)
    (hm : (components u β).ncard ≤ 4) : componentBound u β := by
  sorry

end SphericalZones
