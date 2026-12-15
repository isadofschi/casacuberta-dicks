/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.GroupTheory.Subgroup.MulEquiv
import CDCompact.Shared.GroupTheory.Sylow
import CDCompact.FiniteSimpleGroups.Data.OSListData
import CDCompact.FiniteSimpleGroups.Data.Groups
import Mathlib.GroupTheory.Sylow
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Analysis.Complex.Basic
import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Generated
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Eleven
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Twelve.Basic
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.TwentyTwo.Basic
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyThree
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyFour.PermutationModel
import CDCompact.FiniteSimpleGroups.PSL2.Data.Even
import CDCompact.FiniteSimpleGroups.PSL2.Data.Odd
import CDCompact.FiniteSimpleGroups.Suzuki.Data.Main

/-!
# Small group-theoretic facts about the group data structures

* every element of a group with `OSGroupCore` lies in a conjugate of some `M i`;
* transport of `OSGroupCore`, `PSL2EvenData`, `PSL2OddData`, `SuzukiData` along `G ≃* G'`;
* the data on an abstract group isomorphic to the concrete group.
-/

open Subgroup (conjugateBy conjugateBy_map_equiv exists_map_equiv_eq_conjugateBy_iff)
open Subgroup (IsMaxSolvable)

namespace CDCompact.OSExamples


/-! ### Existence of maximal solvable overgroups -/

section Max

variable {G : Type} [Group G]

theorem OSGroupCore.exists_conj_mem [Finite G] {n k : ℕ} {B : Subgroup G} {M : Fin n → Subgroup G}
    {Hc : Fin k → Subgroup G} (h : OSGroupCore G B M Hc) (g : G) :
    ∃ (i : Fin n) (a : G), a * g * a⁻¹ ∈ M i := by
  have : Group.IsSolvable (Subgroup.zpowers g) := inferInstance
  obtain ⟨L, hgL, hL⟩ := Subgroup.exists_isMaxSolvable_ge (S := Subgroup.zpowers g) inferInstance
  obtain ⟨i, a, rfl⟩ := h.cover L hL
  have hg : g ∈ conjugateBy a (M i) := hgL (Subgroup.mem_zpowers g)
  obtain ⟨x, hx, hxg⟩ := Subgroup.mem_map.1 hg
  refine ⟨i, a⁻¹, ?_⟩
  have : x = a⁻¹ * g * a⁻¹⁻¹ := by
    rw [← hxg]; simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]; group
  rwa [← this]

end Max

/-! ### Transport along isomorphisms -/

section Transport

