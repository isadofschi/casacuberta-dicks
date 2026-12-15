/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.RepresentationTheory.ProjectiveLattice.Rational
import CDCompact.Shared.RepresentationTheory.BaseChange
import TauCeti.LinearAlgebra.Pi
import TauCeti.RingTheory.KrullSchmidt.Henselian
import TauCeti.RingTheory.KrullSchmidt.Cancellation

/-!
# Jacobinski: stably free modules are locally free

Provenance (`Cited/Jacobinski/`). The modules here prove a special case of [Jac, Thm. 4.1]
(H. Jacobinski, *Genera and decompositions of lattices over orders*, Acta Math. 121 (1968)):
rank-one cancellation of locally free (in particular stably free) lattices over a `ℤ`-order in a
finite-dimensional `ℚ`-algebra with no noncommutative `1 × 1` division-algebra block (such
algebras satisfy the Eichler condition). The proof formalized is an idelic argument in the style of
Fröhlich and Swan, not Jacobinski's genus-theoretic one.

Let `G` be a finite group, `Λ = ℤ[G]` and `P` a `Λ`-module with `P × Λᵏ ≃ Λᵏ⁺ʳ` (for `r = 1`
this is the situation of the Jacobinski cancellation theorem; `r` is the rank).  Then

* `ℚ ⊗ P ≅ ℚ[G]ʳ` as `ℚ[G]`-modules (`CDCompact.Jacobinski.exists_linearEquiv_rat`), by
  cancellation of the finite-length module `ℚ[G]ᵏ`;
* `ℤ_p ⊗ P ≅ ℤ_p[G]ʳ` as `ℤ_p[G]`-modules (`CDCompact.Jacobinski.exists_linearEquiv_padic`), by
  Krull–Schmidt cancellation of `ℤ_p[G]ᵏ` over the Henselian ring `ℤ_p`.

Base change follows the convention of `ProjectiveLattice/Rational.lean`: for a `Λ`-module `M`,
`BC A M := ((ofModule' M).baseChange A).asModule`, an `A[G]`-module.
-/

open scoped MonoidAlgebra TensorProduct

namespace CDCompact.Jacobinski

variable {G : Type*} [Group G]

