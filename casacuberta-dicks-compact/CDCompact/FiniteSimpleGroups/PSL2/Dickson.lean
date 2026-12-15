/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Centralizers
import CFSG.Dihedral.Glauberman.DicksonMaxList
import CDCompact.Shared.GroupTheory.Subgroup.Closure

/-!
# Dickson's theorem for `PSL₂(q)`, conjugacy form

From the isomorphism-type list of the vendored AxiomMath/CFSG
(`CFSG.Glauberman.Dickson.dickson_psl2_subgroup_list`) and the `PSL₂` core library:

* `PSL2.exists_root_quadratic`: every quadratic over `F` has a root in `E = 𝔽_{q²}` (`nsE F`);
* `PSL2.fixes_or_mem_conj_nonsplitTorus`: every element of `G = PSL₂(q)` fixes a point of `P¹(F)`
  or lies in a conjugate of the nonsplit torus `Tp` (a fixed point in `P¹(E) ∖ P¹(F)` is
  `SL₂(F)`-conjugate to `ω`);
* `PSL2.exists_fixed_of_isPGroup`: a `p`-subgroup fixes a point of `P¹(F)` (`q + 1 ≡ 1 (p)`);
* `PSL2.exists_le_conj_borel_of_normal_pGroup`: a subgroup normalizing a nontrivial
  `p`-subgroup lies in a conjugate of `B` (the fixed point is unique);
* `PSL2.normalizer_le_conj_of_cyclic`: the normalizer of a nontrivial cyclic `p′`-subgroup lies
  in a conjugate of `N` or of `Np`;
* **`PSL2.dickson_conj`** (Dickson, conjugacy form; [Hu, II.8.27], [OS02, Prop. 3.3]): every
  subgroup
  of `PSL₂(q)`, `q = p^k ≥ 4`, lies in a conjugate of `B`, `N` or `Np`, or is isomorphic to `A₄`,
  `S₄`, `A₅`, `PSL₂(p^j)` or `PGL₂(p^j)` (`1 ≤ j ∣ k`). `PGL₂` is Mathlib's
  `Matrix.ProjGenLinGroup (Fin 2)`, which unfolds to `CDCompact.PGL2`.
-/

open Subgroup (le_map_conj_iff map_conj_inv_map_conj map_conj_map_conj mem_conjugateBy)
open MulAction OnePoint Polynomial Matrix.ProjectiveSpecialLinearGroup
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PSL2

/-! ### Conjugation bookkeeping -/

section Generic

variable {G : Type*} [Group G]
end Generic

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

local notation "ι" => algebraMap F (nsE F)

attribute [local instance] nsAction

/-! ### Roots of quadratics in `E = 𝔽_{q²}` -/

theorem finrank_nsE : Module.finrank F (nsE F) = 2 := by
  rw [(AdjoinRoot.powerBasis (nsPoly_monic F).ne_zero).finrank, AdjoinRoot.powerBasis_dim,
    nsPoly_natDegree]

