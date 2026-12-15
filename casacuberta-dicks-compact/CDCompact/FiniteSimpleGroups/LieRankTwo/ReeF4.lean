/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.LieRankTwo.PreData
import CDCompact.FiniteSimpleGroups.LieRankTwo.Transport
import CFSG.LieType.SeitzGeneration.ExcParabolicReeF4
import CFSG.LieType.SeitzGeneration.ExcParabolicReeF4Levi
import CFSG.LieType.Ree.LargeReeSimplePairGeneration
import CFSG.LieType.Ree.LargeReeMinimalBorel
import CFSG.LieType.Ree.BorelSelfNormalizers
import CDCompact.Shared.GroupTheory.Subgroup.SubgroupOf
import CDCompact.Shared.GroupTheory.Subgroup.MapConj

/-!
# `lieRankTwoDataReeF4`: the large Ree groups `²F₄(2^{2m+1})`, `m ≥ 1`

AxiomMath/CFSG realizes `²F₄(q)`, `q = 2^{2a+1}`, as the subgroup `Γ = F4.reeGamma K a` of
`ModGL F₄ K` (`|K| = q`) fixed by the exceptional automorphism; the TauCeti carrier is `≅ Γ` and
simple (`exists_reeGamma_equiv_cat`). The two `ρ`-orbits `j = 0, 1` of simple roots give:
* `X_j = reeFixedOrbitUnipotent j`, `Y_j = reeFixedOrbitNegUnipotent j` (rank-one root groups),
  `Γ = ⟨X₀, Y₀⟩ ⊔ ⟨X₁, Y₁⟩` (`large_Ree_simple_pair_generation`);
* `U_j = reeFixedOrbitComplementUnipotent j` (fixed points of the unipotent radical of the
  parabolic of `j`; a `2`-group containing `X_k`, `k ≠ j`), normalized by the Levi part
  `L_j = ⟨X_j, Y_j⟩ ⊔ (Γ ∩ torus)` (`reeLocalParabolic_le_normalizer_complement`,
  `reeFixedTorus_le_normalizer_complement`);
* the opposite radical `V_j = n⁻¹ U_j n`, `n` the canonical representative of the longest Weyl
  element (`n ∈ Γ`, `n X_j n⁻¹ = Y_j`, `n Y_j n⁻¹ = X_j`, `n` normalizes the fixed torus), so
  `L_j` normalizes `V_j` and `Y_k ≤ V_j` for `k ≠ j`.

The facts about `V_j` exist upstream only as `have`s inside
`ExcParabolicReeF4Gen.reeGamma_le_iSup_centralizer_of_le_levi`; their proofs are copied below
(`map_conj_reeFixedOrbitUnipotent_longest`, `fixedOrbitRoots_subset_complement_of_ne` verbatim).
`⟨U_j, V_j⟩ = Γ` comes from simplicity via `RankTwoPreData.toData`. Everything is restricted to
`Γ` with `subgroupOf`.
-/

noncomputable section

namespace CDCompact.LieRankTwo.ReeF4

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree
  CFSG.LieType.Ree.ReeTag CFSG.LieType.Ree.LargeReeInvolution CFSG.LieType.SeitzGeneration

/-! ### Copied from `ExcParabolicReeF4Gen` (AxiomMath/CFSG @965a077) -/

theorem fixedOrbitRoots_subset_complement_of_ne (t : ReeTag) {j k : Fin t.fixedOrbitCount}
    (hjk : j ≠ k) : t.fixedOrbitRoots j ⊆ t.fixedOrbitComplementRoots k := by
  intro α hα
  obtain ⟨hroot, hpos, hsupp⟩ := mem_fixedOrbitRoots_iff.1 hα
  have hne : ∃ i, α i ≠ 0 := by
    by_contra h
    push Not at h
    have h0 : height α = 0 := by simp [height, h]
    omega
  obtain ⟨i, hi⟩ := hne
  have hij : t.fixedOrbitIndex i = j := by
    by_contra hj
    exact hi (hsupp i hj)
  exact mem_fixedOrbitComplementRoots_iff.2 ⟨hroot, hpos, i, by rw [hij]; exact hjk, hi⟩

