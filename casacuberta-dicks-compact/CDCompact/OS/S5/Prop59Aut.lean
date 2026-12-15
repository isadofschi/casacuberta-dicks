/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.Prop59
import CDCompact.Shared.GroupTheory.Subgroup.MulEquiv

/-!
# [OS02, Prop. 5.9], the `𝒢`-versions (`Inn(G) ≤ 𝒢 ≤ Aut(G)`), chain level

* `P59A.FreeEdge`, `P59A.not_homDim_of_ocycle`: the free-edge argument of `osProp59Chain` for an
  arbitrary group `Γ` and conjugation-closed `P`: an edge `e = [A < B]` of `Δ(P)` such that no
  member of `P` lies below a conjugate of `A`, no subgroup lies strictly between `A^k` and `B^k`,
  and no member of `P` lies above a conjugate of `B`, is a face of no `2`-simplex; so a `1`-cycle
  of `Δ(P)/Γ` with nonzero coefficient on `[e]` is not a boundary.
* `osProp59AutChain`: in `Δ(ι(F_{[|K|]}))/Γ`, `[e] - [e']` with
  `e = [ιK < ιM]`, `e' = [ιK' < ιM]` is such a cycle (`γ ιK γ⁻¹ = ιK'`; the edges lie in different
  `Γ`-orbits by hypothesis).
* `P59A.not_homDim_aut`: **the `𝒢`-version on the `G`-orbit space** (no `𝒢`-form of
  [OS02, Lemma 5.8] needed). Let `τ ∈ 𝒢` with `τK = K'` and `N = ord(τ)`. In `Δ(F_{[|K|]})` the
  chain `z = Σ_{i<N} ([τⁱK < τⁱM] - [τⁱK' < τⁱM])` is a cycle (telescoping: `τⁱK' = τⁱ⁺¹K`,
  `τᴺ = 1`). Its coefficient on the `G`-orbit of `e = [K < M]` is `≥ 1`: no `[τⁱK' < τⁱM]` lies in
  that orbit, since `g·[K < M] = [τⁱK' < τⁱM]` makes `cⱼ(g⁻¹)τⁱ ∈ 𝒢` fix `M` and carry `K'` to `K`.
  So `H₁(Δ(F_{[|K|]})/G) ≠ 0`, contradicting the `G`-orbit [OS02, Lemma 5.8] (`osLemma58Perm`).
* `osProp59AutPerm`, via `autHom ι : Γ →* MulAut G` (`γ ↦ ι⁻¹ ∘ c_γ ∘ ι`,
  `autConj ι γ H = autHom ι γ (H)`).
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_inv_conjugateBy conjugateBy_lt_conjugateBy conjugateBy_one)
open Finsupp Set MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve

namespace CDCompact.OS5.P59A

/-! ### The free-edge argument, for any group -/

section Free

variable {Γ : Type} [Group Γ] (P : Set (Subgroup Γ))

/-- The edge `e` of `Δ(P)` is free in the sense of [OS02, proof of Prop. 5.9]. -/
structure FreeEdge (e : Chain ↥P 1) : Prop where
  below : ∀ X ∈ P, ∀ k : Γ, X < conjugateBy k (e.1 0).1 → False
  between : ∀ (k : Γ) (L : Subgroup Γ), conjugateBy k (e.1 0).1 < L → L < conjugateBy k (e.1 1).1 → False
  above : ∀ X ∈ P, ∀ k : Γ, conjugateBy k (e.1 1).1 < X → False

variable {P} {hP : IsConjClosed P}

