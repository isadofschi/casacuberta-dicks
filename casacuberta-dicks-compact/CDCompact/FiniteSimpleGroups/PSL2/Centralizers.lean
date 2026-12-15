/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.NonsplitTorus
import CDCompact.Shared.GroupTheory.Subgroup.Dihedral
import CDCompact.Shared.GroupTheory.Subgroup.MapConj
import CDCompact.Shared.GroupTheory.Subgroup.Normalizer
import CDCompact.Shared.GroupTheory.Subgroup.Involution
import CDCompact.Shared.GroupTheory.SylowConj
import CDCompact.Shared.FieldTheory.Finite.GaloisField

/-!
# `PSL₂(q)`: normalizers of subgroups of the tori, centralizers of involutions

In `G = PSL(2, F)`, `q = |F|`:

* `PSL2.normalizer_le_monomial`: a nontrivial subgroup `R ≤ T` has `N_G(R) ≤ N` (`q ≥ 4`);
* `PSL2.normalizer_le_nonsplitNormalizer`: a nontrivial subgroup `R ≤ Tp` has `N_G(R) ≤ Np`;
* `PSL2.normalizer_zpowers_unipotent` (`normalizer_c`, `q` even): `N(⟨c⟩) = S` for `1 ≠ c ∈ S`;
* `PSL2.normalizer_zpowers_involution_of_mod_four_eq_one` / `..._three` (`normalizer_c`, `q` odd):
  for an involution `c`, `N(⟨c⟩)` is a conjugate of `N` (`q ≡ 1 (4)`) resp. of `Np`
  (`q ≡ 3 (4)`), i.e. of `D₊`;
* `Subgroup.inf_normalizer_zpowers_eq_of_forall_conj_eq_inv` (generic) and its instances
  `PSL2.monomial_inf_normalizer_zpowers`, `PSL2.nonsplitNormalizer_inf_normalizer_zpowers`
  (`Dminus_cent`): in a dihedral group `D = A ∪ A w` with `|A|` odd, `D ⊓ N(⟨x⟩) = ⟨x⟩` for every
  involution `x ∈ D`.
-/

open Matrix MulAction OnePoint Matrix.ProjectiveSpecialLinearGroup
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PSL2

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

/-! ### Normalizers of nontrivial subgroups of the tori -/

/-- A nontrivial subgroup of `T` has normalizer inside `N` (`q ≥ 4`). -/
theorem normalizer_le_monomial (hq : 4 ≤ Fintype.card F) {R : Subgroup PSL(2, F)}
    (hR : R ≤ splitTorus F) (hR1 : R ≠ ⊥) :
    Subgroup.normalizer (R : Set PSL(2, F)) ≤ monomial F := by
  intro g hg
  obtain ⟨⟨t, htR⟩, ht1'⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hR1
  have ht1 : t ≠ 1 := fun e => ht1' (Subtype.ext e)
  have ht : t ∈ splitTorus F := hR htR
  have hc' : g⁻¹ * t * g⁻¹⁻¹ ∈ R :=
    (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hg) t).mp htR
  rw [inv_inv] at hc'
  have hc : g⁻¹ * t * g ∈ splitTorus F := hR hc'
  rw [mem_monomial_iff hq]
  have e0 : t • (g • ((0 : F) : OnePoint F)) = g • ((0 : F) : OnePoint F) := by
    have this : (g⁻¹ * t * g) • ((0 : F) : OnePoint F) = (0 : F) := hc.2
    rw [mul_smul, mul_smul, inv_smul_eq_iff] at this
    exact this
  have ei : t • (g • (∞ : OnePoint F)) = g • (∞ : OnePoint F) := by
    have this : (g⁻¹ * t * g) • (∞ : OnePoint F) = ∞ := hc.1
    rw [mul_smul, mul_smul, inv_smul_eq_iff] at this
    exact this
  have hne : g • ((0 : F) : OnePoint F) ≠ g • (∞ : OnePoint F) := by
    rw [Ne, smul_left_cancel_iff]
    exact coe_ne_infty 0
  rcases eq_zero_or_infty_of_mem_splitTorus ht ht1 e0 with h0 | h0 <;>
    rcases eq_zero_or_infty_of_mem_splitTorus ht ht1 ei with hi | hi
  · exact absurd (h0.trans hi.symm) hne
  · exact Or.inl ⟨h0, hi⟩
  · exact Or.inr ⟨h0, hi⟩
  · exact absurd (h0.trans hi.symm) hne