variable {K : Type} [Field K] [Finite K] [CharP K F4.prime] {a : ℕ}

theorem map_conj_reeFixedOrbitUnipotent_longest {w₀ : WeylGroup F4.tag}
    (hw₀ : ∀ w, (coxeterSystem F4.tag).length w ≤ (coxeterSystem F4.tag).length w₀)
    (j : Fin F4.fixedOrbitCount) :
    (F4.reeFixedOrbitUnipotent K a j).map
        (MulAut.conj (canonicalRep (coxeterSystem F4.tag) K w₀)).toMonoidHom =
      F4.reeFixedOrbitNegUnipotent K a j := by
  have hn := (canonicalRep_longest_mem_reeFixedMonomial (K := K) (a := a) hw₀).2
  have hU := (canonical_weyl_root_transport F4.tag K).1 w₀ (F4.fixedOrbitRoots j)
    fun α hα => (fixedOrbitRoots_subset j hα).1
  have himg : (fun α => w₀ • α) '' F4.fixedOrbitRoots j = Neg.neg '' F4.fixedOrbitRoots j := by
    simp only [smul_longest hw₀]
  rw [himg] at hU
  rw [reeFixedOrbitUnipotent, Subgroup.map_inf_eq _ _ _ (MulAut.conj _).injective, hU,
    Subgroup.map_conj_eq_of_mem_normalizer (Subgroup.le_normalizer hn)]
  rfl

/-! ### The opposite radicals (extracted from `reeGamma_le_iSup_centralizer_of_le_levi`) -/

theorem mem_normalizer_map_conj_inv' {G : Type*} [Group G] {H : Subgroup G} {n m : G}
    (h : n * m * n⁻¹ ∈ Subgroup.normalizer (H : Set G)) :
    m ∈ Subgroup.normalizer ((H.map (MulAut.conj n⁻¹).toMonoidHom : Subgroup G) : Set G) := by
  rw [Subgroup.mem_normalizer_iff] at h ⊢
  intro x
  rw [Subgroup.mem_map_equiv, Subgroup.mem_map_equiv, MulAut.conj_symm_apply,
    MulAut.conj_symm_apply, inv_inv, h (n * x * n⁻¹)]
  constructor <;> intro hx <;> convert hx using 1 <;> group

/-- Data of the two maximal parabolics of `Γ = ²F₄(q)` inside `ModGL F₄ K`. -/
structure Facts (K : Type) [Field K] [Finite K] [CharP K F4.prime] (a : ℕ) where
  /-- The canonical representative of the longest Weyl element. -/
  n : ModGL F4.tag K
  n_mem : n ∈ F4.reeGamma K a
  /-- `Y_k ≤ n⁻¹ U_j n` for `k ≠ j`. -/
  neg_le : ∀ j k : Fin F4.fixedOrbitCount, k ≠ j → F4.reeFixedOrbitNegUnipotent K a k ≤
    (F4.reeFixedOrbitComplementUnipotent K a j).map (MulAut.conj n⁻¹).toMonoidHom
  /-- The Levi part normalizes `n⁻¹ U_j n`. -/
  levi_le : ∀ j : Fin F4.fixedOrbitCount,
    F4.reeLocalBlock K a j ⊔ F4.reeFixedTorus K a ≤ Subgroup.normalizer
      (((F4.reeFixedOrbitComplementUnipotent K a j).map (MulAut.conj n⁻¹).toMonoidHom :
        Subgroup (ModGL F4.tag K)) : Set (ModGL F4.tag K))

