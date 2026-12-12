/- Copyright (C) Dave Goel 2026--now. Licensed under the Apache License 2.0. -/
module
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Geometry.Euclidean.Angle.Unoriented.TriangleInequality
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Data.Set.Card

/-! # Spherical zones, open complementary components, and signed angular clearances -/

@[expose] public section
noncomputable section
namespace SphericalZones

open Real Set InnerProductGeometry
open scoped RealInnerProductSpace BigOperators

abbrev Vec (d : ℕ) := EuclideanSpace ℝ (Fin d)
abbrev Signs (n : ℕ) := Fin n → Bool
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

def oriented (e : Signs n) (i : Fin n) : Vec d := if e i then u i else -(u i)

def cell (e : Signs n) : Set (Vec d) :=
  {x | ‖x‖ = 1 ∧ ∀ i, sin (β i) < ⟪oriented u e i, x⟫}

/-- Weak inequalities here express fitting of an open ball of positive radius. -/
def Fits (e : Signs n) (x : Vec d) (r : ℝ) : Prop :=
  ‖x‖ = 1 ∧ ∀ i, angle x (oriented u e i) + β i + r ≤ L

def radius (e : Signs n) : ℝ :=
  sSup {r : ℝ | r = 0 ∨ (0 < r ∧ ∃ x : Vec d, Fits u β e x r)}

open Classical in
def liveSigns : Finset (Signs n) :=
  Finset.univ.filter (fun e => 0 < radius u β e)

/-- Count both orientations, so two antipodal pairs mean four live signs. -/
def liveCount : ℕ := (liveSigns u β).card

def total : ℝ := (∑ i, β i) + (∑ e : Signs n, radius u β e) / 2

/-- The signed-cell form of the two-pair theorem, for use in the four-zone argument. -/
def TwoPairBound : Prop :=
  ∀ {d n : ℕ}, 2 ≤ d → 1 ≤ n → ∀ (v : Fin n → Vec d) (b : Fin n → ℝ),
    (∀ i, ‖v i‖ = 1) → (∀ i, 0 < b i) → (∀ i, b i ≤ L) →
    liveCount v b ≤ 4 → L ≤ total v b

/-- The component formulation uses all components and doubles the sum of half-widths. -/
def componentBound : Prop :=
  (components u β).Finite ∧ ∀ C : Finset (Set (Vec d)), (C : Set (Set (Vec d))) = components u β →
    π ≤ 2 * (∑ i, β i) + ∑ c ∈ C, inradius c

end SphericalZones