variable {G G' : Type} [Group G] [Group G'] (e : G ≃* G')

/-- Transport of `OSGroupCore` along an isomorphism. -/
theorem OSGroupCore.ofMulEquiv {n k : ℕ} {B : Subgroup G} {M : Fin n → Subgroup G}
    {Hc : Fin k → Subgroup G} (h : OSGroupCore G B M Hc) :
    OSGroupCore G' (B.map e.toMonoidHom) (fun i => (M i).map e.toMonoidHom)
      (fun j => (Hc j).map e.toMonoidHom) where
  simple := by
    haveI := h.simple
    exact e.symm.isSimpleGroup
  not_solv := fun hs => h.not_solv
    (Group.isSolvable_of_surjective (f := e.symm.toMonoidHom) e.symm.surjective)
  inv_conj := by
    intro x y hx hy
    obtain ⟨g, hg⟩ := h.inv_conj (e.symm x) (e.symm y)
      (by rwa [MulEquiv.orderOf_eq]) (by rwa [MulEquiv.orderOf_eq])
    refine ⟨e g, e.symm.injective ?_⟩
    simpa using hg
  B_coatom := (OrderIso.isCoatom_iff e.mapSubgroup B).2 h.B_coatom
  maxSolv := fun i => (Subgroup.isMaxSolvable_map_equiv_iff e _).2 (h.maxSolv i)
  cover := by
    intro L hL
    obtain ⟨L0, rfl⟩ := e.mapSubgroup.surjective L
    have hL0 : L0.map e.toMonoidHom = e.mapSubgroup L0 := rfl
    rw [← hL0] at hL
    obtain ⟨i, g, rfl⟩ := h.cover L0 ((Subgroup.isMaxSolvable_map_equiv_iff e _).1 hL)
    exact ⟨i, e g, by rw [← hL0, conjugateBy_map_equiv]⟩
  nonconj := by
    intro g' i j hg
    obtain ⟨g, rfl⟩ := e.surjective g'
    rw [conjugateBy_map_equiv, (Subgroup.map_injective e.injective).eq_iff] at hg
    exact h.nonconj g i j hg
  inter := by
    intro 𝓜' hne hmax hnot
    set S := e.mapSubgroup with hSdef
    have hSapp : ∀ H, S H = H.map e.toMonoidHom := fun H => rfl
    set 𝓜 : Set (Subgroup G) := S.symm '' 𝓜' with h𝓜
    have hS : S (sInf 𝓜) = sInf 𝓜' := by
      have : sInf 𝓜 = S.symm (sInf 𝓜') := by
        rw [h𝓜, sInf_image, OrderIso.map_sInf]
      rw [this]; simp
    have hmax' : ∀ L ∈ 𝓜, IsMaxSolvable L := by
      rintro _ ⟨L', hL', rfl⟩
      have := hmax L' hL'
      rw [← S.apply_symm_apply L', hSapp] at this
      exact (Subgroup.isMaxSolvable_map_equiv_iff e _).1 this
    have hnot' : ¬ IsMaxSolvable (sInf 𝓜) := by
      intro hm
      apply hnot
      rw [← hS, hSapp]
      exact (Subgroup.isMaxSolvable_map_equiv_iff e _).2 hm
    rcases h.inter 𝓜 (hne.image _) hmax' hnot' with h0 | ⟨j, g, hj⟩
    · left
      rw [← hS, h0]
      exact map_bot _
    · right
      refine ⟨j, e g, ?_⟩
      rw [← hS, hj, hSapp, conjugateBy_map_equiv]
  Hc_comm := by
    intro j x y hx hy
    rw [Subgroup.mem_map_equiv] at hx hy
    apply e.symm.injective
    simpa using h.Hc_comm j _ _ hx hy

theorem evenMax_map (B Dm Dp : Subgroup G) :
    evenMax (B.map e.toMonoidHom) (Dm.map e.toMonoidHom) (Dp.map e.toMonoidHom) =
      fun i => (evenMax B Dm Dp i).map e.toMonoidHom := by
  funext i; fin_cases i <;> rfl

theorem evenCands_map (T : Subgroup G) (c : G) :
    evenCands (T.map e.toMonoidHom) (e c) =
      fun i => (evenCands T c i).map e.toMonoidHom := by
  funext i; fin_cases i
  · rfl
  · exact (Subgroup.map_equiv_zpowers e c).symm

/-- Transport of `PSL2EvenData` along an isomorphism. -/
def PSL2EvenData.ofMulEquiv {q : ℕ} (D : PSL2EvenData G q) (e : G ≃* G') :
    PSL2EvenData G' q where
  B := D.B.map e.toMonoidHom
  U := D.U.map e.toMonoidHom
  T := D.T.map e.toMonoidHom
  Dm := D.Dm.map e.toMonoidHom
  Dp := D.Dp.map e.toMonoidHom
  c := e D.c
  card_B := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_B
  card_U := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_U
  card_T := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_T
  card_Dm := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_Dm
  card_Dp := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_Dp
  order_c := by rw [MulEquiv.orderOf_eq]; exact D.order_c
  U_le_B := Subgroup.map_mono D.U_le_B
  T_le_B := Subgroup.map_mono D.T_le_B
  c_mem_U := (Subgroup.apply_mem_map_equiv_iff e).2 D.c_mem_U
  normalizer_T := by rw [← Subgroup.map_equiv_normalizer_eq, D.normalizer_T]
  normalizer_c := by rw [← Subgroup.map_equiv_zpowers, ← Subgroup.map_equiv_normalizer_eq,
      D.normalizer_c]
  B_inf_Dm := by rw [← Subgroup.map_inf_eq _ _ _ e.injective, D.B_inf_Dm]
  Dm_unique := by
    intro g' hg
    obtain ⟨g, rfl⟩ := e.surjective g'
    rw [conjugateBy_map_equiv, Subgroup.map_le_map_iff_of_injective e.injective] at hg
    rw [conjugateBy_map_equiv, D.Dm_unique g hg]
  B_c := by
    intro g' hg
    obtain ⟨g, rfl⟩ := e.surjective g'
    rw [conjugateBy_map_equiv] at hg ⊢
    rw [Subgroup.map_le_map_iff_of_injective e.injective]
    exact D.B_c g ((Subgroup.apply_mem_map_equiv_iff e).1 hg)
  hallT := by
    intro L' hL hex
    obtain ⟨L, rfl⟩ := Subgroup.exists_eq_map_equiv e L'
    obtain ⟨g', hg'⟩ := hex
    obtain ⟨g, rfl⟩ := e.surjective g'
    rw [conjugateBy_map_equiv, (Subgroup.map_injective e.injective).eq_iff] at hg'
    rw [Subgroup.map_le_map_iff_of_injective e.injective] at hL
    obtain ⟨b, hb, hb2⟩ := D.hallT L hL ⟨g, hg'⟩
    exact ⟨e b, (Subgroup.apply_mem_map_equiv_iff e).2 hb, by rw [conjugateBy_map_equiv, hb2]⟩
  Dm_inv := by
    intro x y hx hy ox oy
    obtain ⟨x, rfl⟩ := e.surjective x
    obtain ⟨y, rfl⟩ := e.surjective y
    rw [Subgroup.apply_mem_map_equiv_iff] at hx hy
    rw [MulEquiv.orderOf_eq] at ox oy
    obtain ⟨d, hd, hd2⟩ := D.Dm_inv x y hx hy ox oy
    exact ⟨e d, (Subgroup.apply_mem_map_equiv_iff e).2 hd, by rw [← map_inv, ← map_mul, ← map_mul,
        hd2]⟩
  Dp_inv := by
    intro x y hx hy ox oy
    obtain ⟨x, rfl⟩ := e.surjective x
    obtain ⟨y, rfl⟩ := e.surjective y
    rw [Subgroup.apply_mem_map_equiv_iff] at hx hy
    rw [MulEquiv.orderOf_eq] at ox oy
    obtain ⟨d, hd, hd2⟩ := D.Dp_inv x y hx hy ox oy
    exact ⟨e d, (Subgroup.apply_mem_map_equiv_iff e).2 hd, by rw [← map_inv, ← map_mul, ← map_mul,
        hd2]⟩
  T_comm := by
    intro x y hx hy
    obtain ⟨x, rfl⟩ := e.surjective x
    obtain ⟨y, rfl⟩ := e.surjective y
    rw [Subgroup.apply_mem_map_equiv_iff] at hx hy
    rw [← map_mul, ← map_mul, D.T_comm x y hx hy]
  T_cyclic := by
    haveI := D.T_cyclic
    exact isCyclic_of_surjective (D.T.equivMapOfInjective e.toMonoidHom e.injective)
      (MulEquiv.surjective _)
  core := by
    rw [evenMax_map, evenCands_map]
    exact D.core.ofMulEquiv e

@[simp] theorem PSL2EvenData.ofMulEquiv_B {q : ℕ} (D : PSL2EvenData G q) (e : G ≃* G') :
    (D.ofMulEquiv e).B = D.B.map e.toMonoidHom := rfl
@[simp] theorem PSL2EvenData.ofMulEquiv_U {q : ℕ} (D : PSL2EvenData G q) (e : G ≃* G') :
    (D.ofMulEquiv e).U = D.U.map e.toMonoidHom := rfl
@[simp] theorem PSL2EvenData.ofMulEquiv_T {q : ℕ} (D : PSL2EvenData G q) (e : G ≃* G') :
    (D.ofMulEquiv e).T = D.T.map e.toMonoidHom := rfl
@[simp] theorem PSL2EvenData.ofMulEquiv_Dm {q : ℕ} (D : PSL2EvenData G q) (e : G ≃* G') :
    (D.ofMulEquiv e).Dm = D.Dm.map e.toMonoidHom := rfl
@[simp] theorem PSL2EvenData.ofMulEquiv_Dp {q : ℕ} (D : PSL2EvenData G q) (e : G ≃* G') :
    (D.ofMulEquiv e).Dp = D.Dp.map e.toMonoidHom := rfl
@[simp] theorem PSL2EvenData.ofMulEquiv_c {q : ℕ} (D : PSL2EvenData G q) (e : G ≃* G') :
    (D.ofMulEquiv e).c = e D.c := rfl

theorem map_zpowers_sq (c : G) :
    (Subgroup.zpowers (c ^ 2)).map e.toMonoidHom = Subgroup.zpowers (e c ^ 2) := by
  rw [Subgroup.map_equiv_zpowers, map_pow]

theorem map_cand_iff {m : ℕ} (L : Subgroup G) (cands : Fin m → Subgroup G) :
    (IsMaxSolvable (L.map e.toMonoidHom) ∨
      ∃ (j : Fin m) (g' : G'), L.map e.toMonoidHom = conjugateBy g' ((cands j).map e.toMonoidHom)) ↔
    (IsMaxSolvable L ∨ ∃ (j : Fin m) (g : G), L = conjugateBy g (cands j)) := by
  rw [Subgroup.isMaxSolvable_map_equiv_iff]
  refine or_congr_right ⟨?_, ?_⟩
  · rintro ⟨j, hj⟩
    exact ⟨j, (exists_map_equiv_eq_conjugateBy_iff e L (cands j)).1 hj⟩
  · rintro ⟨j, hj⟩
    exact ⟨j, (exists_map_equiv_eq_conjugateBy_iff e L (cands j)).2 hj⟩

/-! ### Suzuki -/

theorem suzMax_map (B N Mp Mm : Subgroup G) :
    suzMax (B.map e.toMonoidHom) (N.map e.toMonoidHom) (Mp.map e.toMonoidHom)
        (Mm.map e.toMonoidHom) =
      fun i => (suzMax B N Mp Mm i).map e.toMonoidHom := by
  funext i; fin_cases i <;> rfl

theorem suzCands_map (T : Subgroup G) (c : G) :
    suzCands (T.map e.toMonoidHom) (e c) =
      fun i => (suzCands T c i).map e.toMonoidHom := by
  funext i; fin_cases i
  · rfl
  · exact (Subgroup.map_equiv_zpowers e c).symm
  · exact (map_zpowers_sq e c).symm

/-- Transport of `SuzukiData` along an isomorphism. -/
def SuzukiData.ofMulEquiv {q r : ℕ} (D : SuzukiData G q r) (e : G ≃* G') :
    SuzukiData G' q r where
  B := D.B.map e.toMonoidHom
  S := D.S.map e.toMonoidHom
  T := D.T.map e.toMonoidHom
  N := D.N.map e.toMonoidHom
  Mp := D.Mp.map e.toMonoidHom
  Mm := D.Mm.map e.toMonoidHom
  ρ := e D.ρ
  card_B := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_B
  card_S := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_S
  card_T := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_T
  card_N := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_N
  card_Mp := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_Mp
  card_Mm := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_Mm
  order_ρ := by rw [MulEquiv.orderOf_eq]; exact D.order_ρ
  S_le_B := Subgroup.map_mono D.S_le_B
  T_le_B := Subgroup.map_mono D.T_le_B
  ρ_mem_S := (Subgroup.apply_mem_map_equiv_iff e).2 D.ρ_mem_S
  normalizer_T := by rw [← Subgroup.map_equiv_normalizer_eq, D.normalizer_T]
  normalizer_sq := by rw [← map_zpowers_sq, ← Subgroup.map_equiv_normalizer_eq, D.normalizer_sq]
  normalizer_ρ_le := by
    rw [← Subgroup.map_equiv_zpowers e D.ρ, ← Subgroup.map_equiv_normalizer_eq]
    exact Subgroup.map_mono D.normalizer_ρ_le
  ρ_lt_normalizer := by
    rw [← Subgroup.map_equiv_zpowers e D.ρ, ← Subgroup.map_equiv_normalizer_eq,
        Subgroup.map_lt_map_iff_of_injective e.injective]
    exact D.ρ_lt_normalizer
  B_inf_N := by rw [← Subgroup.map_inf_eq _ _ _ e.injective, D.B_inf_N]
  N_unique := by
    intro g' hg
    obtain ⟨g, rfl⟩ := e.surjective g'
    rw [conjugateBy_map_equiv, Subgroup.map_le_map_iff_of_injective e.injective] at hg
    rw [conjugateBy_map_equiv, D.N_unique g hg]
  hallT := by
    intro L' hL hex
    obtain ⟨L, rfl⟩ := Subgroup.exists_eq_map_equiv e L'
    obtain ⟨g', hg'⟩ := hex
    obtain ⟨g, rfl⟩ := e.surjective g'
    rw [conjugateBy_map_equiv, (Subgroup.map_injective e.injective).eq_iff] at hg'
    rw [Subgroup.map_le_map_iff_of_injective e.injective] at hL
    obtain ⟨b, hb, hb2⟩ := D.hallT L hL ⟨g, hg'⟩
    exact ⟨e b, (Subgroup.apply_mem_map_equiv_iff e).2 hb, by rw [conjugateBy_map_equiv, hb2]⟩
  coprime_p := D.coprime_p
  coprime_m := D.coprime_m
  MpR := D.MpR.map e.toMonoidHom
  MmR := D.MmR.map e.toMonoidHom
  MpR_conj := (exists_map_equiv_eq_conjugateBy_iff e D.MpR D.Mp).2 D.MpR_conj
  MmR_conj := (exists_map_equiv_eq_conjugateBy_iff e D.MmR D.Mm).2 D.MmR_conj
  ρ_mem_MpR := (Subgroup.apply_mem_map_equiv_iff e).2 D.ρ_mem_MpR
  ρ_mem_MmR := (Subgroup.apply_mem_map_equiv_iff e).2 D.ρ_mem_MmR
  MpR_cent := by
    rw [← Subgroup.map_equiv_zpowers e D.ρ, ← Subgroup.map_equiv_normalizer_eq,
        ← Subgroup.map_inf_eq _ _ _ e.injective, D.MpR_cent]
  MmR_cent := by
    rw [← Subgroup.map_equiv_zpowers e D.ρ, ← Subgroup.map_equiv_normalizer_eq,
        ← Subgroup.map_inf_eq _ _ _ e.injective, D.MmR_cent]
  M_C4_inside := by
    intro M' hM' P' hP' hP
    obtain ⟨M, rfl⟩ := Subgroup.exists_eq_map_equiv e M'
    obtain ⟨P, rfl⟩ := Subgroup.exists_eq_map_equiv e P'
    rw [Subgroup.map_le_map_iff_of_injective e.injective] at hP'
    rw [IsPGroup.map_iff_of_injective e.injective] at hP
    have hM : ∃ g : G, M = conjugateBy g D.Mp ∨ M = conjugateBy g D.Mm := by
      obtain ⟨g', hg'⟩ := hM'
      obtain ⟨g, rfl⟩ := e.surjective g'
      refine ⟨g, ?_⟩
      rcases hg' with h | h
      · left; rw [conjugateBy_map_equiv, (Subgroup.map_injective e.injective).eq_iff] at h; exact h
      · right; rw [conjugateBy_map_equiv, (Subgroup.map_injective e.injective).eq_iff] at h; exact h
    rw [Subgroup.card_map_of_injective e.injective]
    exact D.M_C4_inside M hM P hP' hP
  rho_above := by
    intro L' h1 h2 h3
    obtain ⟨L, rfl⟩ := Subgroup.exists_eq_map_equiv e L'
    rw [suzCands_map, map_cand_iff] at h1
    rw [← Subgroup.map_equiv_zpowers e D.ρ, Subgroup.map_lt_map_iff_of_injective e.injective] at h2
    rw [← Subgroup.map_equiv_zpowers e D.ρ, ← Subgroup.map_equiv_normalizer_eq,
        ← Subgroup.map_inf_eq _ _ _ e.injective, (Subgroup.map_injective e.injective).eq_iff] at h3
    rcases D.rho_above L h1 h2 h3 with ⟨g, hg⟩ | ⟨g, hg⟩
    · exact Or.inl ⟨e g, by rw [conjugateBy_map_equiv, hg]⟩
    · exact Or.inr ⟨e g, by rw [conjugateBy_map_equiv, hg]⟩
  N_inv := by
    intro x y hx hy ox oy
    obtain ⟨x, rfl⟩ := e.surjective x
    obtain ⟨y, rfl⟩ := e.surjective y
    rw [Subgroup.apply_mem_map_equiv_iff] at hx hy
    rw [MulEquiv.orderOf_eq] at ox oy
    obtain ⟨d, hd, hd2⟩ := D.N_inv x y hx hy ox oy
    exact ⟨e d, (Subgroup.apply_mem_map_equiv_iff e).2 hd, by rw [← map_inv, ← map_mul, ← map_mul,
        hd2]⟩
  sigma_above := by
    intro L' h1 h2 h3
    obtain ⟨L, rfl⟩ := Subgroup.exists_eq_map_equiv e L'
    rw [suzCands_map, map_cand_iff] at h1
    rw [← map_zpowers_sq e D.ρ, Subgroup.map_lt_map_iff_of_injective e.injective] at h2
    rw [← map_zpowers_sq e D.ρ, ← Subgroup.map_equiv_normalizer_eq,
        ← Subgroup.map_inf_eq _ _ _ e.injective, (Subgroup.map_injective e.injective).eq_iff] at h3
    obtain ⟨g, hg⟩ := D.sigma_above L h1 h2 h3
    exact ⟨e g, by rw [conjugateBy_map_equiv, hg]⟩
  T_comm := by
    intro x y hx hy
    obtain ⟨x, rfl⟩ := e.surjective x
    obtain ⟨y, rfl⟩ := e.surjective y
    rw [Subgroup.apply_mem_map_equiv_iff] at hx hy
    rw [← map_mul, ← map_mul, D.T_comm x y hx hy]
  T_cyclic := by
    haveI := D.T_cyclic
    exact isCyclic_of_surjective (D.T.equivMapOfInjective e.toMonoidHom e.injective)
      (MulEquiv.surjective _)
  core := by
    rw [suzMax_map, suzCands_map]
    exact D.core.ofMulEquiv e

@[simp] theorem SuzukiData.ofMulEquiv_B {q r : ℕ} (D : SuzukiData G q r) (e : G ≃* G') :
    (D.ofMulEquiv e).B = D.B.map e.toMonoidHom := rfl
@[simp] theorem SuzukiData.ofMulEquiv_S {q r : ℕ} (D : SuzukiData G q r) (e : G ≃* G') :
    (D.ofMulEquiv e).S = D.S.map e.toMonoidHom := rfl
@[simp] theorem SuzukiData.ofMulEquiv_T {q r : ℕ} (D : SuzukiData G q r) (e : G ≃* G') :
    (D.ofMulEquiv e).T = D.T.map e.toMonoidHom := rfl
@[simp] theorem SuzukiData.ofMulEquiv_N {q r : ℕ} (D : SuzukiData G q r) (e : G ≃* G') :
    (D.ofMulEquiv e).N = D.N.map e.toMonoidHom := rfl
@[simp] theorem SuzukiData.ofMulEquiv_Mp {q r : ℕ} (D : SuzukiData G q r) (e : G ≃* G') :
    (D.ofMulEquiv e).Mp = D.Mp.map e.toMonoidHom := rfl
@[simp] theorem SuzukiData.ofMulEquiv_Mm {q r : ℕ} (D : SuzukiData G q r) (e : G ≃* G') :
    (D.ofMulEquiv e).Mm = D.Mm.map e.toMonoidHom := rfl
@[simp] theorem SuzukiData.ofMulEquiv_ρ {q r : ℕ} (D : SuzukiData G q r) (e : G ≃* G') :
    (D.ofMulEquiv e).ρ = e D.ρ := rfl

/-! ### Odd `PSL₂` -/

theorem oddMax_map (B Dm Dp Tet : Subgroup G) :
    oddMax (B.map e.toMonoidHom) (Dm.map e.toMonoidHom) (Dp.map e.toMonoidHom)
        (Tet.map e.toMonoidHom) =
      fun i => (oddMax B Dm Dp Tet i).map e.toMonoidHom := by
  funext i; fin_cases i <;> rfl

theorem oddCands_map (T W Y : Subgroup G) (c : G) :
    oddCands (T.map e.toMonoidHom) (W.map e.toMonoidHom) (Y.map e.toMonoidHom) (e c) =
      fun i => (oddCands T W Y c i).map e.toMonoidHom := by
  funext i; fin_cases i
  · rfl
  · rfl
  · rfl
  · exact (Subgroup.map_equiv_zpowers e c).symm

theorem dplus_map (q : ℕ) (Dm Dp : Subgroup G) :
    dplus q (Dm.map e.toMonoidHom) (Dp.map e.toMonoidHom) =
      (dplus q Dm Dp).map e.toMonoidHom := by
  unfold dplus; split_ifs <;> rfl

theorem dminus_map (q : ℕ) (Dm Dp : Subgroup G) :
    dminus q (Dm.map e.toMonoidHom) (Dp.map e.toMonoidHom) =
      (dminus q Dm Dp).map e.toMonoidHom := by
  unfold dminus; split_ifs <;> rfl

/-- Transport of `PSL2OddData` along an isomorphism. -/
def PSL2OddData.ofMulEquiv {p q : ℕ} (D : PSL2OddData G p q) (e : G ≃* G') :
    PSL2OddData G' p q where
  B := D.B.map e.toMonoidHom
  U := D.U.map e.toMonoidHom
  T := D.T.map e.toMonoidHom
  Dm := D.Dm.map e.toMonoidHom
  Dp := D.Dp.map e.toMonoidHom
  Tet := D.Tet.map e.toMonoidHom
  W := D.W.map e.toMonoidHom
  Y := D.Y.map e.toMonoidHom
  c := e D.c
  card_B := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_B
  card_T := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_T
  card_Dm := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_Dm
  card_Dp := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_Dp
  card_Tet := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_Tet
  card_W := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_W
  card_Y := by rw [Subgroup.card_map_of_injective e.injective]; exact D.card_Y
  order_c := by rw [MulEquiv.orderOf_eq]; exact D.order_c
  U_le_B := Subgroup.map_mono D.U_le_B
  T_le_B := Subgroup.map_mono D.T_le_B
  W_le_Tet := Subgroup.map_mono D.W_le_Tet
  Y_le_Tet := Subgroup.map_mono D.Y_le_Tet
  c_mem_W := (Subgroup.apply_mem_map_equiv_iff e).2 D.c_mem_W
  normalizer_T := by rw [← Subgroup.map_equiv_normalizer_eq, D.normalizer_T]
  normalizer_W := by rw [← Subgroup.map_equiv_normalizer_eq, D.normalizer_W]
  normalizer_c := by
    obtain ⟨g, hg⟩ := D.normalizer_c
    refine ⟨e g, ?_⟩
    rw [dplus_map, conjugateBy_map_equiv, ← Subgroup.map_equiv_zpowers e D.c,
        ← Subgroup.map_equiv_normalizer_eq, hg]
  normalizer_Y_solv := by
    rw [← Subgroup.map_equiv_normalizer_eq,
        Subgroup.isSolvable_map_iff_of_injective e.injective]; exact D.normalizer_Y_solv
  Y_lt_normalizer := by
    rw [← Subgroup.map_equiv_normalizer_eq,
        Subgroup.map_lt_map_iff_of_injective e.injective]; exact D.Y_lt_normalizer
  B_inf_Dm := by rw [← Subgroup.map_inf_eq _ _ _ e.injective, D.B_inf_Dm]
  Dm_unique := by
    intro g' hg
    obtain ⟨g, rfl⟩ := e.surjective g'
    rw [conjugateBy_map_equiv, Subgroup.map_le_map_iff_of_injective e.injective] at hg
    rw [conjugateBy_map_equiv, D.Dm_unique g hg]
  hallT := by
    intro L' hL hex
    obtain ⟨L, rfl⟩ := Subgroup.exists_eq_map_equiv e L'
    obtain ⟨g', hg'⟩ := hex
    obtain ⟨g, rfl⟩ := e.surjective g'
    rw [conjugateBy_map_equiv, (Subgroup.map_injective e.injective).eq_iff] at hg'
    rw [Subgroup.map_le_map_iff_of_injective e.injective] at hL
    obtain ⟨b, hb, hb2⟩ := D.hallT L hL ⟨g, hg'⟩
    exact ⟨e b, (Subgroup.apply_mem_map_equiv_iff e).2 hb, by rw [conjugateBy_map_equiv, hb2]⟩
  T_not_le_Tet := by
    intro g' hg
    obtain ⟨g, rfl⟩ := e.surjective g'
    rw [conjugateBy_map_equiv, Subgroup.map_le_map_iff_of_injective e.injective] at hg
    exact D.T_not_le_Tet g hg
  DW := D.DW.map e.toMonoidHom
  DW_conj := by
    obtain ⟨g, hg⟩ := D.DW_conj
    exact ⟨e g, by rw [dplus_map, conjugateBy_map_equiv, hg]⟩
  W_le_DW := Subgroup.map_mono D.W_le_DW
  DW_inf_Tet := by rw [← Subgroup.map_inf_eq _ _ _ e.injective, D.DW_inf_Tet]
  DW_klein := by
    intro L' hL hex
    obtain ⟨L, rfl⟩ := Subgroup.exists_eq_map_equiv e L'
    obtain ⟨g', hg'⟩ := hex
    obtain ⟨g, rfl⟩ := e.surjective g'
    rw [conjugateBy_map_equiv, (Subgroup.map_injective e.injective).eq_iff] at hg'
    rw [Subgroup.map_le_map_iff_of_injective e.injective] at hL
    obtain ⟨x, hx, hx2⟩ := D.DW_klein L hL ⟨g, hg'⟩
    exact ⟨e x, (Subgroup.apply_mem_map_equiv_iff e).2 hx, by rw [conjugateBy_map_equiv, hx2]⟩
  Tet_unique_W := by
    intro g' hg
    obtain ⟨g, rfl⟩ := e.surjective g'
    rw [conjugateBy_map_equiv, Subgroup.map_le_map_iff_of_injective e.injective] at hg
    rw [conjugateBy_map_equiv, D.Tet_unique_W g hg]
  Tet_inf_normalizer_Y := by
    rw [← Subgroup.map_equiv_normalizer_eq, ← Subgroup.map_inf_eq _ _ _ e.injective,
        D.Tet_inf_normalizer_Y]
  Tet_syl3 := by
    intro L' hL hex
    obtain ⟨L, rfl⟩ := Subgroup.exists_eq_map_equiv e L'
    obtain ⟨g', hg'⟩ := hex
    obtain ⟨g, rfl⟩ := e.surjective g'
    rw [conjugateBy_map_equiv, (Subgroup.map_injective e.injective).eq_iff] at hg'
    rw [Subgroup.map_le_map_iff_of_injective e.injective] at hL
    obtain ⟨x, hx, hx2⟩ := D.Tet_syl3 L hL ⟨g, hg'⟩
    exact ⟨e x, (Subgroup.apply_mem_map_equiv_iff e).2 hx, by rw [conjugateBy_map_equiv, hx2]⟩
  Y_above := by
    intro L' h1 h2 h3
    obtain ⟨L, rfl⟩ := Subgroup.exists_eq_map_equiv e L'
    rw [oddCands_map, map_cand_iff] at h1
    rw [Subgroup.map_lt_map_iff_of_injective e.injective] at h2
    rw [← Subgroup.map_equiv_normalizer_eq, ← Subgroup.map_inf_eq _ _ _ e.injective,
        (Subgroup.map_injective e.injective).eq_iff] at h3
    obtain ⟨g, hg⟩ := D.Y_above L h1 h2 h3
    exact ⟨e g, by rw [conjugateBy_map_equiv, hg]⟩
  Dminus_cent := by
    intro x hx ox
    obtain ⟨x, rfl⟩ := e.surjective x
    rw [dminus_map, Subgroup.apply_mem_map_equiv_iff] at hx
    rw [MulEquiv.orderOf_eq] at ox
    rw [dminus_map, ← Subgroup.map_equiv_zpowers e x, ← Subgroup.map_equiv_normalizer_eq,
        ← Subgroup.map_inf_eq _ _ _ e.injective, D.Dminus_cent x hx ox]
  Dminus_inv := by
    intro x y hx hy ox oy
    obtain ⟨x, rfl⟩ := e.surjective x
    obtain ⟨y, rfl⟩ := e.surjective y
    rw [dminus_map, Subgroup.apply_mem_map_equiv_iff] at hx hy
    rw [MulEquiv.orderOf_eq] at ox oy
    obtain ⟨d, hd, hd2⟩ := D.Dminus_inv x y hx hy ox oy
    refine ⟨e d, ?_, by rw [← map_inv, ← map_mul, ← map_mul, hd2]⟩
    rw [dminus_map]; exact (Subgroup.apply_mem_map_equiv_iff e).2 hd
  c_above := by
    intro L' h1 h2 h3
    obtain ⟨L, rfl⟩ := Subgroup.exists_eq_map_equiv e L'
    rw [oddCands_map, map_cand_iff] at h1
    rw [← Subgroup.map_equiv_zpowers e D.c, Subgroup.map_lt_map_iff_of_injective e.injective] at h2
    rw [← Subgroup.map_equiv_zpowers e D.c, ← Subgroup.map_equiv_normalizer_eq,
        ← Subgroup.map_inf_eq _ _ _ e.injective, (Subgroup.map_injective e.injective).eq_iff] at h3
    obtain ⟨g, hg⟩ := D.c_above L h1 h2 h3
    exact ⟨e g, by rw [dminus_map, conjugateBy_map_equiv, hg]⟩
  Yloc := by
    rcases D.Yloc with ⟨h1, g, hg⟩ | ⟨h1, g, hg⟩ | ⟨h1, g, hg⟩
    · exact Or.inl ⟨h1, e g, by rw [conjugateBy_map_equiv,
        Subgroup.map_le_map_iff_of_injective e.injective]; exact hg⟩
    · exact Or.inr (Or.inl ⟨h1, e g, by rw [conjugateBy_map_equiv,
        Subgroup.map_le_map_iff_of_injective e.injective]; exact hg⟩)
    · exact Or.inr (Or.inr ⟨h1, e g, by rw [conjugateBy_map_equiv,
        Subgroup.map_le_map_iff_of_injective e.injective]; exact hg⟩)
  T_comm := by
    intro x y hx hy
    obtain ⟨x, rfl⟩ := e.surjective x
    obtain ⟨y, rfl⟩ := e.surjective y
    rw [Subgroup.apply_mem_map_equiv_iff] at hx hy
    rw [← map_mul, ← map_mul, D.T_comm x y hx hy]
  T_cyclic := by
    haveI := D.T_cyclic
    exact isCyclic_of_surjective (D.T.equivMapOfInjective e.toMonoidHom e.injective)
      (MulEquiv.surjective _)
  core := by
    rw [oddMax_map, oddCands_map]
    exact D.core.ofMulEquiv e

@[simp] theorem PSL2OddData.ofMulEquiv_B {p q : ℕ} (D : PSL2OddData G p q) (e : G ≃* G') :
    (D.ofMulEquiv e).B = D.B.map e.toMonoidHom := rfl
@[simp] theorem PSL2OddData.ofMulEquiv_U {p q : ℕ} (D : PSL2OddData G p q) (e : G ≃* G') :
    (D.ofMulEquiv e).U = D.U.map e.toMonoidHom := rfl
@[simp] theorem PSL2OddData.ofMulEquiv_T {p q : ℕ} (D : PSL2OddData G p q) (e : G ≃* G') :
    (D.ofMulEquiv e).T = D.T.map e.toMonoidHom := rfl
@[simp] theorem PSL2OddData.ofMulEquiv_Dm {p q : ℕ} (D : PSL2OddData G p q) (e : G ≃* G') :
    (D.ofMulEquiv e).Dm = D.Dm.map e.toMonoidHom := rfl
@[simp] theorem PSL2OddData.ofMulEquiv_Dp {p q : ℕ} (D : PSL2OddData G p q) (e : G ≃* G') :
    (D.ofMulEquiv e).Dp = D.Dp.map e.toMonoidHom := rfl
@[simp] theorem PSL2OddData.ofMulEquiv_Tet {p q : ℕ} (D : PSL2OddData G p q) (e : G ≃* G') :
    (D.ofMulEquiv e).Tet = D.Tet.map e.toMonoidHom := rfl
@[simp] theorem PSL2OddData.ofMulEquiv_W {p q : ℕ} (D : PSL2OddData G p q) (e : G ≃* G') :
    (D.ofMulEquiv e).W = D.W.map e.toMonoidHom := rfl
@[simp] theorem PSL2OddData.ofMulEquiv_Y {p q : ℕ} (D : PSL2OddData G p q) (e : G ≃* G') :
    (D.ofMulEquiv e).Y = D.Y.map e.toMonoidHom := rfl
@[simp] theorem PSL2OddData.ofMulEquiv_DW {p q : ℕ} (D : PSL2OddData G p q) (e : G ≃* G') :
    (D.ofMulEquiv e).DW = D.DW.map e.toMonoidHom := rfl
@[simp] theorem PSL2OddData.ofMulEquiv_c {p q : ℕ} (D : PSL2OddData G p q) (e : G ≃* G') :
    (D.ofMulEquiv e).c = e D.c := rfl

end Transport

/-! ### Specializations of `exists_conj_mem` and the corollaries -/

section Corollaries

variable {G : Type} [Group G]

theorem PSL2EvenData.exists_conj_mem [Finite G] {q : ℕ} (D : PSL2EvenData G q) (g : G) :
    ∃ a : G, a * g * a⁻¹ ∈ D.B ∨ a * g * a⁻¹ ∈ D.Dm ∨ a * g * a⁻¹ ∈ D.Dp := by
  obtain ⟨i, a, h⟩ := D.core.exists_conj_mem g
  refine ⟨a, ?_⟩
  fin_cases i
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr h)

theorem PSL2OddData.exists_conj_mem [Finite G] {p q : ℕ} (D : PSL2OddData G p q) (g : G) :
    ∃ a : G, a * g * a⁻¹ ∈ D.B ∨ a * g * a⁻¹ ∈ D.Dm ∨ a * g * a⁻¹ ∈ D.Dp ∨
      a * g * a⁻¹ ∈ D.Tet := by
  obtain ⟨i, a, h⟩ := D.core.exists_conj_mem g
  refine ⟨a, ?_⟩
  fin_cases i
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inr (Or.inr h))

theorem SuzukiData.exists_conj_mem [Finite G] {q r : ℕ} (D : SuzukiData G q r) (g : G) :
    ∃ a : G, a * g * a⁻¹ ∈ D.B ∨ a * g * a⁻¹ ∈ D.N ∨ a * g * a⁻¹ ∈ D.Mp ∨
      a * g * a⁻¹ ∈ D.Mm := by
  obtain ⟨i, a, h⟩ := D.core.exists_conj_mem g
  refine ⟨a, ?_⟩
  fin_cases i
  · exact Or.inl h
  · exact Or.inr (Or.inl h)
  · exact Or.inr (Or.inr (Or.inl h))
  · exact Or.inr (Or.inr (Or.inr h))

open CDCompact in
/-- Even data on an abstract group isomorphic to `PSL₂(2^k)`. -/
theorem nonempty_evenData {k : ℕ} (hk : 2 ≤ k) (hG : IsPSL2 G 2 k) :
    Nonempty (PSL2EvenData G (2 ^ k)) := by
  obtain ⟨hp, ⟨e⟩⟩ := hG
  haveI := Fact.mk hp
  obtain ⟨D⟩ := psl2EvenDataExt k hk
  exact ⟨D.ofMulEquiv e.symm⟩

open CDCompact in
/-- Odd data on an abstract group isomorphic to `PSL₂(p^k)`. -/
theorem nonempty_oddData {p k : ℕ} (hp2 : p ≠ 2) (hq : 11 ≤ p ^ k)
    (h8 : p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) (hG : IsPSL2 G p k) :
    Nonempty (PSL2OddData G p (p ^ k)) := by
  obtain ⟨hp, ⟨e⟩⟩ := hG
  haveI := Fact.mk hp
  obtain ⟨D⟩ := psl2OddDataExt p k hp hp2 hq h8
  exact ⟨D.ofMulEquiv e.symm⟩

open CDCompact in
/-- Suzuki data on an abstract group isomorphic to `Sz(2^(2n+1))`. -/
theorem nonempty_suzukiData {n : ℕ} (hn : 1 ≤ n) (hG : IsSuzuki G n) :
    Nonempty (SuzukiData G (2 ^ (2 * n + 1)) (2 ^ (n + 1))) := by
  obtain ⟨e⟩ := hG
  obtain ⟨D⟩ := suzukiDataExt n hn
  exact ⟨D.ofMulEquiv e.symm⟩

end Corollaries

end CDCompact.OSExamples
