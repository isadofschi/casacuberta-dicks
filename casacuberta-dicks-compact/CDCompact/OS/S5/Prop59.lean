/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.Lemma58
import CDCompact.OS.Chain.InUBridge
import CDCompact.OS.S1.Prop17Kunneth

/-!
# [OS02, Prop. 5.9], chain level (the `G`-conjugate case)

* `osProp59Chain`. Put `P = F_{[|K|]}`. The edges `e = [K < M]` and
  `e' = [K' < M]` lie in different `G`-orbits (an element carrying `e` to `e'` normalizes `M`,
  hence lies in `M` by [OS02, Lemma 1.1]), while `K` and `K'` are conjugate, so
  `z = [e] - [e']` is a `1`-cycle of `Δ(P)/G`. No `2`-simplex of `Δ(P)` has a face in the orbit
  of `e` (`face_ne`: below `K` there is no member of `P`; between `K` and `M` there is no
  subgroup; above `M` there is no member of `F`), so the coefficient of `[e]` vanishes on all
  boundaries, but is `1` on `z`: `H₁(Δ(P)/G) ≠ 0`.
* `osProp59Perm`: with [OS02, Lemma 5.8] (`osLemma58Perm`, `F₀ = F`, `n = |K| > 1`).
* `osProp59`: via `OSChain.inUPerm_of_inU` ([OS02, Prop. 1.7] at chain level,
  `OSChain.osProp17Chain`).
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_lt_conjugateBy_iff conjugateBy_mul conjugateBy_one mem_normalizer_of_conjugateBy_eq)
open Finsupp Set MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve

namespace CDCompact.OS5.P59

variable {G : Type} [Group G] [Finite G]

