/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
import Mathlib.FieldTheory.Finite.GaloisField
import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Generated

/-!
# `PSL₂(q)`, `Sz(q)`, `SL₂(q)` and `PGL₂(F)` as predicates and types

`PSL₂(p^k)` is `Matrix.ProjectiveSpecialLinearGroup (Fin 2) (GaloisField p k)` and
`Sz(2^(2n+1))` is `TauCeti.suzukiGroup n` (a subgroup of `GL₄(𝔽_{2^(2n+1)})`).
-/

open scoped MatrixGroups

namespace CDCompact

/-- `G ≅ PSL₂(p^k)`. -/
def IsPSL2 (G : Type) [Group G] (p k : ℕ) : Prop :=
  ∃ hp : p.Prime, haveI := Fact.mk hp; Nonempty (G ≃* PSL(2, GaloisField p k))

/-- `G ≅ Sz(2^(2n+1))`. -/
def IsSuzuki (G : Type) [Group G] (n : ℕ) : Prop :=
  Nonempty (G ≃* TauCeti.suzukiGroup n)

/-- `Ĝ ≅ SL₂(p^k)`. -/
def IsSL2 (Ĝ : Type) [Group Ĝ] (p k : ℕ) : Prop :=
  ∃ hp : p.Prime, haveI := Fact.mk hp; Nonempty (Ĝ ≃* SL(2, GaloisField p k))

/-- `PGL₂(F)`, as `GL₂(F)` modulo its center. -/
abbrev PGL2 (F : Type) [Field F] : Type :=
  GL (Fin 2) F ⧸ Subgroup.center (GL (Fin 2) F)

end CDCompact
