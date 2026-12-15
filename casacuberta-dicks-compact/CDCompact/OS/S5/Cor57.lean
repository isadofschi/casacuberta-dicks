/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.OrbitMap
import CDCompact.OS.S5.Prop53
import CDCompact.Shared.AlgebraicTopology.OrderComplex.ConjAction
import CDCompact.OS.Chain.Nerve
import CDCompact.OS.S0.NerveLemma01Carried
import CDCompact.OS.S1.Lemma14
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Embed
import CDCompact.Shared.AlgebraicTopology.Smith.SubPermComplex

/-!
# [OS02, Cor. 5.7] at chain level: the canonical equivariant map `C^𝓗 → Δ(F_{≥𝓗})`

For a permutation complex `C` and a set `P` of subgroups, `canon C P` sends a cell `s` with
isotropy `G_s ∈ P` to the cone with apex `G_s` over `canon (∂s)`, and the other cells to `0`:
* degree `1`: the augmentation point goes to the point;
* degree `n + 2`: `canon (single s 1) = cone G_s (canon (∂ s))` if `G_s ∈ P`, else `0`.

No choices are made, so `canon` is equivariant when `P` is closed under conjugation
(`canon_act`), and it preserves fixed cells (`canon_stab`): `canon s` is supported on chains of
subgroups containing `G_s` (`canon_supp`), which are fixed by `G_s`.

On the cells with isotropy in `P` it is a chain map (`canon_chain`). For an augmented H-universal
`(G, F)`-complex and `P = F_{≥𝓗}` it is carried by the nerve carrier of the covering
`C^𝓗 = ⋃_{K ∈ F_{≥𝓗}} C^K` (`famCov`), hence a homology isomorphism (`canon_qisoAt`, by
`gnerve_qiso_of_carried`).

Main results ([OS02, Cor. 5.7], chain level):
* `osCor57Chain`: `C^𝓗 / H → Δ(F_{≥𝓗}) / H` is a homology isomorphism (`orbit_qisoAt`);
* `osCor57ChainF0`: so is `Δ((F₀)_{≥𝓗}) / H → Δ(F_{≥𝓗}) / H` under the hypothesis of
  [OS02, Lemma 1.4].
-/

open Subgroup (conjugateBy conjugateBy_eq_of_mem_normalizer conjugateBy_inv_conjugateBy conjugateBy_lt_conjugateBy_iff)
open Finsupp Set MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve

namespace CDCompact.OS5

variable {G : Type} [Group G]

/-! ### Vertices above a subgroup -/

section Above

variable (P : Set (Subgroup G)) (hP : ∀ H ∈ P, ∀ g : G, conjugateBy g H ∈ P)

/-- The vertices of `Δ(P)` containing `K`. -/
def above (K : Subgroup G) : Set ↥P := {b | K ≤ b.1}

lemma above_anti {K K' : Subgroup G} (h : K ≤ K') : above P K' ⊆ above P K :=
  fun _ hb => h.trans hb

end Above

/-! ### The canonical map -/

section Canon

variable (C : PermComplex.{0} G ℤ) (P : Set (Subgroup G))

open Classical in
/-- **The canonical map `C → Δ(P)`**: `s ↦ cone_{G_s}(canon ∂s)` when `G_s ∈ P`, else `0`. -/
noncomputable def canon : ∀ n, (C.S n →₀ ℤ) →ₗ[ℤ] (oS ↥P n →₀ ℤ)
  | 0 => 0
  | 1 => lmapDomain ℤ ℤ (fun _ => PUnit.unit)
  | n + 2 => linearCombination ℤ (fun s : C.S (n + 2) =>
      if h : stabilizer G s ∈ P then
        cone (⟨stabilizer G s, h⟩ : ↥P) (n + 1) (canon (n + 1) (C.d (n + 1) (single s 1)))
      else 0)

variable {C P}

lemma canon_single_pos {n : ℕ} (s : C.S (n + 2)) (h : stabilizer G s ∈ P) :
    canon C P (n + 2) (single s 1) =
      cone (⟨stabilizer G s, h⟩ : ↥P) (n + 1) (canon C P (n + 1) (C.d (n + 1) (single s 1))) := by
  classical
  change linearCombination ℤ _ (single s 1) = _
  rw [linearCombination_single, one_smul]; simp only [h, ↓reduceDIte]

