/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S7.MemOfNoQuotient
import CDCompact.OS.S5.Prop54
import CDCompact.Shared.GroupTheory.Sylow

/-!
# [OS02, Lemma 7.1]

[OS02, Lemma 7.1] reduces (by [A2, 28.1]) to a regular basis `Q = ![K_r, K_s, K_t]`
with `B' = K_{rst}`, and applies [OS02, Prop. 5.4]. In the Lean statement, two of the hypotheses of
Prop. 5.4 are obtained as follows, for a Sylow `p`-subgroup `S` of `G` with `N_G(S) ≤ K`:
* `K_s, K_t` not `G`-conjugate to `K_r` (`Data54.hnc₂/hnc₃`) and (d): from
  `N_G(S) ≤ K ≤ K_{rst}` (a Frattini argument: `Sylow.mem_of_normalizer_le_of_le_conjugateBy`);
* the counting inequality: from the index inequality (1), a hypothesis (`countIneq_of_inv`).

The rest of the verification of Prop. 5.4 ((b), (c), (e), `K < K₁₂ < K₁`) is derived from the
regularity of `Q` alone.

* `osLemma71'`: Lemma 7.1, for a Sylow `p`-subgroup `S` with `N_G(S) ≤ K`.
* `pBasisNotInU`: the conclusion for `PBasisData`.

The proof does not go through [A2, 28.1]: since `N_G(S) ≤ K`, the Frattini argument gives
`A ≤ N_G(K) = K` (`Sylow.normalizer_eq_of_normalizer_le`), so `A` normalizes every `G_J` and the
three members form a regular basis directly (`isRegularBasis_three`).
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_eq_of_mem conjugateBy_eq_of_mem_normalizer conjugateBy_mono conjugateBy_mul conjugateBy_one)
open CDCompact.OS5

namespace CDCompact

variable {G : Type} [Group G]

/-! ### Regular bases with three members -/

section Regular

variable {A B : Subgroup G} {Q : Fin 3 → Subgroup G}

lemma basisInter_ge (hr : IsRegularBasis A B Q) (J : Set (Fin 3)) : B ≤ basisInter Q J :=
  le_iInf₂ fun j _ => hr.le j

lemma basisInter_insert (j : Fin 3) (J : Set (Fin 3)) :
    basisInter Q (insert j J) = Q j ⊓ basisInter Q J := by
  simp only [basisInter]; exact iInf_insert

