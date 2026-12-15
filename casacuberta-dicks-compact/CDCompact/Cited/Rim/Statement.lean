/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.GroupTheory.Sylow
import Mathlib.Algebra.MonoidAlgebra.MapDomain
import Mathlib.Algebra.Module.Projective
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.LinearAlgebra.FreeModule.Basic
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.Topology.CWComplex.Classical.Subcomplex

/-!
# Rim's theorem: the restricted module

The restriction `restrictModule` of a `ℤ[G]`-module to `ℤ[S]` along
`MonoidAlgebra.mapDomainRingHom ℤ S.subtype`, used in the statement of Rim's theorem
`OSChain.rim` ([Rim, Prop. 4.9]; `Cited/Rim/Main.lean`).
-/

namespace CDCompact

/-- The `ℤ[S]`-module structure on a `ℤ[G]`-module, restricted along `S ≤ G`. -/
noncomputable abbrev restrictModule {G : Type} [Group G] (S : Subgroup G) (M : Type)
    [AddCommGroup M] [Module (MonoidAlgebra ℤ G) M] : Module (MonoidAlgebra ℤ S) M :=
  Module.compHom M (MonoidAlgebra.mapDomainRingHom ℤ S.subtype)

end CDCompact