/-- No `2`-simplex of `Δ(F_{[|K|]})` has a face in the `G`-orbit of the edge `K < M`. -/
lemma face_ne {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {M K : Subgroup G}
    (hM : Maximal (· ∈ F) M) (hKmax : ∀ L : Subgroup G, K < L → L ≤ M → L = M)
    (hP : IsConjClosed (famDiv F (Nat.card K))) (e : Chain ↥(famDiv F (Nat.card K)) 1)
    (he0 : (e.1 0).1 = K) (he1 : (e.1 1).1 = M)
    (σ : Chain ↥(famDiv F (Nat.card K)) 2) (i : Fin 3) (k : G) :
    @HSMul.hSMul G _ _ (@instHSMul G _ (chainAct _ hP 1).toSMul) k e ≠ σ.face i := by
  intro h
  have hv : ∀ j : Fin 2, conjugateBy k ((e.1 j).1) = ((σ.face i).1 j).1 := fun j =>
    congrArg (fun τ : Chain ↥(famDiv F (Nat.card K)) 1 => (τ.1 j).1) h
  have h0 := hv 0
  have h1 := hv 1
  rw [he0] at h0
  rw [he1] at h1
  have hlt : ∀ a b : Fin 3, a < b → (σ.1 a).1 < (σ.1 b).1 := fun a b hab => σ.2 hab
  have hinv : ∀ X : Subgroup G, conjugateBy k (conjugateBy k⁻¹ X) = X := fun X => by
    rw [← conjugateBy_mul, mul_inv_cancel, conjugateBy_one]
  fin_cases i
  · -- the face `σ₁ < σ₂`: `σ₀ < σ₁ = K^k` with `|K|` dividing `|σ₀|`
    change conjugateBy k K = (σ.1 1).1 at h0
    obtain ⟨-, hd⟩ := (σ.1 0).2
    have hc : Nat.card (σ.1 1).1 ≤ Nat.card (σ.1 0).1 := by
      rw [← h0, card_conjugateBy]; exact Nat.le_of_dvd Nat.card_pos hd
    exact (hlt 0 1 (by decide)).ne
      (Subgroup.eq_of_le_of_card_ge (hlt 0 1 (by decide)).le hc)
  · -- the face `σ₀ < σ₂`: `σ₁` strictly between `K^k` and `M^k`
    change conjugateBy k K = (σ.1 0).1 at h0
    change conjugateBy k M = (σ.1 2).1 at h1
    have a : K < conjugateBy k⁻¹ (σ.1 1).1 := conjugateBy_lt_conjugateBy_iff.mp (by rw [h0, hinv]; exact hlt 0 1 (by decide))
    have b : conjugateBy k⁻¹ (σ.1 1).1 < M := conjugateBy_lt_conjugateBy_iff.mp (by rw [h1, hinv]; exact hlt 1 2 (by decide))
    exact b.ne (hKmax _ a b.le)
  · -- the face `σ₀ < σ₁`: `σ₂ ∈ F` strictly above `M^k`
    change conjugateBy k M = (σ.1 1).1 at h1
    obtain ⟨hF2, -⟩ := (σ.1 2).2
    have hL : conjugateBy k⁻¹ (σ.1 2).1 ∈ F := hF.conj_mem _ hF2 k⁻¹
    have b : M < conjugateBy k⁻¹ (σ.1 2).1 := conjugateBy_lt_conjugateBy_iff.mp (by rw [h1, hinv]; exact hlt 1 2 (by decide))
    exact b.not_ge (hM.2 hL b.le)

end CDCompact.OS5.P59

namespace CDCompact

open OS5 OS5.P59

/-- **[OS02, Prop. 5.9]** (`G`-conjugate case), nerve form. Let `F` be
separating, `M` maximal in `F`, and `K, K'` maximal subgroups of `M` that are conjugate in `G`
but not in `M`. Then `Δ(F_{[|K|]})/G` is not homologically `0`-dimensional (the edges
`[K, M]`, `[K', M]` form a loop with a free edge). Hypotheses as in `osProp59`.

**[OS02, Prop. 5.9]** (`G`-conjugate case), nerve form. -/
theorem osProp59Chain :
    ∀ (G : Type) [Group G] [Finite G] (F : Set (Subgroup G)), IsSeparatingFamily F →
      ∀ M K K' : Subgroup G, Maximal (· ∈ F) M →
        K < M → (∀ L : Subgroup G, K < L → L ≤ M → L = M) →
        K' < M → (∀ L : Subgroup G, K' < L → L ≤ M → L = M) →
        (∃ g : G, K.map (MulAut.conj g).toMonoidHom = K') →
        (¬ ∃ g ∈ M, K.map (MulAut.conj g).toMonoidHom = K') →
        ∀ hP : IsConjClosed (famDiv F (Nat.card K)),
          ¬ NerveOrbitHomDimLE (famDiv F (Nat.card K)) hP 0 := by
  classical
  intro G _ _ F hF M K K' hM hKM hKmax hK'M _ hconj hnot hP hN
  obtain ⟨g, hg⟩ := hconj
  let P : Set (Subgroup G) := famDiv F (Nat.card K)
  have hMF : M ∈ F := hM.1
  have hKP : K ∈ P := ⟨hF.le_mem M hMF K hKM.le, dvd_rfl⟩
  have hK'P : K' ∈ P := ⟨hF.le_mem M hMF K' hK'M.le, by
    rw [← hg]; exact dvd_of_eq (card_conjugateBy g K).symm⟩
  have hMP : M ∈ P := ⟨hMF, Subgroup.card_dvd_of_le hKM.le⟩
  let D := nerveC P hP
  let a : ↥P := ⟨K, hKP⟩
  let a' : ↥P := ⟨K', hK'P⟩
  let b : ↥P := ⟨M, hMP⟩
  let e₀ : D.S 3 := Nerve.edge (show a < b from hKM)
  let e₁ : D.S 3 := Nerve.edge (show a' < b from hK'M)
  have hnormM : Subgroup.normalizer (M : Set G) = M :=
    normalizer_eq_of_maximal hF hMF (fun L hL hle => le_antisymm (hM.2 hL hle) hle)
  -- the two edges lie in different orbits
  have hne : omk (⊤ : Subgroup G) e₁ ≠ omk (⊤ : Subgroup G) e₀ := by
    intro h
    obtain ⟨k, -, hk⟩ := omk_eq_iff.mp h
    have hM1 : conjugateBy k M = M := congrArg (fun τ : Chain ↥P 1 => (τ.1 1).1) hk
    have hK1 : conjugateBy k K = K' := congrArg (fun τ : Chain ↥P 1 => (τ.1 0).1) hk
    have hkM : k ∈ M := hnormM ▸ mem_normalizer_of_conjugateBy_eq hM1
    exact hnot ⟨k, hkM, hK1⟩
  -- the cycle
  set z : OrbitQ (⊤ : Subgroup G) (D.S 3) →₀ ℤ :=
    proj ℤ ⊤ (D.S 3) (single e₀ 1 - single e₁ 1) with hzdef
  have hz : D.orbitD ⊤ 2 z = 0 := by
    let va : D.S 2 := Nerve.vtx a
    let va' : D.S 2 := Nerve.vtx a'
    let vb : D.S 2 := Nerve.vtx b
    have h0 : D.d 2 (single e₀ 1) = single vb 1 - single va 1 := Nerve.od_two_single_edge _
    have h1 : D.d 2 (single e₁ 1) = single vb 1 - single va' 1 := Nerve.od_two_single_edge _
    have hv : g • va = va' := Subtype.ext (funext fun _ => Subtype.ext hg)
    rw [hzdef, orbitD_proj, map_sub, h0, h1, sub_sub_sub_cancel_left, map_sub, proj_single,
      proj_single, ← hv, omk_smul_of_mem (Subgroup.mem_top g), sub_self]
  obtain ⟨w, -, hw⟩ := hN.1 1 (by norm_num) z Submodule.mem_top hz
  -- the coefficient of `[e₀]` vanishes on boundaries
  have key : ∀ y : D.S 4 →₀ ℤ, (proj ℤ ⊤ (D.S 3) (D.d 3 y)) (omk (⊤ : Subgroup G) e₀) = 0 := by
    intro y
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, Finsupp.add_apply, hx, hy, add_zero]
    | single σ c =>
      have hd : D.d 3 (single σ c) = c • ∑ i : Fin 3, (-1 : ℤ) ^ (i : ℕ) •
          single ((σ : Chain ↥P 2).face i : D.S 3) (1 : ℤ) := od_two_single _ _
      rw [hd, Finset.smul_sum]
      erw [map_sum, Finset.sum_apply']
      refine Finset.sum_eq_zero fun i _ => ?_
      erw [map_smul, map_smul, proj_single]
      rw [Finsupp.smul_apply, Finsupp.smul_apply,
        Finsupp.single_eq_of_ne ?_, smul_zero, smul_zero]
      intro h
      obtain ⟨k, -, hk⟩ := omk_eq_iff.mp h.symm
      exact face_ne hF hM hKmax hP e₀ rfl rfl σ i k hk
  obtain ⟨y, rfl⟩ := proj_surjective (k := ℤ) (K := (⊤ : Subgroup G)) w
  change D.orbitD ⊤ 3 (proj ℤ ⊤ (D.S 4) y) = z at hw
  rw [orbitD_proj] at hw
  have h1 : (proj ℤ ⊤ (D.S 3) (D.d 3 y)) (omk (⊤ : Subgroup G) e₀) =
      z (omk (⊤ : Subgroup G) e₀) := congrArg (fun x => x (omk (⊤ : Subgroup G) e₀)) hw
  rw [key, hzdef, map_sub, proj_single, proj_single, Finsupp.sub_apply, Finsupp.single_eq_same,
    Finsupp.single_eq_of_ne hne.symm] at h1
  norm_num at h1

/-- **[OS02, Prop. 5.9]** (`G`-conjugate case), chain level: under the
hypotheses of `osProp59`, `(G, F) ∉ 𝒰`.

**[OS02, Prop. 5.9]** (`G`-conjugate case), chain level. -/
theorem osProp59Perm :
    ∀ (G : Type) [Group G] [Finite G] (F : Set (Subgroup G)), IsSeparatingFamily F →
      ∀ M K K' : Subgroup G, Maximal (· ∈ F) M →
        K < M → (∀ L : Subgroup G, K < L → L ≤ M → L = M) →
        K' < M → (∀ L : Subgroup G, K' < L → L ≤ M → L = M) →
        (∃ g : G, K.map (MulAut.conj g).toMonoidHom = K') →
        (¬ ∃ g ∈ M, K.map (MulAut.conj g).toMonoidHom = K') →
        ¬ OSChain.InUPerm G F := by
  intro G _ _ F hF M K K' hM hKM hKmax hK'M hK'max hconj hnot hU
  have hP : IsConjClosed (famDiv F (Nat.card K)) := fun H hH g =>
    ⟨hF.conj_mem H hH.1 g, by rw [show Nat.card ↥(H.map (MulAut.conj g).toMonoidHom) =
      Nat.card H from card_conjugateBy g H]; exact hH.2⟩
  have hK1 : 1 < Nat.card K := by
    by_contra h
    push Not at h
    have hK : K = ⊥ := (Subgroup.card_le_one_iff_eq_bot K).mp h
    obtain ⟨g, hg⟩ := hconj
    refine hnot ⟨1, one_mem _, ?_⟩
    rw [← hg, hK, Subgroup.map_bot, Subgroup.map_bot]
  exact osProp59Chain G F hF M K K' hM hKM hKmax hK'M hK'max hconj hnot hP
    (osLemma58Perm G F F hF hU hF.conj_mem (fun _ h => h.1) subset_rfl _ hK1 hP)

/-- **[OS02, Prop. 5.9]** (the case of `G`-conjugacy). Let `F` be
separating and `M` a maximal member of `F` containing two maximal subgroups `K, K'` of `M` that
are conjugate in `G` but not in `M`. Then `(G, F) ∉ 𝒰`.

**[OS02, Prop. 5.9]** (`G`-conjugate case), topological form. -/
theorem osProp59 :
    ∀ (G : Type) [Group G] [Finite G] (F : Set (Subgroup G)), IsSeparatingFamily F →
      ∀ M K K' : Subgroup G, Maximal (· ∈ F) M →
        K < M → (∀ L : Subgroup G, K < L → L ≤ M → L = M) →
        K' < M → (∀ L : Subgroup G, K' < L → L ≤ M → L = M) →
        (∃ g : G, K.map (MulAut.conj g).toMonoidHom = K') →
        (¬ ∃ g ∈ M, K.map (MulAut.conj g).toMonoidHom = K') →
        ¬ InU G F := by
  intro G _ _ F hF M K K' hM hKM hKmax hK'M hK'max hconj hnot hU
  exact osProp59Perm G F hF M K K' hM hKM hKmax hK'M hK'max hconj hnot
    (OSChain.inUPerm_of_inU hF hU)

end CDCompact
