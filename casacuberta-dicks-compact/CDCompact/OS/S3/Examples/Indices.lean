/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S3.Examples.OSGraphOf
import CDCompact.FiniteSimpleGroups.Data.OSListData
import CDCompact.OS.S2.Lemma26Grouped
import CDCompact.OS.S3.Lemma31
import CDCompact.Shared.GroupTheory.Subgroup.Basic
import CDCompact.Shared.GroupTheory.Subgroup.Commute
import CDCompact.Shared.GroupTheory.Subgroup.ConjAction
import CDCompact.Shared.Logic.Relation

/-!
# Index computations and the Oliver–Segev Example from group data

* `eulerIndex_conj`: `i_F(gKg⁻¹) = i_F(K)`.
* `aCount_eq_one_of_inside`, `sn_transport`.
* `osLemma26Crit`: [OS02, Lemma 2.6] with the sum over representatives of a
  conjugation-closed set `𝒞 ⊆ F` containing every critical member.
* `osCor25Classes`: `∑_a i_F(r a) = 1` for a system of class representatives `r` whose
  classes contain all critical members.
* `critical_mem_cands`, `os32Cond_of_comm`, `maxGraphConn_of_coatom`.
* `TableData` and `exampleOfData` are in `OS/S3/Examples/ExampleOfData.lean`.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_conjugateBy_inv conjugateBy_eq_bot_iff conjugateBy_eq_of_mem_normalizer conjugateBy_inf conjugateBy_inv_conjugateBy conjugateBy_mono conjugateBy_mul conjugateBy_one mem_normalizer_of_conjugateBy_eq normalizer_conjugateBy)
open Subgroup (IsMaxSolvable isMaxSolvable_conjugateBy)
open Set Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb
  CDCompact.Nerve CDCompact.OSChain

namespace CDCompact.OSExamples


variable {G : Type} [Group G]

/-! ### Conjugation helpers -/

section Conj

attribute [local instance] Subgroup.conjMulAction

private lemma smul_eq_cj (g : G) (K : Subgroup G) : g • K = conjugateBy g K := rfl
lemma isMaxSolvable_iff_maximal {M : Subgroup G} :
    IsMaxSolvable M ↔ Maximal (· ∈ SLV G) M := by
  constructor
  · rintro ⟨h1, h2⟩
    exact ⟨h1, fun S hS hle => (h2 S hle hS).le⟩
  · rintro ⟨h1, h2⟩
    exact ⟨h1, fun S hle hS => le_antisymm (h2 hS hle) hle⟩

lemma not_isMaxSolvable_bot [Finite G] (hG : ¬ Group.IsSolvable G) :
    ¬ IsMaxSolvable (⊥ : Subgroup G) := by
  intro h
  have hF := isSeparatingFamily_SLV hG
  have h1 : ∀ x : G, x = 1 := fun x => by
    have := h.2 _ bot_le (hF.zpowers_mem x)
    rw [← Subgroup.mem_bot, ← this]
    exact Subgroup.mem_zpowers x
  have : Subsingleton G := ⟨fun a b => (h1 a).trans (h1 b).symm⟩
  exact hG inferInstance

lemma mem_classOf {K K₀ : Subgroup G} : K ∈ classOf K₀ ↔ ∃ g : G, conjugateBy g K₀ = K := Iff.rfl

lemma self_mem_classOf (K : Subgroup G) : K ∈ classOf K := ⟨1, conjugateBy_one K⟩

lemma classOf_eq_of_mem {K K₀ : Subgroup G} (h : K ∈ classOf K₀) : classOf K = classOf K₀ := by
  obtain ⟨g, hg⟩ := mem_classOf.mp h
  subst hg
  ext L
  simp only [mem_classOf]
  constructor
  · rintro ⟨x, rfl⟩
    exact ⟨x * g, conjugateBy_mul x g K₀⟩
  · rintro ⟨x, rfl⟩
    exact ⟨x * g⁻¹, by rw [conjugateBy_mul, conjugateBy_inv_conjugateBy]⟩