/-- **Base change of a `ℤ[G]`-module** to `A[G]`, in the convention of `ProjectiveLattice`: the
representation of `G` on `M`, with scalars extended to `A`, read as an `A[G]`-module. -/
abbrev BC (A : Type*) [CommRing A] (M : Type*) [AddCommGroup M] [Module (MonoidAlgebra ℤ G) M] :
    Type _ :=
  ((Representation.ofModule' (k := ℤ) (G := G) M).baseChange A).asModule

section Plumbing

variable (A : Type*) [CommRing A] {M N : Type*} [AddCommGroup M] [Module (MonoidAlgebra ℤ G) M]
  [AddCommGroup N] [Module (MonoidAlgebra ℤ G) N]

/-- Base change is functorial for `ℤ[G]`-linear equivalences. -/
noncomputable def bcEquiv (e : M ≃ₗ[MonoidAlgebra ℤ G] N) :
    BC (G := G) A M ≃ₗ[MonoidAlgebra A G] BC (G := G) A N :=
  TauCeti.Representation.asModuleLinearEquivOfEquiv
    ((Representation.Equiv.ofModule' e).baseChange A)

/-- Base change commutes with binary products. -/
noncomputable def bcProd :
    BC (G := G) A (M × N) ≃ₗ[MonoidAlgebra A G] BC (G := G) A M × BC (G := G) A N :=
  (TauCeti.Representation.asModuleLinearEquivOfEquiv
    (Representation.baseChangeOfModule'ProdEquiv A)).trans
    (Representation.prodAsModuleEquiv _ _)

variable (n : ℕ)

/-- Base change of `ℤ[G]ⁿ` is `A[G]ⁿ`. -/
noncomputable def bcPi :
    BC (G := G) A (Fin n → MonoidAlgebra ℤ G) ≃ₗ[MonoidAlgebra A G] (Fin n → MonoidAlgebra A G) :=
  (TauCeti.Representation.asModuleLinearEquivOfEquiv
    (Representation.baseChangeOfModule'PiEquiv A n)).trans
    (TauCeti.Representation.ofModule'AsModuleEquiv _)

end Plumbing

section Main

variable {P : Type*} [AddCommGroup P] [Module (MonoidAlgebra ℤ G) P]

/-- **Base change of a stable isomorphism.** If `P × ℤ[G]ᵏ ≃ ℤ[G]ᵏ⁺ʳ` then
`BC A P × A[G]ᵏ ≃ A[G]ʳ × A[G]ᵏ` as `A[G]`-modules. -/
theorem nonempty_bc_prod_equiv (A : Type*) [CommRing A] (k r : ℕ)
    (h : Nonempty ((P × (Fin k → MonoidAlgebra ℤ G)) ≃ₗ[MonoidAlgebra ℤ G]
      (Fin (k + r) → MonoidAlgebra ℤ G))) :
    Nonempty ((BC (G := G) A P × (Fin k → MonoidAlgebra A G)) ≃ₗ[MonoidAlgebra A G]
      ((Fin r → MonoidAlgebra A G) × (Fin k → MonoidAlgebra A G))) := by
  obtain ⟨e⟩ := h
  exact ⟨(((LinearEquiv.refl (MonoidAlgebra A G) (BC (G := G) A P)).prodCongr
    (bcPi A k).symm).trans (bcProd A).symm |>.trans
    ((bcEquiv A e).trans ((bcPi A (k + r)).trans
      ((LinearEquiv.piFinAppend (MonoidAlgebra A G) (MonoidAlgebra A G) k r).trans
        (LinearEquiv.prodComm _ _ _)))))⟩

variable [Finite G]

/-- **Rational freeness** (Jacobinski, step 1). If `P × ℤ[G]ᵏ ≃ ℤ[G]ᵏ⁺ʳ` then
`ℚ ⊗ P ≅ ℚ[G]ʳ` as `ℚ[G]`-modules. -/
theorem exists_linearEquiv_rat (k r : ℕ)
    (h : Nonempty ((P × (Fin k → MonoidAlgebra ℤ G)) ≃ₗ[MonoidAlgebra ℤ G]
      (Fin (k + r) → MonoidAlgebra ℤ G))) :
    Nonempty (BC (G := G) ℚ P ≃ₗ[MonoidAlgebra ℚ G] (Fin r → MonoidAlgebra ℚ G)) := by
  have : Fintype G := Fintype.ofFinite G
  have : IsArtinianRing (MonoidAlgebra ℚ G) := IsArtinianRing.of_finite ℚ _
  have hfl : IsFiniteLength (MonoidAlgebra ℚ G) (Fin k → MonoidAlgebra ℚ G) :=
    isFiniteLength_iff_isNoetherian_isArtinian.mpr ⟨inferInstance, inferInstance⟩
  exact TauCeti.nonempty_linearEquiv_of_prod_linearEquiv_of_isFiniteLength hfl
    (nonempty_bc_prod_equiv ℚ k r h)

/-- **`p`-adic freeness** (Jacobinski, step 1). If `P × ℤ[G]ᵏ ≃ ℤ[G]ᵏ⁺ʳ` then
`ℤ_p ⊗ P ≅ ℤ_p[G]ʳ` as `ℤ_p[G]`-modules, for every prime `p`. -/
theorem exists_linearEquiv_padic (p : ℕ) [Fact p.Prime] (k r : ℕ)
    (h : Nonempty ((P × (Fin k → MonoidAlgebra ℤ G)) ≃ₗ[MonoidAlgebra ℤ G]
      (Fin (k + r) → MonoidAlgebra ℤ G))) :
    Nonempty (BC (G := G) ℤ_[p] P ≃ₗ[MonoidAlgebra ℤ_[p] G] (Fin r → MonoidAlgebra ℤ_[p] G)) := by
  have : Fintype G := Fintype.ofFinite G
  refine TauCeti.nonempty_linearEquiv_of_prod_linearEquiv_of_henselianRing ℤ_[p]
    (M := BC (G := G) ℤ_[p] P) (N := Fin r → MonoidAlgebra ℤ_[p] G)
    (P := Fin k → MonoidAlgebra ℤ_[p] G) ?_
  exact nonempty_bc_prod_equiv ℤ_[p] k r h

end Main

end CDCompact.Jacobinski