theorem levi_le_normalizer (j : Fin F4.fixedOrbitCount) :
    F4.reeLocalBlock K a j ⊔ F4.reeFixedTorus K a ≤
      Subgroup.normalizer (F4.reeFixedOrbitComplementUnipotent K a j : Set (ModGL F4.tag K)) :=
  sup_le ((reeLocalBlock_le j).trans (reeLocalParabolic_le_normalizer_complement j))
    (reeFixedTorus_le_normalizer_complement j)

theorem orbitUnipotent_le_complement {j k : Fin F4.fixedOrbitCount} (hk : k ≠ j) :
    F4.reeFixedOrbitUnipotent K a k ≤ F4.reeFixedOrbitComplementUnipotent K a j :=
  inf_le_inf_right _ (rootSpan_mono (fixedOrbitRoots_subset_complement_of_ne F4 hk))

theorem nonempty_facts : Nonempty (Facts K a) := by
  obtain ⟨w₀, hw₀, -⟩ := weyl_longest_element F4.tag
  set n := canonicalRep (coxeterSystem F4.tag) K w₀ with hn
  have hnΓ : n ∈ F4.reeGamma K a := (canonicalRep_longest_mem_reeFixedMonomial hw₀).2
  refine ⟨⟨n, hnΓ, fun j k hk y hy => ?_, fun j => ?_⟩⟩
  · refine ⟨n * y * n⁻¹, orbitUnipotent_le_complement hk ?_, ?_⟩
    · rw [← map_conj_reeFixedOrbitNegUnipotent_longest hw₀ k]
      exact ⟨y, hy, rfl⟩
    · simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      group
  · have hnL : (F4.reeLocalBlock K a j ⊔ F4.reeFixedTorus K a).map
        (MulAut.conj n).toMonoidHom ≤ Subgroup.normalizer
          (F4.reeFixedOrbitComplementUnipotent K a j : Set (ModGL F4.tag K)) := by
      rw [Subgroup.map_sup]
      refine sup_le ?_ ?_
      · rw [reeLocalBlock, Subgroup.map_sup, map_conj_reeFixedOrbitUnipotent_longest hw₀,
          map_conj_reeFixedOrbitNegUnipotent_longest hw₀, sup_comm]
        exact (reeLocalBlock_le j).trans (reeLocalParabolic_le_normalizer_complement j)
      · rw [map_conj_reeFixedTorus hw₀]
        exact reeFixedTorus_le_normalizer_complement j
    exact fun l hl => mem_normalizer_map_conj_inv' (hnL ⟨l, hl, rfl⟩)

/-! ### Restriction to `Γ` -/

section Restrict

variable {M : Type*} [Group M] (Γ : Subgroup M)

theorem isNilpotent_subgroupOf [Finite M] {A : Subgroup M} (hA : A ≤ Γ) (h2 : IsPGroup 2 A) :
    Group.IsNilpotent (A.subgroupOf Γ) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  exact (h2.of_equiv (Subgroup.subgroupOfEquivOfLe hA).symm).isNilpotent

end Restrict

/-- The index `j : Fin F4.fixedOrbitCount` of `i : Fin 2`. -/
def idx (i : Fin 2) : Fin F4.fixedOrbitCount := ⟨i.1, lt_of_lt_of_le i.2 (by decide)⟩

theorem idx_ne {i i' : Fin 2} (h : i ≠ i') : idx i ≠ idx i' := fun e =>
  h (Fin.ext (congrArg Fin.val e))

variable (K a)

/-- The four groups `X₀, Y₀, X₁, Y₁` in `ModGL F₄ K`. -/
def H₀ : Fin 4 → Subgroup (ModGL F4.tag K)
  | 0 => F4.reeFixedOrbitUnipotent K a (idx 0)
  | 1 => F4.reeFixedOrbitNegUnipotent K a (idx 0)
  | 2 => F4.reeFixedOrbitUnipotent K a (idx 1)
  | 3 => F4.reeFixedOrbitNegUnipotent K a (idx 1)

