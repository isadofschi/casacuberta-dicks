/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Prop66
import CDCompact.OS.S6.Lemma62Count
import CDCompact.OS.S6.Prop64Perm
import CDCompact.OS.S5.Prop59Aut
import CDCompact.OS.AppE.PropE3
import CDCompact.OS.S1.Cor110

/-!
# [OS02, Prop. 6.5]: `U₃(q)`, `q ∈ {3, 5}`, chain level

Let `(G, F) ∈ 𝒰` with `F` separating.

* `q = 3` (`case3`, data `U3Case3`): a maximal `M ≅ L₂(7)` is in `F` (Prop. 6.4: `7 ≡ -1 (8)`,
  `mem_of_psl`) and contains two classes of `Σ₄`, fused in `G`: [OS02, Prop. 5.9] (`osProp59Perm`).
* `q = 5` (`case5`, data `U3Case5`): every `A₇` of `G` is in `F` (hypothesis `NoU A₇`, i.e.
  [OS02, Prop. E.3] for `A₇`), in particular all `τⁱ(M)` for `τ ∈ 𝒢 = PGU₃(5)`; [OS02, Prop. 5.9],
  `𝒢`-version (`OS5.P59A.not_inUPerm_aut`), with `hstab` from the field `stab`
  (`N_𝒢(A₇) = Inn(A₇)`). What is used about `F` here is `τⁱ(M) ∈ F`, which is the `A₇ ∈ F` step.

The data are theorems on the carrier (`U3OddConcrete.Q3.u3Case3`, `U3OddConcrete.Q5.u3Case5`);
the assembly is `RankOne.osProp65Perm_small` (`OS/S6/Prop65Small.lean`). The case `q ≥ 7` goes
through [OS02, Prop. E.1] with `U3FourInv.fourSubgroupData_u3` (`OS/ThmA/Main.lean`,
`osProp65Perm`).
-/

open scoped MatrixGroups
open TauCeti CDCompact.OS5

namespace CDCompact.RankOne.U3Odd

variable {G : Type} [Group G] [Finite G]

/-! ### Membership via [OS02, Prop. 6.4] -/