end Conj

/-! ### Class functions and transport -/

section Index

variable [Finite G]

/-- `i_F` is a class function. -/
theorem eulerIndex_conj {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (g : G)
    (K : Subgroup G) : eulerIndex F (conjugateBy g K) = eulerIndex F K := by
  have h := relIndex_mul_eulerIndex_smul hF K g
  have hr : ((conjugateBy g K).relIndex (Subgroup.normalizer (conjugateBy g K : Set G)) : ℚ) = (K.relIndex (Subgroup.normalizer (K : Set G)) : ℚ) := by
    exact_mod_cast Subgroup.relIndex_normalizer_conjugateBy g K
  have hne : (K.relIndex (Subgroup.normalizer (K : Set G)) : ℚ) ≠ 0 := by
    exact_mod_cast Subgroup.index_ne_zero_of_finite (H := K.subgroupOf (Subgroup.normalizer (K : Set G)))
  change ((conjugateBy g K).relIndex (Subgroup.normalizer (conjugateBy g K : Set G)) : ℚ) * eulerIndex F (conjugateBy g K) = _ at h
  rw [hr] at h
  exact mul_left_cancel₀ hne h

/-- `inside(H, K₀)`: every subgroup of `K₀` that is `G`-conjugate to `H` is `K₀`-conjugate
to `H`. -/
def Inside (H K₀ : Subgroup G) : Prop :=
  ∀ L : Subgroup G, L ≤ K₀ → (∃ g : G, L = conjugateBy g H) → ∃ x ∈ K₀, conjugateBy x H = L

omit [Finite G] in
/-- If `K₀ ⊓ N(H) = H` and `H` is `Inside` `K₀`, then `aCount H K₀ = 1`. -/
theorem aCount_eq_one_of_inside {H K₀ : Subgroup G} (hle : H ≤ K₀) (hN : K₀ ⊓ Subgroup.normalizer (H : Set G) = H)
    (hin : Inside H K₀) : aCount H K₀ = 1 := by
  have hH : H ∈ Sset H K₀ := ⟨SN_iff.mpr ⟨hle, hN⟩, 1, conjugateBy_one H⟩
  have key : ∀ ω : orbitRel.Quotient K₀ (Sset H K₀), ω = Quotient.mk _ ⟨H, hH⟩ := by
    intro ω
    obtain ⟨L, rfl⟩ := Quotient.exists_rep ω
    obtain ⟨g, hg⟩ := L.2.2
    obtain ⟨x, hx, hxL⟩ := hin L.1 L.2.1.1 ⟨g, hg.symm⟩
    exact Quotient.sound ⟨⟨x, hx⟩, Subtype.ext hxL⟩
  rw [aCount, Nat.card_eq_one_iff_unique]
  exact ⟨⟨fun ω₁ ω₂ => by rw [key ω₁, key ω₂]⟩, ⟨Quotient.mk _ ⟨H, hH⟩⟩⟩

omit [Finite G] in
/-- Transport of `K₀ ⊓ N(H) = H` to every conjugate of `K₀` containing `H`. -/
theorem sn_transport {H K₀ : Subgroup G} (hN : K₀ ⊓ Subgroup.normalizer (H : Set G) = H) (hin : Inside H K₀) {g : G}
    (hle : H ≤ conjugateBy g K₀) : conjugateBy g K₀ ⊓ Subgroup.normalizer (H : Set G) = H := by
  have h1 : conjugateBy g⁻¹ H ≤ K₀ := by
    have := conjugateBy_mono (g := g⁻¹) hle
    rwa [conjugateBy_inv_conjugateBy] at this
  obtain ⟨x, hx, hxH⟩ := hin _ h1 ⟨g⁻¹, rfl⟩
  have hn : conjugateBy (g * x) H = H := by rw [conjugateBy_mul, hxH, conjugateBy_conjugateBy_inv]
  have hnN : g * x ∈ Subgroup.normalizer (H : Set G) := mem_normalizer_of_conjugateBy_eq hn
  have hK : conjugateBy (g * x) K₀ = conjugateBy g K₀ := by
    rw [conjugateBy_mul, conjugateBy_eq_of_mem_normalizer (Subgroup.le_normalizer hx)]
  have hNN : conjugateBy (g * x) (Subgroup.normalizer (H : Set G)) = Subgroup.normalizer (H : Set G) := conjugateBy_eq_of_mem_normalizer (Subgroup.le_normalizer hnN)
  rw [← hK]
  conv_lhs => rw [← hNN]
  rw [← conjugateBy_inf, hN, hn]

/-! ### [OS02, Lemma 2.6] restricted to a set containing the critical members -/

open Classical in
/-- **`osLemma26Crit`** [OS02, Lemma 2.6] with the sum over representatives of a
conjugation-closed `𝒞 ⊆ F` containing every critical member of `F`. -/
theorem osLemma26Crit {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {H : Subgroup G}
    (hH : H ∈ F) (hNF : Subgroup.normalizer (H : Set G) ∈ F) (hN : H < Subgroup.normalizer (H : Set G))
    (𝒞 : Set (Subgroup G)) (h𝒞F : 𝒞 ⊆ F) (h𝒞c : ∀ K ∈ 𝒞, ∀ g : G, conjugateBy g K ∈ 𝒞)
    (hcrit : ∀ K ∈ F, ChainCritical F K → K ∈ 𝒞) (T : Finset (Subgroup G))
    (hT : ∀ K₀ ∈ T, K₀ ∈ 𝒞 ∧ H < K₀ ∧ K₀ ⊓ Subgroup.normalizer (H : Set G) = H)
    (hrep : ∀ K ∈ 𝒞, H < K → K ⊓ Subgroup.normalizer (H : Set G) = H → ∃! K₀, K₀ ∈ T ∧ ∃ g : G, conjugateBy g K₀ = K) :
    eulerIndex F H = -∑ K₀ ∈ T, (aCount H K₀ : ℚ) * eulerIndex F K₀ := by
  have : Fintype (Subgroup G) := Fintype.ofFinite _
  set R' : Finset (Subgroup G) :=
    Finset.univ.filter (fun K => K ∈ F ∧ K ∉ 𝒞 ∧ H < K ∧ K ⊓ Subgroup.normalizer (H : Set G) = H) with hR'
  let c : Set (Subgroup G) → Subgroup G :=
    fun S => Classical.epsilon (fun K' => K' ∈ R' ∧ classOf K' = S)
  have hc : ∀ K ∈ R', c (classOf K) ∈ R' ∧ classOf (c (classOf K)) = classOf K :=
    fun K hK => Classical.epsilon_spec
      (p := fun K' => K' ∈ R' ∧ classOf K' = classOf K) ⟨K, hK, rfl⟩
  set T' : Finset (Subgroup G) := R'.image (fun K => c (classOf K)) with hT'
  have hT'R : ∀ K ∈ T', K ∈ R' := by
    intro K hK
    obtain ⟨K', hK', rfl⟩ := Finset.mem_image.mp hK
    exact (hc K' hK').1
  have hRmem : ∀ {K}, K ∈ R' → K ∈ F ∧ K ∉ 𝒞 ∧ H < K ∧ K ⊓ Subgroup.normalizer (H : Set G) = H := fun hK => by
    simpa [hR'] using hK
  have hdisj : Disjoint T T' :=
    Finset.disjoint_left.mpr fun K hK hK' => (hRmem (hT'R K hK')).2.1 (hT K hK).1
  have hcl𝒞 : ∀ {K K₀ : Subgroup G}, K ∈ classOf K₀ → K₀ ∈ 𝒞 → K ∈ 𝒞 := by
    intro K K₀ h hK₀
    obtain ⟨g, rfl⟩ := mem_classOf.mp h
    exact h𝒞c _ hK₀ g
  have hcl𝒞' : ∀ {K K₀ : Subgroup G}, K ∈ classOf K₀ → K ∈ 𝒞 → K₀ ∈ 𝒞 := by
    intro K K₀ h hK
    refine hcl𝒞 ?_ hK
    rw [classOf_eq_of_mem h]
    exact self_mem_classOf K₀
  have h := osLemma26Grouped hF hH hNF hN (T ∪ T') ?_ ?_
  · rw [h, Finset.sum_union hdisj, Finset.sum_eq_zero (s := T') fun K hK => ?_, add_zero]
    have hR := hRmem (hT'R K hK)
    have hnc : ¬ ChainCritical F K := fun hcK => hR.2.1 (hcrit K hR.1 hcK)
    rw [eulerIndex_eq_zero_of_not_chainCritical hnc, mul_zero]
  · intro K₀ hK₀
    rcases Finset.mem_union.mp hK₀ with h1 | h1
    · obtain ⟨a, b, c'⟩ := hT K₀ h1
      exact ⟨h𝒞F a, b, c'⟩
    · obtain ⟨a, -, b, c'⟩ := hRmem (hT'R K₀ h1)
      exact ⟨a, b, c'⟩
  · intro K hKF hHK hKN
    by_cases hK𝒞 : K ∈ 𝒞
    · obtain ⟨K₀, ⟨hK₀T, g, hg⟩, huniq⟩ := hrep K hK𝒞 hHK hKN
      refine ⟨K₀, ⟨Finset.mem_union_left _ hK₀T, g, hg⟩, ?_⟩
      rintro K₁ ⟨hK₁, hK₁c⟩
      rcases Finset.mem_union.mp hK₁ with h1 | h1
      · exact huniq K₁ ⟨h1, mem_classOf.mp hK₁c⟩
      · exact absurd (hcl𝒞' hK₁c hK𝒞) (hRmem (hT'R K₁ h1)).2.1
    · have hKR : K ∈ R' := by simp [hR', hKF, hK𝒞, hHK, hKN]
      refine ⟨c (classOf K), ⟨Finset.mem_union_right _ (Finset.mem_image_of_mem _ hKR), ?_⟩, ?_⟩
      · rw [(hc K hKR).2]
        exact self_mem_classOf K
      · rintro K₁ ⟨hK₁, hK₁c⟩
        rcases Finset.mem_union.mp hK₁ with h1 | h1
        · exact absurd (hcl𝒞 hK₁c (hT K₁ h1).1) hK𝒞
        · obtain ⟨K', hK', rfl⟩ := Finset.mem_image.mp h1
          have e : classOf K = classOf K' := (classOf_eq_of_mem hK₁c).trans (hc K' hK').2
          rw [e]

/-! ### [OS02, Cor. 2.5] by classes -/

open Classical in
/-- **`osCor25Classes`** Let `r : ι → F` be a system of pairwise non-conjugate
representatives whose classes contain every critical member of `F`. Then
`∑_a i_F(r a) = 1`. -/
theorem osCor25Classes {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {ι : Type*}
    [Fintype ι] (r : ι → Subgroup G) (hrF : ∀ a, r a ∈ F)
    (hcrit : ∀ K ∈ F, ChainCritical F K → ∃ a, ∃ g : G, K = conjugateBy g (r a))
    (hdis : ∀ a b (g : G), conjugateBy g (r a) = r b → a = b) :
    ∑ a, eulerIndex F (r a) = 1 := by
  have : Fintype (Subgroup G) := Fintype.ofFinite _
  have h25 := osCor25 G F hF
  set S : Finset (Subgroup G) := Finset.univ.filter (· ∈ F) with hS
  rw [finsum_cond_eq_sum_of_cond_iff (t := S) _ (fun {K} _ => by simp [hS])] at h25
  set f : Subgroup G → ℚ := fun K => eulerIndex F K / ((Subgroup.normalizer (K : Set G)).index : ℚ) with hf
  have hsplit : ∀ K ∈ S, f K = ∑ a, if K ∈ classOf (r a) then f K else 0 := by
    intro K hK
    by_cases hc : ChainCritical F K
    · obtain ⟨a, g, rfl⟩ := hcrit K (Finset.mem_filter.mp hK).2 hc
      rw [Finset.sum_eq_single a (fun b _ hb => ite_eq_right fun hmem => hb ?_) (by simp),
        ite_eq_left ⟨g, rfl⟩]
      obtain ⟨x, hx⟩ := mem_classOf.mp hmem
      exact hdis b a (g⁻¹ * x) (by rw [conjugateBy_mul, hx, conjugateBy_inv_conjugateBy])
    · have h0 : eulerIndex F K = 0 := eulerIndex_eq_zero_of_not_chainCritical hc
      simp [hf, h0]
  rw [Finset.sum_congr rfl hsplit, Finset.sum_comm] at h25
  rw [← h25]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.sum_ite, Finset.sum_const_zero, add_zero]
  have hfK : ∀ K ∈ S.filter (· ∈ classOf (r a)), f K = f (r a) := by
    intro K hK
    obtain ⟨g, rfl⟩ := mem_classOf.mp (Finset.mem_filter.mp hK).2
    simp only [hf]
    rw [eulerIndex_conj hF, Subgroup.index_normalizer_conjugateBy]
  rw [Finset.sum_congr rfl hfK, Finset.sum_const, nsmul_eq_mul]
  have e : S.filter (· ∈ classOf (r a)) = Finset.univ.filter (· ∈ classOf (r a)) := by
    ext K
    simp only [hS, Finset.mem_filter, Finset.mem_univ, true_and, and_iff_right_iff_imp]
    intro hK
    obtain ⟨g, rfl⟩ := mem_classOf.mp hK
    exact hF.conj_mem _ (hrF a) g
  have hcard : (S.filter (· ∈ classOf (r a))).card = (Subgroup.normalizer (r a : Set G)).index := by
    rw [e, ← Fintype.card_subtype, ← Nat.card_eq_fintype_card]
    have h1 := card_classOf_mul (r a)
    rw [Subgroup.ConjMulAction.stabilizer_eq_normalizer] at h1
    have h2 := (Subgroup.normalizer (r a : Set G)).card_mul_index
    have h3 : Nat.card {x // x ∈ classOf (r a)} = Nat.card (classOf (r a)) := rfl
    rw [h3]
    refine Nat.eq_of_mul_eq_mul_right (Nat.card_pos (α := Subgroup.normalizer (r a : Set G))) ?_
    rw [h1, mul_comm (Subgroup.normalizer (r a : Set G)).index, h2]
  rw [hcard, hf]
  have hne : ((Subgroup.normalizer (r a : Set G)).index : ℚ) ≠ 0 := by
    exact_mod_cast Subgroup.index_ne_zero_of_finite
  field_simp

end Index

/-! ### Critical members and class graph under `OSGroupCore` -/

section Core

variable [Finite G] {B : Subgroup G} {n k : ℕ} {M : Fin n → Subgroup G}
  {Hc : Fin k → Subgroup G}

/-- **`critical_mem_cands`** A critical, nontrivial, non-maximal solvable subgroup is
conjugate to a candidate. -/
theorem critical_mem_cands (D : OSGroupCore G B M Hc) {H : Subgroup G} (hH : H ∈ SLV G)
    (hc : ChainCritical (SLV G) H) (hnm : ¬ IsMaxSolvable H) (hne : H ≠ ⊥) :
    ∃ (j : Fin k) (g : G), H = conjugateBy g (Hc j) := by
  have hF := isSeparatingFamily_SLV D.not_solv
  by_contra hno
  apply hc
  refine osLemma31aChain G (SLV G) (fun A A' A'' _ hA'' _ h2 => hF.le_mem A'' hA'' A' h2) H hH ?_
  rintro ⟨𝓜, h𝓜, rfl⟩
  have hne𝓜 : 𝓜.Nonempty := by
    rw [Set.nonempty_iff_ne_empty]
    rintro rfl
    rw [sInf_empty] at hH
    exact hF.top_notMem hH
  rcases D.inter 𝓜 hne𝓜 (fun L hL => isMaxSolvable_iff_maximal.mpr (h𝓜 L hL)) hnm with
    h | ⟨j, g, h⟩
  · exact hne h
  · exact hno ⟨j, g, h⟩

/-- **`os32Cond_of_comm`** With commutative candidates and solvable normalizers of the
candidates, the hypothesis of [OS02, Lemma 3.2] holds at every nontrivial non-maximal critical
member of `SLV`. -/
theorem os32Cond_of_comm (D : OSGroupCore G B M Hc)
    (hNs : ∀ j, Group.IsSolvable (Subgroup.normalizer (Hc j : Set G))) :
    ∀ H ∈ SLV G, H ≠ ⊥ → ChainCritical (SLV G) H → ¬ IsMaxIn (SLV G) H →
      OS32Cond (SLV G) H := by
  have hF := isSeparatingFamily_SLV D.not_solv
  intro H hH hne hc hnm
  obtain ⟨j, g, rfl⟩ := critical_mem_cands D hH hc (fun h => hnm (isMaxIn_SLV_iff.mpr h)) hne
  refine ⟨?_, fun K hK hlt hKc hKm => ?_⟩
  · show Subgroup.normalizer (conjugateBy g (Hc j) : Set G) ∈ SLV G
    rw [normalizer_conjugateBy]
    exact hF.conj_mem _ (hNs j) g
  · obtain ⟨j', g', rfl⟩ := critical_mem_cands D hK hKc
      (fun h => hKm (isMaxIn_SLV_iff.mpr h)) (ne_bot_of_gt hlt)
    have hcomm : ∀ x y : G, x ∈ conjugateBy g' (Hc j') → y ∈ conjugateBy g' (Hc j') →
        x * y = y * x := fun x y hx hy => Subgroup.mul_comm_of_mem_conjugateBy
      (fun a ha b hb => D.Hc_comm j' a b ha hb) g' x hx y hy
    have hle : conjugateBy g' (Hc j') ≤ Subgroup.normalizer (conjugateBy g (Hc j) : Set G) := fun x hx => by
      rw [Subgroup.mem_normalizer_iff]
      intro h
      constructor
      · intro hh
        rw [hcomm x h hx (hlt.le hh), mul_assoc, mul_inv_cancel, mul_one]
        exact hh
      · intro hh
        have hhK : h ∈ conjugateBy g' (Hc j') := by
          have := (conjugateBy g' (Hc j')).mul_mem ((conjugateBy g' (Hc j')).mul_mem
            ((conjugateBy g' (Hc j')).inv_mem hx) (hlt.le hh)) hx
          simpa [mul_assoc] using this
        rw [hcomm x h hx hhK, mul_assoc, mul_inv_cancel, mul_one] at hh
        exact hh
    show conjugateBy g (Hc j) < conjugateBy g' (Hc j') ⊓ Subgroup.normalizer (conjugateBy g (Hc j) : Set G)
    rw [inf_eq_left.mpr hle]
    exact hlt

