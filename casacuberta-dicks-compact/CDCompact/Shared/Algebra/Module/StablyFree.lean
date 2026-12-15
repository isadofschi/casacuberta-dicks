/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Algebra.Module.StablyFree.Basic
import Mathlib.RingTheory.Finiteness.Prod

/-!
# Stably free modules: products and finite free complements

* `Module.IsStablyFree.prod`: products of stably free modules are stably free.
* `Module.IsStablyFree.of_prod_right`, `Module.IsStablyFree.of_prod_left`: if `A × C` and one
  finitely generated factor are stably free, so is the other factor.
* `Module.Free.exists_linearEquiv_fin`: a finitely generated free module is `≅ Rⁿ`.
* `Module.IsStablyFree.exists_free_prod_fin`: a stably free module becomes free after adding a
  finite free summand `R^(a)`.
-/

namespace Module

namespace IsStablyFree

variable {R : Type*} [Ring R] {A C : Type*} [AddCommGroup A] [Module R A] [AddCommGroup C]
  [Module R C]

/-- Products of stably free modules are stably free. -/
instance prod [IsStablyFree R A] [IsStablyFree R C] : IsStablyFree R (A × C) := by
  obtain ⟨N, _, _, _, _, hA⟩ := IsStablyFree.exist_free_prod R A
  obtain ⟨N', _, _, _, _, hC⟩ := IsStablyFree.exist_free_prod R C
  have : Free R ((A × C) × (N × N')) :=
    Free.of_equiv (LinearEquiv.prodProdProdComm R A N C N')
  exact IsStablyFree.of_free_prod R (A × C) (N × N')

/-- If `A × C` and `A` are stably free and `A` is finitely generated, `C` is stably free. -/
theorem of_prod_right [Module.Finite R A] [IsStablyFree R (A × C)] [IsStablyFree R A] :
    IsStablyFree R C := by
  obtain ⟨N, _, _, _, _, hA⟩ := IsStablyFree.exist_free_prod R A
  obtain ⟨M, _, _, _, _, hM⟩ := IsStablyFree.exist_free_prod R (A × C)
  -- `C × ((A × N) × M) ≃ ((A × C) × M) × N`
  have e : (C × ((A × N) × M)) ≃ₗ[R] (((A × C) × M) × N) :=
    { toFun := fun x => (((x.2.1.1, x.1), x.2.2), x.2.1.2)
      invFun := fun y => (y.1.1.2, ((y.1.1.1, y.2), y.1.2))
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl }
  have : Free R (C × ((A × N) × M)) := Free.of_equiv e.symm
  exact IsStablyFree.of_free_prod R C ((A × N) × M)

/-- If `A × C` and `C` are stably free and `C` is finitely generated, `A` is stably free. -/
theorem of_prod_left [Module.Finite R C] [IsStablyFree R (A × C)] [IsStablyFree R C] :
    IsStablyFree R A := by
  have : IsStablyFree R (C × A) := IsStablyFree.equiv (LinearEquiv.prodComm R A C)
  exact of_prod_right (A := C)

end IsStablyFree

/-- A finitely generated free module is isomorphic to `Rⁿ` for some `n`. -/
theorem Free.exists_linearEquiv_fin {R M : Type*} [Ring R] [Nontrivial R] [AddCommGroup M]
    [Module R M] [Module.Finite R M] [Module.Free R M] :
    ∃ n : ℕ, Nonempty (M ≃ₗ[R] (Fin n → R)) := by
  let b := Module.Free.chooseBasis R M
  have : Finite (Module.Free.ChooseBasisIndex R M) := Module.Finite.finite_basis b
  have : Fintype (Module.Free.ChooseBasisIndex R M) := Fintype.ofFinite _
  exact ⟨_, ⟨(b.reindex (Fintype.equivFin _)).equivFun⟩⟩

/-- **Stably free modules become free after adding a finite free summand.** -/
theorem IsStablyFree.exists_free_prod_fin {R M : Type*} [Ring R] [Nontrivial R] [AddCommGroup M]
    [Module R M] [Module.IsStablyFree R M] : ∃ a : ℕ, Module.Free R (M × (Fin a →₀ R)) := by
  obtain ⟨N, _, _, _, _, hMN⟩ := Module.IsStablyFree.exist_free_prod R M
  let b := Module.Free.chooseBasis R N
  have : Finite (Module.Free.ChooseBasisIndex R N) := Module.Finite.finite_basis b
  haveI := Fintype.ofFinite (Module.Free.ChooseBasisIndex R N)
  let e : N ≃ₗ[R] (Fin (Fintype.card (Module.Free.ChooseBasisIndex R N)) →₀ R) :=
    b.repr.trans (Finsupp.domLCongr (Fintype.equivFin _))
  exact ⟨_, Module.Free.of_equiv ((LinearEquiv.refl R M).prodCongr e)⟩

end Module
