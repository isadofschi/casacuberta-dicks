/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.Index
import Mathlib.Algebra.Group.Subgroup.Pointwise

/-!
# Images of subgroups under homomorphisms whose kernel they contain

For `f : G →* H` and subgroups `A, A'` containing `ker f`:

* `Subgroup.card_map_mul_card_ker`: `|f A| · |ker f| = |A|`;
* `Subgroup.map_le_map_iff_of_ker_le`: `f A ≤ f A' ↔ A ≤ A'`;
* `Subgroup.map_inf_of_ker_le` (`f` surjective): `f (A ⊓ A') = f A ⊓ f A'`;
* `Subgroup.normalizer_map_of_ker_le` (`f` surjective): `N(f A) = f (N A)`.

Also `MonoidHom.range_inf_eq_map`: `φ(G) ⊓ S = φ(S')` when `S'` is the preimage of `S`.
-/

namespace Subgroup

variable {G H : Type*} [Group G] [Group H]

/-- For `f` surjective with `ker f ≤ A`, `N(f A) = f (N A)`. -/
theorem normalizer_map_of_ker_le {f : G →* H} (hf : Function.Surjective f) {A : Subgroup G}
    (hA : f.ker ≤ A) :
    Subgroup.normalizer ((A.map f : Subgroup H) : Set H) =
      (Subgroup.normalizer (A : Set G)).map f := by
  rw [← Subgroup.map_comap_eq_self_of_surjective hf
      (Subgroup.normalizer ((A.map f : Subgroup H) : Set H)),
    Subgroup.comap_normalizer_eq_of_surjective _ hf, Subgroup.comap_map_eq_self hA]

/-- For `f` surjective with `ker f ≤ A, A'`, `f (A ⊓ A') = f A ⊓ f A'`. -/
theorem map_inf_of_ker_le {f : G →* H} (hf : Function.Surjective f) {A A' : Subgroup G}
    (hA : f.ker ≤ A) (hA' : f.ker ≤ A') : (A ⊓ A').map f = A.map f ⊓ A'.map f := by
  refine le_antisymm (Subgroup.map_inf_le _ _ _) ?_
  rw [← Subgroup.map_comap_eq_self_of_surjective hf (A.map f ⊓ A'.map f), Subgroup.comap_inf,
    Subgroup.comap_map_eq_self hA, Subgroup.comap_map_eq_self hA']

/-- For `ker f ≤ A`, `f A ≤ f A' ↔ A ≤ A'`. -/
theorem map_le_map_iff_of_ker_le {f : G →* H} {A A' : Subgroup G} (hA' : f.ker ≤ A') :
    A.map f ≤ A'.map f ↔ A ≤ A' := by
  rw [Subgroup.map_le_iff_le_comap, Subgroup.comap_map_eq_self hA']

/-- For `ker f ≤ A`, `|f A| · |ker f| = |A|`. -/
theorem card_map_mul_card_ker [Finite G] (f : G →* H) {A : Subgroup G} (hA : f.ker ≤ A) :
    Nat.card (A.map f) * Nat.card f.ker = Nat.card A := by
  have h1 := Subgroup.card_mul_index (f.comp A.subtype).ker
  rw [Subgroup.index_ker, MonoidHom.range_comp, Subgroup.range_subtype] at h1
  have h2 : Nat.card (f.comp A.subtype).ker = Nat.card f.ker := by
    exact Nat.card_congr ⟨fun x => ⟨x.1.1, MonoidHom.mem_ker.mpr (MonoidHom.mem_ker.mp x.2)⟩,
      fun y => ⟨⟨y.1, hA y.2⟩, MonoidHom.mem_ker.mpr (MonoidHom.mem_ker.mp y.2)⟩, fun _ => rfl,
      fun _ => rfl⟩
  rw [← h1, h2, mul_comm]

end Subgroup

namespace MonoidHom

/-- `φ(G) ⊓ S = φ(S')` when `φ x ∈ S ↔ x ∈ S'`. -/
theorem range_inf_eq_map {G G' : Type*} [Group G] [Group G'] (φ : G →* G') (S : Subgroup G')
    (S' : Subgroup G) (h : ∀ x, φ x ∈ S ↔ x ∈ S') : φ.range ⊓ S = S'.map φ := by
  ext y
  constructor
  · rintro ⟨⟨x, rfl⟩, hx⟩
    exact ⟨x, (h x).mp hx, rfl⟩
  · rintro ⟨x, hx, rfl⟩
    exact ⟨⟨x, rfl⟩, (h x).mpr hx⟩

end MonoidHom