lemma maximal_of_coatom {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {M : Subgroup G}
    (hM : IsCoatom M) (hMF : M ∈ F) : Maximal (· ∈ F) M :=
  ⟨hMF, fun X hX hle => by
    rcases hle.lt_or_eq with hlt | heq
    · exact absurd (hM.2 X hlt ▸ hX) hF.top_notMem
    · exact heq.ge⟩

/-- A subgroup `≅ L₂(q)` with `q ≥ 4`, `q ≡ ±1 (8)` odd lies in every `F` with `(G, F) ∈ 𝒰`
([OS02, Prop. 6.4] with `L = G`). -/
theorem mem_of_psl {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hU : OSChain.InUPerm G F) (M : Subgroup G) (p k : ℕ) [Fact p.Prime] (hk : 1 ≤ k)
    (h4 : 4 ≤ p ^ k) (hq : ¬ (p = 2 ∨ p ^ k % 8 = 3 ∨ p ^ k % 8 = 5))
    (e : M ≃* PSL(2, GaloisField p k)) : M ∈ F := by
  by_contra hM
  have hFM := sep_famRes M hF hM
  have hUM := inUPerm_famRes M hF hU
  have h4' : 4 ≤ Nat.card (GaloisField p k) := by
    rw [GaloisField.card p k (by omega)]; exact h4
  haveI : IsSimpleGroup PSL(2, GaloisField p k) :=
    Matrix.ProjectiveSpecialLinearGroup.isSimpleGroup_of_four_le_natCard h4'
  haveI : IsSimpleGroup M := e.isSimpleGroup
  have hc : Subgroup.centralizer ((⊤ : Subgroup M) : Set M) = ⊥ := by
    rw [Subgroup.coe_top, Subgroup.centralizer_univ]
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal (Subgroup.center M) with h | h
    · exact h
    · exfalso
      apply hM
      refine mem_of_solvable hF _ (isSolvable_of_comm fun a b => ?_)
      exact (Subgroup.mem_center_iff.mp (h ▸ Subgroup.mem_top a) b).symm
  have hPSL : IsPSL2 (⊤ : Subgroup M) p k := ⟨Fact.out, ⟨Subgroup.topEquiv.trans e⟩⟩
  exact hq (((osProp64Perm M ⊤ inferInstance hc _ hFM).1 p k hk hPSL).mp hUM).2.2

/-- A group with a fixed point on every `2`-dimensional acyclic complex has no separating family
in `𝒰` (chain level, given [OS02, Prop. 1.7] chain level and the realization of combinatorial
complexes, `inU_iff_inUPerm`). -/
theorem noU_of_hasFixedPoints2
    {A : Type} [Group A] [Finite A] (h : HasFixedPoints2 A) : NoU A := by
  intro F hF hU
  obtain ⟨X, _, _, C, _, _, hadm, hdim, hFc, hac⟩ := (inU_iff_inUPerm hF).mpr hU
  obtain ⟨H0, hH0⟩ := hF.nonempty
  have hbot : (⊥ : Subgroup A) ∈ F := hF.le_mem H0 hH0 ⊥ bot_le
  have hacC : IsAcyclic C := by
    have := hac ⊥ hbot
    rwa [fixedSet_bot_eq] at this
  obtain ⟨_, y, hy, -⟩ := h X C hadm hdim hacC
  have hst : MulAction.stabilizer A y = ⊤ :=
    eq_top_iff.mpr fun g _ => MulAction.mem_stabilizer_iff.mpr (hy g (Subgroup.mem_top g))
  exact hF.top_notMem (hst ▸ hFc y)

/-! ### `q = 3`: [OS02, Prop. 5.9] -/

/-- **[OS02, Prop. 6.5], `q = 3`.** -/
theorem case3 (C : U3Case3 G) {F : Set (Subgroup G)}
    (hF : IsSeparatingFamily F) : ¬ OSChain.InUPerm G F := by
  intro hU
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  obtain ⟨e⟩ := C.M_iso
  have hMF := mem_of_psl hF hU C.M 7 1 le_rfl (by norm_num) (by norm_num) e
  exact osProp59Perm G F hF C.M C.K C.K' (maximal_of_coatom hF C.M_coatom hMF) C.K_lt C.K_max
    C.K'_lt C.K'_max C.conj_G C.not_conj_M hU

/-! ### `q = 5`: [OS02, Prop. 5.9], `𝒢`-version -/

/-- **[OS02, Prop. 6.5], `q = 5`.** `hA7`: [OS02, Prop. E.3] for `A₇` (chain form). -/
theorem case5 (hA7 : NoU (alternatingGroup (Fin 7))) (C : U3Case5 G) {F : Set (Subgroup G)}
    (hF : IsSeparatingFamily F) : ¬ OSChain.InUPerm G F := by
  intro hU
  obtain ⟨e⟩ := C.M_iso
  have hmem : ∀ σ : MulAut G, C.M.map σ.toMonoidHom ∈ F := fun σ =>
    mem_of_noU hF hU _ (noU_of_equiv
      ((C.M.equivMapOfInjective σ.toMonoidHom σ.injective).symm.trans e) hA7)
  have hMF : C.M ∈ F := by
    have := hmem 1
    rwa [Subgroup.map_mulAut_one] at this
  obtain ⟨τ, hτ, hτK⟩ := C.orbit
  refine P59A.not_inUPerm_aut hF hU (maximal_of_coatom hF C.M_coatom hMF) C.K_lt C.K_max C.K'_lt
    τ (fun i => hmem _) hτK (fun g i h1 h2 => ?_)
  have hσ : MulAut.conj g * τ ^ i ∈ C.𝒢 :=
    C.𝒢.mul_mem (C.inn_le ⟨g, rfl⟩) (C.𝒢.pow_mem hτ i)
  have h1' : C.M.map (MulAut.conj g * τ ^ i).toMonoidHom = C.M := by
    rw [← Subgroup.map_map_mulAut]; exact h1
  have h2' : C.K'.map (MulAut.conj g * τ ^ i).toMonoidHom = C.K := by
    rw [← Subgroup.map_map_mulAut]; exact h2
  obtain ⟨m, hm, hσm⟩ := C.stab _ hσ h1'
  rw [hσm] at h2'
  exact C.not_conj_M ⟨m⁻¹, inv_mem hm, by rw [← h2']; exact Subgroup.conjugateBy_inv_conjugateBy m C.K'⟩

end CDCompact.RankOne.U3Odd
