/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Rep.HullArith

/-!
# Group-theoretic helpers for the hull clauses of `²G₂(q)`

* `Tor M C`: a torus `C ⊴ M`, `|M| = 6|C|`, with `N(P) = M` for `1 ≠ P ≤ C`; subgroups of order
  prime to `6` of `M^g` lie in `C^g` and have normalizer `M^g`;
* `exists_conj_of_prime`: an element of prime order `r ∤ |G : C|` lies in a conjugate of `C`
  (Sylow);
* transport of subgroups along an injective homomorphism `ι : G' → G` (`comap`/`map`);
* `HullHyp m H`: the intrinsic hypothesis of the hull Claim.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_conjugateBy_inv conjugateBy_mono conjugateBy_ne_bot le_conjugateBy_iff normalizer_conjugateBy)

namespace CDCompact.ReeRep

open CDCompact.RankOne

variable {G : Type} [Group G]

/-! ### Tori -/

/-- A torus `C ⊴ M`, `|M| = 6|C|`, whose nontrivial subgroups have normalizer `M`. -/
structure Tor (M C : Subgroup G) : Prop where
  C_le : C ≤ M
  normal : (C.subgroupOf M).Normal
  card_M : Nat.card M = 6 * Nat.card C
  nrm_eq : ∀ P : Subgroup G, P ≤ C → P ≠ ⊥ → Subgroup.normalizer P = M

namespace Tor

variable [Finite G] {M C : Subgroup G} (T : Tor M C)
include T

lemma le_C {H : Subgroup G} (hH : H ≤ M) (hc : Nat.Coprime (Nat.card H) 6) : H ≤ C :=
  Subgroup.le_of_le_of_coprime_card hH T.C_le T.normal T.card_M hc

lemma le_conjC {g : G} {H : Subgroup G} (hH : H ≤ conjugateBy g M) (hc : Nat.Coprime (Nat.card H) 6) :
    H ≤ conjugateBy g C := by
  rw [le_conjugateBy_iff] at hH ⊢
  exact T.le_C hH (by rwa [card_conjugateBy])

omit [Finite G] in
lemma nrm_conj {g : G} {P : Subgroup G} (hP : P ≤ conjugateBy g C) (h1 : P ≠ ⊥) :
    Subgroup.normalizer P = conjugateBy g M := by
  have h0 : conjugateBy g⁻¹ P ≤ C := le_conjugateBy_iff.mp hP
  have := T.nrm_eq _ h0 (conjugateBy_ne_bot h1)
  rw [← conjugateBy_conjugateBy_inv g P, normalizer_conjugateBy, this]

end Tor

/-! ### Sylow placement -/

/-- An element of prime order `r` with `r ∤ |G : C|` lies in a conjugate of `C`. -/
lemma exists_conj_of_prime [Finite G] {C : Subgroup G} {r : ℕ} (hr : r.Prime)
    (hidx : ¬ r ∣ C.index) {x : G} (hx : orderOf x = r) : ∃ g : G, x ∈ conjugateBy g C := by
  have := Fact.mk hr
  obtain ⟨P₀⟩ := (inferInstance : Nonempty (Sylow r C))
  let P₁ : Subgroup G := (P₀ : Subgroup C).map C.subtype
  have hP₁ : IsPGroup r P₁ := P₀.isPGroup.map C.subtype
  have hP₁i : ¬ r ∣ P₁.index := by
    rw [Subgroup.index_map_subtype]
    intro h
    rcases (Nat.Prime.dvd_mul hr).mp h with h | h
    · exact P₀.not_dvd_index h
    · exact hidx h
  let P := hP₁.toSylow hP₁i
  have hxr : IsPGroup r (Subgroup.zpowers x) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hx, pow_one])
  obtain ⟨Q, hQ⟩ := hxr.exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G P Q
  refine ⟨g, ?_⟩
  have hxQ : x ∈ (Q : Subgroup G) := hQ (Subgroup.mem_zpowers x)
  rw [← hg] at hxQ
  have hxP : x ∈ conjugateBy g P₁ := hxQ
  exact conjugateBy_mono (g := g) (Subgroup.map_subtype_le _) hxP

/-! ### Transport along an injective homomorphism -/

section Transport