lemma basisInter_inj (hr : IsRegularBasis A B Q) {J J' : Set (Fin 3)}
    (h : basisInter Q J = basisInter Q J') : J = J' := by
  obtain ⟨J₀, -, huniq⟩ := hr.orbit (basisInter Q J) (basisInter_ge hr J)
  have e1 := huniq J ⟨1, A.one_mem, (conjugateBy_one _).symm⟩
  have e2 := huniq J' ⟨1, A.one_mem, by rw [← h]; exact (conjugateBy_one _).symm⟩
  exact e1.trans e2.symm

lemma mem_of_le_basisInter (hr : IsRegularBasis A B Q) {J : Set (Fin 3)} {j : Fin 3}
    (h : basisInter Q J ≤ Q j) : j ∈ J := by
  have : basisInter Q (insert j J) = basisInter Q J := by
    rw [basisInter_insert]; exact inf_eq_right.mpr h
  have := basisInter_inj hr this
  rw [← this]; exact Set.mem_insert _ _

lemma basisInter_eq_empty : basisInter Q ∅ = ⊤ := by simp [basisInter]

lemma basisInter_single (i : Fin 3) : basisInter Q {i} = Q i := by simp [basisInter]

lemma basisInter_01 : basisInter Q {0, 1} = Q 0 ⊓ Q 1 := by
  rw [basisInter_insert, basisInter_single]

lemma basisInter_02 : basisInter Q {0, 2} = Q 0 ⊓ Q 2 := by
  rw [basisInter_insert, basisInter_single]

lemma basisInter_012 : basisInter Q {0, 1, 2} = Q 0 ⊓ Q 1 ⊓ Q 2 := by
  rw [basisInter_insert, basisInter_insert, basisInter_single, inf_assoc]

lemma Q_ne (hr : IsRegularBasis A B Q) {i j : Fin 3} (hij : i ≠ j) : Q i ≠ Q j := by
  intro h
  have := basisInter_inj hr (J := {i}) (J' := {j}) (by rw [basisInter_single, basisInter_single, h])
  exact hij (Set.singleton_eq_singleton_iff.mp this)

lemma not_le_two (hr : IsRegularBasis A B Q) : ¬ Q 0 ⊓ Q 1 ≤ Q 2 := by
  intro h
  have := mem_of_le_basisInter hr (J := {0, 1}) (j := 2) (by rwa [basisInter_01])
  simp at this

lemma lt_012 (hr : IsRegularBasis A B Q) : Q 0 ⊓ Q 1 ⊓ Q 2 < Q 0 ⊓ Q 1 :=
  lt_of_le_of_ne inf_le_left fun h => not_le_two hr (inf_eq_left.mp h)

lemma lt_01 (hr : IsRegularBasis A B Q) : Q 0 ⊓ Q 1 < Q 0 :=
  lt_of_le_of_ne inf_le_left fun h => by
    have := mem_of_le_basisInter hr (J := {0}) (j := 1)
      (by rw [basisInter_single]; exact inf_eq_left.mp h)
    simp at this

lemma inf02_ne_inf01 (hr : IsRegularBasis A B Q) : Q 0 ⊓ Q 2 ≠ Q 0 ⊓ Q 1 := by
  intro h
  have := basisInter_inj hr (J := {0, 2}) (J' := {0, 1}) (by rw [basisInter_02, basisInter_01, h])
  have h2 : (2 : Fin 3) ∈ ({0, 1} : Set (Fin 3)) := this ▸ (by simp)
  simp at h2

variable [Finite G]

/-- Overgroups of `K₁₂` inside `K₁` (and containing `B`). -/
lemma between_01 (hr : IsRegularBasis A B Q) {H : Subgroup G}
    (h1 : Q 0 ⊓ Q 1 ≤ H) (h2 : H ≤ Q 0) : H = Q 0 ∨ H = Q 0 ⊓ Q 1 := by
  have hBH : B ≤ H := le_trans (le_inf (hr.le 0) (hr.le 1)) h1
  obtain ⟨J, a, ha, rfl⟩ := ExistsUnique.exists (hr.orbit H hBH)
  have hJ1 : basisInter Q {0, 1} ≤ basisInter Q J := by
    refine (hr.conj J {0, 1} a⁻¹ (A.inv_mem ha) ?_).1
    calc conjugateBy a⁻¹ (basisInter Q {0, 1}) ≤ conjugateBy a⁻¹ (conjugateBy a (basisInter Q J)) := conjugateBy_mono (by rw [basisInter_01]; exact h1)
      _ = basisInter Q J := by rw [← conjugateBy_mul, inv_mul_cancel, conjugateBy_one]
  have hJ2 : basisInter Q J ≤ basisInter Q {0} :=
    (hr.conj {0} J a ha (by rwa [basisInter_single])).1
  have h0 : (0 : Fin 3) ∈ J := mem_of_le_basisInter hr (by rwa [basisInter_single] at hJ2)
  have hsub : ∀ j ∈ J, j = 0 ∨ j = 1 := by
    intro j hj
    have : basisInter Q {0, 1} ≤ Q j := hJ1.trans (iInf₂_le j hj)
    have := mem_of_le_basisInter hr this
    simpa using this
  have hJ : J = {0} ∨ J = {0, 1} := by
    by_cases h1J : (1 : Fin 3) ∈ J
    · right
      ext x
      constructor
      · intro hx; rcases hsub x hx with rfl | rfl <;> simp
      · intro hx; simp at hx; rcases hx with rfl | rfl <;> assumption
    · left
      ext x
      constructor
      · intro hx; rcases hsub x hx with rfl | rfl
        · simp
        · exact absurd hx h1J
      · intro hx; simp at hx; subst hx; exact h0
  rcases hJ with rfl | rfl
  · left
    refine Subgroup.eq_of_le_of_card_ge (by simpa [basisInter_single] using h2) ?_
    rw [card_conjugateBy, basisInter_single]
  · right
    refine (Subgroup.eq_of_le_of_card_ge h1 ?_).symm
    rw [card_conjugateBy, basisInter_01]

/-- Overgroups of `K` inside `K₁₂`. -/
lemma between_012 (hr : IsRegularBasis A B Q) {H : Subgroup G}
    (h1 : Q 0 ⊓ Q 1 ⊓ Q 2 ≤ H) (h2 : H ≤ Q 0 ⊓ Q 1) :
    H = Q 0 ⊓ Q 1 ∨ H = Q 0 ⊓ Q 1 ⊓ Q 2 := by
  have hBH : B ≤ H := le_trans (le_inf (le_inf (hr.le 0) (hr.le 1)) (hr.le 2)) h1
  obtain ⟨J, a, ha, rfl⟩ := ExistsUnique.exists (hr.orbit H hBH)
  have hJ2 : basisInter Q J ≤ basisInter Q {0, 1} :=
    (hr.conj {0, 1} J a ha (by rwa [basisInter_01])).1
  rw [basisInter_01] at hJ2
  have h0 : (0 : Fin 3) ∈ J := mem_of_le_basisInter hr (hJ2.trans inf_le_left)
  have h1' : (1 : Fin 3) ∈ J := mem_of_le_basisInter hr (hJ2.trans inf_le_right)
  by_cases h2J : (2 : Fin 3) ∈ J
  · right
    have : J = {0, 1, 2} := by
      ext x; constructor
      · intro _; fin_cases x <;> simp
      · intro hx; simp at hx; rcases hx with rfl | rfl | rfl <;> assumption
    subst this
    refine (Subgroup.eq_of_le_of_card_ge h1 ?_).symm
    rw [card_conjugateBy, basisInter_012]
  · left
    have : J = {0, 1} := by
      ext x; constructor
      · intro hx; fin_cases x
        · simp
        · simp
        · exact absurd hx h2J
      · intro hx; simp at hx; rcases hx with rfl | rfl <;> assumption
    subst this
    refine Subgroup.eq_of_le_of_card_ge (by simpa [basisInter_01] using h2) ?_
    rw [card_conjugateBy, basisInter_01]

/-- `K₁` is maximal among subgroups `≠ G`. -/
lemma max_0 (hr : IsRegularBasis A B Q) {H : Subgroup G} (h1 : Q 0 ≤ H) : H = Q 0 ∨ H = ⊤ := by
  have hBH : B ≤ H := (hr.le 0).trans h1
  obtain ⟨J, a, ha, rfl⟩ := ExistsUnique.exists (hr.orbit H hBH)
  have hJ1 : basisInter Q {0} ≤ basisInter Q J := by
    refine (hr.conj J {0} a⁻¹ (A.inv_mem ha) ?_).1
    calc conjugateBy a⁻¹ (basisInter Q {0}) ≤ conjugateBy a⁻¹ (conjugateBy a (basisInter Q J)) := conjugateBy_mono (by rw [basisInter_single]; exact h1)
      _ = basisInter Q J := by rw [← conjugateBy_mul, inv_mul_cancel, conjugateBy_one]
  have hsub : ∀ j ∈ J, j = 0 := by
    intro j hj
    have : basisInter Q {0} ≤ Q j := hJ1.trans (iInf₂_le j hj)
    have := mem_of_le_basisInter hr this
    simpa using this
  by_cases h0 : (0 : Fin 3) ∈ J
  · left
    have : J = {0} := by
      ext x; constructor
      · intro hx; simp [hsub x hx]
      · intro hx; simp at hx; subst hx; exact h0
    subst this
    exact (Subgroup.eq_of_le_of_card_ge h1 (by rw [card_conjugateBy, basisInter_single])).symm
  · right
    have : J = ∅ := by
      ext x; constructor
      · intro hx; have := hsub x hx; subst this; exact absurd hx h0
      · intro hx; exact absurd hx (by simp)
    subst this
    rw [basisInter_eq_empty]
    exact (Subgroup.conjugateByOrderIso a).map_top

end Regular

/-! ### Members of a regular basis with `A ≤ B` (replaces [A2, 28.1])

If the acting group `A` lies in `B` (as for a `p`-basis, `A = N_G(B) = B` by the Frattini
argument), every element of `A` normalizes every `G_J`, and any family of members of a regular
`(A, B)`-basis is a regular `(A', G_{rst})`-basis for every `A' ≤ G_{rst}`. -/

section Members

variable {n : ℕ} {A B : Subgroup G} {Ks : Fin n → Subgroup G}

private lemma map_conj_eq_self_of_mem {a : G} {H : Subgroup G} (h : a ∈ H) :
    H.map (MulAut.conj a).toMonoidHom = H :=
  conjugateBy_eq_of_mem h

lemma basisInter_inj' (hr : IsRegularBasis A B Ks) {J J' : Set (Fin n)}
    (h : basisInter Ks J = basisInter Ks J') : J = J' := by
  obtain ⟨J₀, -, huniq⟩ := hr.orbit (basisInter Ks J) (le_iInf₂ fun j _ => hr.le j)
  have e1 := huniq J ⟨1, A.one_mem, (conjugateBy_one _).symm⟩
  have e2 := huniq J' ⟨1, A.one_mem, by rw [← h]; exact (conjugateBy_one _).symm⟩
  exact e1.trans e2.symm

lemma basisInter_union (J J' : Set (Fin n)) :
    basisInter Ks (J ∪ J') = basisInter Ks J ⊓ basisInter Ks J' := by
  simp only [basisInter]; exact iInf_union

lemma basisInter_comp {m : ℕ} (f : Fin m → Fin n) (J : Set (Fin m)) :
    basisInter (Ks ∘ f) J = basisInter Ks (f '' J) := by
  simp only [basisInter, Function.comp_apply]; exact iInf_image.symm

lemma basisInter_anti {J J' : Set (Fin n)} (h : J ⊆ J') : basisInter Ks J' ≤ basisInter Ks J :=
  le_iInf₂ fun j hj => iInf₂_le j (h hj)

/-- Members `Ks ∘ f` of a regular `(A, B)`-basis with `A ≤ B` form a regular
`(A', G_{f(Fin m)})`-basis, for any `A' ≤ G_{f(Fin m)}`. -/
lemma isRegularBasis_comp (hr : IsRegularBasis A B Ks) (hA : A ≤ B) {m : ℕ}
    (f : Fin m → Fin n) (hf : Function.Injective f) (A' : Subgroup G)
    (hA' : A' ≤ basisInter Ks (Set.range f)) :
    IsRegularBasis A' (basisInter Ks (Set.range f)) (Ks ∘ f) := by
  have hBK : ∀ J : Set (Fin n), B ≤ basisInter Ks J := fun J => le_iInf₂ fun j _ => hr.le j
  have hmem : ∀ {a : G}, a ∈ A' → ∀ L : Set (Fin m), a ∈ basisInter (Ks ∘ f) L := by
    intro a ha L
    rw [basisInter_comp]
    exact basisInter_anti (Set.image_subset_range f L) (hA' ha)
  refine
    { invariant := fun a ha => conjugateBy_eq_of_mem (hA' ha)
      le := fun i => iInf₂_le (f i) ⟨i, rfl⟩
      orbit := fun H hH => ?_
      conj := fun J K a ha h => ?_ }
  · obtain ⟨J, ⟨a, ha, hHa⟩, -⟩ := hr.orbit H ((hBK _).trans hH)
    rw [map_conj_eq_self_of_mem ((hA.trans (hBK J)) ha)] at hHa
    have hsub : J ⊆ Set.range f := by
      have e : basisInter Ks (Set.range f ∪ J) = basisInter Ks (Set.range f) := by
        rw [basisInter_union, ← hHa]; exact inf_eq_left.mpr hH
      have := basisInter_inj' hr e
      intro j hj; rw [← this]; exact Or.inr hj
    have hJ : f '' (f ⁻¹' J) = J := Set.image_preimage_eq_of_subset hsub
    refine ⟨f ⁻¹' J, ⟨1, A'.one_mem, ?_⟩, ?_⟩
    · rw [map_conj_eq_self_of_mem (Subgroup.one_mem _), basisInter_comp, hJ, hHa]
    · rintro J'' ⟨a'', ha'', hH''⟩
      rw [map_conj_eq_self_of_mem (hmem ha'' J''), basisInter_comp] at hH''
      exact (Set.image_injective.mpr hf) (by rw [hJ]; exact basisInter_inj' hr (hH''.symm.trans hHa))
  · rw [map_conj_eq_self_of_mem (hmem ha K)] at h
    exact ⟨h, a, ha, conjugateBy_eq_of_mem (hmem ha J), rfl⟩

/-- **Replacement for [A2, 28.1]** when `A ≤ B`: three distinct members
`K_r, K_s, K_t` form a regular `(N_A(K_{rst}), K_{rst})`-basis. -/
lemma isRegularBasis_three (hr : IsRegularBasis A B Ks) (hA : A ≤ B) {r s t : Fin n}
    (hrs : r ≠ s) (hrt : r ≠ t) (hst : s ≠ t) :
    IsRegularBasis (A ⊓ Subgroup.normalizer ((Ks r ⊓ Ks s ⊓ Ks t : Subgroup G) : Set G))
      (Ks r ⊓ Ks s ⊓ Ks t) ![Ks r, Ks s, Ks t] := by
  have hf : Function.Injective ![r, s, t] := by
    intro i j h
    fin_cases i <;> fin_cases j <;> simp_all [Ne.symm hrs, Ne.symm hrt, Ne.symm hst]
  have e1 : basisInter Ks (Set.range ![r, s, t]) = Ks r ⊓ Ks s ⊓ Ks t := by
    refine le_antisymm (le_inf (le_inf (iInf₂_le r ⟨0, rfl⟩) (iInf₂_le s ⟨1, rfl⟩))
      (iInf₂_le t ⟨2, rfl⟩)) (le_iInf₂ fun j hj => ?_)
    obtain ⟨i, rfl⟩ := hj
    fin_cases i
    exacts [inf_le_left.trans inf_le_left, inf_le_left.trans inf_le_right, inf_le_right]
  have e2 : Ks ∘ ![r, s, t] = ![Ks r, Ks s, Ks t] := by
    funext i; fin_cases i <;> rfl
  have hBK : B ≤ Ks r ⊓ Ks s ⊓ Ks t := le_inf (le_inf (hr.le r) (hr.le s)) (hr.le t)
  have := isRegularBasis_comp hr hA ![r, s, t] hf
    (A ⊓ Subgroup.normalizer ((Ks r ⊓ Ks s ⊓ Ks t : Subgroup G) : Set G))
    (by rw [e1]; exact inf_le_left.trans (hA.trans hBK))
  rwa [e1, e2] at this

end Members

/-! ### The counting inequality -/

section Count

variable [Finite G]

/-- `Coset.CountIneq` from the index inequality (1) of [OS02, Lemma 7.1]. -/
lemma countIneq_of_inv {K₁ K₂ K₃ : Subgroup G}
    (h : (1 : ℚ) / (K₁ ⊓ K₂ ⊓ K₃).relIndex (K₁ ⊓ K₂) +
      1 / (K₁ ⊓ K₂ ⊓ K₃).relIndex (K₁ ⊓ K₃) + 1 / (K₁ ⊓ K₂ ⊓ K₃).relIndex (K₂ ⊓ K₃) ≤ 1) :
    Coset.CountIneq (Kc K₁ K₂ K₃) := by
  have l12 : K₁ ⊓ K₂ ⊓ K₃ ≤ K₁ ⊓ K₂ := inf_le_left
  have l13 : K₁ ⊓ K₂ ⊓ K₃ ≤ K₁ ⊓ K₃ := le_inf (inf_le_left.trans inf_le_left) inf_le_right
  have l23 : K₁ ⊓ K₂ ⊓ K₃ ≤ K₂ ⊓ K₃ := le_inf (inf_le_left.trans inf_le_right) inf_le_right
  have e12 := Subgroup.relIndex_mul_index l12
  have e13 := Subgroup.relIndex_mul_index l13
  have e23 := Subgroup.relIndex_mul_index l23
  have hx : 0 < (K₁ ⊓ K₂ ⊓ K₃).index := Subgroup.index_pos
  have pos : ∀ {r i x : ℕ}, r * i = x → 0 < x → 0 < r := fun {r i x} e hx =>
    Nat.pos_of_ne_zero fun h0 => by rw [h0, zero_mul] at e; omega
  have p12 := pos e12 hx
  have p13 := pos e13 hx
  have p23 := pos e23 hx
  have q : ∀ {r i x : ℕ}, r * i = x → 0 < r → (i : ℚ) = x * (1 / r) := by
    intro r i x e hr
    have hr' : (r : ℚ) ≠ 0 := by exact_mod_cast hr.ne'
    rw [mul_one_div, eq_div_iff hr']
    rw [mul_comm]; exact_mod_cast e
  have q12 := q e12 p12
  have q13 := q e13 p13
  have q23 := q e23 p23
  set x := (K₁ ⊓ K₂ ⊓ K₃).index
  have hsum : (((K₁ ⊓ K₂).index + (K₁ ⊓ K₃).index + (K₂ ⊓ K₃).index : ℕ) : ℚ) ≤ x := by
    push_cast
    rw [q12, q13, q23]
    calc (x : ℚ) * (1 / ((K₁ ⊓ K₂ ⊓ K₃).relIndex (K₁ ⊓ K₂) : ℕ)) +
          x * (1 / ((K₁ ⊓ K₂ ⊓ K₃).relIndex (K₁ ⊓ K₃) : ℕ)) +
          x * (1 / ((K₁ ⊓ K₂ ⊓ K₃).relIndex (K₂ ⊓ K₃) : ℕ))
        = x * (1 / ((K₁ ⊓ K₂ ⊓ K₃).relIndex (K₁ ⊓ K₂) : ℕ) +
          1 / ((K₁ ⊓ K₂ ⊓ K₃).relIndex (K₁ ⊓ K₃) : ℕ) +
          1 / ((K₁ ⊓ K₂ ⊓ K₃).relIndex (K₂ ⊓ K₃) : ℕ)) := by ring
      _ ≤ x * 1 := mul_le_mul_of_nonneg_left h (Nat.cast_nonneg _)
      _ = x := mul_one _
  have hnat : (K₁ ⊓ K₂).index + (K₁ ⊓ K₃).index + (K₂ ⊓ K₃).index ≤ x := by exact_mod_cast hsum
  have hKG : (K₁ ⊔ K₂ ⊔ K₃).index ≤ K₁.index :=
    Nat.le_of_dvd Subgroup.index_pos
      (Subgroup.index_dvd_of_le (le_sup_left.trans le_sup_left))
  have h2 : 0 < K₂.index := Subgroup.index_pos
  show (K₁ ⊓ K₂ ⊓ K₃).index + (K₁.index + K₂.index + K₃.index) >
    (K₂ ⊓ K₃).index + (K₁ ⊓ K₃).index + (K₁ ⊓ K₂).index + (K₁ ⊔ K₂ ⊔ K₃).index
  omega

end Count

/-! ### Lemma 7.1 -/

/-- **[OS02, Lemma 7.1]** (Sylow form). `S` is a Sylow `p`-subgroup with
`N_G(S) ≤ K`; the index inequality (1) is hypothesised outright. -/
theorem osLemma71' {G : Type} [Group G] [Finite G]
    (F : Set (Subgroup G)) (hF : IsSeparatingFamily F) (A K : Subgroup G) (n : ℕ)
    (Ks : Fin n → Subgroup G) (hreg : IsRegularBasis A K Ks) (r s t : Fin n)
    (hrs : r ≠ s) (hrt : r ≠ t) (hst : s ≠ t) (hr : Ks r ∈ F) (hs : Ks s ∈ F) (ht : Ks t ∈ F)
    (hineq : (1 : ℚ) / (Ks r ⊓ Ks s ⊓ Ks t).relIndex (Ks r ⊓ Ks s) +
        1 / (Ks r ⊓ Ks s ⊓ Ks t).relIndex (Ks r ⊓ Ks t) +
        1 / (Ks r ⊓ Ks s ⊓ Ks t).relIndex (Ks s ⊓ Ks t) ≤ 1)
    {p : ℕ} [Fact p.Prime] (S : Sylow p G)
    (hS : Subgroup.normalizer ((S : Subgroup G) : Set G) ≤ K) :
    ¬ InU G F ∧ ¬ OSChain.InUPerm G F := by
  have hAK : A ≤ K := fun a ha => Sylow.mem_of_normalizer_le_of_le_conjugateBy S hS (by
    show (S : Subgroup G) ≤ K.map (MulAut.conj a).toMonoidHom
    rw [hreg.invariant a ha]; exact Subgroup.le_normalizer.trans hS)
  have h3 := isRegularBasis_three hreg hAK hrs hrt hst
  set Q : Fin 3 → Subgroup G := ![Ks r, Ks s, Ks t] with hQ
  set K' : Subgroup G := Ks r ⊓ Ks s ⊓ Ks t with hK'
  have hKK : K ≤ K' := le_inf (le_inf (hreg.le r) (hreg.le s)) (hreg.le t)
  have hSK : Subgroup.normalizer ((S : Subgroup G) : Set G) ≤ K' := hS.trans hKK
  have hSle : (S : Subgroup G) ≤ K' := Subgroup.le_normalizer.trans hSK
  have hnc : ∀ (j : Fin 3), j ≠ 0 → ∀ g : G, conjugateBy g (Q j) ≠ Q 0 := by
    intro j hj g hg
    have hSj : (S : Subgroup G) ≤ conjugateBy g⁻¹ (Q 0) := by
      rw [← hg, ← conjugateBy_mul, inv_mul_cancel, conjugateBy_one]
      fin_cases j
      · exact absurd rfl hj
      · exact hSle.trans (inf_le_left.trans inf_le_right)
      · exact hSle.trans inf_le_right
    have hmem := Sylow.mem_of_normalizer_le_of_le_conjugateBy S
      (L := Q 0) (hSK.trans (inf_le_left.trans inf_le_left)) hSj
    have : conjugateBy g⁻¹ (Q 0) = Q 0 := conjugateBy_eq_of_mem_normalizer (Subgroup.le_normalizer hmem)
    rw [this] at hSj
    have hcj : conjugateBy g⁻¹ (Q 0) = Q j := by
      rw [← hg, ← conjugateBy_mul, inv_mul_cancel, conjugateBy_one]
    exact Q_ne h3 (Ne.symm hj) (this.symm.trans hcj)
  have D : Data54 F (Ks r) (Ks s) (Ks t) :=
    { hF := hF
      hmax := ⟨hr, fun L hL hle => by
        rcases max_0 h3 (H := L) hle with h | h
        · exact h
        · exact absurd (h ▸ hL) hF.top_notMem⟩
      hK₂ := hs
      hK₃ := ht
      hnc₂ := hnc 1 (by decide)
      hnc₃ := hnc 2 (by decide)
      hlt₁ := lt_012 h3
      hlt₂ := lt_01 h3
      hc := fun H _ => ⟨fun ⟨a, b⟩ => by
          rcases between_012 h3 a.le b.le with h | h
          · exact b.ne h
          · exact a.ne h.symm,
        fun ⟨a, b⟩ => by
          rcases between_01 h3 a.le b.le with h | h
          · exact b.ne h
          · exact a.ne h.symm⟩
      hd := fun g _ _ hK => by
        exact Sylow.mem_of_normalizer_le_of_le_conjugateBy S hSK (by rw [hK]; exact hSle)
      he := by
        rintro ⟨g, -, h2, h3'⟩
        have hg : g ∈ K' := Sylow.mem_of_normalizer_le_of_le_conjugateBy S hSK (by rw [h3']; exact
            hSle)
        have hg' : g ∈ Ks r ⊓ Ks t :=
          (show K' ≤ Ks r ⊓ Ks t from le_inf (inf_le_left.trans inf_le_left) inf_le_right) hg
        rw [conjugateBy_eq_of_mem_normalizer (Subgroup.le_normalizer hg')] at h2
        exact inf02_ne_inf01 h3 h2 }
  have hca := countIneq_of_inv hineq
  exact ⟨osProp54 D hca, OS5.osProp54Perm D hca⟩

/-- The conclusion of `pBasisNotInU` for one `p`-basis, without assuming `G` simple (the proof
does not use simplicity). -/
theorem PBasisData.notInU [Finite G] (D : PBasisData G)
    (F : Set (Subgroup G)) (hF : IsOSInductiveFamily F) : ¬ InU G F := by
  obtain ⟨hr, hs, ht⟩ := D.mem F hF
  have : Fact D.p.Prime := ⟨D.prime⟩
  exact (osLemma71' F hF.1 _ D.B D.n D.Ks D.regular D.r D.s D.t D.r_ne_s D.r_ne_t D.s_ne_t
    hr hs ht D.index_ineq D.T D.normalizer_le).1

/-- **The conclusion of [OS02, Lemma 7.1] for `p`-bases**: a finite simple group with a
`PBasisData` has `(G, F) ∉ 𝒰` for every inductive family `F` (these contain three members of
the basis).

**`pBasisNotInU`**, from the fields `normalizer_le` and `index_ineq` of `PBasisData`. -/
theorem pBasisNotInU :
    ∀ (G : Type) [Group G] [Finite G] [IsSimpleGroup G], PBasisData G →
      ∀ F : Set (Subgroup G), IsOSInductiveFamily F → ¬ InU G F := by
  intro G _ _ _ D F hF
  exact D.notInU F hF

end CDCompact
