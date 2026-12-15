/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.AppC.PropC2
import CDCompact.Shared.Algebra.Module.Projective
import CDCompact.Shared.Algebra.Module.StablyFree

/-!
# [OS02, Prop. C.2], stably free form

Same setting as `osPropC2_projective`, now with every `C n` free and finitely generated over `ℤ`.
If `H n` is stably free for `n ≠ k` and `H k` is free over `ℤ`, then `H k` is stably free
(`osPropC2_stablyFree`, Mathlib's `Module.IsStablyFree`).

* Every short exact sequence in the proof splits: `M ≃ ker f × N` for `f : M ↠ N` with `N`
  projective (`LinearMap.nonempty_linearEquiv_ker_prod_of_surjective`).
* Stable freeness satisfies two-out-of-three for `M ≃ A × C` with finitely generated terms
  (`Module.IsStablyFree.prod`, `Module.IsStablyFree.of_prod_left`,
  `Module.IsStablyFree.of_prod_right`).
* Finite generation is tracked over `ℤ`: `ℤ` is Noetherian, and `ℤ`-finite modules are
  `ℤ[G]`-finite (`CDCompact.ChainComplex.finite_cycZ`, …).
-/

open LinearMap Module

open CDCompact.ChainComplex

namespace CDCompact.OSChain

variable {G : Type} [Group G] [Finite G]

variable {C : ℕ → Type} [∀ n, AddCommGroup (C n)] [∀ n, Module (MonoidAlgebra ℤ G) (C n)]
  {d : ∀ n, C (n + 1) →ₗ[MonoidAlgebra ℤ G] C n}

variable (dd : ∀ n x, d n (d (n + 1) x) = 0)
  [hC : ∀ n, Module.Free (MonoidAlgebra ℤ G) (C n)] [hCZ : ∀ n, Module.Free ℤ (C n)]
  [hCF : ∀ n, Module.Finite ℤ (C n)]
  {k : ℕ} (hH : ∀ n, n ≠ k → IsStablyFree (MonoidAlgebra ℤ G) (HomC d n))

include dd in
/-- `Z n ≃ B n × H n` once `H n` is projective. -/
noncomputable def cycSplit (n : ℕ) [Module.Projective (MonoidAlgebra ℤ G) (HomC d n)] :
    (↥(bdyB d n) × HomC d n) ≃ₗ[MonoidAlgebra ℤ G] ↥(cycZ d n) :=
  (((LinearEquiv.ofEq _ _ (Submodule.ker_mkQ _)).trans (bdyEquiv dd n)).symm.prodCongr
    (LinearEquiv.refl _ _)).trans
    (((bdyB d n).comap (cycZ d n).subtype).mkQ.nonempty_linearEquiv_ker_prod_of_surjective
      (Submodule.mkQ_surjective _)).some.symm

/-- `C (n + 1) ≃ Z (n + 1) × B n` once `B n` is projective. -/
noncomputable def chainSplit (n : ℕ) [Module.Projective (MonoidAlgebra ℤ G) (bdyB d n)] :
    (↥(cycZ d (n + 1)) × ↥(bdyB d n)) ≃ₗ[MonoidAlgebra ℤ G] C (n + 1) :=
  have : Module.Projective (MonoidAlgebra ℤ G) (range (d n)) :=
    inferInstanceAs (Module.Projective _ (bdyB d n))
  ((LinearEquiv.ofEq _ _ (ker_rangeRestrict_eq n)).symm.prodCongr (LinearEquiv.refl _ _)).trans
    ((d n).rangeRestrict.nonempty_linearEquiv_ker_prod_of_surjective
      (d n).surjective_rangeRestrict).some.symm

include dd hH in
/-- **Upward induction**: `Z i` is stably free for `i ≤ k`. -/
theorem sf_cycZ_of_le : ∀ i, i ≤ k → IsStablyFree (MonoidAlgebra ℤ G) (cycZ d i)
  | 0, _ => IsStablyFree.equiv (LinearEquiv.ofTop (⊤ : Submodule _ (C 0)) rfl).symm
  | i + 1, hi => by
    have hZ := sf_cycZ_of_le i (by omega)
    have hHi := hH i (by omega)
    have := finite_homC (d := d) i
    have : IsStablyFree (MonoidAlgebra ℤ G) (↥(bdyB d i) × HomC d i) :=
      IsStablyFree.equiv (cycSplit dd i).symm
    have hB : IsStablyFree (MonoidAlgebra ℤ G) (bdyB d i) := IsStablyFree.of_prod_left (C := HomC d i)
    have := finite_bdyB (d := d) i
    have : IsStablyFree (MonoidAlgebra ℤ G) (↥(cycZ d (i + 1)) × ↥(bdyB d i)) :=
      IsStablyFree.equiv (chainSplit i).symm
    exact IsStablyFree.of_prod_left (C := ↥(bdyB d i))

include dd hH in
/-- **Downward induction**: `B j` is stably free for `k ≤ j`, if `C` vanishes from `N` on. -/
theorem sf_bdyB_of_ge {N : ℕ} (hN : ∀ n, N ≤ n → Subsingleton (C n)) :
    ∀ t j, j + t = N → k ≤ j → IsStablyFree (MonoidAlgebra ℤ G) (bdyB d j)
  | 0, j, hj, _ => by
    haveI := hN j (by omega)
    have : Module.Free (MonoidAlgebra ℤ G) (bdyB d j) := Module.Free.of_subsingleton _ _
    infer_instance
  | t + 1, j, hj, hkj => by
    have hB1 := sf_bdyB_of_ge hN t (j + 1) (by omega) (by omega)
    have hH1 := hH (j + 1) (by omega)
    have : IsStablyFree (MonoidAlgebra ℤ G) (↥(bdyB d (j + 1)) × HomC d (j + 1)) := IsStablyFree.prod
    have hZ : IsStablyFree (MonoidAlgebra ℤ G) (cycZ d (j + 1)) :=
      IsStablyFree.equiv (cycSplit dd (j + 1))
    have hBp : Module.Projective (MonoidAlgebra ℤ G) (bdyB d j) :=
      proj_bdyB_of_ge dd (fun n hn => by haveI := hH n hn; infer_instance) hN (t + 1) j hj hkj
    have := finite_cycZ (d := d) (j + 1)
    have : IsStablyFree (MonoidAlgebra ℤ G) (↥(cycZ d (j + 1)) × ↥(bdyB d j)) :=
      IsStablyFree.equiv (chainSplit j).symm
    exact IsStablyFree.of_prod_right (A := ↥(cycZ d (j + 1)))

include dd hH in
/-- **[OS02, Prop. C.2], stably free form.** -/
theorem osPropC2_stablyFree {N : ℕ} (hN : ∀ n, N ≤ n → Subsingleton (C n))
    (hk : Module.Free ℤ (HomC d k)) : IsStablyFree (MonoidAlgebra ℤ G) (HomC d k) := by
  have hHp : ∀ n, n ≠ k → Module.Projective (MonoidAlgebra ℤ G) (HomC d n) :=
    fun n hn => by haveI := hH n hn; infer_instance
  have hk' : Module.Projective (MonoidAlgebra ℤ G) (HomC d k) :=
    osPropC2_projective dd hHp hN hk
  have hZ := sf_cycZ_of_le dd hH k le_rfl
  have hB : IsStablyFree (MonoidAlgebra ℤ G) (bdyB d k) := by
    by_cases hkN : k ≤ N
    · exact sf_bdyB_of_ge dd hH hN (N - k) k (by omega) le_rfl
    · haveI := hN k (by omega)
      have : Module.Free (MonoidAlgebra ℤ G) (bdyB d k) := Module.Free.of_subsingleton _ _
      infer_instance
  have := finite_bdyB (d := d) k
  have : IsStablyFree (MonoidAlgebra ℤ G) (↥(bdyB d k) × HomC d k) :=
    IsStablyFree.equiv (cycSplit dd k).symm
  exact IsStablyFree.of_prod_right (A := ↥(bdyB d k))

end CDCompact.OSChain