attribute [local instance] nsAction

/-- If a non-central `A ∈ nonsplitSL` has `g⁻¹ A g ∈ nonsplitSL`, then `g` normalizes
`nonsplitSL`. -/
theorem mem_normalizer_nonsplitSL_of_conj {A g : SL(2, F)} (hA : A ∈ nonsplitSL F)
    (hAZ : A ∉ Subgroup.center SL(2, F)) (hc : g⁻¹ * A * g ∈ nonsplitSL F) :
    g ∈ Subgroup.normalizer (nonsplitSL F : Set SL(2, F)) := by
  rw [mem_normalizer_nonsplitSL_iff]
  have hfix : A • (g • ((nsω F : nsE F) : OnePoint (nsE F))) =
      g • ((nsω F : nsE F) : OnePoint (nsE F)) := by
    have := (smul_nsω_iff _).mpr hc
    rw [mul_smul, mul_smul, inv_smul_eq_iff] at this
    exact this
  have h1 := (smul_nsω_iff A).mpr hA
  have h2 := (smul_nsω'_iff A).mpr hA
  by_cases e1 : g • ((nsω F : nsE F) : OnePoint (nsE F)) = (nsω F : nsE F)
  · exact Or.inl ((smul_nsω_iff g).mp e1)
  by_cases e2 : g • ((nsω F : nsE F) : OnePoint (nsE F)) = (nsω' F : nsE F)
  · right
    rw [← smul_nsω_iff, mul_smul, e2, nsWSL_smul_nsω']
  · exact (ns_eq_of_fix_three hAZ (fun h => nsω_ne_nsω' (coe_eq_coe.mp h)) (Ne.symm e1)
      (Ne.symm e2) h1 h2 hfix).elim

theorem mem_nonsplitSL_of_mk_mem {A : SL(2, F)} (h : (A : PSL(2, F)) ∈ nonsplitTorus F) :
    A ∈ nonsplitSL F := by
  have hker : (mk (F := F)).ker ≤ nonsplitSL F := by
    rw [ker_mk]; exact center_le_nonsplitSL
  rw [← Subgroup.comap_map_eq_self hker]
  exact h

/-- A nontrivial subgroup of `Tp` has normalizer inside `Np`. -/
theorem normalizer_le_nonsplitNormalizer {R : Subgroup PSL(2, F)} (hR : R ≤ nonsplitTorus F)
    (hR1 : R ≠ ⊥) : Subgroup.normalizer (R : Set PSL(2, F)) ≤ nonsplitNormalizer F := by
  intro x hx
  obtain ⟨⟨r, hrR⟩, hr1'⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hR1
  have hr1 : r ≠ 1 := fun e => hr1' (Subtype.ext e)
  obtain ⟨A, rfl⟩ := mk_surjective r
  obtain ⟨g, rfl⟩ := mk_surjective x
  have hA : A ∈ nonsplitSL F := mem_nonsplitSL_of_mk_mem (hR hrR)
  have hAZ : A ∉ Subgroup.center SL(2, F) := by
    rw [← mk_eq_one_iff]; exact hr1
  have hc' : (mk g)⁻¹ * mk A * (mk g)⁻¹⁻¹ ∈ R :=
    (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hx) (mk A)).mp hrR
  rw [inv_inv, ← map_inv, ← map_mul, ← map_mul] at hc'
  have hc : g⁻¹ * A * g ∈ nonsplitSL F := mem_nonsplitSL_of_mk_mem (hR hc')
  rw [nonsplitNormalizer_eq]
  exact ⟨g, mem_normalizer_nonsplitSL_of_conj hA hAZ hc, rfl⟩

/-! ### `normalizer_c`, `q` even -/

theorem unipotent_comm {s s' : PSL(2, F)} (hs : s ∈ unipotent F) (hs' : s' ∈ unipotent F) :
    s * s' = s' * s := by
  obtain ⟨x, rfl⟩ := mem_unipotent_iff.mp hs
  obtain ⟨y, rfl⟩ := mem_unipotent_iff.mp hs'
  rw [← AddChar.map_add_eq_mul, ← AddChar.map_add_eq_mul, add_comm]

/-- **`normalizer_c`, `q` even**: for `1 ≠ c ∈ S`, `N(⟨c⟩) = S`. -/
theorem normalizer_zpowers_unipotent (h2 : ringChar F = 2) {c : PSL(2, F)} (hc : c ∈ unipotent F)
    (hc1 : c ≠ 1) : Subgroup.normalizer (Subgroup.zpowers c : Set PSL(2, F)) = unipotent F := by
  obtain ⟨y, rfl⟩ := mem_unipotent_iff.mp hc
  have hy : y ≠ 0 := by
    rintro rfl
    exact hc1 (AddChar.map_zero_eq_one _)
  have hcc : upperRightHom y * upperRightHom y = (1 : PSL(2, F)) := by
    rw [← AddChar.map_add_eq_mul, ← two_mul, two_eq_zero_of_ringChar h2, zero_mul,
      AddChar.map_zero_eq_one]
  apply le_antisymm
  · intro x hx
    have hxc := Subgroup.conj_eq_of_mem_normalizer_zpowers_of_mul_self_eq_one hcc hc1 hx
    -- `x` fixes `∞`, the unique fixed point of `c`
    have hxB : x ∈ borel F := by
      have h : upperRightHom y • (x • (∞ : OnePoint F)) = x • (∞ : OnePoint F) := by
        conv_lhs => rw [← hxc]
        rw [mul_smul, mul_smul, inv_smul_smul, upperRightHom_smul_infty]
      exact eq_infty_of_upperRightHom_smul hy h
    obtain ⟨z, hz⟩ := exists_unipotent_mul_splitTorus hxB
    obtain ⟨t, ht⟩ : ∃ t, t = (upperRightHom z)⁻¹ * x := ⟨_, rfl⟩
    rw [← ht] at hz
    have htc : t * upperRightHom y * t⁻¹ = upperRightHom y := by
      have hu : (upperRightHom z)⁻¹ * upperRightHom y * upperRightHom z = upperRightHom y := by
        rw [mul_assoc, unipotent_comm (upperRightHom_mem_unipotent y)
          (upperRightHom_mem_unipotent z), ← mul_assoc, inv_mul_cancel, one_mul]
      calc t * upperRightHom y * t⁻¹
          = (upperRightHom z)⁻¹ * (x * upperRightHom y * x⁻¹) * upperRightHom z := by
            rw [ht]; group
        _ = upperRightHom y := by rw [hxc, hu]
    have ht1 : t = 1 := by
      by_contra ht1
      have hfix : t • (upperRightHom y • ((0 : F) : OnePoint F)) =
          upperRightHom y • ((0 : F) : OnePoint F) := by
        have hcomm : t * upperRightHom y = upperRightHom y * t := by
          calc t * upperRightHom y = t * upperRightHom y * t⁻¹ * t := by group
            _ = upperRightHom y * t := by rw [htc]
        rw [smul_smul, hcomm, mul_smul, hz.2]
      rcases eq_zero_or_infty_of_mem_splitTorus hz ht1 hfix with h | h
      · rw [upperRightHom_smul_coe, coe_eq_coe, zero_add] at h
        exact hy h
      · rw [upperRightHom_smul_coe] at h
        exact coe_ne_infty _ h
    have : x = upperRightHom z := by
      rw [ht, inv_mul_eq_one] at ht1
      exact ht1.symm
    rw [this]
    exact upperRightHom_mem_unipotent z
  · intro x hx
    exact Subgroup.mem_normalizer_zpowers_of_commute (unipotent_comm hx (upperRightHom_mem_unipotent y))

/-! ### `normalizer_c`, `q` odd -/

theorem splitTorus_comm {s t : PSL(2, F)} (hs : s ∈ splitTorus F) (ht : t ∈ splitTorus F) :
    s * t = t * s :=
  Subgroup.mul_comm_of_forall_conj_eq_inv (fun _ h => weyl_conj_of_mem_splitTorus h) hs ht

theorem nonsplitTorus_comm {s t : PSL(2, F)} (hs : s ∈ nonsplitTorus F)
    (ht : t ∈ nonsplitTorus F) : s * t = t * s :=
  Subgroup.mul_comm_of_forall_conj_eq_inv (fun _ h => nsW_conj_of_mem h) hs ht

/-- An involution `c₀ ∈ T` has `N(⟨c₀⟩) = N` (`q ≥ 4`). -/
theorem normalizer_zpowers_of_mem_splitTorus (hq : 4 ≤ Fintype.card F) {c : PSL(2, F)}
    (hcT : c ∈ splitTorus F) (hc2 : orderOf c = 2) :
    Subgroup.normalizer (Subgroup.zpowers c : Set PSL(2, F)) = monomial F := by
  have hc1 : c ≠ 1 := by
    rintro rfl; rw [orderOf_one] at hc2; exact absurd hc2 (by norm_num)
  have hcc := mul_self_eq_one_of_orderOf_eq_two hc2
  apply le_antisymm
  · refine normalizer_le_monomial hq ((Subgroup.zpowers_le).mpr hcT) ?_
    intro h
    apply hc1
    have : c ∈ (⊥ : Subgroup PSL(2, F)) := h ▸ Subgroup.mem_zpowers c
    exact (Subgroup.mem_bot).mp this
  · intro x hx
    apply Subgroup.mem_normalizer_zpowers_of_commute
    rcases (mem_monomial_iff' hq).mp hx with h | h
    · exact splitTorus_comm h hcT
    · -- `x w ∈ T`, so `x c x⁻¹ = c⁻¹ = c`
      have hw := weyl_conj_of_mem_splitTorus hcT
      have hinv : c⁻¹ = c := inv_eq_of_mul_eq_one_right hcc
      rw [hinv] at hw
      have hxw : (x * weyl F) * c = c * (x * weyl F) := splitTorus_comm h hcT
      have hx' : x = (x * weyl F) * weyl F := by rw [mul_assoc, weyl_mul_self, mul_one]
      have hwc : weyl F * c = c * weyl F := by
        calc weyl F * c = weyl F * c * (weyl F)⁻¹ * weyl F := by group
          _ = c * weyl F := by rw [hw]
      rw [hx', mul_assoc, hwc, ← mul_assoc, hxw, mul_assoc]

/-- An involution `c₀ ∈ Tp` has `N(⟨c₀⟩) = Np`. -/
theorem normalizer_zpowers_of_mem_nonsplitTorus {c : PSL(2, F)} (hcT : c ∈ nonsplitTorus F)
    (hc2 : orderOf c = 2) :
    Subgroup.normalizer (Subgroup.zpowers c : Set PSL(2, F)) = nonsplitNormalizer F := by
  have hc1 : c ≠ 1 := by
    rintro rfl; rw [orderOf_one] at hc2; exact absurd hc2 (by norm_num)
  have hcc := mul_self_eq_one_of_orderOf_eq_two hc2
  apply le_antisymm
  · refine normalizer_le_nonsplitNormalizer ((Subgroup.zpowers_le).mpr hcT) ?_
    intro h
    apply hc1
    have : c ∈ (⊥ : Subgroup PSL(2, F)) := h ▸ Subgroup.mem_zpowers c
    exact (Subgroup.mem_bot).mp this
  · intro x hx
    apply Subgroup.mem_normalizer_zpowers_of_commute
    rcases mem_nonsplitNormalizer_iff.mp hx with h | h
    · exact nonsplitTorus_comm h hcT
    · have hw := nsW_conj_of_mem hcT
      have hinv : c⁻¹ = c := inv_eq_of_mul_eq_one_right hcc
      rw [hinv] at hw
      have hxw : (x * nsW F) * c = c * (x * nsW F) := nonsplitTorus_comm h hcT
      have hx' : x = (x * nsW F) * nsW F := by rw [mul_assoc, nsW_mul_self, mul_one]
      have hwc : nsW F * c = c * nsW F := by
        calc nsW F * c = nsW F * c * (nsW F)⁻¹ * nsW F := by group
          _ = c * nsW F := by rw [hw]
      rw [hx', mul_assoc, hwc, ← mul_assoc, hxw, mul_assoc]

/-- Transport along the single class of involutions. -/
theorem normalizer_zpowers_conj {c c₀ : PSL(2, F)} (hc : orderOf c = 2) (hc₀ : orderOf c₀ = 2) :
    ∃ g : PSL(2, F), Subgroup.normalizer (Subgroup.zpowers c : Set PSL(2, F)) =
      (Subgroup.normalizer (Subgroup.zpowers c₀ : Set PSL(2, F))).map
        (MulAut.conj g).toMonoidHom := by
  obtain ⟨g, hg⟩ := involution_conj hc₀ hc
  refine ⟨g, ?_⟩
  rw [← Subgroup.normalizer_map_conj, Subgroup.zpowers_map_conj, hg]

/-- **`normalizer_c`, `q ≡ 1 (4)`**: the normalizer of an involution is a conjugate of `N`. -/
theorem normalizer_zpowers_involution_of_mod_four_eq_one (hq : 4 ≤ Fintype.card F)
    (h4 : Fintype.card F % 4 = 1) {c : PSL(2, F)} (hc : orderOf c = 2) :
    ∃ g : PSL(2, F), Subgroup.normalizer (Subgroup.zpowers c : Set PSL(2, F)) =
      (monomial F).map (MulAut.conj g).toMonoidHom := by
  have hT := card_splitTorus (F := F)
  have hd : Nat.gcd 2 (Fintype.card F - 1) = 2 := by
    rw [gcd_two_eq, if_pos (by omega : (Fintype.card F - 1) % 2 = 0)]
  rw [hd] at hT
  obtain ⟨c₀, hc₀T, hc₀⟩ := Subgroup.exists_mem_orderOf_eq_two_of_even_card (H := splitTorus F)
    (by rw [Nat.even_iff]; omega)
  obtain ⟨g, hg⟩ := normalizer_zpowers_conj hc hc₀
  exact ⟨g, by rw [hg, normalizer_zpowers_of_mem_splitTorus hq hc₀T hc₀]⟩

/-- **`normalizer_c`, `q ≡ 3 (4)`**: the normalizer of an involution is a conjugate of `Np`. -/
theorem normalizer_zpowers_involution_of_mod_four_eq_three
    (h4 : Fintype.card F % 4 = 3) {c : PSL(2, F)} (hc : orderOf c = 2) :
    ∃ g : PSL(2, F), Subgroup.normalizer (Subgroup.zpowers c : Set PSL(2, F)) =
      (nonsplitNormalizer F).map (MulAut.conj g).toMonoidHom := by
  have hT := card_nonsplitTorus (F := F)
  have hd : Nat.gcd 2 (Fintype.card F - 1) = 2 := by
    rw [gcd_two_eq, if_pos (by omega : (Fintype.card F - 1) % 2 = 0)]
  rw [hd] at hT
  obtain ⟨c₀, hc₀T, hc₀⟩ := Subgroup.exists_mem_orderOf_eq_two_of_even_card (H := nonsplitTorus F)
    (by rw [Nat.even_iff]; omega)
  obtain ⟨g, hg⟩ := normalizer_zpowers_conj hc hc₀
  exact ⟨g, by rw [hg, normalizer_zpowers_of_mem_nonsplitTorus hc₀T hc₀]⟩

/-! ### `Dminus_cent` -/

/-- `N ⊓ N(⟨x⟩) = ⟨x⟩` for an involution `x ∈ N`, when `|T|` is odd. -/
theorem monomial_inf_normalizer_zpowers (hq : 4 ≤ Fintype.card F)
    (hodd : Odd (Nat.card (splitTorus F))) {x : PSL(2, F)} (hx : x ∈ monomial F)
    (hx2 : orderOf x = 2) :
    monomial F ⊓ Subgroup.normalizer (Subgroup.zpowers x : Set PSL(2, F)) =
      Subgroup.zpowers x :=
  Subgroup.inf_normalizer_zpowers_eq_of_forall_conj_eq_inv (fun _ ht => weyl_conj_of_mem_splitTorus ht) weyl_mul_self
    hodd (fun _ h => (mem_monomial_iff' hq).mp h) hx hx2

/-- `Np ⊓ N(⟨x⟩) = ⟨x⟩` for an involution `x ∈ Np`, when `|Tp|` is odd. -/
theorem nonsplitNormalizer_inf_normalizer_zpowers (hodd : Odd (Nat.card (nonsplitTorus F)))
    {x : PSL(2, F)} (hx : x ∈ nonsplitNormalizer F) (hx2 : orderOf x = 2) :
    nonsplitNormalizer F ⊓ Subgroup.normalizer (Subgroup.zpowers x : Set PSL(2, F)) =
      Subgroup.zpowers x :=
  Subgroup.inf_normalizer_zpowers_eq_of_forall_conj_eq_inv (fun _ ht => nsW_conj_of_mem ht) nsW_mul_self hodd
    (fun _ h => mem_nonsplitNormalizer_iff.mp h) hx hx2

end PSL2

end