variable {G' : Type} [Group G'] (ι : G' →* G)

lemma comap_inf_nrm {H K : Subgroup G} (hH : H ≤ ι.range) (h : K ⊓ Subgroup.normalizer H = H) :
    K.comap ι ⊓ Subgroup.normalizer (H.comap ι) = H.comap ι := by
  have e := Subgroup.comap_normalizer_eq_of_le_range hH
  change _ ⊓ Subgroup.normalizer _ = _
  rw [← e, ← Subgroup.comap_inf]
  change Subgroup.comap ι (K ⊓ Subgroup.normalizer H) = _
  rw [h]

/-- If `N_{G'}(ι⁻¹E)` and `N_G(E)` have the same order, `N_G(E)` lies in the range of `ι`. -/
lemma nrm_le_range [Finite G] (hι : Function.Injective ι) {E : Subgroup G} (hE : E ≤ ι.range)
    (hc : Nat.card (Subgroup.normalizer (E.comap ι : Set G')) = Nat.card (Subgroup.normalizer (E : Set G))) : Subgroup.normalizer E ≤ ι.range := by
  have hle : (Subgroup.normalizer (E.comap ι : Set G')).map ι ≤ Subgroup.normalizer E := by
    have := Subgroup.map_le_normalizer_map ι (le_refl (Subgroup.normalizer (E.comap ι : Set G')))
    rwa [Subgroup.map_comap_eq_self hE] at this
  have heq : (Subgroup.normalizer (E.comap ι : Set G')).map ι = Subgroup.normalizer E :=
    Subgroup.eq_of_le_of_card_ge hle (by rw [Subgroup.card_map_of_injective hι, hc])
  rw [← heq]; exact Subgroup.map_le_range _ _

/-- An automorphism `σ` with `σ(M) = N` and `N ≅ X` give an embedding `X ↪ G` with range `M`. -/
lemma exists_emb {X : Type} [Group X] {M N : Subgroup G} (σ : G ≃* G)
    (hσ : M.map σ.toMonoidHom = N) (e : N ≃* X) :
    ∃ ι : X →* G, Function.Injective ι ∧ ι.range = M := by
  refine ⟨σ.symm.toMonoidHom.comp (N.subtype.comp e.symm.toMonoidHom), ?_, ?_⟩
  · intro a b h
    simp only [MonoidHom.coe_comp, Function.comp_apply, MulEquiv.coe_toMonoidHom,
      Subgroup.coe_subtype, EmbeddingLike.apply_eq_iff_eq] at h
    exact e.symm.injective (Subtype.ext h)
  · ext x
    simp only [MonoidHom.mem_range, MonoidHom.coe_comp, Function.comp_apply,
      MulEquiv.coe_toMonoidHom, Subgroup.coe_subtype]
    constructor
    · rintro ⟨y, rfl⟩
      have hy := (e.symm y).2
      generalize ((e.symm y : N) : G) = z at hy ⊢
      rw [← hσ] at hy
      obtain ⟨w, hw, rfl⟩ := hy
      simpa using hw
    · intro hx
      have hσx : σ x ∈ N := hσ ▸ ⟨x, hx, rfl⟩
      exact ⟨e ⟨σ x, hσx⟩, by simp⟩

end Transport

/-! ### The hypothesis of the hull Claim -/

/-- `H` nontrivial, commutative, and every prime divisor of `|H|` divides `q² − q + 1`. -/
structure HullHyp (m : ℕ) (H : Subgroup G) : Prop where
  ne_bot : H ≠ ⊥
  comm : ∀ x ∈ H, ∀ y ∈ H, x * y = y * x
  dvd : ∀ r, r.Prime → r ∣ Nat.card H → r ∣ qq m

lemma HullHyp.coprime_six {m : ℕ} {H : Subgroup G} (h : HullHyp m H) :
    Nat.Coprime (Nat.card H) 6 :=
  Nat.coprime_of_dvd fun r hr hd => (qPrime_of hr (h.dvd r hr hd)).not_dvd_six

lemma HullHyp.exists_prime [Finite G] {m : ℕ} {H : Subgroup G} (h : HullHyp m H) :
    ∃ r, r.Prime ∧ r ∣ Nat.card H := by
  refine Nat.exists_prime_and_dvd fun h1 => h.ne_bot (Subgroup.eq_bot_of_card_eq H h1)

/-- `HullHyp` pulls back along an injective homomorphism (with the same `qq`-condition). -/
lemma HullHyp.comap {G' : Type} [Group G'] {m : ℕ} {H : Subgroup G} (h : HullHyp m H)
    (ι : G' →* G) (hι : Function.Injective ι) (hH : H ≤ ι.range) (m' : ℕ)
    (hd : ∀ r, r.Prime → r ∣ qq m → r ∣ Nat.card G' → r ∣ qq m') :
    HullHyp m' (H.comap ι) where
  ne_bot := by
    intro h0; apply h.ne_bot
    rw [← Subgroup.map_comap_eq_self hH, h0, Subgroup.map_bot]
  comm x hx y hy := hι (by simpa using h.comm _ hx _ hy)
  dvd r hr hrd := by
    rw [Subgroup.card_comap_of_le_range ι hι hH] at hrd
    refine hd r hr (h.dvd r hr hrd) ?_
    rw [← Subgroup.card_comap_of_le_range ι hι hH] at hrd
    exact hrd.trans (Subgroup.card_subgroup_dvd_card _)

end CDCompact.ReeRep
