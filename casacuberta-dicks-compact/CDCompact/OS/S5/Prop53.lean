/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.CosetComplex
import CDCompact.OS.S0.NerveTwoCycle
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Embed
import CDCompact.OS.S3.Lemma32OS
import CDCompact.Shared.GroupTheory.SubgroupConj
import CDCompact.OS.S1.Prop19
import CDCompact.OS.S1.Lemma14

/-!
# [OS02, Prop. 5.3] at chain level

Let `F` be separating, `K₀ > K₁ > K₂` in `F` with `K₀` maximal, `Nᵢ = N_G(Kᵢ)`, and
`F₀ = F_c ∪ (K₁) ∪ (K₂)`. Assume
* (a) the counting inequality of [OS02, Lemma 5.2] for `N₂, N₁, N₀` (integral form);
* (c) if `H, H' ∈ F₀`, `K₂ < H ≤ K₁`, `H < H' < K₀`, then `H' ≤ K₁`.

Then `H₂(Δ(F_{≥(K₂)})) ≠ 0`, so `(G, F) ∉ 𝒰` (`osProp53`, `osProp53Perm`).

Proof: a coset `2`-cycle (`Coset.exists_cycle_one`) maps to a `2`-cycle of `Δ(F₀_{≥(K₂)})`
(`gN ↦ (gK₂g⁻¹ < gK₁g⁻¹ < gK₀g⁻¹)`), which is not a boundary by [OS02, Lemma 0.5]: by (c), the
component of `K₁` in `Δ((K₂, K₀))` lies below `K₁`, and the only conjugate of `K₁` below `K₁` is
`K₁`. Lemma 1.4 transfers this from `F₀` to `F`.

Reusable: `conjugateBy_lt_conjugateBy` (`conjugateBy`, `conjClass` and the other conjugation helpers are in
`Shared/GroupTheory/SubgroupConj.lean`),
`not_exactAt_famGe_of_subtype`.
-/

open Subgroup (conjugateBy conjugateBy_eq_of_conjugateBy_le conjugateBy_eq_of_mem_normalizer conjugateBy_lt_conjugateBy conjugateBy_mem_conjClass conjugateBy_mono conjugateBy_mul conjugateBy_one conjClass mem_normalizer_of_conjugateBy_eq)
open Finsupp Set CDCompact.Smith CDCompact.Nerve
open CDCompact.CosetComplex (Triangle Edge triangleSubgroup edgeSubgroup triangleSubgroup_le
  triangleSubgroup_le_edgeSubgroup edgeSubgroup_le_succAbove)

namespace CDCompact.OS5

variable {G : Type} [Group G]

/-! ### Conjugation helpers (the others are in `Shared/GroupTheory/SubgroupConj.lean`) -/
variable [Finite G]

/-! ### Exactness along the subtype embedding -/

/-- **Lemma 1.4 transfer of non-exactness**: if `F₀ ⊆ F` contains every critical member, then
a non-bounding `2`-cycle of `Δ(F₀_{≥𝓗})` gives one of `Δ(F_{≥𝓗})`. -/
theorem not_exactAt_famGe_of_subtype {F₀ F : Set (Subgroup G)} (hsub : F₀ ⊆ F)
    (hc : OSChain.Fc F ⊆ F₀) (𝓗 : Set (Subgroup G)) (m : ℕ)
    (h : ¬ ExactAt (C := fun n => oS (famGe F₀ 𝓗) n →₀ ℤ) (od (famGe F₀ 𝓗)) (fun _ => ⊤) m) :
    ¬ ExactAt (C := fun n => oS (famGe F 𝓗) n →₀ ℤ) (od (famGe F 𝓗)) (fun _ => ⊤) m := by
  rw [← exactAt_inP_iff_subtype] at h ⊢
  have hup : ∀ H ∈ F, H ∉ F₀ →
      ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m := by
    intro H hH hH0
    by_contra hcr
    exact hH0 (hc ⟨hH, hcr⟩)
  have hq := qisoAt_famGe hsub hup 𝓗 m
  have hmono : ∀ k, supported ℤ ℤ (inP (famGe F₀ 𝓗) k) ≤ supported ℤ ℤ (inP (famGe F 𝓗) k) :=
    fun k => supported_mono (inP_mono (famGe_mono hsub 𝓗) k)
  rwa [exactAt_iff_of_qisoAt hq (fun x hx => hmono _ hx) (fun v hv => hmono _ hv)
    (fun _ _ => rfl) (fun _ _ => rfl)] at h

