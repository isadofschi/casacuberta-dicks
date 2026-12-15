/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Homology of chain complexes of `ℤ[G]`-modules

For a sequence of `ℤ[G]`-modules `C n` with differentials `d n : C (n + 1) → C n`:
* `cycZ d n`: the cycles (`Z 0 = C 0`); `bdyB d n`: the boundaries; `bdyB_le`;
* `HomC d n = Z n / B n`: the homology;
* `homCEquivOf`: a `ℤ[G]`-linear chain map that is surjective and injective on homology in degree
  `m + 1` (stated elementwise) induces `HomC ≃ₗ HomC`;
* `finite_cycZ`, `finite_bdyB`, `finite_homC`: if every `C n` is finitely generated over `ℤ`, so
  are cycles, boundaries and homology over `ℤ[G]`.
-/

open LinearMap

namespace CDCompact.ChainComplex

variable {G : Type} [Group G] [Finite G]

variable {C : ℕ → Type} [∀ n, AddCommGroup (C n)] [∀ n, Module (MonoidAlgebra ℤ G) (C n)]
  (d : ∀ n, C (n + 1) →ₗ[MonoidAlgebra ℤ G] C n)

/-- Cycles (`Z 0 = C 0`). -/
noncomputable def cycZ : ∀ n, Submodule (MonoidAlgebra ℤ G) (C n)
  | 0 => ⊤
  | n + 1 => ker (d n)

/-- Boundaries. -/
noncomputable def bdyB (n : ℕ) : Submodule (MonoidAlgebra ℤ G) (C n) := range (d n)

variable {d} in
lemma bdyB_le (dd : ∀ n x, d n (d (n + 1) x) = 0) : ∀ n, bdyB d n ≤ cycZ d n
  | 0 => le_top
  | n + 1 => by rintro _ ⟨x, rfl⟩; exact dd n x

/-- Homology `Z n / B n`. -/
abbrev HomC (n : ℕ) := ↥(cycZ d n) ⧸ (bdyB d n).comap (cycZ d n).subtype

end CDCompact.ChainComplex

namespace CDCompact.ChainComplex

variable {G : Type} [Group G] [Finite G]

section Generic

variable {C D : ℕ → Type} [∀ n, AddCommGroup (C n)] [∀ n, Module (MonoidAlgebra ℤ G) (C n)]
  [∀ n, AddCommGroup (D n)] [∀ n, Module (MonoidAlgebra ℤ G) (D n)]
  {dC : ∀ n, C (n + 1) →ₗ[MonoidAlgebra ℤ G] C n} {dD : ∀ n, D (n + 1) →ₗ[MonoidAlgebra ℤ G] D n}

/-- **Homology isomorphism from elementwise conditions.** -/
noncomputable def homCEquivOf (m : ℕ) (f1 : C (m + 1) →ₗ[MonoidAlgebra ℤ G] D (m + 1))
    (f0 : C m →ₗ[MonoidAlgebra ℤ G] D m) (f2 : C (m + 2) →ₗ[MonoidAlgebra ℤ G] D (m + 2))
    (hc1 : ∀ x, dD m (f1 x) = f0 (dC m x)) (hc2 : ∀ x, dD (m + 1) (f2 x) = f1 (dC (m + 1) x))
    (hsurj : ∀ z, dD m z = 0 → ∃ x, dC m x = 0 ∧ ∃ w, z - f1 x = dD (m + 1) w)
    (hinj : ∀ x, dC m x = 0 → ∀ w, f1 x = dD (m + 1) w → ∃ v, x = dC (m + 1) v) :
    HomC dC (m + 1) ≃ₗ[MonoidAlgebra ℤ G] HomC dD (m + 1) := by
  let fz : cycZ dC (m + 1) →ₗ[MonoidAlgebra ℤ G] cycZ dD (m + 1) :=
    { toFun := fun x => ⟨f1 x, by
        show dD m (f1 x) = 0
        rw [hc1, show dC m x = 0 from x.2, map_zero]⟩
      map_add' := fun x y => Subtype.ext (map_add _ _ _)
      map_smul' := fun c x => Subtype.ext (map_smul _ _ _) }
  have hle : (bdyB dC (m + 1)).comap (cycZ dC (m + 1)).subtype ≤
      ((bdyB dD (m + 1)).comap (cycZ dD (m + 1)).subtype).comap fz := by
    rintro x ⟨v, hv⟩
    exact ⟨f2 v, by rw [hc2, hv]; rfl⟩
  refine LinearEquiv.ofBijective (Submodule.mapQ _ _ fz hle) ⟨?_, ?_⟩
  · rw [← LinearMap.ker_eq_bot, eq_bot_iff]
    intro q hq
    obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ q
    rw [LinearMap.mem_ker, Submodule.mapQ_apply, Submodule.Quotient.mk_eq_zero] at hq
    obtain ⟨w, hw⟩ := hq
    obtain ⟨v, hv⟩ := hinj x x.2 w hw.symm
    rw [Submodule.mem_bot, Submodule.Quotient.mk_eq_zero]
    exact ⟨v, hv.symm⟩
  · intro q
    obtain ⟨z, rfl⟩ := Submodule.Quotient.mk_surjective _ q
    obtain ⟨x, hdx, w, hzw⟩ := hsurj z z.2
    refine ⟨Submodule.Quotient.mk ⟨x, hdx⟩, ?_⟩
    rw [Submodule.mapQ_apply, eq_comm, Submodule.Quotient.eq]
    exact ⟨w, hzw.symm⟩

end Generic

section Finite

variable {C : ℕ → Type} [∀ n, AddCommGroup (C n)] [∀ n, Module (MonoidAlgebra ℤ G) (C n)]
  {d : ∀ n, C (n + 1) →ₗ[MonoidAlgebra ℤ G] C n} [∀ n, Module.Finite ℤ (C n)]

lemma finite_cycZ (n : ℕ) : Module.Finite (MonoidAlgebra ℤ G) (cycZ d n) :=
  have : IsNoetherian (MonoidAlgebra ℤ G) (C n) := isNoetherian_of_tower ℤ inferInstance
  inferInstance

lemma finite_bdyB (n : ℕ) : Module.Finite (MonoidAlgebra ℤ G) (bdyB d n) :=
  have : IsNoetherian (MonoidAlgebra ℤ G) (C n) := isNoetherian_of_tower ℤ inferInstance
  inferInstance

lemma finite_homC (n : ℕ) : Module.Finite (MonoidAlgebra ℤ G) (HomC d n) :=
  have := finite_cycZ (d := d) n
  Module.Finite.of_surjective _ (Submodule.mkQ_surjective _)

end Finite

end CDCompact.ChainComplex