/-- Every quadratic `c X² + e X + f` (`c ≠ 0`) over `F` has a root in `E`. -/
theorem exists_root_quadratic {c e f : F} (hc : c ≠ 0) :
    ∃ z : nsE F, ι c * z ^ 2 + ι e * z + ι f = 0 := by
  set P : F[X] := C c * X ^ 2 + C e * X + C f with hP
  have hdeg : P.natDegree = 2 := Polynomial.natDegree_quadratic hc
  suffices h : ∃ z : nsE F, Polynomial.aeval z P = 0 by
    obtain ⟨z, hz⟩ := h
    refine ⟨z, ?_⟩
    simpa [hP, Algebra.smul_def] using hz
  by_cases hroot : ∃ x : F, P.IsRoot x
  · obtain ⟨x, hx⟩ := hroot
    exact ⟨ι x, by rw [Polynomial.aeval_algebraMap_apply, Polynomial.coe_aeval_eq_eval,
      hx.eq_zero, map_zero]⟩
  push_neg at hroot
  have hirr : Irreducible P :=
    Polynomial.irreducible_of_degree_le_three_of_not_isRoot (by rw [hdeg]; simp) hroot
  haveI : Fact (Irreducible P) := ⟨hirr⟩
  have h1 : Module.finrank F (AdjoinRoot P) = 2 := by
    rw [(AdjoinRoot.powerBasis hirr.ne_zero).finrank, AdjoinRoot.powerBasis_dim, hdeg]
  haveI : Module.Finite F (nsE F) := (AdjoinRoot.powerBasis (nsPoly_monic F).ne_zero).finite
  haveI : Finite (nsE F) := Module.finite_of_finite F
  obtain ⟨φ⟩ := FiniteField.nonempty_algHom_of_finrank_dvd (F := F) (K := AdjoinRoot P)
    (L := nsE F) (by rw [h1, finrank_nsE])
  exact ⟨φ (AdjoinRoot.root P), by
    rw [Polynomial.aeval_algHom_apply, AdjoinRoot.aeval_eq, AdjoinRoot.mk_self, map_zero]⟩

/-! ### Every element fixes a point of `P¹(F)` or lies in a conjugate of `Tp` -/

theorem mem_conj_nonsplitTorus_of_fix {A B : SL(2, F)}
    (h : A • (B • ((nsω F : nsE F) : OnePoint (nsE F))) = B • ((nsω F : nsE F) : OnePoint (nsE F))) :
    (A : PSL(2, F)) ∈ (nonsplitTorus F).map (MulAut.conj (B : PSL(2, F))).toMonoidHom := by
  rw [mem_conjugateBy]
  have hfix : (B⁻¹ * A * B) • ((nsω F : nsE F) : OnePoint (nsE F)) = (nsω F : nsE F) := by
    rw [mul_smul, mul_smul, h, inv_smul_smul]
  refine ⟨B⁻¹ * A * B, (smul_nsω_iff _).mp hfix, ?_⟩
  simp [map_mul, map_inv]