/-- Class-graph adjacency on the maximal representatives: some conjugates meet nontrivially. -/
def ClassAdj {n : ℕ} (M : Fin n → Subgroup G) (i i' : Fin n) : Prop :=
  ∃ g g' : G, conjugateBy g (M i) ⊓ conjugateBy g' (M i') ≠ ⊥

omit [Finite G] in
/-- **`maxGraphConn_of_coatom`** If `B = M i₀` is a coatom, some class `i₁ ≠ i₀` is
adjacent to `i₀`, and the class graph is connected, then the graph of maximal solvable
subgroups (adjacent iff they meet nontrivially) is connected. -/
theorem maxGraphConn_of_coatom (D : OSGroupCore G B M Hc) {i₀ i₁ : Fin n} (hB0 : M i₀ = B)
    (h01 : i₁ ≠ i₀) (hadj : ClassAdj M i₀ i₁)
    (hconn : ∀ i i', Relation.EqvGen (ClassAdj M) i i') : MaxGraphConn (SLV G) := by
  let R : Subgroup G → Subgroup G → Prop :=
    fun A C => IsMaxIn (SLV G) A ∧ IsMaxIn (SLV G) C ∧ A ⊓ C ≠ ⊥
  let 𝒦 : Set (Subgroup G) := {L | Relation.EqvGen R B L}
  have hmaxc : ∀ (x : G) {A}, IsMaxIn (SLV G) A → IsMaxIn (SLV G) (conjugateBy x A) := fun x A hA =>
    isMaxIn_SLV_iff.mpr (isMaxSolvable_conjugateBy (isMaxIn_SLV_iff.mp hA) x)
  have hRc : ∀ x A C, R A C → R (conjugateBy x A) (conjugateBy x C) := by
    rintro x A C ⟨hA, hC, hAC⟩
    refine ⟨hmaxc x hA, hmaxc x hC, ?_⟩
    rw [← conjugateBy_inf]
    exact fun h => hAC (conjugateBy_eq_bot_iff.mp h)
  have hB𝒦 : B ∈ 𝒦 := Relation.EqvGen.refl _
  -- elements of members of `𝒦` preserve `𝒦`
  have hpres : ∀ L₁ ∈ 𝒦, ∀ x ∈ L₁, ∀ L ∈ 𝒦, conjugateBy x L ∈ 𝒦 := by
    intro L₁ hL₁ x hx L hL
    have h1 : Relation.EqvGen R (conjugateBy x B) (conjugateBy x L₁) := Relation.EqvGen.map (conjugateBy x) (hRc x) hL₁
    rw [conjugateBy_eq_of_mem_normalizer (Subgroup.le_normalizer hx)] at h1
    have h2 : Relation.EqvGen R (conjugateBy x B) (conjugateBy x L) := Relation.EqvGen.map (conjugateBy x) (hRc x) hL
    exact Relation.EqvGen.trans _ _ _ (Relation.EqvGen.trans _ _ _ hL₁
      (Relation.EqvGen.symm _ _ h1)) h2
  let S : Subgroup G :=
    { carrier := {x | ∀ L, conjugateBy x L ∈ 𝒦 ↔ L ∈ 𝒦}
      one_mem' := fun L => by rw [conjugateBy_one]
      mul_mem' := fun {a b} ha hb L => by
        show conjugateBy (a * b) L ∈ 𝒦 ↔ L ∈ 𝒦
        rw [conjugateBy_mul]
        exact (ha _).trans (hb L)
      inv_mem' := fun {a} ha L => by
        show conjugateBy a⁻¹ L ∈ 𝒦 ↔ L ∈ 𝒦
        rw [← ha (conjugateBy a⁻¹ L), conjugateBy_conjugateBy_inv] }
  have hleS : ∀ L₁ ∈ 𝒦, L₁ ≤ S := fun L₁ hL₁ x hx L =>
    ⟨fun h => by simpa [conjugateBy_inv_conjugateBy] using hpres L₁ hL₁ x⁻¹ (L₁.inv_mem hx) _ h,
      hpres L₁ hL₁ x hx L⟩
  -- a member of `𝒦` not contained in `B`
  obtain ⟨g, g', hgg⟩ := hadj
  have hB : IsMaxSolvable B := hB0 ▸ D.maxSolv i₀
  set M₁ := conjugateBy (g⁻¹ * g') (M i₁) with hM₁
  have hM₁s : IsMaxSolvable M₁ := isMaxSolvable_conjugateBy (D.maxSolv i₁) _
  have hBM₁ : B ⊓ M₁ ≠ ⊥ := by
    intro h
    apply hgg
    have : conjugateBy g⁻¹ (conjugateBy g (M i₀) ⊓ conjugateBy g' (M i₁)) = B ⊓ M₁ := by
      rw [conjugateBy_inf, conjugateBy_inv_conjugateBy, hB0, hM₁, conjugateBy_mul]
    rw [← this, conjugateBy_eq_bot_iff] at h
    exact h
  have hM₁𝒦 : M₁ ∈ 𝒦 :=
    Relation.EqvGen.rel _ _ ⟨isMaxIn_SLV_iff.mpr hB, isMaxIn_SLV_iff.mpr hM₁s, hBM₁⟩
  have hM₁B : ¬ M₁ ≤ B := by
    intro hle
    have h := hM₁s.2 B hle hB.1
    apply h01
    exact D.nonconj _ _ _ (h.symm.trans hB0.symm)
  have hStop : S = ⊤ := D.B_coatom.2 S (lt_of_le_of_ne (hleS B hB𝒦) fun h =>
    hM₁B ((hleS M₁ hM₁𝒦).trans h.symm.le))
  have hconj : ∀ x : G, ∀ L ∈ 𝒦, conjugateBy x L ∈ 𝒦 := fun x L hL => by
    have hx : x ∈ S := hStop ▸ Subgroup.mem_top x
    exact (hx L).mpr hL
  -- class propagation
  let P : Fin n → Prop := fun i => ∀ x : G, conjugateBy x (M i) ∈ 𝒦
  have hP : ∀ i i', ClassAdj M i i' → P i → P i' := by
    rintro i i' ⟨a, a', haa⟩ hi x
    have h1 : conjugateBy a' (M i') ∈ 𝒦 := Relation.EqvGen.trans _ _ _ (hi a)
      (Relation.EqvGen.rel _ _ ⟨hmaxc a (isMaxIn_SLV_iff.mpr (D.maxSolv i)),
        hmaxc a' (isMaxIn_SLV_iff.mpr (D.maxSolv i')), haa⟩)
    have := hconj (x * a'⁻¹) _ h1
    rwa [conjugateBy_mul, conjugateBy_inv_conjugateBy] at this
  have hPsymm : ∀ i i', ClassAdj M i i' → ClassAdj M i' i := by
    rintro i i' ⟨a, a', haa⟩
    exact ⟨a', a, by rwa [inf_comm]⟩
  have hPiff : ∀ i i', Relation.EqvGen (ClassAdj M) i i' → (P i ↔ P i') := by
    intro i i' h
    induction h with
    | rel x y hxy => exact ⟨hP x y hxy, hP y x (hPsymm x y hxy)⟩
    | refl x => exact Iff.rfl
    | symm x y _ ih => exact ih.symm
    | trans x y z _ _ ih1 ih2 => exact ih1.trans ih2
  have hP0 : P i₀ := fun x => by rw [hB0]; exact hconj x B hB𝒦
  have hall : ∀ L, IsMaxIn (SLV G) L → L ∈ 𝒦 := by
    intro L hL
    obtain ⟨i, x, rfl⟩ := D.cover L (isMaxIn_SLV_iff.mp hL)
    exact (hPiff i₀ i (hconn i₀ i)).mp hP0 x
  intro A C hA hC
  exact Relation.EqvGen.trans _ _ _ (Relation.EqvGen.symm _ _ (hall A hA)) (hall C hC)

end Core

end CDCompact.OSExamples
