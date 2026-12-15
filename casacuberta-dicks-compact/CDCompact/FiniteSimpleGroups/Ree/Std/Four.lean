/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Std.Invol
import CDCompact.FiniteSimpleGroups.PSL2.KleinFourS4
import CDCompact.Shared.GroupTheory.KleinFour
import CDCompact.FiniteSimpleGroups.PSL2.Intersections

/-!
# Four-groups of `²G₂(q)`

From `ReeAx` (Axiom: Ward's `C(t) = ⟨t⟩ × L₂(q)`, one class of involutions, `E₈`) and
`Shared/GroupTheory/PSL2`, with `q = 3^(2m+1) ≡ 3 (8)`:

* `InvData.four_conj`: **one class of four-groups** (`V ∋ x₀` after conjugation, then
  `V = {1, x₀, l, x₀ l}` with `l ∈ L` an involution, and `L` has one class of involutions);
* `InvData.card_cent_four`: `|C(V)| = 2(q + 1)` (`C(V) = ⟨x₀⟩ × C_L(l)`);
* `FourData`: `E ∋ x₀` elementary of order `8`, `V_L = E ∩ L` (a four-group of `L`);
* `FourData.card_nrm_VL`: `|N(V_L)| = 6(q + 1)` (`N/C` embeds in `S₃` via two orbit counts,
  `3 ∣ |N_L(V_L)| = 12`, and `16 ∤ |G|`), `FourData.isSolvable_nrm_VL`;
* `FourData.card_nrm_eight`: `|N(E)| = 168` for every `E` of order `8` (Burnside fusion in the
  abelian Sylow `E`: `N(E)` is transitive on the `7` involutions; `N(E) ∩ C(x₀) = ⟨x₀⟩ × N_L(V_L)`).
-/

open Subgroup (conjugateBy conjugateBy_mul conjugateBy_one conj_mem_conjugateBy mem_conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep
open scoped MatrixGroups

namespace CDCompact.ReeStdProof

variable {G : Type} [Group G] {m : ℕ}

namespace InvData

variable (D : InvData G m)

/-- A four-group containing `x₀` is `{1, x₀, l, x₀ l}`, `l ∈ L` an involution. -/
lemma klein_form {V : Subgroup G} (hV : Subgroup.IsFourGroup V) (hx : D.x₀ ∈ V) :
    ∃ l ∈ D.L, orderOf l = 2 ∧ l ∈ V ∧
      ∀ y, y ∈ V ↔ (y = 1 ∨ y = D.x₀ ∨ y = l ∨ y = D.x₀ * l) := by
  obtain ⟨u, hu, hu1, hux⟩ := Subgroup.exists_mem_ne_ne_of_card_eq_four hV.1 1 D.x₀
  have hc : u ∈ Subgroup.centralizer ({D.x₀} : Set G) :=
    Subgroup.mem_centralizer_singleton_iff.mpr (Subgroup.mul_comm_of_forall_sq_eq_one
      (fun e he => (sq e).trans (hV.2 e he)) hu hx)
  obtain ⟨l, hl, hul⟩ := D.decomp hc
  have hlV : l ∈ V := by
    rcases hul with rfl | rfl
    · exact hu
    · have : l = D.x₀ * (D.x₀ * l) := by rw [← mul_assoc, D.x_mul_x, one_mul]
      rw [this]; exact V.mul_mem hx hu
  have hl1 : l ≠ 1 := by
    rintro rfl
    rcases hul with rfl | rfl
    · exact hu1 rfl
    · exact hux (mul_one _)
  have hlx : D.x₀ ≠ l := fun h => D.not_mem (h ▸ hl)
  refine ⟨l, hl, orderOf_eq_two_of_mul_self_eq_one (hV.2 l hlV) hl1, hlV, fun y => ⟨fun hy => ?_, fun hy => ?_⟩⟩
  · exact Subgroup.IsFourGroup.eq_one_or_of_mem hV hx hlV D.x_ne_one hl1 hlx hy
  · rcases hy with rfl | rfl | rfl | rfl
    · exact V.one_mem
    · exact hx
    · exact hlV
    · exact V.mul_mem hx hlV

lemma exists_conj_mem {V : Subgroup G} (hV : Subgroup.IsFourGroup V) : ∃ g : G, D.x₀ ∈ conjugateBy g V := by
  obtain ⟨t, ht, ht1, -⟩ := Subgroup.exists_mem_ne_ne_of_card_eq_four hV.1 1 1
  obtain ⟨g, hg⟩ := D.conj t (orderOf_eq_two_of_mul_self_eq_one (hV.2 t ht) ht1)
  exact ⟨g, hg ▸ conj_mem_conjugateBy ht⟩

include D in
/-- **One class of four-groups.** -/
theorem four_conj {V V' : Subgroup G} (hV : Subgroup.IsFourGroup V) (hV' : Subgroup.IsFourGroup V') :
    ∃ g : G, V' = conjugateBy g V := by
  obtain ⟨g, hg⟩ := D.exists_conj_mem hV
  obtain ⟨g', hg'⟩ := D.exists_conj_mem hV'
  obtain ⟨l, hl, hl2, -, hP⟩ := D.klein_form (hV.conjugateBy g) hg
  obtain ⟨l', hl', hl2', -, hP'⟩ := D.klein_form (hV'.conjugateBy g') hg'
  obtain ⟨h, hh, hhl⟩ := D.conj_L hl hl' hl2 hl2'
  have hhx : h * D.x₀ * h⁻¹ = D.x₀ := by rw [← D.comm_L hh]; group
  have key : conjugateBy h (conjugateBy g V) = conjugateBy g' V' := by
    ext y
    change y ∈ conjugateBy h (conjugateBy g V) ↔ _
    rw [mem_conjugateBy, hP, hP']
    have e : ∀ z : G, h⁻¹ * y * h = z ↔ y = h * z * h⁻¹ := fun z => by
      constructor
      · rintro rfl; group
      · rintro rfl; group
    rw [e, e, e, e]
    have e2 : h * (D.x₀ * l) * h⁻¹ = D.x₀ * l' := by
      calc h * (D.x₀ * l) * h⁻¹ = (h * D.x₀ * h⁻¹) * (h * l * h⁻¹) := by group
        _ = D.x₀ * l' := by rw [hhx, hhl]
    rw [hhx, hhl, e2, show h * 1 * h⁻¹ = 1 by group]
  refine ⟨g'⁻¹ * h * g, ?_⟩
  have e3 : conjugateBy (g'⁻¹ * h * g) V = conjugateBy g'⁻¹ (conjugateBy g' V') := by
    rw [conjugateBy_mul, conjugateBy_mul]; exact congrArg (conjugateBy g'⁻¹) key
  rw [← conjugateBy_mul, inv_mul_cancel, conjugateBy_one] at e3
  exact e3.symm

/-- `C(x₀) ⊓ C(l) = ⟨x₀⟩ ⊔ C_L(l)` for `l ∈ L`. -/
lemma cent_x_l {l : G} (hl : l ∈ D.L) :
    Subgroup.centralizer {D.x₀} ⊓ Subgroup.centralizer {l} =
      Subgroup.zpowers D.x₀ ⊔ (D.L ⊓ Subgroup.centralizer {l}) := by
  apply le_antisymm
  · intro y hy
    obtain ⟨hy1, hy2⟩ := Subgroup.mem_inf.mp hy
    obtain ⟨l', hl', rfl | rfl⟩ := D.decomp hy1
    · exact Subgroup.mem_sup_right (Subgroup.mem_inf.mpr ⟨hl', hy2⟩)
    · refine Subgroup.mul_mem _ (Subgroup.mem_sup_left (Subgroup.mem_zpowers _))
        (Subgroup.mem_sup_right (Subgroup.mem_inf.mpr ⟨hl', ?_⟩))
      rw [Subgroup.mem_centralizer_singleton_iff] at hy2 ⊢
      have hxl := D.comm_L hl
      have : D.x₀ * (l' * l) = D.x₀ * (l * l') := by
        calc D.x₀ * (l' * l) = D.x₀ * l' * l := by group
          _ = l * (D.x₀ * l') := hy2.eq
          _ = D.x₀ * (l * l') := by rw [← mul_assoc, ← hxl, mul_assoc]
      exact mul_left_cancel this
  · rw [sup_le_iff]
    constructor
    · rw [Subgroup.zpowers_le]
      exact ⟨Subgroup.mem_centralizer_singleton_iff.mpr rfl,
        Subgroup.mem_centralizer_singleton_iff.mpr (D.comm_L hl)⟩
    · intro y hy
      obtain ⟨hy, hy2⟩ := Subgroup.mem_inf.mp hy
      exact Subgroup.mem_inf.mpr ⟨D.le hy, hy2⟩

lemma card_cent_x_l {l : G} (hl : l ∈ D.L) (hl2 : orderOf l = 2) :
    Nat.card ↥(Subgroup.centralizer {D.x₀} ⊓ Subgroup.centralizer {l}) = 2 * (rq m + 1) := by
  rw [D.cent_x_l hl, Subgroup.card_sup_of_commute (fun a ha l' hl' => D.comm_zpowers_L a ha l'
    (Subgroup.mem_inf.mp hl').1)
    (by rw [eq_bot_iff, ← D.inf_bot]; exact inf_le_inf_left _ inf_le_left), D.card_zpowers,
    D.card_L_cent hl hl2]

lemma isSolvable_L_cent {l : G} (hl : l ∈ D.L) (hl2 : orderOf l = 2) :
    Group.IsSolvable ↥(D.L ⊓ Subgroup.centralizer {l}) := by
  have hφ : orderOf (D.φ ⟨l, hl⟩) = 2 := by
    rw [MulEquiv.orderOf_eq, Subgroup.orderOf_mk, hl2]
  have h4 : Fintype.card (Fq m) % 4 = 3 := by have := Fq_mod_eight m; omega
  obtain ⟨g, hg⟩ := PSL2.normalizer_zpowers_involution_of_mod_four_eq_three h4 hφ
  have hNp : Group.IsSolvable (PSL2.nonsplitNormalizer (Fq m)) :=
    Subgroup.isSolvable_of_comm_of_card_eq_two_mul PSL2.nonsplitTorus_le_normalizer
      PSL2.card_nonsplitNormalizer (fun _ hx _ hy => PSL2.nonsplitTorus_comm hx hy)
  have hcent : Group.IsSolvable (Subgroup.centralizer {D.φ ⟨l, hl⟩}) := by
    rw [centralizer_eq_normalizer_of_involution hφ, hg]
    exact Group.isSolvable_of_surjective
      (f := ((PSL2.nonsplitNormalizer (Fq m)).equivMapOfInjective _
        (MulEquiv.injective _)).toMonoidHom) (MulEquiv.surjective _)
  set X := (Subgroup.centralizer {l}).subgroupOf D.L
  have e : X.map D.φ.toMonoidHom = Subgroup.centralizer {D.φ ⟨l, hl⟩} := by
    ext y
    rw [Subgroup.mem_map_equiv, Subgroup.mem_subgroupOf,
      Subgroup.mem_centralizer_singleton_iff, Subgroup.mem_centralizer_singleton_iff]
    constructor
    · intro h
      have h' : D.φ.symm y * ⟨l, hl⟩ = ⟨l, hl⟩ * D.φ.symm y := Subtype.ext h
      have := congrArg D.φ h'
      simpa [commute_iff_eq] using this
    · intro h
      have := congrArg (fun z => ((D.φ.symm z : D.L) : G)) h
      simpa [commute_iff_eq] using this
  have h1 : Group.IsSolvable (X.map D.φ.toMonoidHom) := e ▸ hcent
  have h2 : Group.IsSolvable X := Group.isSolvable_of_surjective
    (f := (X.equivMapOfInjective D.φ.toMonoidHom D.φ.injective).symm.toMonoidHom)
    (MulEquiv.surjective _)
  rw [D.inf_eq_map]
  exact Group.isSolvable_of_surjective
    (f := (X.equivMapOfInjective D.L.subtype D.L.subtype_injective).toMonoidHom)
    (MulEquiv.surjective _)

lemma isSolvable_cent_x_l {l : G} (hl : l ∈ D.L) (hl2 : orderOf l = 2) :
    Group.IsSolvable ↥(Subgroup.centralizer {D.x₀} ⊓ Subgroup.centralizer {l}) := by
  rw [D.cent_x_l hl]
  set A := Subgroup.zpowers D.x₀
  set C := D.L ⊓ Subgroup.centralizer {l}
  have comm : ∀ (a : A) (c : C), Commute (A.subtype a) (C.subtype c) :=
    fun a c => D.comm_zpowers_L a a.2 c c.2.1
  have hr := MonoidHom.noncommCoprod_range A.subtype C.subtype comm
  rw [Subgroup.range_subtype, Subgroup.range_subtype] at hr
  have hA : Group.IsSolvable A := Group.isSolvable_of_comm fun a b => by
    obtain ⟨i, hi⟩ := Subgroup.mem_zpowers_iff.mp a.2
    obtain ⟨j, hj⟩ := Subgroup.mem_zpowers_iff.mp b.2
    apply Subtype.ext
    simp only [Subgroup.coe_mul, ← hi, ← hj]
    exact (Commute.zpow_zpow_self D.x₀ i j).eq
  have hC := D.isSolvable_L_cent hl hl2
  have hP : Group.IsSolvable (A × C) := by haveI := hA; haveI := hC; infer_instance
  rw [← hr]
  exact Group.isSolvable_of_surjective
    (f := (MonoidHom.noncommCoprod A.subtype C.subtype comm).rangeRestrict)
    (MonoidHom.rangeRestrict_surjective _)

include D in
/-- `|C(V)| = 2(q + 1)` for every four-group `V`. -/
lemma card_cent_four {V : Subgroup G} (hV : Subgroup.IsFourGroup V) :
    Nat.card (Subgroup.centralizer (V : Set G)) = 2 * (rq m + 1) ∧
      Group.IsSolvable (Subgroup.centralizer (V : Set G)) := by
  obtain ⟨g, hg⟩ := D.exists_conj_mem hV
  obtain ⟨l, hl, hl2, hlV, -⟩ := D.klein_form (hV.conjugateBy g) hg
  have hlx : D.x₀ ≠ l := fun h => D.not_mem (h ▸ hl)
  have hl1 : l ≠ 1 := by rintro rfl; rw [orderOf_one] at hl2; omega
  have hC := Subgroup.IsFourGroup.centralizer_eq_inf (hV.conjugateBy g) hg hlV D.x_ne_one hl1 hlx
  have he : Subgroup.centralizer ((conjugateBy g V : Subgroup G) : Set G) =
      mapE (MulAut.conj g) (Subgroup.centralizer (V : Set G)) :=
    centralizer_mapE (e := MulAut.conj g) V
  rw [hC] at he
  constructor
  · rw [← card_mapE (e := MulAut.conj g), ← he, D.card_cent_x_l hl hl2]
  · rw [← isSolvable_mapE (e := MulAut.conj g), ← he]
    exact D.isSolvable_cent_x_l hl hl2

end InvData

end CDCompact.ReeStdProof