lemma face_ne_gen {e : Chain ↥P 1} (hfe : FreeEdge P e) (σ : Chain ↥P 2) (i : Fin 3) (k : Γ) :
    @HSMul.hSMul Γ _ _ (@instHSMul Γ _ (chainAct _ hP 1).toSMul) k e ≠ σ.face i := by
  intro h
  have hv : ∀ j : Fin 2, conjugateBy k ((e.1 j).1) = ((σ.face i).1 j).1 := fun j =>
    congrArg (fun τ : Chain ↥P 1 => (τ.1 j).1) h
  have h0 := hv 0
  have h1 := hv 1
  have hlt : ∀ a b : Fin 3, a < b → (σ.1 a).1 < (σ.1 b).1 := fun a b hab => σ.2 hab
  fin_cases i
  · change conjugateBy k (e.1 0).1 = (σ.1 1).1 at h0
    exact hfe.below _ (σ.1 0).2 k (by rw [h0]; exact hlt 0 1 (by decide))
  · change conjugateBy k (e.1 0).1 = (σ.1 0).1 at h0
    change conjugateBy k (e.1 1).1 = (σ.1 2).1 at h1
    exact hfe.between k (σ.1 1).1 (by rw [h0]; exact hlt 0 1 (by decide))
      (by rw [h1]; exact hlt 1 2 (by decide))
  · change conjugateBy k (e.1 1).1 = (σ.1 1).1 at h1
    exact hfe.above _ (σ.1 2).2 k (by rw [h1]; exact hlt 1 2 (by decide))