lemma canon_single_neg {n : ℕ} (s : C.S (n + 2)) (h : stabilizer G s ∉ P) :
    canon C P (n + 2) (single s 1) = 0 := by
  classical
  change linearCombination ℤ _ (single s 1) = _
  rw [linearCombination_single, one_smul]; simp only [h, ↓reduceDIte]

/-- **Support.** `canon s` lives on chains of subgroups containing `G_s`, and so does
`canon (∂ s)`. -/
theorem canon_supp : ∀ n (s : C.S (n + 2)),
    canon C P (n + 1) (C.d (n + 1) (single s 1)) ∈
        supported ℤ ℤ (inP (above P (stabilizer G s)) (n + 1)) ∧
      canon C P (n + 2) (single s 1) ∈ supported ℤ ℤ (inP (above P (stabilizer G s)) (n + 2))
  | n, s => by
    have h1 : canon C P (n + 1) (C.d (n + 1) (single s 1)) ∈
        supported ℤ ℤ (inP (above P (stabilizer G s)) (n + 1)) := by
      match n, s with
      | 0, s => exact (mem_supported ℤ _).mpr fun _ _ => Set.mem_univ _
      | k + 1, s =>
        refine map_mem_of_supported _ _ (fun t ht => ?_) _ (Finsupp.mem_supported ℤ _ |>.mpr
          (fun t ht => ht))
        have hle := stabilizer_le_of_mem_d s ht
        exact supported_mono (inP_mono (above_anti P hle) _) (canon_supp k t).2
    refine ⟨h1, ?_⟩
    by_cases h : stabilizer G s ∈ P
    · rw [canon_single_pos s h]
      exact cone_mem (P := above P (stabilizer G s)) (show stabilizer G s ≤ stabilizer G s from
        le_rfl) (n + 1) h1
    · rw [canon_single_neg s h]; exact zero_mem _

/-- **Chain map** on a closed family `Y` of cells with isotropy in `P`. -/
theorem canon_chain {Y : ∀ n, Set (C.S n)} (hcl : FamClosed C.d Y)
    (hY : ∀ n (s : C.S (n + 2)), s ∈ Y (n + 2) → stabilizer G s ∈ P) :
    ∀ m, ∀ y ∈ supported ℤ ℤ (Y (m + 1)), od ↥P m (canon C P (m + 1) y) = canon C P m (C.d m y)
  | 0, y, _ => rfl
  | m + 1, y, hy => by
    let L : (C.S (m + 2) →₀ ℤ) →ₗ[ℤ] (oS ↥P (m + 1) →₀ ℤ) :=
      od ↥P (m + 1) ∘ₗ canon C P (m + 2) - canon C P (m + 1) ∘ₗ C.d (m + 1)
    suffices hL : L y ∈ (⊥ : Submodule ℤ _) by
      rw [Submodule.mem_bot] at hL
      simpa [L, sub_eq_zero] using hL
    refine map_mem_of_supported L ⊥ (fun s hs => ?_) y hy
    have hsP := hY m s hs
    have hx := (canon_supp (P := P) m s).1
    have hid := cone_identity (P := above P (stabilizer G s)) (a := ⟨stabilizer G s, hsP⟩)
      (fun b hb => hb) m hx
    have hz : od ↥P m (canon C P (m + 1) (C.d (m + 1) (single s 1))) = 0 := by
      rw [canon_chain hcl hY m _ (hcl (m + 1) _ (single_mem_supported ℤ 1 hs)), C.dd, map_zero]
    rw [hz, map_zero, add_zero] at hid
    rw [Submodule.mem_bot]
    simp only [L, LinearMap.sub_apply, LinearMap.comp_apply, canon_single_pos s hsP, hid,
      sub_self]

/-- **Stab**: an element fixing `s` fixes every chain in `canon s`. -/
theorem canon_stab (hP : ∀ H ∈ P, ∀ g : G, conjugateBy g H ∈ P) :
    ∀ n (h : G) (s : C.S n), h • s = s →
      canon C P n (single s 1) ∈
        supported ℤ ℤ {t | @HSMul.hSMul G _ _ (@instHSMul G _ (nerveAct P hP n).toSMul) h t = t}
  | 0, _, _, _ => by simp [canon]
  | 1, _, _, _ => (mem_supported ℤ _).mpr fun _ _ => Subsingleton.elim _ _
  | n + 2, h, s, hs => by
    have hh : h ∈ stabilizer G s := hs
    refine supported_mono (fun σ hσ => ?_) (canon_supp (P := P) n s).2
    refine Subtype.ext (funext fun i => Subtype.ext ?_)
    exact conjugateBy_eq_of_mem_normalizer (Subgroup.le_normalizer (hσ i hh))