variable {K a}

theorem orbitUnipotent_le_reeGamma (j : Fin F4.fixedOrbitCount) :
    F4.reeFixedOrbitUnipotent K a j ≤ F4.reeGamma K a := inf_le_right

theorem orbitNegUnipotent_le_reeGamma (j : Fin F4.fixedOrbitCount) :
    F4.reeFixedOrbitNegUnipotent K a j ≤ F4.reeGamma K a :=
  (le_sup_right.trans (reeLocalBlock_le_reeGamma (t := F4) j) : _)

/-- **Pre-data on `²F₄(q)`**, `q = 2^{2a+1}`. -/
def preData (hK : Nat.card K = 2 ^ (2 * a + 1)) (F : Facts K a) :
    RankTwoPreData (F4.reeGamma K a) :=
  have : Finite (ModGL F4.tag K) := finite_modGL
  let Γ := F4.reeGamma K a
  let Uc : Fin F4.fixedOrbitCount → Subgroup (ModGL F4.tag K) :=
    fun j => F4.reeFixedOrbitComplementUnipotent K a j
  let Vc : Fin F4.fixedOrbitCount → Subgroup (ModGL F4.tag K) :=
    fun j => (Uc j).map (MulAut.conj F.n⁻¹).toMonoidHom
  let Lc : Fin F4.fixedOrbitCount → Subgroup (ModGL F4.tag K) :=
    fun j => F4.reeLocalBlock K a j ⊔ F4.reeFixedTorus K a
  have hU : ∀ j, Uc j ≤ Γ := fun j => inf_le_right
  have hV : ∀ j, Vc j ≤ Γ := fun j => by
    rintro _ ⟨v, hv, rfl⟩
    exact mul_mem (mul_mem (inv_mem F.n_mem) (hU j hv)) (by simpa using F.n_mem)
  have hL : ∀ j, Lc j ≤ Γ := fun j => sup_le (reeLocalBlock_le_reeGamma j) inf_le_right
  have hX : ∀ j, F4.reeFixedOrbitUnipotent K a j ≤ Lc j := fun j =>
    le_sup_left.trans (le_sup_left : F4.reeLocalBlock K a j ≤ Lc j)
  have hY : ∀ j, F4.reeFixedOrbitNegUnipotent K a j ≤ Lc j := fun j =>
    le_sup_right.trans (le_sup_left : F4.reeLocalBlock K a j ≤ Lc j)
  have hgen : Γ = F4.reeLocalBlock K a (idx 0) ⊔ F4.reeLocalBlock K a (idx 1) :=
    large_Ree_simple_pair_generation a K hK
  have hH : ∀ k, H₀ K a k ≤ Γ := fun k => by
    fin_cases k
    exacts [orbitUnipotent_le_reeGamma _, orbitNegUnipotent_le_reeGamma _,
      orbitUnipotent_le_reeGamma _, orbitNegUnipotent_le_reeGamma _]
  { U := fun i => (Uc (idx i)).subgroupOf Γ
    V := fun i => (Vc (idx i)).subgroupOf Γ
    L := fun i => (Lc (idx i)).subgroupOf Γ
    nilpotent_U := fun i => isNilpotent_subgroupOf Γ (hU _)
      (isPGroup_reeFixedOrbitComplementUnipotent _)
    nilpotent_V := fun i => isNilpotent_subgroupOf Γ (hV _)
      ((isPGroup_reeFixedOrbitComplementUnipotent _).map _)
    L_le_normalizer_U := fun i =>
      Subgroup.subgroupOf_le_normalizer_subgroupOf Γ (levi_le_normalizer _)
    L_le_normalizer_V := fun i => Subgroup.subgroupOf_le_normalizer_subgroupOf Γ (F.levi_le _)
    sup_U_V_L := fun i => by
      rw [← Subgroup.subgroupOf_sup (hU _) (hV _),
        ← Subgroup.subgroupOf_sup (sup_le (hU _) (hV _)) (hL _), Subgroup.subgroupOf_eq_top]
      -- `Γ = B₀ ⊔ B₁`; `B_i ≤ L_i`, and the other block lies in `U_i ⊔ V_i`.
      have hB : ∀ i' : Fin 2, i' ≠ i →
          F4.reeLocalBlock K a (idx i') ≤ Uc (idx i) ⊔ Vc (idx i) := fun i' h =>
        sup_le ((orbitUnipotent_le_complement (idx_ne h)).trans le_sup_left)
          ((F.neg_le _ _ (idx_ne h)).trans le_sup_right)
      have hBi : F4.reeLocalBlock K a (idx i) ≤ Uc (idx i) ⊔ Vc (idx i) ⊔ Lc (idx i) :=
        (le_sup_left : F4.reeLocalBlock K a (idx i) ≤ Lc (idx i)).trans le_sup_right
      rw [hgen]
      fin_cases i
      · exact sup_le hBi ((hB 1 (by decide)).trans le_sup_left)
      · exact sup_le ((hB 0 (by decide)).trans le_sup_left) hBi
    H := fun k => (H₀ K a k).subgroupOf Γ
    triple_le := fun k => by
      have key : ∀ (i : Fin 2) (T : Subgroup (ModGL F4.tag K)), T ≤ Γ →
          (∀ j : Fin 4, j ≠ k → H₀ K a j ≤ T) →
          (⨆ (j : Fin 4) (_ : j ≠ k), (H₀ K a j).subgroupOf Γ) ≤ T.subgroupOf Γ :=
        fun i T _ h => iSup₂_le fun j hj => Subgroup.subgroupOf_mono Γ (h j hj)
      fin_cases k
      · -- drop `X₀`: `Y₀ ≤ V₁`, `X₁, Y₁ ≤ L₁`
        refine ⟨1, Or.inr ?_⟩
        rw [← Subgroup.subgroupOf_sup (hV _) (hL _)]
        refine key 1 _ (sup_le (hV _) (hL _)) fun j hj => ?_
        fin_cases j
        · exact absurd rfl hj
        · exact (F.neg_le _ _ (idx_ne (by decide))).trans le_sup_left
        · exact (hX _).trans le_sup_right
        · exact (hY _).trans le_sup_right
      · -- drop `Y₀`: `X₀ ≤ U₁`
        refine ⟨1, Or.inl ?_⟩
        rw [← Subgroup.subgroupOf_sup (hU _) (hL _)]
        refine key 1 _ (sup_le (hU _) (hL _)) fun j hj => ?_
        fin_cases j
        · exact (orbitUnipotent_le_complement (idx_ne (by decide))).trans le_sup_left
        · exact absurd rfl hj
        · exact (hX _).trans le_sup_right
        · exact (hY _).trans le_sup_right
      · -- drop `X₁`: `Y₁ ≤ V₀`
        refine ⟨0, Or.inr ?_⟩
        rw [← Subgroup.subgroupOf_sup (hV _) (hL _)]
        refine key 0 _ (sup_le (hV _) (hL _)) fun j hj => ?_
        fin_cases j
        · exact (hX _).trans le_sup_right
        · exact (hY _).trans le_sup_right
        · exact absurd rfl hj
        · exact (F.neg_le _ _ (idx_ne (by decide))).trans le_sup_left
      · -- drop `Y₁`: `X₁ ≤ U₀`
        refine ⟨0, Or.inl ?_⟩
        rw [← Subgroup.subgroupOf_sup (hU _) (hL _)]
        refine key 0 _ (sup_le (hU _) (hL _)) fun j hj => ?_
        fin_cases j
        · exact (hX _).trans le_sup_right
        · exact (hY _).trans le_sup_right
        · exact (orbitUnipotent_le_complement (idx_ne (by decide))).trans le_sup_left
        · exact absurd rfl hj
    iSup_H := by
      rw [eq_top_iff]
      rintro ⟨g, hg⟩ -
      have hg' : g ∈ ⨆ k, H₀ K a k := by
        refine (show Γ ≤ ⨆ k, H₀ K a k from ?_) hg
        rw [hgen]
        refine sup_le (sup_le ?_ ?_) (sup_le ?_ ?_)
        exacts [le_iSup (H₀ K a) 0, le_iSup (H₀ K a) 1, le_iSup (H₀ K a) 2, le_iSup (H₀ K a) 3]
      -- `⨆ k, H₀ k ≤ (⨆ k, (H₀ k).subgroupOf Γ).map Γ.subtype`
      have hle : (⨆ k, H₀ K a k) ≤ (⨆ k, (H₀ K a k).subgroupOf Γ).map Γ.subtype := by
        refine iSup_le fun k x hx => ⟨⟨x, hH k hx⟩, ?_, rfl⟩
        exact Subgroup.mem_iSup_of_mem k (Subgroup.mem_subgroupOf.2 hx)
      obtain ⟨y, hy, hyg⟩ := hle hg'
      have : y = ⟨g, hg⟩ := Subtype.ext hyg
      exact this ▸ hy }

theorem preData_U_sup_V_ne_bot (hK : Nat.card K = 2 ^ (2 * a + 1)) (F : Facts K a) (i : Fin 2) :
    (preData hK F).U i ⊔ (preData hK F).V i ≠ ⊥ := by
  obtain ⟨i', hi'⟩ : ∃ i' : Fin 2, i' ≠ i := ⟨i + 1, by fin_cases i <;> decide⟩
  obtain ⟨u, hu, hu1⟩ :=
    exists_ne_one_mem_reeFixedOrbitUnipotent (t := F4) (K := K) (a := a) (idx i')
  have huU := orbitUnipotent_le_complement (idx_ne hi') hu
  intro hbot
  have hmem : (⟨u, (inf_le_right : F4.reeFixedOrbitComplementUnipotent K a (idx i) ≤ _) huU⟩ :
      F4.reeGamma K a) ∈ (preData hK F).U i ⊔ (preData hK F).V i :=
    Subgroup.mem_sup_left (Subgroup.mem_subgroupOf.2 huU)
  rw [hbot, Subgroup.mem_bot] at hmem
  exact hu1 (congrArg Subtype.val hmem)

end CDCompact.LieRankTwo.ReeF4

namespace CDCompact

open TauCeti CFSG.LieType.SeitzGeneration CFSG.LieType.Ree

/-- **`²F₄(2^{2m+1})`, `m ≥ 1`**: the TauCeti carrier is `≅ F4.reeGamma K m`
(`exists_reeGamma_equiv_cat`, simple), which carries `RankTwoParabolicData`. -/
theorem lieRankTwoDataReeF4 :
    ∀ d : ValidLieTypeIndex, (match d.1 with | .reeF4 _ => True | _ => False) →
      IsHigherRankIndex d → Nonempty (RankTwoParabolicData d.Group) := by
  rintro ⟨i, hv⟩ hm -
  cases i with
  | reeF4 m =>
    obtain ⟨X, _, _, _, -, hX, hsimple, ⟨e⟩⟩ := exists_reeGamma_equiv_cat hv
    have : IsSimpleGroup ↥(ReeTag.F4.reeGamma X m) := MulEquiv.isSimpleGroup e.symm
    obtain ⟨F⟩ := LieRankTwo.ReeF4.nonempty_facts (K := X) (a := m)
    exact ⟨((LieRankTwo.ReeF4.preData hX F).toData
      (LieRankTwo.ReeF4.preData_U_sup_V_ne_bot hX F)).ofMulEquiv e.symm⟩
  | _ => exact (hm : False).elim

end CDCompact