/-- The coefficient of the orbit of a free edge vanishes on boundaries. -/
lemma coeff_bd_zero {e : Chain ↥P 1} (hfe : FreeEdge P e) (y : (nerveC P hP).S 4 →₀ ℤ) :
    (proj ℤ ⊤ ((nerveC P hP).S 3) ((nerveC P hP).d 3 y))
      (omk (⊤ : Subgroup Γ) (e : (nerveC P hP).S 3)) = 0 := by
  classical
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, Finsupp.add_apply, hx, hy, add_zero]
  | single σ c =>
    have hd : (nerveC P hP).d 3 (single σ c) = c • ∑ i : Fin 3, (-1 : ℤ) ^ (i : ℕ) •
        single ((σ : Chain ↥P 2).face i : (nerveC P hP).S 3) (1 : ℤ) := od_two_single _ _
    rw [hd, Finset.smul_sum]
    erw [map_sum, Finset.sum_apply']
    refine Finset.sum_eq_zero fun i _ => ?_
    erw [map_smul, map_smul, proj_single]
    rw [Finsupp.smul_apply, Finsupp.smul_apply,
      Finsupp.single_eq_of_ne ?_, smul_zero, smul_zero]
    intro h
    obtain ⟨k, -, hk⟩ := omk_eq_iff.mp h.symm
    exact face_ne_gen (hP := hP) hfe σ i k hk

/-- **A `1`-cycle of `Δ(P)/Γ` with nonzero coefficient on a free edge is not a boundary.** -/
theorem not_homDim_of_ocycle {e : Chain ↥P 1} (hfe : FreeEdge P e)
    (z : OrbitQ (⊤ : Subgroup Γ) ((nerveC P hP).S 3) →₀ ℤ)
    (hz : (nerveC P hP).orbitD ⊤ 2 z = 0)
    (hc : z (omk (⊤ : Subgroup Γ) (e : (nerveC P hP).S 3)) ≠ 0) :
    ¬ NerveOrbitHomDimLE P hP 0 := by
  intro hN
  obtain ⟨w, -, hw⟩ := hN.1 1 (by norm_num) z Submodule.mem_top hz
  obtain ⟨y, rfl⟩ := proj_surjective (k := ℤ) (K := (⊤ : Subgroup Γ)) w
  change (nerveC P hP).orbitD ⊤ 3 (proj ℤ ⊤ ((nerveC P hP).S 4) y) = z at hw
  rw [orbitD_proj] at hw
  apply hc
  rw [← hw]
  exact coeff_bd_zero hfe y

end Free

/-! ### The `𝒢`-version on the `G`-orbit space -/

section Tele

variable {G : Type} [Group G] [Finite G]

/-- **[OS02, Prop. 5.9], `𝒢`-version, nerve form on `Δ(F_{[|K|]})/G`.** `τ` generates (with
`Inn(G)`) the relevant part of `𝒢`; `hstab` says no element `c_g τⁱ` fixes `M` and carries `K'`
to `K`. -/
theorem not_homDim_aut {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {M K K' : Subgroup G}
    (hM : Maximal (· ∈ F) M) (hKM : K < M) (hKmax : ∀ L : Subgroup G, K < L → L ≤ M → L = M)
    (hK'M : K' < M) (τ : MulAut G) (hτF : ∀ i : ℕ, M.map (τ ^ i).toMonoidHom ∈ F)
    (hτK : K.map τ.toMonoidHom = K')
    (hstab : ∀ (g : G) (i : ℕ), conjugateBy g (M.map (τ ^ i).toMonoidHom) = M →
      conjugateBy g (K'.map (τ ^ i).toMonoidHom) = K → False)
    (hP : IsConjClosed (famDiv F (Nat.card K))) :
    ¬ NerveOrbitHomDimLE (famDiv F (Nat.card K)) hP 0 := by
  classical
  have : Finite (MulAut G) :=
    Finite.of_injective (fun f : MulAut G => (f : G → G)) DFunLike.coe_injective
  have hN : 0 < orderOf τ := orderOf_pos τ
  let P : Set (Subgroup G) := famDiv F (Nat.card K)
  let Ki : ℕ → Subgroup G := fun i => K.map (τ ^ i).toMonoidHom
  let Mi : ℕ → Subgroup G := fun i => M.map (τ ^ i).toMonoidHom
  let K'i : ℕ → Subgroup G := fun i => K'.map (τ ^ i).toMonoidHom
  have hMP : ∀ i, Mi i ∈ P := fun i =>
    ⟨hτF i, by rw [Subgroup.card_map_of_injective (MulEquiv.injective (τ ^ i))]; exact
        Subgroup.card_dvd_of_le hKM.le⟩
  have hKP : ∀ i, Ki i ∈ P := fun i =>
    ⟨hF.le_mem _ (hτF i) _ ((Subgroup.map_lt_map_iff_of_injective (MulEquiv.injective (τ ^ i))).2
        hKM).le,
      by rw [Subgroup.card_map_of_injective (MulEquiv.injective (τ ^ i))]⟩
  have hK'eq : ∀ i, K'i i = Ki (i + 1) := by
    intro i
    show K'.map (τ ^ i).toMonoidHom = K.map (τ ^ (i + 1)).toMonoidHom
    rw [← hτK, Subgroup.map_map_mulAut, ← pow_succ]
  have hK'P : ∀ i, K'i i ∈ P := fun i => by rw [hK'eq]; exact hKP _
  have hK0 : Ki 0 = K := by show K.map (τ ^ 0).toMonoidHom = K; rw [pow_zero,
      Subgroup.map_mulAut_one]
  have hM0 : Mi 0 = M := by show M.map (τ ^ 0).toMonoidHom = M; rw [pow_zero,
      Subgroup.map_mulAut_one]
  let a : ℕ → ↥P := fun i => ⟨Ki i, hKP i⟩
  let a' : ℕ → ↥P := fun i => ⟨K'i i, hK'P i⟩
  let b : ℕ → ↥P := fun i => ⟨Mi i, hMP i⟩
  have hab : ∀ i, a i < b i := fun i =>
    (Subgroup.map_lt_map_iff_of_injective (MulEquiv.injective (τ ^ i))).2 hKM
  have ha'b : ∀ i, a' i < b i := fun i =>
    (Subgroup.map_lt_map_iff_of_injective (MulEquiv.injective (τ ^ i))).2 hK'M
  let D := nerveC P hP
  let e : ℕ → D.S 3 := fun i => Nerve.edge (hab i)
  let f : ℕ → D.S 3 := fun i => Nerve.edge (ha'b i)
  let z : D.S 3 →₀ ℤ := ∑ i ∈ Finset.range (orderOf τ), (single (e i) 1 - single (f i) 1)
  -- `z` is a cycle
  have ha'eq : ∀ i, a' i = a (i + 1) := fun i => Subtype.ext (hK'eq i)
  have haN : a (orderOf τ) = a 0 := Subtype.ext (by
    show K.map (τ ^ orderOf τ).toMonoidHom = K.map (τ ^ 0).toMonoidHom
    rw [pow_orderOf_eq_one, pow_zero])
  have hz : D.d 2 z = 0 := by
    have h1 : ∀ i, D.d 2 (single (e i) 1 - single (f i) 1) =
        single (Nerve.vtx (a (i + 1))) 1 - single (Nerve.vtx (a i)) 1 := by
      intro i
      have he : D.d 2 (single (e i) 1) =
          single (Nerve.vtx (b i)) 1 - single (Nerve.vtx (a i)) 1 := Nerve.od_two_single_edge _
      have hf : D.d 2 (single (f i) 1) =
          single (Nerve.vtx (b i)) 1 - single (Nerve.vtx (a' i)) 1 := Nerve.od_two_single_edge _
      rw [map_sub, he, hf, ha'eq]
      abel
    show D.d 2 (∑ i ∈ Finset.range (orderOf τ), (single (e i) 1 - single (f i) 1)) = 0
    rw [map_sum, Finset.sum_congr rfl fun i _ => h1 i]
    refine (Finset.sum_range_sub
      (fun i => (single (Nerve.vtx (a i) : D.S 2) (1 : ℤ))) (orderOf τ)).trans ?_
    rw [haN]
    exact sub_self _
  -- no `f i` lies in the orbit of `e 0`
  have hne : ∀ i, omk (⊤ : Subgroup G) (f i) ≠ omk (⊤ : Subgroup G) (e 0) := by
    intro i h
    obtain ⟨k, -, hk⟩ := omk_eq_iff.mp h
    have hM1 : conjugateBy k (Mi 0) = Mi i := congrArg (fun τ : Chain ↥P 1 => (τ.1 1).1) hk
    have hK1 : conjugateBy k (Ki 0) = K'i i := congrArg (fun τ : Chain ↥P 1 => (τ.1 0).1) hk
    rw [hM0] at hM1
    rw [hK0] at hK1
    refine hstab k⁻¹ i ?_ ?_
    · show conjugateBy k⁻¹ (Mi i) = M
      rw [← hM1, conjugateBy_inv_conjugateBy]
    · show conjugateBy k⁻¹ (K'i i) = K
      rw [← hK1, conjugateBy_inv_conjugateBy]
  have hterm : ∀ i, proj ℤ ⊤ (D.S 3) (single (e i) 1 - single (f i) 1) (omk (⊤ : Subgroup G) (e 0)) =
      if omk (⊤ : Subgroup G) (e i) = omk (⊤ : Subgroup G) (e 0) then 1 else 0 := by
    intro i
    rw [map_sub, proj_single, proj_single, Finsupp.sub_apply, Finsupp.single_apply,
      Finsupp.single_apply, if_neg (hne i), sub_zero]
  have hcoef : proj ℤ ⊤ (D.S 3) z (omk (⊤ : Subgroup G) (e 0)) ≠ 0 := by
    have hsum : proj ℤ ⊤ (D.S 3) z (omk (⊤ : Subgroup G) (e 0)) = ∑ i ∈ Finset.range (orderOf τ),
        (if omk (⊤ : Subgroup G) (e i) = omk (⊤ : Subgroup G) (e 0) then (1 : ℤ) else 0) := by
      show proj ℤ ⊤ (D.S 3) (∑ i ∈ Finset.range (orderOf τ),
        (single (e i) 1 - single (f i) 1)) (omk (⊤ : Subgroup G) (e 0)) = _
      rw [map_sum, Finset.sum_apply']
      exact Finset.sum_congr rfl fun i _ => hterm i
    rw [hsum]
    apply ne_of_gt
    calc (0 : ℤ) < 1 := one_pos
      _ = (if omk (⊤ : Subgroup G) (e 0) = omk (⊤ : Subgroup G) (e 0) then (1 : ℤ) else 0) := by simp
      _ ≤ _ := Finset.single_le_sum
          (f := fun i => if omk (⊤ : Subgroup G) (e i) = omk (⊤ : Subgroup G) (e 0) then (1 : ℤ) else 0)
          (fun i _ => by split_ifs <;> norm_num) (Finset.mem_range.mpr hN)
  -- the free edge
  have hfe : FreeEdge P (e 0) := by
    refine ⟨fun X hX k hlt => ?_, fun k L h1 h2 => ?_, fun X hX k hlt => ?_⟩
    · change X < conjugateBy k (Ki 0) at hlt
      rw [hK0] at hlt
      have hc : Nat.card (conjugateBy k K) ≤ Nat.card X := by
        rw [card_conjugateBy]; exact Nat.le_of_dvd Nat.card_pos hX.2
      exact hlt.ne (Subgroup.eq_of_le_of_card_ge hlt.le hc)
    · change conjugateBy k (Ki 0) < L at h1
      change L < conjugateBy k (Mi 0) at h2
      rw [hK0] at h1
      rw [hM0] at h2
      have a1 : K < conjugateBy k⁻¹ L := by
        have := conjugateBy_lt_conjugateBy (g := k⁻¹) h1; rwa [conjugateBy_inv_conjugateBy] at this
      have b1 : conjugateBy k⁻¹ L < M := by
        have := conjugateBy_lt_conjugateBy (g := k⁻¹) h2; rwa [conjugateBy_inv_conjugateBy] at this
      exact b1.ne (hKmax _ a1 b1.le)
    · change conjugateBy k (Mi 0) < X at hlt
      rw [hM0] at hlt
      have hL : conjugateBy k⁻¹ X ∈ F := hF.conj_mem _ hX.1 k⁻¹
      have b1 : M < conjugateBy k⁻¹ X := by
        have := conjugateBy_lt_conjugateBy (g := k⁻¹) hlt; rwa [conjugateBy_inv_conjugateBy] at this
      exact b1.not_ge (hM.2 hL b1.le)
  refine not_homDim_of_ocycle hfe (proj ℤ ⊤ (D.S 3) z) ?_ hcoef
  rw [orbitD_proj, hz, map_zero]

/-- **[OS02, Prop. 5.9], `𝒢`-version**, chain level, in terms of one automorphism `τ`. -/
theorem not_inUPerm_aut {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hU : OSChain.InUPerm G F) {M K K' : Subgroup G}
    (hM : Maximal (· ∈ F) M) (hKM : K < M) (hKmax : ∀ L : Subgroup G, K < L → L ≤ M → L = M)
    (hK'M : K' < M) (τ : MulAut G) (hτF : ∀ i : ℕ, M.map (τ ^ i).toMonoidHom ∈ F)
    (hτK : K.map τ.toMonoidHom = K')
    (hstab : ∀ (g : G) (i : ℕ), conjugateBy g (M.map (τ ^ i).toMonoidHom) = M →
      conjugateBy g (K'.map (τ ^ i).toMonoidHom) = K → False) : False := by
  have hP : IsConjClosed (famDiv F (Nat.card K)) := fun H hH g =>
    ⟨hF.conj_mem H hH.1 g, by rw [show Nat.card ↥(H.map (MulAut.conj g).toMonoidHom) =
      Nat.card H from card_conjugateBy g H]; exact hH.2⟩
  have hK1 : 1 < Nat.card K := by
    by_contra h
    push Not at h
    have hK : K = ⊥ := (Subgroup.card_le_one_iff_eq_bot K).mp h
    refine hstab 1 0 ?_ ?_
    · rw [conjugateBy_one, pow_zero, Subgroup.map_mulAut_one]
    · rw [conjugateBy_one, pow_zero, Subgroup.map_mulAut_one, ← hτK, hK, Subgroup.map_bot]
  exact not_homDim_aut hF hM hKM hKmax hK'M τ hτF hτK hstab hP
    (osLemma58Perm G F F hF hU hF.conj_mem (fun _ h => h.1) subset_rfl _ hK1 hP)

end Tele

/-! ### `Γ ⊇ ι(G)` and `Aut(G)` -/

section Gamma

variable {G Γ : Type} [Group G] [Group Γ] (ι : G →* Γ) (hinj : Function.Injective ι)
  [hn : ι.range.Normal]

/-- The automorphism of `G` induced by `γ ∈ Γ`: `ι⁻¹ ∘ c_γ ∘ ι`. -/
noncomputable def autFun (γ : Γ) : MulAut G :=
  ((MonoidHom.ofInjective hinj).trans (MulAut.conjNormal γ)).trans
    (MonoidHom.ofInjective hinj).symm

omit hn in
private lemma ι_ofInjective_symm (y : ι.range) : ι ((MonoidHom.ofInjective hinj).symm y) = y := by
  rw [← MonoidHom.ofInjective_apply hinj, MulEquiv.apply_symm_apply]

lemma ι_autFun (γ : Γ) (x : G) : ι (autFun ι hinj γ x) = γ * ι x * γ⁻¹ := by
  simp only [autFun, MulEquiv.trans_apply]
  rw [ι_ofInjective_symm, MulAut.conjNormal_apply, MonoidHom.ofInjective_apply]

/-- `γ ↦ ι⁻¹ ∘ c_γ ∘ ι` as a homomorphism `Γ → Aut(G)`. -/
noncomputable def autHom : Γ →* MulAut G where
  toFun := autFun ι hinj
  map_one' := by
    ext x
    apply hinj
    rw [ι_autFun]
    simp
  map_mul' γ δ := by
    ext x
    apply hinj
    rw [MulAut.mul_apply, ι_autFun, ι_autFun, ι_autFun]
    group

lemma ι_autHom (γ : Γ) (x : G) : ι (autHom ι hinj γ x) = γ * ι x * γ⁻¹ := ι_autFun ι hinj γ x

lemma autHom_ι (g : G) : autHom ι hinj (ι g) = MulAut.conj g := by
  ext x
  apply hinj
  rw [ι_autHom, MulAut.conj_apply, map_mul, map_mul, map_inv]

lemma map_autHom (γ : Γ) (H : Subgroup G) :
    (H.map (autHom ι hinj γ).toMonoidHom).map ι = conjugateBy γ (H.map ι) := by
  show _ = (H.map ι).map (MulAut.conj γ).toMonoidHom
  rw [Subgroup.map_map, Subgroup.map_map]
  congr 1
  ext x
  exact ι_autHom ι hinj γ x

lemma autConj_eq (γ : Γ) (H : Subgroup G) :
    autConj ι γ H = H.map (autHom ι hinj γ).toMonoidHom := by
  show (conjugateBy γ (H.map ι)).comap ι = _
  rw [← map_autHom, Subgroup.comap_map_eq_self_of_injective hinj]

include hinj in
lemma map_autConj (γ : Γ) (H : Subgroup G) : (autConj ι γ H).map ι = conjugateBy γ (H.map ι) := by
  rw [autConj_eq ι hinj, map_autHom]
end Gamma

end CDCompact.OS5.P59A

namespace CDCompact

open OS5 OS5.P59A

/-- **[OS02, Prop. 5.9]** (general case), chain level: under the
hypotheses of `osProp59AutChain`, `(G, F) ∉ 𝒰`.

**[OS02, Prop. 5.9]** (general case), chain level. -/
theorem osProp59AutPerm :
    ∀ (G : Type) [Group G] [Finite G] (Γ : Type) [Group Γ] [Finite Γ] (ι : G →* Γ),
      Function.Injective ι → ι.range.Normal →
      ∀ F : Set (Subgroup G), IsSeparatingFamily F → (∀ γ : Γ, ∀ H ∈ F, autConj ι γ H ∈ F) →
      ∀ M K K' : Subgroup G, Maximal (· ∈ F) M →
        K < M → (∀ L : Subgroup G, K < L → L ≤ M → L = M) →
        K' < M → (∀ L : Subgroup G, K' < L → L ≤ M → L = M) →
        (∃ γ : Γ, autConj ι γ K = K') →
        (¬ ∃ γ : Γ, autConj ι γ M = M ∧ autConj ι γ K = K') →
        ¬ OSChain.InUPerm G F := by
  intro G _ _ Γ _ _ ι hinj hn F hF hinv M K K' hM hKM hKmax hK'M _ hconj hnot hU
  have := hn
  obtain ⟨γ, hγ⟩ := hconj
  have hcj : ∀ (g : G) (i : ℕ) (H : Subgroup G),
      conjugateBy g (H.map (autHom ι hinj γ ^ i).toMonoidHom) = autConj ι (ι g * γ ^ i) H := by
    intro g i H
    rw [autConj_eq ι hinj, map_mul, map_pow, autHom_ι]
    exact Subgroup.map_map_mulAut _ _ H
  refine not_inUPerm_aut hF hU hM hKM hKmax hK'M (autHom ι hinj γ) (fun i => ?_) ?_
    (fun g i h1 h2 => ?_)
  · rw [← map_pow, ← autConj_eq ι hinj]
    exact hinv _ M hM.1
  · rw [← autConj_eq ι hinj]
    exact hγ
  · rw [hcj, autConj_eq ι hinj] at h1 h2
    refine hnot ⟨(ι g * γ ^ i)⁻¹, ?_, ?_⟩
    · rw [autConj_eq ι hinj, map_inv]
      exact Subgroup.map_mulAut_inv_of_map_eq h1
    · rw [autConj_eq ι hinj, map_inv]
      exact Subgroup.map_mulAut_inv_of_map_eq h2

/-- **[OS02, Prop. 5.9]** (general case), nerve form. `𝒢` with
`Inn(G) ≤ 𝒢 ≤ Aut(G)` leaves `F` invariant (encoded by `Γ ⊇ ι(G)`, see the section comment);
`M` is maximal in `F`, `K, K'` are maximal subgroups of `M` in one `𝒢`-orbit but not in one
orbit of the stabilizer of `M` in `𝒢`. Then `Δ(F_{[|K|]})/𝒢` is not homologically
`0`-dimensional.

**[OS02, Prop. 5.9]** (general case), nerve form on `Δ(ι(F_{[|K|]}))/Γ`. -/
theorem osProp59AutChain :
    ∀ (G : Type) [Group G] [Finite G] (Γ : Type) [Group Γ] [Finite Γ] (ι : G →* Γ),
      Function.Injective ι → ι.range.Normal →
      ∀ F : Set (Subgroup G), IsSeparatingFamily F → (∀ γ : Γ, ∀ H ∈ F, autConj ι γ H ∈ F) →
      ∀ M K K' : Subgroup G, Maximal (· ∈ F) M →
        K < M → (∀ L : Subgroup G, K < L → L ≤ M → L = M) →
        K' < M → (∀ L : Subgroup G, K' < L → L ≤ M → L = M) →
        (∃ γ : Γ, autConj ι γ K = K') →
        (¬ ∃ γ : Γ, autConj ι γ M = M ∧ autConj ι γ K = K') →
        ∀ hP : IsConjClosed (famMap ι (famDiv F (Nat.card K))),
          ¬ NerveOrbitHomDimLE (famMap ι (famDiv F (Nat.card K))) hP 0 := by
  classical
  intro G _ _ Γ _ _ ι hinj hn F hF hinv M K K' hM hKM hKmax hK'M _ hconj hnot hP
  have := hn
  obtain ⟨γ, hγ⟩ := hconj
  let P0 : Set (Subgroup G) := famDiv F (Nat.card K)
  let P : Set (Subgroup Γ) := famMap ι P0
  have hMF : M ∈ F := hM.1
  have hKP0 : K ∈ P0 := ⟨hF.le_mem M hMF K hKM.le, dvd_rfl⟩
  have hK'P0 : K' ∈ P0 := ⟨hF.le_mem M hMF K' hK'M.le, by
    rw [← hγ, autConj_eq ι hinj,
      Subgroup.card_map_of_injective (MulEquiv.injective (autHom ι hinj γ))]⟩
  have hMP0 : M ∈ P0 := ⟨hMF, Subgroup.card_dvd_of_le hKM.le⟩
  let a : ↥P := ⟨K.map ι, K, hKP0, rfl⟩
  let a' : ↥P := ⟨K'.map ι, K', hK'P0, rfl⟩
  let b : ↥P := ⟨M.map ι, M, hMP0, rfl⟩
  have hab : a < b := (Subgroup.map_lt_map_iff_of_injective hinj).mpr hKM
  have ha'b : a' < b := (Subgroup.map_lt_map_iff_of_injective hinj).mpr hK'M
  let D := nerveC P hP
  let e₀ : D.S 3 := Nerve.edge hab
  let e₁ : D.S 3 := Nerve.edge ha'b
  have hne : omk (⊤ : Subgroup Γ) e₁ ≠ omk (⊤ : Subgroup Γ) e₀ := by
    intro h
    obtain ⟨k, -, hk⟩ := omk_eq_iff.mp h
    have hM1 : conjugateBy k (M.map ι) = M.map ι := congrArg (fun τ : Chain ↥P 1 => (τ.1 1).1) hk
    have hK1 : conjugateBy k (K.map ι) = K'.map ι := congrArg (fun τ : Chain ↥P 1 => (τ.1 0).1) hk
    refine hnot ⟨k, ?_, ?_⟩
    · show (conjugateBy k (M.map ι)).comap ι = M
      rw [hM1, Subgroup.comap_map_eq_self_of_injective hinj]
    · show (conjugateBy k (K.map ι)).comap ι = K'
      rw [hK1, Subgroup.comap_map_eq_self_of_injective hinj]
  set z : OrbitQ (⊤ : Subgroup Γ) (D.S 3) →₀ ℤ :=
    proj ℤ ⊤ (D.S 3) (single e₀ 1 - single e₁ 1) with hzdef
  have hz : D.orbitD ⊤ 2 z = 0 := by
    let va : D.S 2 := Nerve.vtx a
    let va' : D.S 2 := Nerve.vtx a'
    let vb : D.S 2 := Nerve.vtx b
    have h0 : D.d 2 (single e₀ 1) = single vb 1 - single va 1 := Nerve.od_two_single_edge _
    have h1 : D.d 2 (single e₁ 1) = single vb 1 - single va' 1 := Nerve.od_two_single_edge _
    have hv : γ • va = va' := Subtype.ext (funext fun _ => Subtype.ext (by
      show conjugateBy γ (K.map ι) = K'.map ι
      rw [← map_autConj ι hinj, hγ]))
    rw [hzdef, orbitD_proj, map_sub, h0, h1, sub_sub_sub_cancel_left, map_sub, proj_single,
      proj_single, ← hv, omk_smul_of_mem (Subgroup.mem_top γ), sub_self]
  have hc : z (omk (⊤ : Subgroup Γ) e₀) ≠ 0 := by
    rw [hzdef, map_sub, proj_single, proj_single, Finsupp.sub_apply, Finsupp.single_eq_same,
      Finsupp.single_eq_of_ne hne.symm]
    norm_num
  have hfe : FreeEdge P (Nerve.edge hab) := by
    refine ⟨fun X hX k hlt => ?_, fun k L h1 h2 => ?_, fun X hX k hlt => ?_⟩
    · change X < conjugateBy k (K.map ι) at hlt
      obtain ⟨H, hH, rfl⟩ := hX
      have hc : Nat.card (conjugateBy k (K.map ι)) ≤ Nat.card (H.map ι) := by
        rw [card_conjugateBy, Subgroup.card_map_of_injective hinj,
            Subgroup.card_map_of_injective hinj]
        exact Nat.le_of_dvd Nat.card_pos hH.2
      exact hlt.ne (Subgroup.eq_of_le_of_card_ge hlt.le hc)
    · change conjugateBy k (K.map ι) < L at h1
      change L < conjugateBy k (M.map ι) at h2
      have a1 : K.map ι < conjugateBy k⁻¹ L := by
        have := conjugateBy_lt_conjugateBy (g := k⁻¹) h1; rwa [conjugateBy_inv_conjugateBy] at this
      have b1 : conjugateBy k⁻¹ L < M.map ι := by
        have := conjugateBy_lt_conjugateBy (g := k⁻¹) h2; rwa [conjugateBy_inv_conjugateBy] at this
      have hL : ((conjugateBy k⁻¹ L).comap ι).map ι = conjugateBy k⁻¹ L := by
        rw [Subgroup.map_comap_eq, inf_eq_right.mpr (b1.le.trans (Subgroup.map_le_range ι M))]
      rw [← hL, Subgroup.map_lt_map_iff_of_injective hinj] at a1 b1
      exact b1.ne (hKmax _ a1 b1.le)
    · change conjugateBy k (M.map ι) < X at hlt
      obtain ⟨H, hH, rfl⟩ := hX
      have hL : autConj ι k⁻¹ H ∈ F := hinv _ H hH.1
      have b1 : M.map ι < (autConj ι k⁻¹ H).map ι := by
        rw [map_autConj ι hinj]
        have := conjugateBy_lt_conjugateBy (g := k⁻¹) hlt; rwa [conjugateBy_inv_conjugateBy] at this
      rw [Subgroup.map_lt_map_iff_of_injective hinj] at b1
      exact b1.not_ge (hM.2 hL b1.le)
  exact not_homDim_of_ocycle hfe z hz hc

end CDCompact
