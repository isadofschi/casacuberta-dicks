/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import Mathlib.AlgebraicTopology.SimplicialSet.Nerve
import Mathlib.AlgebraicTopology.SingularSet
import Mathlib.AlgebraicTopology.SingularHomology.Basic
import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Topology.Homotopy.Equiv
import Mathlib.Topology.Category.TopCat.Limits.Pullbacks
import Mathlib.Topology.CWComplex.Classical.Subcomplex
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.LinearAlgebra.Trace
import TauCeti.Topology.Homotopy.HomotopyGroup.Map
import TauCeti.Topology.Algebra.UnitaryGroup
import TauCeti.Analysis.Matrix.UnitaryGroup.Connected
import TauCeti.AlgebraicTopology.Singular.Reduced

/-!
# Topological inputs: shared definitions

* `Sphere`, `H`, `HQ`: spheres and integral / rational singular homology.
* `posetRealization`: the geometric realization of the nerve of a preorder.
* `HOneZero Y`: `H₁(Y; ℤ) = 0` (reduced integral singular homology, TauCeti).

The facts about `U(m)` are `lieBasicsU` in
`Shared/Geometry/Lie/LieBasicsProof.lean`.

This file contains no stated-but-unproved statements.

Homology is Mathlib's integral (or rational) singular homology. The poset nerve is Mathlib's
`nerve`, realized by `SSet.toTop`.
-/

open Topology CategoryTheory CategoryTheory.Limits

namespace CDCompact

/-- The `n`-sphere `Sⁿ ⊆ ℝⁿ⁺¹`. -/
abbrev Sphere (n : ℕ) : Type := Metric.sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1

/-- Integral singular homology in degree `n`, as a functor `TopCat ⥤ ModuleCat ℤ`. -/
noncomputable abbrev H (n : ℕ) : TopCat.{0} ⥤ ModuleCat.{0} ℤ :=
  (AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℤ) n).obj (ModuleCat.of ℤ ℤ)

/-- Rational singular homology in degree `n`. -/
noncomputable abbrev HQ (n : ℕ) : TopCat.{0} ⥤ ModuleCat.{0} ℚ :=
  (AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℚ) n).obj (ModuleCat.of ℚ ℚ)

/-- The geometric realization of the nerve of a preorder. -/
noncomputable abbrev posetRealization (P : Type) [Preorder P] : TopCat.{0} :=
  SSet.toTop.obj (nerve P)

/-- `H₁(Y; ℤ) = 0` (integral singular homology). -/
def HOneZero (Y : TopCat.{0}) : Prop :=
  Subsingleton ((TauCeti.reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) 1).obj Y)

end CDCompact