/-! ### The setup of [OS02, Prop. 5.3] -/

section Setup

variable (F : Set (Subgroup G)) (K₀ K₁ K₂ : Subgroup G)

/-- The chain `K₂ < K₁ < K₀`, indexed from the bottom. -/
def Ks : Fin 3 → Subgroup G := ![K₂, K₁, K₀]

/-- The normalizers `N₂, N₁, N₀`. -/
def Ns : Fin 3 → Subgroup G := fun i => Subgroup.normalizer (Ks K₀ K₁ K₂ i : Set G)

/-- `F₀ = F_c ∪ (K₁) ∪ (K₂)`. -/
def F53 : Set (Subgroup G) := OSChain.Fc F ∪ conjClass K₁ ∪ conjClass K₂

/-- The hypotheses on the chain. -/
structure Data53 : Prop where
  hF : IsSeparatingFamily F
  h01 : K₁ < K₀
  h12 : K₂ < K₁
  hmax : OSChain.IsMaxIn F K₀

variable {F K₀ K₁ K₂} (D : Data53 F K₀ K₁ K₂)
include D

lemma Data53.mem₁ : K₁ ∈ F := D.hF.le_mem K₀ D.hmax.1 K₁ D.h01.le

lemma Data53.mem₂ : K₂ ∈ F := D.hF.le_mem K₀ D.hmax.1 K₂ (D.h12.trans D.h01).le

lemma Data53.sub : F53 F K₁ K₂ ⊆ F := by
  rintro H ((⟨hH, -⟩ | ⟨g, rfl⟩) | ⟨g, rfl⟩)
  · exact hH
  · exact D.hF.conj_mem K₁ D.mem₁ g
  · exact D.hF.conj_mem K₂ D.mem₂ g

omit D in
lemma Fc_sub : OSChain.Fc F ⊆ F53 F K₁ K₂ := fun _ h => Or.inl (Or.inl h)

lemma Data53.Ks_lt : StrictMono (Ks K₀ K₁ K₂) := by
  refine Fin.strictMono_iff_lt_succ.mpr fun i => ?_
  fin_cases i
  · exact D.h12
  · exact D.h01

lemma Data53.K₂_le (i : Fin 3) : K₂ ≤ Ks K₀ K₁ K₂ i := by
  rcases (Fin.zero_le i).eq_or_lt with h | h
  · rw [← h]; rfl
  · exact (D.Ks_lt h).le

lemma Data53.mem (g : G) (i : Fin 3) :
    conjugateBy g (Ks K₀ K₁ K₂ i) ∈ famGe (F53 F K₁ K₂) (conjClass K₂) := by
  refine ⟨?_, conjugateBy g K₂, conjugateBy_mem_conjClass K₂ g, conjugateBy_mono (D.K₂_le i)⟩
  fin_cases i
  · exact Or.inr (conjugateBy_mem_conjClass K₂ g)
  · exact Or.inl (Or.inr (conjugateBy_mem_conjClass K₁ g))
  · exact Or.inl (Or.inl ⟨D.hF.conj_mem K₀ D.hmax.1 g,
      (OSChain.chainCritical_conj D.hF K₀ g).mpr (OSChain.chainCritical_of_isMaxIn D.hmax)⟩)

/-- The poset `F₀_{≥(K₂)}`. -/
abbrev A53 (F : Set (Subgroup G)) (K₁ K₂ : Subgroup G) := ↥(famGe (F53 F K₁ K₂) (conjClass K₂))

/-- The triangle `(gK₂g⁻¹ < gK₁g⁻¹ < gK₀g⁻¹)`. -/
def Data53.σraw (g : G) : Chain (A53 F K₁ K₂) 2 :=
  ⟨fun i => ⟨conjugateBy g (Ks K₀ K₁ K₂ i), D.mem g i⟩, fun _ _ h => conjugateBy_lt_conjugateBy (D.Ks_lt h)⟩

