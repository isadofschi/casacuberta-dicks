/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S3.Lemma32OS
import CDCompact.OS.S2.Lemma23Perm

/-!
# [OS02, Lemma 3.2], cell types and orbit counts

The complex of `osProp18D1Two` has:
* vertices with maximal isotropy;
* edges with non-maximal isotropy;
* free `2`-cells (`R32`, `osProp18D1Two_cells`).

With [OS02, Lemma 2.3] at chain level (`permLemma23`) this gives the orbit counts of
[OS02, Lemma 3.2] (`osLemma32Counts`):
* `i_F(M)` orbits of vertices of type `G/M` for maximal `M` (and `i_F(M) = 1`, `eulerIndex_max`);
* `-i_F(H)` orbits of edges of type `G/H` for nontrivial nonmaximal `H`.
-/

open Subgroup (map_conj_inv_map_conj)
open Set Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb
  CDCompact.Nerve

namespace CDCompact.OSChain

variable {G : Type} [Group G] [Finite G]

/-- The cell types of [OS02, Lemma 3.2]: maximal vertices, non-maximal edges, free non-maximal
`2`-cells. -/
def R32 (F : Set (Subgroup G)) : ℕ → Subgroup G → Prop
  | 0, L => IsMaxIn F L
  | 1, L => ¬ IsMaxIn F L
  | 2, L => L = ⊥ ∧ ¬ IsMaxIn F L
  | _ + 3, _ => True

/-- **The cell types of the construction.** -/
theorem osProp18D1Two_cells {F F₀ : Set (Subgroup G)}
    (hF : IsSeparatingFamily F) (hF₀ : F₀ ⊆ F) (hF₀max : ∀ M, IsMaxIn F M → M ∈ F₀)
    (hF₀conj : ∀ H ∈ F₀, ∀ g : G, H.map (MulAut.conj g).toMonoidHom ∈ F₀)
    (hac : ∀ H ∈ F, H ≠ ⊥ → H ∉ F₀ →
      ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m)
    (hdim : ∀ H ∈ F₀, H ≠ ⊥ → ¬ IsMaxIn F H → NerveHomDimLE (famAbove F₀ H) 0) :
    ∃ K : CombComplex G, Finite K.V ∧ Finite K.E ∧ Finite K.F ∧ K.perm.HUniv F ∧
      AllStabD K (R32 F) := by
  have hbot : (⊥ : Subgroup G) ∈ F := by
    obtain ⟨H, hH⟩ := hF.nonempty
    exact hF.le_mem H hH ⊥ bot_le
  by_cases hbm : IsMaxIn F ⊥
  · -- `F = {1}`: the base complex (maximal members, no edges)
    obtain ⟨h1, h2, h3, h4, h5, -⟩ := exists_base hF
    have hall : ∀ H ∈ F, IsMaxIn F H := fun H hH => hbm.2 H hH bot_le ▸ hbm
    refine ⟨base hF, h1, h2, h3, ⟨fun n s => (h5 n s).1, fun H hH => h4 H (hall H hH)⟩,
      fun n s => ?_⟩
    rcases n with _ | _ | n
    · exact h5 0 s
    · exact (s.2 : s.1 ∈ (∅ : Set (Prop18.Ed G))).elim
    · rcases n with _ | n
      · exact (s : PEmpty).elim
      · exact (s : PEmpty).elim
  obtain ⟨Es, hgood⟩ := P18.exists_good_on hF hF₀ hF₀max hF₀conj (T := Fne F)
    (fun H hH h0 => hac H hH.1 hH.2 h0) (fun H h0 hT hm => hdim H h0 hT.2 hm) _ _ rfl
    (shape_fne hF) subset_rfl
  have : IsEmpty (P18.toComb hF hgood).F := inferInstanceAs (IsEmpty PEmpty)
  have hD : AllStabD (P18.toComb hF hgood) (R32 F) := by
    intro n s
    rcases n with _ | _ | n
    · show IsMaxIn F (@MulAction.stabilizer G (P18.toComb hF hgood).V _
        (P18.toComb hF hgood).actV s)
      rw [P18.stabilizer_toComb_V hF hgood s]
      exact s.2
    · show ¬ IsMaxIn F (@MulAction.stabilizer G (P18.toComb hF hgood).E _
        (P18.toComb hF hgood).actE s)
      rw [P18.stabilizer_toComb_E hF hgood s]
      exact P18.not_isMaxIn_stabilizer hF hgood s.2
    · rcases n with _ | n
      · exact (s : PEmpty).elim
      · exact (s : PEmpty).elim
  obtain ⟨K', hK', hKD⟩ := inv2_step_ofD hF (shapeS_fne hF hbm) (inv2_toComb hF hbm hgood)
    hbot (fun h => h.2 rfl)
    (fun L hL hLn => by
      have : L = ⊥ := by by_contra h; exact hLn ⟨hL, h⟩
      rw [this])
    (exactAt3_of_noCells _ _) (torsionFreeFix_of_noCells _ _) hD
    (fun g => by rw [Subgroup.map_bot]; exact hbm) (fun g => ⟨Subgroup.map_bot _, by rw [Subgroup.map_bot]; exact hbm⟩)
  rw [fne_union_bot hbot] at hK'
  exact ⟨K', hK'.finV, hK'.finE, hK'.finF, ⟨isFCx_of_allStab subset_rfl hK'.stab, hK'.exact⟩, hKD⟩

/-! ### Counting -/