/-- **Every element of `PSL₂(q)` fixes a point of `P¹(F)` or lies in a conjugate of `Tp`.** -/
theorem fixes_or_mem_conj_nonsplitTorus (g : PSL(2, F)) :
    (∃ x : OnePoint F, g • x = x) ∨
      ∃ y : PSL(2, F), g ∈ (nonsplitTorus F).map (MulAut.conj y).toMonoidHom := by
  obtain ⟨A, rfl⟩ := mk_surjective g
  have hdet := SL_det A
  by_cases hc : A 1 0 = 0
  · exact Or.inl ⟨∞, (mk_smul_infty_eq_infty_iff A).mpr hc⟩
  by_cases hroot : ∃ x : F, A 1 0 * x ^ 2 + (A 1 1 - A 0 0) * x + (-A 0 1) = 0
  · obtain ⟨x, hx⟩ := hroot
    left
    refine ⟨(x : OnePoint F), ?_⟩
    show (A : PSL(2, F)) • (x : OnePoint F) = x
    rw [smul_def', OnePoint.smul_some_eq_ite]
    have hd : A 1 0 * x + A 1 1 ≠ 0 := by
      intro hd
      have hb : A 0 0 * x + A 0 1 = 0 := by linear_combination x * hd - hx
      have : A 1 1 = -(A 1 0 * x) := by linear_combination hd
      have h2 : A 0 1 = -(A 0 0 * x) := by linear_combination hb
      rw [this, h2] at hdet
      have : (0 : F) = 1 := by rw [← hdet]; ring
      exact zero_ne_one this
    simp only [Matrix.SpecialLinearGroup.coe_GL_coe_matrix, hd, if_false, coe_eq_coe]
    rw [div_eq_iff hd]
    linear_combination -hx
  · right
    push_neg at hroot
    obtain ⟨z, hz⟩ := exists_root_quadratic (e := A 1 1 - A 0 0) (f := -A 0 1) hc
    have notF : ∀ r : F, z ≠ ι r := by
      rintro r rfl
      apply hroot r
      apply (algebraMap F (nsE F)).injective
      simp only [map_add, map_mul, map_pow, map_sub, map_neg, map_zero] at hz ⊢
      exact hz
    have hd : ι (A 1 0) * z + ι (A 1 1) ≠ 0 := by
      intro hd
      apply notF (-(A 1 1) / A 1 0)
      have hc' : ι (A 1 0) ≠ 0 := (_root_.map_ne_zero _).mpr hc
      rw [map_div₀, map_neg]
      field_simp
      linear_combination hd
    have hfix : A • ((z : nsE F) : OnePoint (nsE F)) = z := by
      rw [ns_smul_coe, if_neg hd, coe_eq_coe, div_eq_iff hd]
      simp only [map_sub, map_neg] at hz
      linear_combination -hz
    obtain ⟨a, b, hab⟩ := nsE_decomp z
    have ha : a ≠ 0 := by
      rintro rfl
      apply notF b
      rw [hab, map_zero, zero_mul, zero_add]
    have horb : ((z : nsE F) : OnePoint (nsE F)) ∈
        MulAction.orbit SL(2, F) ((nsω F : nsE F) : OnePoint (nsE F)) := by
      rw [orbit_nsω]
      exact ⟨(Units.mk0 a ha, b), by simp [hab]⟩
    obtain ⟨B, hB⟩ := horb
    refine ⟨(B : PSL(2, F)), mem_conj_nonsplitTorus_of_fix ?_⟩
    have hB' : B • ((nsω F : nsE F) : OnePoint (nsE F)) = (z : OnePoint (nsE F)) := hB
    rw [hB', hfix]

/-! ### `p`-subgroups and Borel subgroups -/

theorem exists_le_conj_borel_of_fixed {H : Subgroup PSL(2, F)} {x : OnePoint F}
    (hx : ∀ h ∈ H, h • x = x) : ∃ g : PSL(2, F), H ≤ (borel F).map (MulAut.conj g).toMonoidHom := by
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq PSL(2, F) (∞ : OnePoint F) x
  refine ⟨g, ?_⟩
  rw [conj_borel, hg]
  exact hx

theorem card_onePoint_modEq : Nat.card (OnePoint F) ≡ 1 [MOD ringChar F] := by
  rw [card_onePoint]
  obtain ⟨m, hm⟩ := ringChar_dvd_card (F := F)
  rw [hm]
  exact ((Nat.modEq_iff_dvd' (by omega)).mpr ⟨m, by omega⟩).symm

/-- A `p`-subgroup of `PSL₂(q)` fixes a point of `P¹(F)`. -/
theorem exists_fixed_of_isPGroup {H : Subgroup PSL(2, F)} (hH : IsPGroup (ringChar F) H) :
    ∃ x : OnePoint F, ∀ h ∈ H, h • x = x := by
  have : Fact (ringChar F).Prime := ⟨CharP.char_is_prime F (ringChar F)⟩
  have hmod := hH.card_modEq_card_fixedPoints (OnePoint F)
  by_cases hne : (MulAction.fixedPoints H (OnePoint F)).Nonempty
  · obtain ⟨x, hx⟩ := hne
    exact ⟨x, fun h hh => hx ⟨h, hh⟩⟩
  · rw [Set.not_nonempty_iff_eq_empty] at hne
    have h0 : Nat.card (MulAction.fixedPoints H (OnePoint F)) = 0 := by
      rw [hne]; simp
    rw [h0] at hmod
    have h1 := card_onePoint_modEq (F := F)
    have := (h1.symm.trans hmod)
    have hp1 := (CharP.char_is_prime F (ringChar F)).one_lt
    rw [Nat.ModEq, Nat.zero_mod, Nat.mod_eq_of_lt hp1] at this
    exact absurd this one_ne_zero

theorem exists_le_conj_borel_of_isPGroup {H : Subgroup PSL(2, F)} (hH : IsPGroup (ringChar F) H) :
    ∃ g : PSL(2, F), H ≤ (borel F).map (MulAut.conj g).toMonoidHom := by
  obtain ⟨x, hx⟩ := exists_fixed_of_isPGroup hH
  exact exists_le_conj_borel_of_fixed hx

/-- A subgroup `H` normalizing a `p`-subgroup `E` of order divisible by `p` lies in a conjugate
of `B`: the fixed point of `E` is unique, hence fixed by `H`. -/
theorem exists_le_conj_borel_of_normal_pGroup {H E : Subgroup PSL(2, F)}
    (hE : IsPGroup (ringChar F) E) (hpE : ringChar F ∣ Nat.card E)
    (hHE : ∀ h ∈ H, ∀ e ∈ E, h * e * h⁻¹ ∈ E) :
    ∃ g : PSL(2, F), H ≤ (borel F).map (MulAut.conj g).toMonoidHom := by
  obtain ⟨x, hx⟩ := exists_fixed_of_isPGroup hE
  refine exists_le_conj_borel_of_fixed (x := x) fun h hh => ?_
  have hEy : E ≤ MulAction.stabilizer PSL(2, F) (h • x) := by
    intro e he
    show e • h • x = h • x
    have := hx _ (hHE _ (H.inv_mem hh) e he)
    rw [inv_inv, mul_smul, mul_smul, inv_smul_eq_iff] at this
    exact this
  exact (eq_of_fix_of_dvd_card hpE (fun e he => hx e he) hEy).symm

/-! ### Normalizers of nontrivial cyclic `p′`-subgroups -/

theorem coprime_ringChar_of_dvd {z : ℕ}
    (hz : z ∣ (Fintype.card F - 1) ∨ z ∣ (Fintype.card F + 1)) : Nat.Coprime z (ringChar F) := by
  have hp := CharP.char_is_prime F (ringChar F)
  rw [Nat.coprime_comm, hp.coprime_iff_not_dvd]
  intro hpz
  have hq := ringChar_dvd_card (F := F)
  have h1 := Fintype.one_lt_card (α := F)
  rcases hz with hz | hz
  · have h := Nat.dvd_sub hq (hpz.trans hz)
    rw [Nat.sub_sub_self h1.le] at h
    exact hp.one_lt.ne' (Nat.dvd_one.mp h)
  · have h := (Nat.dvd_add_right hq).mp (hpz.trans hz)
    exact hp.one_lt.ne' (Nat.dvd_one.mp h)

/-- **The normalizer of a nontrivial cyclic `p′`-subgroup lies in a conjugate of `N` or `Np`.** -/
theorem normalizer_le_conj_of_cyclic (hq : 4 ≤ Fintype.card F) {r : PSL(2, F)} (hr : r ≠ 1)
    (hcop : Nat.Coprime (orderOf r) (ringChar F)) :
    (∃ g : PSL(2, F), Subgroup.normalizer (Subgroup.zpowers r : Set PSL(2, F)) ≤
      (monomial F).map (MulAut.conj g).toMonoidHom) ∨
    (∃ g : PSL(2, F), Subgroup.normalizer (Subgroup.zpowers r : Set PSL(2, F)) ≤
      (nonsplitNormalizer F).map (MulAut.conj g).toMonoidHom) := by
  have hR1 : Subgroup.zpowers r ≠ ⊥ := by
    intro h; apply hr
    have : r ∈ (⊥ : Subgroup PSL(2, F)) := h ▸ Subgroup.mem_zpowers r
    exact Subgroup.mem_bot.mp this
  have hne : ∀ y : PSL(2, F), (Subgroup.zpowers r).map (MulAut.conj y).toMonoidHom ≠ ⊥ := by
    intro y h; apply hR1
    rw [← map_conj_inv_map_conj (Subgroup.zpowers r) y, h, Subgroup.map_bot]
  rcases fixes_or_mem_conj_nonsplitTorus r with ⟨x, hx⟩ | ⟨y, hy⟩
  · left
    obtain ⟨g, hg⟩ := exists_le_conj_borel_of_fixed (H := Subgroup.zpowers r) (x := x)
      (fun h hh => (Subgroup.zpowers_le (H := MulAction.stabilizer PSL(2, F) x)).mpr hx hh)
    have hR'B : (Subgroup.zpowers r).map (MulAut.conj g⁻¹).toMonoidHom ≤ borel F :=
      le_map_conj_iff.mp hg
    have hcard : Nat.card ((Subgroup.zpowers r).map (MulAut.conj g⁻¹).toMonoidHom) = orderOf r := by
      rw [Subgroup.card_map_of_injective (MulEquiv.injective _), Nat.card_zpowers]
    obtain ⟨g', hg', -⟩ := torus_unique (hne g⁻¹) hR'B (by rw [hcard]; exact hcop)
    refine ⟨g * g', ?_⟩
    have hRk : (Subgroup.zpowers r).map (MulAut.conj (g * g')⁻¹).toMonoidHom ≤ splitTorus F := by
      have h1 := le_map_conj_iff.mp hg'
      rwa [map_conj_map_conj, ← mul_inv_rev] at h1
    have hN := normalizer_le_monomial hq hRk (hne _)
    rw [Subgroup.normalizer_map_conj] at hN
    exact le_map_conj_iff.mpr hN
  · right
    refine ⟨y, ?_⟩
    have hle : (Subgroup.zpowers r).map (MulAut.conj y⁻¹).toMonoidHom ≤ nonsplitTorus F :=
      le_map_conj_iff.mp ((Subgroup.zpowers_le).mpr hy)
    have hN := normalizer_le_nonsplitNormalizer hle (hne y⁻¹)
    rw [Subgroup.normalizer_map_conj] at hN
    exact le_map_conj_iff.mpr hN

/-! ### Dihedral subgroups normalize their rotation subgroup -/

section Generic

variable {G : Type*} [Group G]

theorem dihedral_conj_r_one_mem {z : ℕ} (x : DihedralGroup z) :
    x * DihedralGroup.r 1 * x⁻¹ ∈ Subgroup.zpowers (DihedralGroup.r (1 : ZMod z)) := by
  rcases x with i | i
  · have : DihedralGroup.r i * DihedralGroup.r 1 * (DihedralGroup.r i)⁻¹ =
        DihedralGroup.r (1 : ZMod z) := by
      simp only [DihedralGroup.inv_r, DihedralGroup.r_mul_r]
      congr 1; ring
    rw [this]
    exact Subgroup.mem_zpowers _
  · have : DihedralGroup.sr i * DihedralGroup.r 1 * (DihedralGroup.sr i)⁻¹ =
        (DihedralGroup.r (1 : ZMod z))⁻¹ := by
      simp only [DihedralGroup.inv_sr, DihedralGroup.inv_r, DihedralGroup.sr_mul_r,
        DihedralGroup.sr_mul_sr]
      congr 1; ring
    rw [this]
    exact Subgroup.inv_mem _ (Subgroup.mem_zpowers _)

/-- A subgroup isomorphic to `D_z` normalizes a cyclic subgroup of order `z`. -/
theorem exists_rotation_of_dihedral {H : Subgroup G} {z : ℕ} (e : H ≃* DihedralGroup z) :
    ∃ r : G, orderOf r = z ∧ H ≤ Subgroup.normalizer (Subgroup.zpowers r : Set G) := by
  refine ⟨(e.symm (DihedralGroup.r 1) : G), ?_, Subgroup.le_normalizer_zpowers_of_forall_conj_mem fun x hx => ?_⟩
  · rw [Subgroup.orderOf_coe, MulEquiv.orderOf_eq, DihedralGroup.orderOf_r_one]
  · obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.mp (dihedral_conj_r_one_mem (e ⟨x, hx⟩))
    have h1 : (⟨x, hx⟩ : H) * e.symm (DihedralGroup.r 1) * (⟨x, hx⟩ : H)⁻¹ =
        (e.symm (DihedralGroup.r 1)) ^ n := by
      apply e.injective
      rw [map_zpow, map_mul, map_mul, map_inv, MulEquiv.apply_symm_apply, hn]
    have h2 := congrArg (fun y : H => (y : G)) h1
    simp only [Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_zpow] at h2
    rw [h2]
    exact Subgroup.zpow_mem_zpowers _ n

end Generic

/-! ### Dickson's theorem, conjugacy form -/

theorem ringChar_eq_of_card {p k : ℕ} [hp : Fact p.Prime] (hF : Fintype.card F = p ^ k)
    (hk : k ≠ 0) : ringChar F = p := by
  obtain ⟨n, hr, hn⟩ := FiniteField.card F (ringChar F)
  have hdvd : p ∣ ringChar F ^ (n : ℕ) := by
    rw [← hn, hF]; exact dvd_pow_self p hk
  exact ((Nat.prime_dvd_prime_iff_eq hp.out hr).mp (hp.out.dvd_of_dvd_pow hdvd)).symm

theorem gcd_dvd_card_add_one :
    Nat.gcd 2 (Fintype.card F - 1) ∣ Fintype.card F + 1 := by
  have h1 := Fintype.one_lt_card (α := F)
  have := Nat.dvd_add (Nat.gcd_dvd_right 2 (Fintype.card F - 1)) (Nat.gcd_dvd_left 2 (Fintype.card F - 1))
  rwa [show Fintype.card F - 1 + 2 = Fintype.card F + 1 by omega] at this

/-- **Dickson's theorem, conjugacy form** ([Hu, II.8.27], [OS02, Prop. 3.3]): every subgroup of
`PSL₂(q)`, `q = p^k ≥ 4`, lies in a conjugate of `B`, `N` or `Np`, or is isomorphic to `A₄`, `S₄`,
`A₅`, `PSL₂(p^j)` or `PGL₂(p^j)` with `1 ≤ j ∣ k`. -/
theorem dickson_conj {p k : ℕ} [hp : Fact p.Prime] (hF : Fintype.card F = p ^ k)
    (hq : 4 ≤ p ^ k) (H : Subgroup PSL(2, F)) :
    (∃ g : PSL(2, F), H ≤ (borel F).map (MulAut.conj g).toMonoidHom) ∨
    (∃ g : PSL(2, F), H ≤ (monomial F).map (MulAut.conj g).toMonoidHom) ∨
    (∃ g : PSL(2, F), H ≤ (nonsplitNormalizer F).map (MulAut.conj g).toMonoidHom) ∨
    Nonempty (H ≃* alternatingGroup (Fin 4)) ∨ Nonempty (H ≃* Equiv.Perm (Fin 4)) ∨
    Nonempty (H ≃* alternatingGroup (Fin 5)) ∨
    ∃ j, 1 ≤ j ∧ j ∣ k ∧
      (Nonempty (H ≃* PSL(2, GaloisField p j)) ∨
        Nonempty (H ≃* Matrix.ProjGenLinGroup (Fin 2) (GaloisField p j))) := by
  have hk : k ≠ 0 := by rintro rfl; simp at hq
  have hpF : ringChar F = p := ringChar_eq_of_card hF hk
  have hq' : 4 ≤ Fintype.card F := hF ▸ hq
  have hFn : Nat.card F = p ^ k := by rw [Nat.card_eq_fintype_card, hF]
  have hm0 : ∀ m : ℕ, m ∣ k → m ≠ 0 := by
    rintro m hm rfl
    exact hk (zero_dvd_iff.mp hm)
  have hdz : ∀ z : ℕ, (z ∣ (p ^ k + 1) / Nat.gcd 2 (p ^ k - 1) ∨
      z ∣ (p ^ k - 1) / Nat.gcd 2 (p ^ k - 1)) →
      z ∣ Fintype.card F - 1 ∨ z ∣ Fintype.card F + 1 := by
    intro z hz
    rw [← hF] at hz
    rcases hz with hz | hz
    · exact Or.inr (hz.trans (Nat.div_dvd_of_dvd gcd_dvd_card_add_one))
    · exact Or.inl (hz.trans (Nat.div_dvd_of_dvd (Nat.gcd_dvd_right _ _)))
  rcases CFSG.Glauberman.Dickson.dickson_psl2_subgroup_list hFn H with
    ⟨m, -, hcard, -⟩ | ⟨z, -, -, hcyc⟩ | ⟨z, hz2, hz, ⟨e⟩⟩ | ⟨-, hA4⟩ | ⟨-, hS4⟩ | ⟨-, hA5⟩ |
      ⟨m, t, hm1, -, -, -, E, C, hE, -, hEcard, -⟩ | ⟨m, hmf, hL⟩ | ⟨m, hmf, hG⟩
  · -- elementary abelian `p`-group
    left
    exact exists_le_conj_borel_of_isPGroup (hpF ▸ IsPGroup.of_card hcard)
  · -- cyclic
    obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := H)
    rcases fixes_or_mem_conj_nonsplitTorus (g : PSL(2, F)) with ⟨x, hx⟩ | ⟨y, hy⟩
    · left
      exact exists_le_conj_borel_of_fixed (x := x) fun h hh => Subgroup.le_of_forall_mem_zpowers
        (K := MulAction.stabilizer PSL(2, F) x) hg hx hh
    · right; right; left
      exact ⟨y, Subgroup.le_of_forall_mem_zpowers hg (Subgroup.map_mono nonsplitTorus_le_normalizer hy)⟩
  · -- dihedral
    obtain ⟨r, hr, hHr⟩ := exists_rotation_of_dihedral e
    have hr1 : r ≠ 1 := by
      rintro rfl; rw [orderOf_one] at hr; omega
    have hcop : Nat.Coprime (orderOf r) (ringChar F) := by
      rw [hr]; exact coprime_ringChar_of_dvd (hdz z hz)
    rcases normalizer_le_conj_of_cyclic hq' hr1 hcop with ⟨g, hg⟩ | ⟨g, hg⟩
    · exact Or.inr (Or.inl ⟨g, hHr.trans hg⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨g, hHr.trans hg⟩))
  · exact Or.inr (Or.inr (Or.inr (Or.inl hA4)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hS4))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl hA5)))))
  · -- `E ⋊ C`
    left
    have hE' : Nat.card (E.map H.subtype) = p ^ m := by
      rw [Subgroup.card_map_of_injective H.subtype_injective, hEcard]
    refine exists_le_conj_borel_of_normal_pGroup (E := E.map H.subtype)
      (hpF ▸ IsPGroup.of_card hE') (by rw [hE', hpF]; exact dvd_pow_self p (by omega)) ?_
    rintro h hh _ ⟨e0, he0, rfl⟩
    exact ⟨⟨h, hh⟩ * e0 * ⟨h, hh⟩⁻¹, hE.conj_mem e0 he0 _, rfl⟩
  · -- `PSL₂(p^m)`
    right; right; right; right; right; right
    exact ⟨m, Nat.one_le_iff_ne_zero.mpr (hm0 m hmf), hmf, Or.inl hL⟩
  · -- `PGL₂(p^m)`
    right; right; right; right; right; right
    have hmk : m ∣ k := (dvd_mul_left m 2).trans hmf
    exact ⟨m, Nat.one_le_iff_ne_zero.mpr (hm0 m hmk), hmk, Or.inr hG⟩

end PSL2

end