lemma Data53.σraw_eq {a b : G} (i : Fin 3) (h : a⁻¹ * b ∈ Ns K₀ K₁ K₂ i) :
    conjugateBy a (Ks K₀ K₁ K₂ i) = conjugateBy b (Ks K₀ K₁ K₂ i) := by
  rw [show b = a * (a⁻¹ * b) by group, conjugateBy_mul, conjugateBy_eq_of_mem_normalizer h]

/-- The triangle of a coset `gN`. -/
def Data53.σ (t : Triangle (Ns K₀ K₁ K₂)) : Chain (A53 F K₁ K₂) 2 :=
  Quotient.liftOn' t D.σraw fun a b hab => by
    have hab' : a⁻¹ * b ∈ triangleSubgroup (Ns K₀ K₁ K₂) := QuotientGroup.leftRel_apply.mp hab
    apply Subtype.ext; funext i; apply Subtype.ext
    exact D.σraw_eq i (triangleSubgroup_le _ i hab')

lemma Data53.σ_mk (g : G) : D.σ (g : Triangle (Ns K₀ K₁ K₂)) = D.σraw g := rfl

/-- The edge of a coset `gN^e`. -/
def Data53.η (e : Fin 3) (x : G ⧸ edgeSubgroup (Ns K₀ K₁ K₂) e) : Chain (A53 F K₁ K₂) 1 :=
  Quotient.liftOn' x (fun g => (D.σraw g).face e) fun a b hab => by
    have hab' : a⁻¹ * b ∈ edgeSubgroup (Ns K₀ K₁ K₂) e := QuotientGroup.leftRel_apply.mp hab
    apply Subtype.ext; funext k; apply Subtype.ext
    exact D.σraw_eq _ (edgeSubgroup_le_succAbove _ e k hab')

def Data53.η' (x : Edge (Ns K₀ K₁ K₂)) : Chain (A53 F K₁ K₂) 1 := D.η x.1 x.2

lemma Data53.σ_inj : Function.Injective D.σ := by
  intro t t' h
  induction t using QuotientGroup.induction_on with
  | H a =>
  induction t' using QuotientGroup.induction_on with
  | H b =>
  rw [D.σ_mk, D.σ_mk] at h
  have hv : ∀ i, conjugateBy a (Ks K₀ K₁ K₂ i) = conjugateBy b (Ks K₀ K₁ K₂ i) := fun i =>
    congrArg Subtype.val (congrFun (congrArg Subtype.val h) i)
  have hn : ∀ i, a⁻¹ * b ∈ Ns K₀ K₁ K₂ i := fun i => by
    apply mem_normalizer_of_conjugateBy_eq
    rw [conjugateBy_mul, ← hv i, ← conjugateBy_mul, inv_mul_cancel, conjugateBy_one]
  apply QuotientGroup.eq.mpr
  exact ⟨⟨hn 0, hn 1⟩, hn 2⟩

/-- The chain map on `2`-chains and `1`-chains. -/
noncomputable def Data53.Φ₂ : (Triangle (Ns K₀ K₁ K₂) →₀ ℤ) →ₗ[ℤ] (Chain (A53 F K₁ K₂) 2 →₀ ℤ) :=
  lmapDomain ℤ ℤ D.σ

noncomputable def Data53.Φ₁ : (Edge (Ns K₀ K₁ K₂) →₀ ℤ) →ₗ[ℤ] (Chain (A53 F K₁ K₂) 1 →₀ ℤ) :=
  lmapDomain ℤ ℤ D.η'

lemma Data53.od_Φ₂ (z : Triangle (Ns K₀ K₁ K₂) →₀ ℤ) :
    od (A53 F K₁ K₂) 3 (D.Φ₂ z) = D.Φ₁ (CosetComplex.d₂ _ z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  | single t c =>
    induction t using QuotientGroup.induction_on with
    | H g =>
    rw [Data53.Φ₂, lmapDomain_apply, mapDomain_single, od_two_single, CosetComplex.d₂,
      linearCombination_single, map_smul, map_sum, bdChain]
    congr 1
    refine Finset.sum_congr rfl fun e _ => ?_
    rw [map_zsmul, Data53.Φ₁, lmapDomain_apply, mapDomain_single]
    rfl

end Setup

/-! ### The non-bounding cycle -/

section Main

variable {F : Set (Subgroup G)} {K₀ K₁ K₂ : Subgroup G} (D : Data53 F K₀ K₁ K₂)
include D

/-- Condition (c) of [OS02, Prop. 5.3]. -/
def Cond53c (F : Set (Subgroup G)) (K₀ K₁ K₂ : Subgroup G) : Prop :=
  ∀ H H' : Subgroup G, H ∈ F53 F K₁ K₂ → H' ∈ F53 F K₁ K₂ → K₂ < H → H ≤ K₁ → H < H' →
    H' < K₀ → H' ≤ K₁

lemma Data53.σ_one_val (i : Fin 3) : ((D.σ ((1 : G) : Triangle (Ns K₀ K₁ K₂))).1 i).1 =
    Ks K₀ K₁ K₂ i := conjugateBy_one _

/-- The component of `K₁` in `Δ((K₂, K₀))` lies below `K₁`. -/
lemma Data53.qconn_le (hc : Cond53c F K₀ K₁ K₂) {a b : A53 F K₁ K₂}
    (h : qconn (Ioo ((D.σ ((1 : G) : Triangle (Ns K₀ K₁ K₂))).1 0)
      ((D.σ ((1 : G) : Triangle (Ns K₀ K₁ K₂))).1 2)) a b) :
    (a.1 ≤ K₁ ↔ b.1 ≤ K₁) := by
  have hm := D.σ_one_val 0
  have hM := D.σ_one_val 2
  simp only [Ks, Matrix.cons_val_zero, Matrix.cons_val_two, Matrix.tail_cons,
    Matrix.cons_val_one, Matrix.head_cons] at hm hM
  have step : ∀ x y : A53 F K₁ K₂,
      x ∈ Ioo ((D.σ ((1 : G) : Triangle (Ns K₀ K₁ K₂))).1 0)
        ((D.σ ((1 : G) : Triangle (Ns K₀ K₁ K₂))).1 2) →
      y ∈ Ioo ((D.σ ((1 : G) : Triangle (Ns K₀ K₁ K₂))).1 0)
        ((D.σ ((1 : G) : Triangle (Ns K₀ K₁ K₂))).1 2) →
      x < y → (x.1 ≤ K₁ ↔ y.1 ≤ K₁) := by
    intro x y hx hy hxy
    have hx1 : K₂ < x.1 := by
      have := hx.1
      rw [← Subtype.coe_lt_coe, hm] at this
      exact this
    have hy2 : y.1 < K₀ := by
      have := hy.2
      rw [← Subtype.coe_lt_coe, hM] at this
      exact this
    exact ⟨fun hxK => hc x.1 y.1 x.2.1 y.2.1 hx1 hxK hxy hy2,
      fun hyK => (show x.1 ≤ y.1 from hxy.le).trans hyK⟩
  induction h with
  | rel x y hr =>
    obtain ⟨hx, hy, hxy | hyx⟩ := hr
    · exact step x y hx hy hxy
    · exact (step y x hy hx hyx).symm
  | refl => exact Iff.rfl
  | symm x y _ ih => exact ih.symm
  | trans x y z _ _ ih1 ih2 => exact ih1.trans ih2

/-- **The `2`-cycle of `Δ(F₀_{≥(K₂)})` is not a boundary.** -/
theorem Data53.not_exactAt (ha : Coset.CountIneq (Ns K₀ K₁ K₂)) (hc : Cond53c F K₀ K₁ K₂) :
    ¬ ExactAt (C := fun n => oS (A53 F K₁ K₂) n →₀ ℤ) (od (A53 F K₁ K₂)) (fun _ => ⊤) 3 := by
  obtain ⟨z, hz1, hz⟩ := Coset.exists_cycle_one _ ha
  set s := D.σ ((1 : G) : Triangle (Ns K₀ K₁ K₂)) with hs
  have hm := D.σ_one_val 0
  have hx₀ := D.σ_one_val 1
  have hM := D.σ_one_val 2
  simp only [Ks, Matrix.cons_val_zero, Matrix.cons_val_two, Matrix.tail_cons,
    Matrix.cons_val_one, Matrix.head_cons] at hm hx₀ hM
  have h1 : s.1 0 < s.1 1 := s.2 (by decide)
  have h2 : s.1 1 < s.1 2 := s.2 (by decide)
  have hnb := not_boundary_of_isolated (m := s.1 0) (M := s.1 2) (x₀ := s.1 1)
    (fun y hy => by
      obtain ⟨-, H, ⟨g, rfl⟩, hH⟩ := y.2
      have hH' : conjugateBy g K₂ ≤ y.1 := hH
      have hy' : y.1 < (s.1 0).1 := hy
      rw [hm] at hy'
      have hle : conjugateBy g K₂ ≤ K₂ := hH'.trans hy'.le
      rw [conjugateBy_eq_of_conjugateBy_le hle] at hH'
      exact absurd hH' (not_le_of_gt hy'))
    (fun y hy => by
      have hy' : (s.1 2).1 < y.1 := hy
      rw [hM] at hy'
      exact hy'.ne (D.hmax.2 y.1 (D.sub y.2.1) hy'.le).symm)
    h1 h2 (D.Φ₂ z) (by
      rw [tri_ext, Data53.Φ₂, lmapDomain_apply, mapDomain_apply_of_injective D.σ_inj]
      exact hz1)
    (fun x hx1 hx2 hq hne => by
      have hrange : tri (s.1 0) x (s.1 2) hx1 hx2 ∈ range D.σ := by
        by_contra hnr
        exact hne (mapDomain_notin_range _ _ hnr)
      obtain ⟨t, ht⟩ := hrange
      induction t using QuotientGroup.induction_on with
      | H g =>
      have hxv : x.1 = conjugateBy g K₁ := by
        have := congrArg (fun σ : Chain (A53 F K₁ K₂) 2 => (σ.1 1).1) ht
        simpa [Data53.σ_mk, Data53.σraw, tri, Ks] using this.symm
      have hxle : x.1 ≤ K₁ := by
        have := (D.qconn_le hc hq).mp (by rw [hx₀])
        exact this
      apply Subtype.ext
      rw [hx₀, hxv]
      rw [hxv] at hxle
      exact conjugateBy_eq_of_conjugateBy_le hxle)
  intro hex
  obtain ⟨w, -, hw⟩ := hex (D.Φ₂ z) Submodule.mem_top (by
    show od (A53 F K₁ K₂) 3 (D.Φ₂ z) = 0
    rw [D.od_Φ₂, hz, map_zero])
  exact hnb ⟨w, hw⟩

end Main

/-! ### [OS02, Prop. 5.3] -/

/-- **[OS02, Prop. 5.3], chain form**: `H₂(Δ(F_{≥(K₂)})) ≠ 0`. -/
theorem osProp53Chain {F : Set (Subgroup G)} {K₀ K₁ K₂ : Subgroup G} (D : Data53 F K₀ K₁ K₂)
    (ha : Coset.CountIneq (Ns K₀ K₁ K₂)) (hc : Cond53c F K₀ K₁ K₂) :
    ¬ NerveHomDimLE (famGe F (conjClass K₂)) 1 := by
  intro hN
  exact not_exactAt_famGe_of_subtype D.sub Fc_sub (conjClass K₂) 3 (D.not_exactAt ha hc)
    (hN.1 2 (by norm_num))

/-- **[OS02, Prop. 5.3]**: `(G, F) ∉ 𝒰`. -/
theorem osProp53 {F : Set (Subgroup G)} {K₀ K₁ K₂ : Subgroup G}
    (D : Data53 F K₀ K₁ K₂) (ha : Coset.CountIneq (Ns K₀ K₁ K₂)) (hc : Cond53c F K₀ K₁ K₂) :
    ¬ InU G F := fun hU =>
  osProp53Chain D ha hc ((osCor110Chain_forward D.hF hU).2 _)

/-- **[OS02, Prop. 5.3]** for chain-level H-universal complexes. -/
theorem osProp53Perm {F : Set (Subgroup G)} {K₀ K₁ K₂ : Subgroup G}
    (D : Data53 F K₀ K₁ K₂) (ha : Coset.CountIneq (Ns K₀ K₁ K₂)) (hc : Cond53c F K₀ K₁ K₂) :
    ¬ OSChain.InUPerm G F := fun hU =>
  osProp53Chain D ha hc ((OSChain.osCor110Perm_forward (D.hF.le_mem _ D.mem₂ ⊥ bot_le) hU).2 _)

end CDCompact.OS5