lemma orbTypeCount_eq_zero (C : PermComplex.{0} G ℤ) {H : Subgroup G} {n : ℕ}
    (h : ∀ s : C.S (n + 2), ¬ IsConjSubgroup (stabilizer G s) H) : orbTypeCount C H n = 0 :=
  @Nat.card_of_isEmpty _ ⟨fun ω => let ⟨i, _, hi⟩ := ω.2; h i hi⟩

lemma not_conj_max_nonmax {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {K H : Subgroup G}
    (hK : IsMaxIn F K) (hH : ¬ IsMaxIn F H) : ¬ IsConjSubgroup K H := by
  rintro ⟨g, rfl⟩
  exact hH (isMaxIn_conj hF hK g)

lemma not_conj_nonmax_max {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {K H : Subgroup G}
    (hK : ¬ IsMaxIn F K) (hH : IsMaxIn F H) : ¬ IsConjSubgroup K H := by
  rintro ⟨g, rfl⟩
  have := isMaxIn_conj hF hH g⁻¹
  rw [map_conj_inv_map_conj] at this
  exact hK this

/-- `i_F(M) = 1` for maximal `M` (`N(M) = M` and `F_{>M} = ∅`). -/
lemma eulerIndex_max {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {M : Subgroup G}
    (hM : IsMaxIn F M) : eulerIndex F M = 1 := by
  have hN := normalizer_eq_of_maximal hF hM.1 hM.2
  have he : famAbove F M = ∅ := eq_empty_of_forall_notMem fun K hK =>
    hK.2.ne (hM.2 K hK.1 hK.2.le).symm
  have hE : posetEuler (famAbove F M) = 0 := by
    rw [posetEuler, he]
    simp
  rw [eulerIndex, hE, hN, Subgroup.relIndex_self]
  simp

/-- **[OS02, Lemma 3.2], orbit counts** (given [OS02, Prop. 1.7]). With `F₀` the critical members
and the hypotheses of `osLemma32Perm`, there is a combinatorial H-universal `(G, F)`-complex with
one orbit of vertices of type `G/M` for each maximal `M`, `-i_F(H)` orbits of edges of type `G/H`
for each nontrivial nonmaximal `H`, no other vertices, and only free `2`-cells. -/
theorem osLemma32Counts {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hN : ∀ H ∈ F, H ≠ ⊥ → ChainCritical F H → ¬ IsMaxIn F H → OS32Cond F H) :
    ∃ K : CombComplex G, Finite K.V ∧ Finite K.E ∧ Finite K.F ∧ K.perm.HUniv F ∧
      AllStabD K (R32 F) ∧
      (∀ M, IsMaxIn F M → orbTypeCount K.perm M 0 = 1 ∧ orbTypeCount K.perm M 1 = 0) ∧
      (∀ H ∈ F, H ≠ ⊥ → ¬ IsMaxIn F H →
        orbTypeCount K.perm H 0 = 0 ∧ (orbTypeCount K.perm H 1 : ℚ) = - eulerIndex F H) := by
  obtain ⟨K, hV, hE, hFc, hU, hD⟩ := osProp18D1Two_cells hF (F₀ := Fc F) (fun _ h => h.1)
    (fun M hM => ⟨hM.1, chainCritical_of_isMaxIn hM⟩)
    (fun H hH g => ⟨hF.conj_mem H hH.1 g, (chainCritical_conj hF H g).mpr hH.2⟩)
    (fun H hH _ hH0 => by
      have : ¬ ChainCritical F H := fun hc => hH0 ⟨hH, hc⟩
      unfold ChainCritical at this
      exact not_not.mp this)
    (fun H hH h0 hm => nerveHomDimLE_critAbove hF (hN H hH.1 h0 hH.2 hm))
  have hfin : K.perm.IsFin := CombComplex.perm_isFin K
  have hL23 := fun H hH => permLemma23 (CombComplex.perm_isAug K) hfin
    (N := 3) (CombComplex.perm_bounded K) hU H hH
  have hsum : ∀ H, ∑ n ∈ Finset.range 3, (-1 : ℚ) ^ n * (orbTypeCount K.perm H n : ℚ) =
      orbTypeCount K.perm H 0 - orbTypeCount K.perm H 1 + orbTypeCount K.perm H 2 := fun H => by
    simp [Finset.sum_range_succ]
    ring
  refine ⟨K, hV, hE, hFc, hU, hD, fun M hM => ?_, fun H hH hne hnm => ?_⟩
  · have h1 : orbTypeCount K.perm M 1 = 0 :=
      orbTypeCount_eq_zero _ fun s => not_conj_nonmax_max hF (hD 1 s) hM
    have h2 : orbTypeCount K.perm M 2 = 0 :=
      orbTypeCount_eq_zero _ fun s => not_conj_nonmax_max hF (hD 2 s).2 hM
    have h := hL23 M hM.1
    rw [hsum, h1, h2, eulerIndex_max hF hM] at h
    refine ⟨?_, h1⟩
    exact_mod_cast (by linarith : (orbTypeCount K.perm M 0 : ℚ) = 1)
  · have h0 : orbTypeCount K.perm H 0 = 0 :=
      orbTypeCount_eq_zero _ fun s => not_conj_max_nonmax hF (hD 0 s) hnm
    have h2 : orbTypeCount K.perm H 2 = 0 :=
      orbTypeCount_eq_zero _ fun s ⟨g, hg⟩ => hne (by
        rw [← hg, (hD 2 s).1, Subgroup.map_bot])
    have h := hL23 H hH
    rw [hsum, h0, h2] at h
    refine ⟨h0, ?_⟩
    push_cast at h
    linarith

end CDCompact.OSChain
