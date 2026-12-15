/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S7.Defs

/-!
# The CFSG case split of [OS02, proof of Theorem A]

`cfsgCaseSplit`: from `TauCeti.ClassificationStatement`, a finite nonabelian simple
group is isomorphic to one of the carriers of the list. Case analysis on the `CFSGIndex`
(cyclic carriers are commutative) and on the `LieTypeIndex` constructor.
-/

open TauCeti

namespace CDCompact

/-- **The CFSG case split** of [OS02, proof of Theorem A], as a theorem to be
proved from `TauCeti.ClassificationStatement` (the cyclic carriers are commutative). Every finite
nonabelian simple group `L` is isomorphic to one of:
* `A₅` (`≅ PSL₂(4)`, on the [OS02] list);
* `Aₙ`, `n ≥ 6` ([OS02, Prop. E.3]);
* the carrier of `A₁(q) = L₂(q)` (valid means `q ≥ 7`, `q ≠ 9`: `q ≥ 4` and `q ∉ {4, 5, 9}`)
  ([OS02, Prop. 6.4]);
* the carrier of `²B₂(2^{2m+1}) = Sz(2^{2m+1})`, `m ≥ 1` (Prop. 6.4);
* the carrier of `²A₂(q) = U₃(q)`, `q ≥ 3` (Props. 6.5, 6.6);
* the carrier of `²G₂(3^{2m+1})`, `m ≥ 1` (Prop. 6.7);
* a carrier of (relative) Lie rank `≥ 2` (`IsHigherRankIndex`; Prop. E.4);
* a sporadic carrier, or the Tits carrier (Prop. 7.2). -/
theorem cfsgCaseSplit :
    ClassificationStatement.{0} →
    ∀ (L : Type) [Group L] [Finite L] [IsSimpleGroup L], (∃ a b : L, a * b ≠ b * a) →
      Nonempty (L ≃* alternatingGroup (Fin 5)) ∨
      (∃ n : ℕ, 6 ≤ n ∧ Nonempty (L ≃* alternatingGroup (Fin n))) ∨
      (∃ (q : PrimePower) (hv : (LieTypeIndex.A 1 q).Valid),
        Nonempty (L ≃* ValidLieTypeIndex.Group ⟨_, hv⟩)) ∨
      (∃ (m : ℕ) (hv : (LieTypeIndex.suzuki m).Valid),
        Nonempty (L ≃* ValidLieTypeIndex.Group ⟨_, hv⟩)) ∨
      (∃ (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid),
        Nonempty (L ≃* ValidLieTypeIndex.Group ⟨_, hv⟩)) ∨
      (∃ (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid),
        Nonempty (L ≃* ValidLieTypeIndex.Group ⟨_, hv⟩)) ∨
      (∃ d : ValidLieTypeIndex, IsHigherRankIndex d ∧ Nonempty (L ≃* d.Group)) ∨
      (∃ s : SporadicName, Nonempty (L ≃* s.Group)) ∨
      Nonempty (L ≃* TitsGroup) := by
  intro hC L _ _ _ hnc
  obtain ⟨i, ⟨e⟩⟩ := hC L
  obtain ⟨a, b, hab⟩ := hnc
  rcases i with ⟨p, hp⟩ | ⟨n, hn⟩ | d | s
  · exfalso
    apply hab
    apply e.injective
    rw [map_mul, map_mul]
    exact mul_comm _ _
  · by_cases h5 : n = 5
    · subst h5
      exact Or.inl ⟨e⟩
    · right; left
      exact ⟨n, by omega, ⟨e⟩⟩
  · obtain ⟨d, hdv⟩ := d
    by_cases hr : IsHigherRankIndex ⟨d, hdv⟩
    · iterate 6 right
      left
      exact ⟨⟨d, hdv⟩, hr, ⟨e⟩⟩
    · cases d with
      | A r q =>
        have : r = 1 := by
          by_contra h
          exact hr h
        subst this
        iterate 2 right
        left
        exact ⟨q, hdv, ⟨e⟩⟩
      | twistedA r q =>
        have : r = 2 := by
          by_contra h
          exact hr h
        subst this
        iterate 4 right
        left
        exact ⟨q, hdv, ⟨e⟩⟩
      | suzuki m =>
        iterate 3 right
        left
        exact ⟨m, hdv, ⟨e⟩⟩
      | reeG2 m =>
        iterate 5 right
        left
        exact ⟨m, hdv, ⟨e⟩⟩
      | tits =>
        iterate 8 right
        exact ⟨e⟩
      | _ => exact absurd trivial hr
  · iterate 7 right
    left
    exact ⟨s, ⟨e⟩⟩

end CDCompact