/-- **Equivariance.** -/
theorem canon_act (hP : ∀ H ∈ P, ∀ g : G, conjugateBy g H ∈ P) :
    ∀ n (g : G) (x : C.S n →₀ ℤ),
      canon C P n (act ℤ g x) = @act G _ (oS ↥P n) (nerveAct P hP n) ℤ _ g (canon C P n x)
  | 0, _, _ => by simp [canon]
  | 1, g, x => by
    change mapDomain _ (mapDomain _ x) = mapDomain _ (mapDomain _ x)
    rw [← mapDomain_comp, ← mapDomain_comp]
    rfl
  | n + 2, g, x => by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | single s c =>
      rw [← smul_single_one s c]
      simp only [map_zsmul]
      congr 1
      by_cases h : stabilizer G s ∈ P
      · have h' : stabilizer G (g • s) ∈ P := by rw [MulAction.stabilizer_smul_eq_stabilizer_map_conj]; exact hP _ h g
        have ha : (⟨stabilizer G (g • s), h'⟩ : ↥P) =
            @HSMul.hSMul G _ _ (@instHSMul G _ (subAct P hP).toSMul) g ⟨stabilizer G s, h⟩ :=
          Subtype.ext (MulAction.stabilizer_smul_eq_stabilizer_map_conj g s)
        rw [act_single, canon_single_pos s h, canon_single_pos (g • s) h', ← act_single,
          C.equivariant, canon_act hP (n + 1), ha]
        exact Nerve.cone_act P hP g _ (n + 1) _
      · have h' : stabilizer G (g • s) ∉ P := fun h' => h (by
          have := hP _ h' g⁻¹
          rwa [MulAction.stabilizer_smul_eq_stabilizer_map_conj, conjugateBy_inv_conjugateBy] at this)
        rw [act_single, canon_single_neg _ h', canon_single_neg s h, map_zero]

end Canon

/-! ### `canon` is carried by the nerve carrier: a homology isomorphism -/

section QIso

variable {C : PermComplex.{0} G ℤ} (hA : C.IsAug) {F : Set (Subgroup G)} (hU : C.HUniv F)
  (𝓗 : Set (Subgroup G))

include hA hU in
lemma famCov_closed : FamClosed C.d (gCov (famCov C F 𝓗)) := fun k z hz =>
  map_mem_of_supported _ _ (fun s hs => g_single_mem_cov (gNerveCover_famCov hA hU 𝓗) k s hs) z hz

include hU in
lemma famCov_stab (n : ℕ) (s : C.S (n + 2)) (hs : s ∈ gCov (famCov C F 𝓗) (n + 2)) :
    stabilizer G s ∈ famGe F 𝓗 :=
  (mem_gCov_famCov hU 𝓗 n s).mp hs

/-- `canon` as a carried map for the nerve carrier of the covering `C^𝓗 = ⋃_K C^K`. -/
noncomputable def canonCarried :
    (gKφ hA.empty0 C.dd (gNerveCover_famCov hA hU 𝓗)).CarriedMap where
  f := canon C (famGe F 𝓗)
  carries n σ hσ := by
    match n, σ, hσ with
    | 0, σ, _ => exact hA.empty0.elim σ
    | 1, _, _ => change _ ∈ ptCarrier _ 1; simp [ptCarrier]
    | n + 2, σ, hσ =>
      change _ ∈ gΦφ (gNerveCover_famCov hA hU 𝓗) (n + 2) σ (n + 2)
      rw [gΦφ_eq _ σ hσ]
      refine supported_mono (inP_mono (fun b hb => ?_) _) (canon_supp n σ).2
      have h := gθ_mem (gNerveCover_famCov hA hU 𝓗) σ hσ
      exact (mem_fixOf_iff_le.mp h).trans hb
  chain n x hx := canon_chain (famCov_closed hA hU 𝓗) (famCov_stab hU 𝓗) n x hx

include hA hU in
/-- **`canon : C^𝓗 → Δ(F_{≥𝓗})` is a homology isomorphism** (chain level of [OS02, Lemma 0.1] with
the canonical, equivariant map). -/
theorem canon_qisoAt (hne : (famGe F 𝓗).Nonempty) (m : ℕ) :
    QIsoAt C.d (od ↥(famGe F 𝓗)) (fun n => supported ℤ ℤ (gCov (famCov C F 𝓗) n)) (fun _ => ⊤)
      (canon C (famGe F 𝓗)) m := by
  have : Nonempty ↥(famGe F 𝓗) := hne.to_subtype
  obtain ⟨u, hu⟩ := hA.point
  have : Unique (C.S 1) := ⟨⟨u⟩, hu⟩
  exact gnerve_qiso_of_carried hA.empty0 C.dd (gNerveCover_famCov hA hU 𝓗)
    (canonCarried hA hU 𝓗) (fun _ _ => rfl) m

end QIso

/-! ### `canon` as an equivariant chain map -/

section Eq

variable (C : PermComplex.{0} G ℤ) (P : Set (Subgroup G)) (hP : ∀ H ∈ P, ∀ g : G, conjugateBy g H ∈ P)
  (Y : ∀ n, Set (C.S n)) (hinv : ∀ (g : G) n (s : C.S n), s ∈ Y n → g • s ∈ Y n)
  (hcl : FamClosed C.d Y) (hY : ∀ n (s : C.S (n + 2)), s ∈ Y (n + 2) → stabilizer G s ∈ P)

include hY in
/-- **`canon` as an equivariant chain map `Y → Δ(P)`.** -/
noncomputable def canonEq : EqChainMap (subG C Y hinv hcl) (nerveC P hP) where
  f n := canon C P n ∘ₗ lmapDomain ℤ ℤ Subtype.val
  comm n x := by
    change od ↥P n (canon C P (n + 1) (mapDomain Subtype.val x)) =
      canon C P n (mapDomain Subtype.val (subD (C := C) Y n x))
    rw [val_subD Y hcl]
    exact canon_chain hcl hY n _ (val_mem_supported' Y x)
  equiv n g x := by
    change canon C P n (mapDomain Subtype.val (@act G _ (Y n) (subActG C Y hinv n) ℤ _ g x)) =
      @act G _ (oS ↥P n) (nerveAct P hP n) ℤ _ g (canon C P n (mapDomain Subtype.val x))
    rw [val_actG]
    exact canon_act hP n g _
  stab n h a ha := by
    change canon C P n (lmapDomain ℤ ℤ Subtype.val (single a 1)) ∈ _
    rw [lmapDomain_apply, mapDomain_single]
    exact canon_stab hP n h a.1 (congrArg Subtype.val ha)

lemma nerveC_bounded [Finite G] : (nerveC P hP).Bounded (Nat.card ↥P + 2) := by
  intro n hn
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 2 := ⟨n - 2, by omega⟩
  refine ⟨fun σ => ?_⟩
  change Chain ↥P k at σ
  have : Finite (Subgroup G) :=
    Finite.of_injective (fun H : Subgroup G => (H : Set G)) SetLike.coe_injective
  have := Nat.card_le_card_of_injective σ.1 σ.2.injective
  rw [Nat.card_fin] at this
  omega

end Eq


/-! ### [OS02, Cor. 5.7] -/

section Cor57

variable {C : PermComplex.{0} G ℤ} (hA : C.IsAug) {F : Set (Subgroup G)} (hU : C.HUniv F)
  (𝓗 : Set (Subgroup G)) (hP : ∀ H ∈ famGe F 𝓗, ∀ g : G, conjugateBy g H ∈ famGe F 𝓗)

include hA hU hP in
lemma famCov_inv (g : G) : ∀ n (s : C.S n), s ∈ gCov (famCov C F 𝓗) n →
    g • s ∈ gCov (famCov C F 𝓗) n
  | 0, s, _ => hA.empty0.elim s
  | 1, s, hs => by
    obtain ⟨_, ⟨α, rfl⟩, -⟩ := hs
    refine mem_iUnion.mpr ⟨α, ?_⟩
    change _ ∈ C.FixOf _ 1
    rw [fixOf_one hA]; trivial
  | n + 2, s, hs => by
    rw [mem_gCov_famCov hU] at hs ⊢
    rw [MulAction.stabilizer_smul_eq_stabilizer_map_conj]
    exact hP _ hs g

/-- `C^𝓗` as a permutation complex. -/
noncomputable abbrev famSub : PermComplex.{0} G ℤ :=
  subG C (gCov (famCov C F 𝓗)) (fun g => famCov_inv hA hU 𝓗 hP g) (famCov_closed hA hU 𝓗)

/-- The canonical equivariant map `C^𝓗 → Δ(F_{≥𝓗})`. -/
noncomputable abbrev canonFam : EqChainMap (famSub hA hU 𝓗 hP) (nerveC (famGe F 𝓗) hP) :=
  canonEq C (famGe F 𝓗) hP _ _ (famCov_closed hA hU 𝓗) (famCov_stab hU 𝓗)

/-- `canonFam` is a homology isomorphism. -/
theorem canonFam_qisoAt (hne : (famGe F 𝓗).Nonempty) (m : ℕ) :
    QIsoAt (famSub hA hU 𝓗 hP).d (nerveC (famGe F 𝓗) hP).d (fun _ => ⊤) (fun _ => ⊤)
      (canonFam hA hU 𝓗 hP).f m :=
  qisoAt_subG C _ (famCov_closed hA hU 𝓗) _ m (canon_qisoAt hA hU 𝓗 hne m)

/-- **[OS02, Cor. 5.7], chain level.** For an augmented, bounded, H-universal `(G, F)`-complex `C`
and a conjugation-closed `F_{≥𝓗}`, the canonical equivariant map `C^𝓗 → Δ(F_{≥𝓗})` induces a
homology isomorphism `C^𝓗 / H → Δ(F_{≥𝓗}) / H` for every subgroup `H` (OS: `H = G`). -/
theorem osCor57Chain [Finite G] {N : ℕ} (hb : C.Bounded N) (hne : (famGe F 𝓗).Nonempty)
    (H : Subgroup G) (m : ℕ) :
    QIsoAt ((famSub hA hU 𝓗 hP).orbitD H) ((nerveC (famGe F 𝓗) hP).orbitD H) (fun _ => ⊤)
      (fun _ => ⊤) ((canonFam hA hU 𝓗 hP).fbar H) m := by
  have hA' := subG_bounded C _ (fun g => famCov_inv hA hU 𝓗 hP g) (famCov_closed hA hU 𝓗) hb
  have hB' := nerveC_bounded (famGe F 𝓗) hP
  refine EqChainMap.orbit_qisoAt (canonFam hA hU 𝓗 hP) H (N := max N (Nat.card ↥(famGe F 𝓗) + 2))
    (fun n hn => hA' n (le_trans (le_max_left _ _) hn))
    (fun n hn => hB' n (le_trans (le_max_right _ _) hn))
    (inferInstanceAs (IsEmpty PEmpty)) ⟨fun s => hA.empty0.false s.1⟩
    (fun k => canonFam_qisoAt hA hU 𝓗 hP hne k) m

end Cor57

/-! ### The second isomorphism: `Δ((F₀)_{≥𝓗}) ⊆ Δ(F_{≥𝓗})` -/

section Incl

variable {P₀ P : Set (Subgroup G)} (hsub : P₀ ⊆ P) (hP₀ : ∀ H ∈ P₀, ∀ g : G, conjugateBy g H ∈ P₀)
  (hP : ∀ H ∈ P, ∀ g : G, conjugateBy g H ∈ P)

include hsub in
lemma oMap_incl_act : ∀ n (g : G) (x : oS ↥P₀ n →₀ ℤ),
    oMap (Set.inclusionOrderEmbedding hsub) n (@act G _ (oS ↥P₀ n) (nerveAct P₀ hP₀ n) ℤ _ g x) =
      @act G _ (oS ↥P n) (nerveAct P hP n) ℤ _ g (oMap (Set.inclusionOrderEmbedding hsub) n x)
  | 0, _, x => by ext s; exact isEmptyElim (α := PEmpty) s
  | 1, g, x => by
    change mapDomain _ (mapDomain _ x) = mapDomain _ (mapDomain _ x)
    rw [← mapDomain_comp]
  | k + 2, g, x => by
    change mapDomain _ (mapDomain _ x) = mapDomain _ (mapDomain _ x)
    rw [← mapDomain_comp]; rw [← mapDomain_comp]; rfl

lemma oMap_incl_stab : ∀ n (h : G) (σ : oS ↥P₀ n),
    @HSMul.hSMul G _ _ (@instHSMul G _ (nerveAct P₀ hP₀ n).toSMul) h σ = σ →
      oMap (Set.inclusionOrderEmbedding hsub) n (single σ 1) ∈
        supported ℤ ℤ {t | @HSMul.hSMul G _ _ (@instHSMul G _ (nerveAct P hP n).toSMul) h t = t}
  | 0, _, σ, _ => isEmptyElim (α := PEmpty) σ
  | 1, _, _, _ => (mem_supported ℤ _).mpr fun _ _ => Subsingleton.elim (α := PUnit) _ _
  | k + 2, h, σ, hσ => by
    change mapDomain (chainMap (Set.inclusionOrderEmbedding hsub)) (single (σ : Chain ↥P₀ k) 1) ∈ _
    rw [mapDomain_single]
    refine single_mem_supported ℤ _ (Subtype.ext (funext fun i => Subtype.ext ?_))
    exact congrArg (fun τ : Chain ↥P₀ k => (τ.1 i).1) hσ

/-- **The inclusion `Δ(P₀) → Δ(P)` as an equivariant chain map.** -/
noncomputable def inclEq : EqChainMap (nerveC P₀ hP₀) (nerveC P hP) where
  f := oMap (Set.inclusionOrderEmbedding hsub)
  comm n x := od_oMap _ n x
  equiv n g x := oMap_incl_act hsub hP₀ hP n g x
  stab n h σ hσ := oMap_incl_stab hsub hP₀ hP n h σ hσ

end Incl

section Cor57F0

variable [Finite G] {C : PermComplex.{0} G ℤ} (hA : C.IsAug) {F₀ F : Set (Subgroup G)}
  (𝓗 : Set (Subgroup G))

/-- **[OS02, Cor. 5.7], second isomorphism, chain level.** If `F₀ ⊆ F` and `Δ(F_{>K})` is acyclic
for `K ∈ F ∖ F₀` (Lemma 1.4), the inclusion `Δ((F₀)_{≥𝓗}) → Δ(F_{≥𝓗})` induces homology
isomorphisms on `H`-orbit complexes. -/
theorem osCor57ChainF0 (hsub : F₀ ⊆ F)
    (hup : ∀ K ∈ F, K ∉ F₀ →
      ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F K) n)) m)
    (hP₀ : ∀ K ∈ famGe F₀ 𝓗, ∀ g : G, conjugateBy g K ∈ famGe F₀ 𝓗)
    (hP : ∀ K ∈ famGe F 𝓗, ∀ g : G, conjugateBy g K ∈ famGe F 𝓗) (H : Subgroup G) (m : ℕ) :
    QIsoAt ((nerveC (famGe F₀ 𝓗) hP₀).orbitD H) ((nerveC (famGe F 𝓗) hP).orbitD H)
      (fun _ => ⊤) (fun _ => ⊤) ((inclEq (famGe_mono hsub 𝓗) hP₀ hP).fbar H) m := by
  have hA' := nerveC_bounded (famGe F₀ 𝓗) hP₀
  have hB' := nerveC_bounded (famGe F 𝓗) hP
  refine EqChainMap.orbit_qisoAt (inclEq (famGe_mono hsub 𝓗) hP₀ hP) H
    (N := max (Nat.card ↥(famGe F₀ 𝓗) + 2) (Nat.card ↥(famGe F 𝓗) + 2))
    (fun n hn => hA' n (le_trans (le_max_left _ _) hn))
    (fun n hn => hB' n (le_trans (le_max_right _ _) hn))
    (inferInstanceAs (IsEmpty PEmpty)) (inferInstanceAs (IsEmpty PEmpty)) (fun k => ?_) m
  have hr : range (OrderEmbedding.subtype (· ∈ famGe F 𝓗)) = famGe F 𝓗 := Subtype.range_coe
  refine qisoAt_of_embed (Set.inclusionOrderEmbedding (famGe_mono hsub 𝓗)) (OrderEmbedding.subtype _) k ?_
  rw [Set.range_inclusionOrderEmbedding_trans_subtype, hr]
  exact qisoAt_famGe hsub hup 𝓗 k

end Cor57F0

end CDCompact.OS5
