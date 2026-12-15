/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.RankOneData
import CDCompact.Shared.GroupTheory.SylowAux
import CDCompact.Shared.GroupTheory.Subgroup.Card
import CDCompact.Shared.GroupTheory.Subgroup.Normalizer
import CDCompact.Shared.GroupTheory.Subgroup.Basic

/-!
# Shared setup for the `ReeRep` clauses

* `mapE e H = H.map e` for `e : G ≃* G'`, with its lattice/cardinality/normalizer/centralizer
  rules, and `L2FieldAutData.mapEquiv`: transport of the data of [OS02, Lemma 6.3] along `≃*`.
* Normalizers of cyclic subgroups: the predicates `NormEvenGrp H` ("every element of odd prime
  order has a normalizer of even order") and `CoNE M` (the same inside a subgroup `M`, the form
  of `ReeRep.coatom_norm_even`), with transport along `≃*` and along `σ ∈ Aut G`.
-/

open Subgroup (card_conjugateBy conjugateBy mem_conjugateBy mem_normalizer_of_conjugateBy_eq)
open TauCeti CDCompact.RankOne

namespace CDCompact.ReeRep

section Map

variable {G G' : Type} [Group G] [Group G'] (e : G ≃* G')

/-- `H ↦ e(H)`. -/
abbrev mapE (H : Subgroup G) : Subgroup G' := H.map e.toMonoidHom

variable {e}

lemma mapE_inf (A B : Subgroup G) : mapE e (A ⊓ B) = mapE e A ⊓ mapE e B :=
  Subgroup.map_inf_eq A B _ e.injective

lemma mapE_sup (A B : Subgroup G) : mapE e (A ⊔ B) = mapE e A ⊔ mapE e B :=
  Subgroup.map_sup A B _

lemma card_mapE (A : Subgroup G) : Nat.card (mapE e A) = Nat.card A :=
  Subgroup.card_map_of_injective e.injective

lemma mapE_bot : mapE e (⊥ : Subgroup G) = ⊥ := Subgroup.map_bot _

lemma mapE_top : mapE e (⊤ : Subgroup G) = ⊤ := Subgroup.map_top_of_surjective _ e.surjective

lemma mapE_le_mapE {A B : Subgroup G} : mapE e A ≤ mapE e B ↔ A ≤ B :=
  (MulEquiv.mapSubgroup e).le_iff_le

lemma mapE_eq_mapE {A B : Subgroup G} : mapE e A = mapE e B ↔ A = B :=
  (MulEquiv.mapSubgroup e).injective.eq_iff

lemma mapE_surj (M : Subgroup G') : ∃ M0 : Subgroup G, mapE e M0 = M :=
  (MulEquiv.mapSubgroup e).surjective M

lemma mem_mapE {A : Subgroup G} {x : G'} : x ∈ mapE e A ↔ e.symm x ∈ A :=
  Subgroup.mem_map_equiv

lemma apply_mem_mapE {A : Subgroup G} {x : G} : e x ∈ mapE e A ↔ x ∈ A := by
  rw [mem_mapE, MulEquiv.symm_apply_apply]

lemma nrm_mapE (A : Subgroup G) : Subgroup.normalizer (mapE e A) = mapE e (Subgroup.normalizer A) :=
  (Subgroup.map_equiv_normalizer_eq A e).symm

lemma centralizer_mapE (A : Subgroup G) :
    Subgroup.centralizer (mapE e A : Set G') = mapE e (Subgroup.centralizer (A : Set G)) := by
  ext x
  rw [mem_mapE, Subgroup.mem_centralizer_iff, Subgroup.mem_centralizer_iff]
  constructor
  · intro h y hy
    have := h (e y) (apply_mem_mapE.mpr hy)
    apply e.injective
    simpa using this
  · intro h y hy
    have := h (e.symm y) (mem_mapE.mp hy)
    apply e.symm.injective
    simpa using this

lemma isCoatom_mapE {A : Subgroup G} : IsCoatom (mapE e A) ↔ IsCoatom A :=
  (MulEquiv.mapSubgroup e).isCoatom_iff A

lemma normal_mapE {A : Subgroup G} (h : A.Normal) : (mapE e A).Normal :=
  h.map _ e.surjective

/-- `e(A) ≃* A`. -/
noncomputable def mapEIso (A : Subgroup G) : mapE e A ≃* A :=
  (A.equivMapOfInjective e.toMonoidHom e.injective).symm

lemma isSolvable_mapE {A : Subgroup G} : Group.IsSolvable (mapE e A) ↔ Group.IsSolvable A :=
  ⟨fun _ => Group.isSolvable_of_surjective (f := (mapEIso (e := e) A).toMonoidHom)
      (mapEIso (e := e) A).surjective,
    fun _ => Group.isSolvable_of_surjective (f := (mapEIso (e := e) A).symm.toMonoidHom)
      (mapEIso (e := e) A).symm.surjective⟩

end Map

/-! ### Transport of `L2FieldAutData` -/

section L2Transport

variable {G G' : Type} [Group G] [Group G'] {p k : ℕ} [Fact p.Prime]

/-- **Transport of the data of [OS02, Lemma 6.3] along `e : G ≃* G'`.** -/
noncomputable def _root_.CDCompact.RankOne.L2FieldAutData.mapEquiv (D : L2FieldAutData G p k)
    (e : G ≃* G') :
    L2FieldAutData G' p k where
  L := mapE e D.L
  A := mapE e D.A
  r := D.r
  four_le := D.four_le
  L_normal := normal_mapE D.L_normal
  iso_L := D.iso_L.map fun f => (mapEIso D.L).trans f
  r_prime := D.r_prime
  r_dvd := D.r_dvd
  card_A := by rw [card_mapE, D.card_A]
  L_inf_A := by rw [← mapE_inf, D.L_inf_A, mapE_bot]
  L_sup_A := by rw [← mapE_sup, D.L_sup_A, mapE_top]
  centralizer_L := by rw [centralizer_mapE, D.centralizer_L, mapE_bot]
  S := mapE e D.S
  T := mapE e D.T
  B := mapE e D.B
  N := mapE e D.N
  L0 := mapE e D.L0
  B_le_L := mapE_le_mapE.mpr D.B_le_L
  N_le_L := mapE_le_mapE.mpr D.N_le_L
  S_le_B := mapE_le_mapE.mpr D.S_le_B
  T_le_B := mapE_le_mapE.mpr D.T_le_B
  T_le_N := mapE_le_mapE.mpr D.T_le_N
  card_S := by rw [card_mapE, D.card_S]
  card_T := by rw [card_mapE, D.card_T]
  card_N := by rw [card_mapE, D.card_N]
  S_inf_T := by rw [← mapE_inf, D.S_inf_T, mapE_bot]
  S_sup_T := by rw [← mapE_sup, D.S_sup_T]
  B_inf_N := by rw [← mapE_inf, D.B_inf_N]
  A_le_nrm_S := by rw [nrm_mapE]; exact mapE_le_mapE.mpr D.A_le_nrm_S
  A_le_nrm_T := by rw [nrm_mapE]; exact mapE_le_mapE.mpr D.A_le_nrm_T
  A_le_nrm_N := by rw [nrm_mapE]; exact mapE_le_mapE.mpr D.A_le_nrm_N
  L0_eq := by rw [centralizer_mapE, ← mapE_inf, D.L0_eq]
  L0_iso := ⟨fun h => (D.L0_iso.1 h).map fun f => (mapEIso D.L0).trans f,
    fun h => (D.L0_iso.2 h).map fun f => (mapEIso D.L0).trans f⟩
  card_L0_T := by rw [← mapE_inf, card_mapE, D.card_L0_T]
  card_L0_B := by rw [← mapE_inf, card_mapE, D.card_L0_B]
  card_L0_N := by rw [← mapE_inf, card_mapE, D.card_L0_N]
  BA_coatom := by rw [← mapE_sup]; exact isCoatom_mapE.mpr D.BA_coatom
  normalizer_BA := by rw [← mapE_sup, nrm_mapE, D.normalizer_BA]
  normalizer_TA := by rw [← mapE_sup, nrm_mapE, D.normalizer_TA, mapE_sup]
  normalizer_A := by rw [nrm_mapE, D.normalizer_A, mapE_sup]
  solv_unique := by
    intro hp M hM hS hT
    obtain ⟨M0, rfl⟩ := mapE_surj (e := e) M
    rw [← mapE_inf, Ne, ← mapE_bot (e := e), mapE_eq_mapE] at hS hT
    rw [← mapE_sup, mapE_le_mapE]
    exact D.solv_unique hp M0 (isSolvable_mapE.mp hM) hS hT
  B_solvable := isSolvable_mapE.mpr D.B_solvable
  frobenius := by
    intro X hX hS hT
    obtain ⟨X0, rfl⟩ := mapE_surj (e := e) X
    rw [← mapE_inf, ← mapE_bot (e := e), mapE_eq_mapE] at hS
    rw [← mapE_inf, Ne, ← mapE_bot (e := e), mapE_eq_mapE] at hT
    exact mapE_le_mapE.mpr (D.frobenius X0 (mapE_le_mapE.mp hX) hS hT)

@[simp] lemma _root_.CDCompact.RankOne.L2FieldAutData.mapEquiv_L (D : L2FieldAutData G p k)
    (e : G ≃* G') :
    (D.mapEquiv e).L = mapE e D.L := rfl

end L2Transport

/-! ### Normalizers of cyclic subgroups -/

section Norm

variable {G G' : Type} [Group G] [Group G']

lemma zpowers_mapE (e : G ≃* G') (x : G) :
    Subgroup.zpowers (e x) = mapE e (Subgroup.zpowers x) :=
  (MonoidHom.map_zpowers e.toMonoidHom x).symm

/-- `|N_M(⟨x⟩)|` is even for every `x ∈ M` of odd prime order (`ReeRep.coatom_norm_even` at `M`). -/
def CoNE (M : Subgroup G) : Prop :=
  ∀ x ∈ M, (orderOf x).Prime → Odd (orderOf x) →
    Even (Nat.card ↥(M ⊓ Subgroup.normalizer (Subgroup.zpowers x)))

/-- Every element of odd prime order has a normalizer of even order. -/
def NormEvenGrp (H : Type) [Group H] : Prop :=
  ∀ x : H, (orderOf x).Prime → Odd (orderOf x) →
    Even (Nat.card (Subgroup.normalizer (Subgroup.zpowers x : Set H)))

lemma even_inf_nrm_of_inv [Finite G] {M : Subgroup G} {x t : G} (ht : t ∈ M) (h2 : orderOf t = 2)
    (hc : t * x * t⁻¹ ∈ Subgroup.zpowers x) :
    Even (Nat.card ↥(M ⊓ Subgroup.normalizer (Subgroup.zpowers x))) :=
  Subgroup.even_card_of_orderOf_eq_two ⟨ht, Subgroup.mem_normalizer_zpowers_of_conj_mem hc⟩ h2

lemma even_inf_nrm_of_comm [Finite G] {M : Subgroup G} {x t : G} (ht : t ∈ M)
    (h2 : orderOf t = 2) (hc : t * x = x * t) :
    Even (Nat.card ↥(M ⊓ Subgroup.normalizer (Subgroup.zpowers x))) :=
  Subgroup.even_card_of_orderOf_eq_two ⟨ht, Subgroup.mem_normalizer_zpowers_of_commute hc⟩ h2

lemma card_inf_nrm_mapE (e : G ≃* G') (M : Subgroup G) (x : G) :
    Nat.card ↥(mapE e M ⊓ Subgroup.normalizer (Subgroup.zpowers (e x))) =
      Nat.card ↥(M ⊓ Subgroup.normalizer (Subgroup.zpowers x)) := by
  rw [zpowers_mapE, nrm_mapE, ← mapE_inf, card_mapE]

lemma coNE_mapE (e : G ≃* G') {M : Subgroup G} : CoNE (mapE e M) ↔ CoNE M := by
  constructor
  · intro h x hx hp ho
    have := h (e x) (apply_mem_mapE.mpr hx) (by rwa [MulEquiv.orderOf_eq])
      (by rwa [MulEquiv.orderOf_eq])
    rwa [card_inf_nrm_mapE] at this
  · intro h x hx hp ho
    have := h (e.symm x) (mem_mapE.mp hx) (by rwa [MulEquiv.orderOf_eq])
      (by rwa [MulEquiv.orderOf_eq])
    rwa [← card_inf_nrm_mapE e, MulEquiv.apply_symm_apply] at this

lemma card_nrm_mapE (e : G ≃* G') (x : G) :
    Nat.card (Subgroup.normalizer (Subgroup.zpowers (e x) : Set G')) =
      Nat.card (Subgroup.normalizer (Subgroup.zpowers x : Set G)) := by
  rw [zpowers_mapE, nrm_mapE, card_mapE]

lemma normEvenGrp_of_equiv (e : G ≃* G') (h : NormEvenGrp G') : NormEvenGrp G := by
  intro x hp ho
  have := h (e x) (by rwa [MulEquiv.orderOf_eq]) (by rwa [MulEquiv.orderOf_eq])
  rwa [card_nrm_mapE] at this

lemma zpowers_comap_subtype (M : Subgroup G) (x : M) :
    (Subgroup.zpowers (x : G)).comap M.subtype = Subgroup.zpowers x := by
  ext y
  simp only [Subgroup.mem_comap, Subgroup.coe_subtype, Subgroup.mem_zpowers_iff]
  constructor
  · rintro ⟨k, hk⟩; exact ⟨k, Subtype.ext (by simpa using hk)⟩
  · rintro ⟨k, rfl⟩; exact ⟨k, by simp⟩

lemma card_nrm_subtype (M : Subgroup G) (x : M) :
    Nat.card (Subgroup.normalizer (Subgroup.zpowers x : Set M)) =
      Nat.card ↥(M ⊓ Subgroup.normalizer (Subgroup.zpowers (x : G) : Set G)) := by
  have hle : Subgroup.zpowers (x : G) ≤ M.subtype.range := by
    rw [Subgroup.range_subtype, Subgroup.zpowers_le]; exact x.2
  have h := Subgroup.comap_normalizer_eq_of_le_range hle
  rw [zpowers_comap_subtype] at h
  rw [← h, ← Subgroup.card_subgroupOf_eq_card_inf]
  rfl

lemma coNE_iff (M : Subgroup G) : CoNE M ↔ NormEvenGrp M := by
  constructor
  · intro h x hp ho
    rw [card_nrm_subtype]
    exact h x x.2 (by rwa [Subgroup.orderOf_coe]) (by rwa [Subgroup.orderOf_coe])
  · intro h x hx hp ho
    have := h ⟨x, hx⟩ (by rwa [Subgroup.orderOf_mk]) (by rwa [Subgroup.orderOf_mk])
    rwa [card_nrm_subtype] at this

/-- From the maximal subgroups to the whole group. -/
lemma normEvenGrp_of_coatoms [Finite G] (h : ∀ M : Subgroup G, IsCoatom M → CoNE M)
    (hnc : ∀ x : G, (orderOf x).Prime → Subgroup.zpowers x ≠ ⊤) : NormEvenGrp G := by
  intro x hp ho
  obtain ⟨M, hM, hxM⟩ := (eq_top_or_exists_le_coatom (Subgroup.zpowers x)).resolve_left (hnc x hp)
  exact Subgroup.even_card_of_le inf_le_right
    (h M hM x ((Subgroup.zpowers_le).mp hxM) hp ho)

end Norm

/-! ### More helpers -/

section More

variable {G : Type} [Group G]

/-- If `x ∈ gKg⁻¹` (`g ∈ M`) and `t ∈ M` of even order centralizes `K`, then `|N_M(⟨x⟩)|` is
even (`gtg⁻¹` centralizes `x`). -/
lemma even_of_conj_comm [Finite G] {M K : Subgroup G} {x g t : G} (hg : g ∈ M)
    (hx : x ∈ conjugateBy g K) (ht : t ∈ M) (h2 : 2 ∣ orderOf t)
    (hcomm : ∀ y ∈ K, t * y = y * t) :
    Even (Nat.card ↥(M ⊓ Subgroup.normalizer (Subgroup.zpowers x))) := by
  rw [mem_conjugateBy] at hx
  have hc := hcomm _ hx
  refine Subgroup.even_card_of_two_dvd_orderOf (t := g * t * g⁻¹)
    ⟨M.mul_mem (M.mul_mem hg ht) (M.inv_mem hg), Subgroup.mem_normalizer_zpowers_of_commute ?_⟩ (by rwa [orderOf_conj])
  calc g * t * g⁻¹ * x = g * (t * (g⁻¹ * x * g)) * g⁻¹ := by group
    _ = g * ((g⁻¹ * x * g) * t) * g⁻¹ := by rw [hc]
    _ = x * (g * t * g⁻¹) := by group

lemma factorization_eq_of_dvd {p k n : ℕ} (hp : p.Prime) (hn : n ≠ 0) (h1 : p ^ k ∣ n)
    (h2 : ¬ p ^ (k + 1) ∣ n) : n.factorization p = k := by
  have a := (hp.pow_dvd_iff_le_factorization hn).mp h1
  have b : ¬ k + 1 ≤ n.factorization p := fun h => h2 ((hp.pow_dvd_iff_le_factorization hn).mpr h)
  omega

end More

/-! ### `ReeStd` basics -/

section ReeStdBasic

variable {G : Type} [Group G] {m : ℕ}

lemma one_lt_q (m : ℕ) : 1 < 3 ^ (2 * m + 1) := Nat.one_lt_pow (by omega) (by norm_num)

/-- `²G₂(q)` (with `ReeStd`) is finite. -/
lemma _root_.CDCompact.RankOne.ReeStd.finite (S : ReeStd G m) : Finite G := by
  apply Nat.finite_of_card_ne_zero
  rw [S.card_G]
  have := one_lt_q m
  exact Nat.mul_ne_zero (Nat.mul_ne_zero (by positivity) (by positivity)) (by omega)

/-- The index of `²G₂(3^(2j+1))` is valid for `j ≥ 1` (as `Ree67.reeG2_valid`). -/
lemma reeG2_valid' {j : ℕ} (hj : 1 ≤ j) : (LieTypeIndex.reeG2 j).Valid := by
  simp only [LieTypeIndex.valid_iff, LieTypeIndex.inStandardRange_iff,
    LieTypeIndex.isDuplicateRepresentative_iff]
  exact ⟨hj, not_false⟩

lemma lt_of_reeSubIndex {j : ℕ} (hj : IsReeSubIndex m j) : j < m := hj.2

end ReeStdBasic

end CDCompact.ReeRep
