/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.Prop53
import CDCompact.Shared.AlgebraicTopology.OrderComplex.MonotoneChains

/-!
# [OS02, Prop. 5.4] at chain level

Let `F` be separating, `K₁, K₂, K₃ ∈ F` with neither `K₂` nor `K₃` conjugate to `K₁`,
`Kᵢⱼ = Kᵢ ∩ Kⱼ`, `K = K₁₂₃`, `F₀ = F_c ∪` the classes of `Kᵢ, Kᵢⱼ, K`. Assume
* (a) the counting inequality of [OS02, Lemma 5.2] for `K₁, K₂, K₃` (integral form, `ha`);
* (b) `K₁` is maximal in `F`;
* (c) no `H ∈ F₀` with `K < H < K₁₂` or `K₁₂ < H < K₁`;
* (d) `N_G(K₁, K₁₂, K) = K`;
* (e) `(K₁, K₁₃, K)` and `(K₁, K₁₂, K)` are not `G`-conjugate;
* and `K < K₁₂ < K₁`, so that `{K₁, K₁₂, K}` is a simplex.

Then `H₂(Δ(F_{≥(K)})) ≠ 0`, so `(G, F) ∉ 𝒰` (`osProp54`, `osProp54Perm`).

Proof: the barycentric subdivision of a coset `2`-cycle, mapped by isotropy into
`Δ(F₀_{≥(K)})` (`Ψ₂`; degenerate flags give `0` via `nd₂`, and `od_nd₂` makes it a chain map),
has coefficient `-z(1·K)` on the maximal simplex `σ = (K < K₁₂ < K₁)` (only the flag
`(K₁ ⊂ K₁₂ ⊂ K)` of the base triangle maps onto `σ`, by (d), (e) and non-conjugacy). By (b), (c)
no `3`-simplex has `σ` as a face, so the cycle is not a boundary. Lemma 1.4 transfers to `F`.
-/

open Subgroup (conjugateBy conjugateBy_eq_conjugateBy_of_inv_mul_mem conjugateBy_eq_of_conjugateBy_le conjugateBy_mem_conjClass conjugateBy_mono conjugateBy_one conjClass)
open Finsupp Set CDCompact.Smith CDCompact.Nerve
open CDCompact.CosetComplex (Triangle Edge triangleSubgroup edgeSubgroup triangleSubgroup_le
  triangleSubgroup_le_edgeSubgroup edgeSubgroup_le_lo edgeSubgroup_le_hi)

namespace CDCompact.OS5

variable {G : Type} [Group G] [Finite G]
section Setup

variable (F : Set (Subgroup G)) (K₁ K₂ K₃ : Subgroup G)

/-- The three groups as a family. -/
def Kc : Fin 3 → Subgroup G := ![K₁, K₂, K₃]

/-- The vertex, edge and triangle groups. -/
def Ls : Set (Subgroup G) :=
  range (Kc K₁ K₂ K₃) ∪ range (edgeSubgroup (Kc K₁ K₂ K₃)) ∪ {triangleSubgroup (Kc K₁ K₂ K₃)}

/-- `F₀ = F_c ∪` the classes of the `Kᵢ`, `Kᵢⱼ`, `K`. -/
def F54 : Set (Subgroup G) := OSChain.Fc F ∪ {H | ∃ L ∈ Ls K₁ K₂ K₃, H ∈ conjClass L}

/-- The poset `F₀_{≥(K)}`. -/
abbrev A54 := ↥(famGe (F54 F K₁ K₂ K₃) (conjClass (triangleSubgroup (Kc K₁ K₂ K₃))))

/-- The hypotheses of [OS02, Prop. 5.4] (except the counting inequality). -/
structure Data54 : Prop where
  hF : IsSeparatingFamily F
  hmax : OSChain.IsMaxIn F K₁
  hK₂ : K₂ ∈ F
  hK₃ : K₃ ∈ F
  hnc₂ : ∀ g : G, conjugateBy g K₂ ≠ K₁
  hnc₃ : ∀ g : G, conjugateBy g K₃ ≠ K₁
  hlt₁ : K₁ ⊓ K₂ ⊓ K₃ < K₁ ⊓ K₂
  hlt₂ : K₁ ⊓ K₂ < K₁
  hc : ∀ H ∈ F54 F K₁ K₂ K₃,
    ¬ (K₁ ⊓ K₂ ⊓ K₃ < H ∧ H < K₁ ⊓ K₂) ∧ ¬ (K₁ ⊓ K₂ < H ∧ H < K₁)
  hd : ∀ g : G, conjugateBy g K₁ = K₁ → conjugateBy g (K₁ ⊓ K₂) = K₁ ⊓ K₂ →
    conjugateBy g (K₁ ⊓ K₂ ⊓ K₃) = K₁ ⊓ K₂ ⊓ K₃ → g ∈ K₁ ⊓ K₂ ⊓ K₃
  he : ¬ ∃ g : G, conjugateBy g K₁ = K₁ ∧ conjugateBy g (K₁ ⊓ K₃) = K₁ ⊓ K₂ ∧
    conjugateBy g (K₁ ⊓ K₂ ⊓ K₃) = K₁ ⊓ K₂ ⊓ K₃

variable {F K₁ K₂ K₃} (D : Data54 F K₁ K₂ K₃)
include D

lemma Data54.Kc_mem (i : Fin 3) : Kc K₁ K₂ K₃ i ∈ F := by
  fin_cases i
  · exact D.hmax.1
  · exact D.hK₂
  · exact D.hK₃

lemma Data54.Ls_mem {L : Subgroup G} (hL : L ∈ Ls K₁ K₂ K₃) : L ∈ F := by
  rcases hL with (⟨i, rfl⟩ | ⟨e, rfl⟩) | hL
  · exact D.Kc_mem i
  · exact D.hF.le_mem _ (D.Kc_mem _) _ (edgeSubgroup_le_lo _ e)
  · rw [mem_singleton_iff.mp hL]
    exact D.hF.le_mem _ (D.Kc_mem 0) _ (triangleSubgroup_le _ 0)

lemma Data54.sub : F54 F K₁ K₂ K₃ ⊆ F := by
  rintro H (⟨hH, -⟩ | ⟨L, hL, g, rfl⟩)
  · exact hH
  · exact D.hF.conj_mem L (D.Ls_mem hL) g

omit D in
lemma Fc_sub54 : OSChain.Fc F ⊆ F54 F K₁ K₂ K₃ := fun _ h => Or.inl h

omit D in
lemma memA {L : Subgroup G} (hL : L ∈ Ls K₁ K₂ K₃) (hK : triangleSubgroup (Kc K₁ K₂ K₃) ≤ L)
    (g : G) :
    conjugateBy g L ∈ famGe (F54 F K₁ K₂ K₃) (conjClass (triangleSubgroup (Kc K₁ K₂ K₃))) :=
  ⟨Or.inr ⟨L, hL, conjugateBy_mem_conjClass L g⟩, _, conjugateBy_mem_conjClass _ g, conjugateBy_mono hK⟩

end Setup

/-! ### Vertices of the subdivision -/

section Cells

variable {F : Set (Subgroup G)} {K₁ K₂ K₃ : Subgroup G}

/-- Isotropy of the triangle `gK`. -/
def Tv (F : Set (Subgroup G)) (K₁ K₂ K₃ : Subgroup G) (g : G) : A54 F K₁ K₂ K₃ :=
  ⟨conjugateBy g (triangleSubgroup (Kc K₁ K₂ K₃)), memA (Or.inr rfl) le_rfl g⟩

/-- Isotropy of the edge `gK^e`. -/
def Ev (F : Set (Subgroup G)) (K₁ K₂ K₃ : Subgroup G) (g : G) (e : Fin 3) : A54 F K₁ K₂ K₃ :=
  ⟨conjugateBy g (edgeSubgroup (Kc K₁ K₂ K₃) e),
    memA (Or.inl (Or.inr ⟨e, rfl⟩)) (triangleSubgroup_le_edgeSubgroup _ e) g⟩

/-- Isotropy of the vertex `gKᵢ`. -/
def Vv (F : Set (Subgroup G)) (K₁ K₂ K₃ : Subgroup G) (g : G) (i : Fin 3) : A54 F K₁ K₂ K₃ :=
  ⟨conjugateBy g (Kc K₁ K₂ K₃ i), memA (Or.inl (Or.inl ⟨i, rfl⟩)) (triangleSubgroup_le _ i) g⟩

variable (F K₁ K₂ K₃)

lemma TE_le (g : G) (e : Fin 3) : Tv F K₁ K₂ K₃ g ≤ Ev F K₁ K₂ K₃ g e :=
  conjugateBy_mono (triangleSubgroup_le_edgeSubgroup _ e)

lemma EV_hi (g : G) (e : Fin 3) : Ev F K₁ K₂ K₃ g e ≤ Vv F K₁ K₂ K₃ g (CosetComplex.hi e) :=
  conjugateBy_mono (edgeSubgroup_le_hi _ e)

lemma EV_lo (g : G) (e : Fin 3) : Ev F K₁ K₂ K₃ g e ≤ Vv F K₁ K₂ K₃ g (CosetComplex.lo e) :=
  conjugateBy_mono (edgeSubgroup_le_lo _ e)

/-- The subdivided triangle `gK`, mapped by isotropy. -/
noncomputable def Ψraw (g : G) : Chain (A54 F K₁ K₂ K₃) 2 →₀ ℤ :=
  let T := Tv F K₁ K₂ K₃ g
  let E := Ev F K₁ K₂ K₃ g
  let V := Vv F K₁ K₂ K₃ g
  nd₂ T (E 0) (V 2) - nd₂ T (E 0) (V 1) - nd₂ T (E 1) (V 2) + nd₂ T (E 1) (V 0) +
    nd₂ T (E 2) (V 1) - nd₂ T (E 2) (V 0)

/-- The subdivided edge `gK^e`, mapped by isotropy. -/
noncomputable def ψraw (g : G) (e : Fin 3) : Chain (A54 F K₁ K₂ K₃) 1 →₀ ℤ :=
  nd₁ (Ev F K₁ K₂ K₃ g e) (Vv F K₁ K₂ K₃ g (CosetComplex.hi e)) -
    nd₁ (Ev F K₁ K₂ K₃ g e) (Vv F K₁ K₂ K₃ g (CosetComplex.lo e))

lemma Ψraw_eq {a b : G} (h : a⁻¹ * b ∈ triangleSubgroup (Kc K₁ K₂ K₃)) :
    Ψraw F K₁ K₂ K₃ a = Ψraw F K₁ K₂ K₃ b := by
  have hT : Tv F K₁ K₂ K₃ a = Tv F K₁ K₂ K₃ b := Subtype.ext (conjugateBy_eq_conjugateBy_of_inv_mul_mem h)
  have hE : ∀ e, Ev F K₁ K₂ K₃ a e = Ev F K₁ K₂ K₃ b e := fun e =>
    Subtype.ext (conjugateBy_eq_conjugateBy_of_inv_mul_mem (triangleSubgroup_le_edgeSubgroup _ e h))
  have hV : ∀ i, Vv F K₁ K₂ K₃ a i = Vv F K₁ K₂ K₃ b i := fun i =>
    Subtype.ext (conjugateBy_eq_conjugateBy_of_inv_mul_mem (triangleSubgroup_le _ i h))
  simp only [Ψraw, hT, hE, hV]

lemma ψraw_eq {a b : G} (e : Fin 3) (h : a⁻¹ * b ∈ edgeSubgroup (Kc K₁ K₂ K₃) e) :
    ψraw F K₁ K₂ K₃ a e = ψraw F K₁ K₂ K₃ b e := by
  have hE : Ev F K₁ K₂ K₃ a e = Ev F K₁ K₂ K₃ b e := Subtype.ext (conjugateBy_eq_conjugateBy_of_inv_mul_mem h)
  have hh : Vv F K₁ K₂ K₃ a (CosetComplex.hi e) = Vv F K₁ K₂ K₃ b (CosetComplex.hi e) :=
    Subtype.ext (conjugateBy_eq_conjugateBy_of_inv_mul_mem (edgeSubgroup_le_hi _ e h))
  have hl : Vv F K₁ K₂ K₃ a (CosetComplex.lo e) = Vv F K₁ K₂ K₃ b (CosetComplex.lo e) :=
    Subtype.ext (conjugateBy_eq_conjugateBy_of_inv_mul_mem (edgeSubgroup_le_lo _ e h))
  simp only [ψraw, hE, hh, hl]

/-- The chain map on `2`-chains. -/
noncomputable def Ψ₂ : (Triangle (Kc K₁ K₂ K₃) →₀ ℤ) →ₗ[ℤ] (Chain (A54 F K₁ K₂ K₃) 2 →₀ ℤ) :=
  linearCombination ℤ fun t => Quotient.liftOn' t (Ψraw F K₁ K₂ K₃) fun _ _ hab =>
    Ψraw_eq F K₁ K₂ K₃ (QuotientGroup.leftRel_apply.mp hab)

/-- The chain map on `1`-chains. -/
noncomputable def Ψ₁ : (Edge (Kc K₁ K₂ K₃) →₀ ℤ) →ₗ[ℤ] (Chain (A54 F K₁ K₂ K₃) 1 →₀ ℤ) :=
  linearCombination ℤ fun x => Quotient.liftOn' x.2 (fun g => ψraw F K₁ K₂ K₃ g x.1)
    fun _ _ hab => ψraw_eq F K₁ K₂ K₃ x.1 (QuotientGroup.leftRel_apply.mp hab)

lemma Ψ₂_single (g : G) (c : ℤ) :
    Ψ₂ F K₁ K₂ K₃ (single (g : Triangle (Kc K₁ K₂ K₃)) c) = c • Ψraw F K₁ K₂ K₃ g := by
  rw [Ψ₂, linearCombination_single]; rfl

/-- **The subdivision is a chain map.** -/
theorem od_Ψ₂ (z : Triangle (Kc K₁ K₂ K₃) →₀ ℤ) :
    od (A54 F K₁ K₂ K₃) 3 (Ψ₂ F K₁ K₂ K₃ z) = Ψ₁ F K₁ K₂ K₃ (CosetComplex.d₂ _ z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  | single t c =>
    induction t using QuotientGroup.induction_on with
    | H g =>
    rw [Ψ₂_single, map_smul, CosetComplex.d₂, linearCombination_single, map_smul, map_sum]
    congr 1
    have t0 := TE_le F K₁ K₂ K₃ g
    have a02 : Ev F K₁ K₂ K₃ g 0 ≤ Vv F K₁ K₂ K₃ g 2 := EV_hi F K₁ K₂ K₃ g 0
    have a01 : Ev F K₁ K₂ K₃ g 0 ≤ Vv F K₁ K₂ K₃ g 1 := EV_lo F K₁ K₂ K₃ g 0
    have a12 : Ev F K₁ K₂ K₃ g 1 ≤ Vv F K₁ K₂ K₃ g 2 := EV_hi F K₁ K₂ K₃ g 1
    have a10 : Ev F K₁ K₂ K₃ g 1 ≤ Vv F K₁ K₂ K₃ g 0 := EV_lo F K₁ K₂ K₃ g 1
    have a21 : Ev F K₁ K₂ K₃ g 2 ≤ Vv F K₁ K₂ K₃ g 1 := EV_hi F K₁ K₂ K₃ g 2
    have a20 : Ev F K₁ K₂ K₃ g 2 ≤ Vv F K₁ K₂ K₃ g 0 := EV_lo F K₁ K₂ K₃ g 2
    simp only [Ψraw, map_sub, map_add, od_nd₂ (t0 _) a02, od_nd₂ (t0 _) a01,
      od_nd₂ (t0 _) a12, od_nd₂ (t0 _) a10, od_nd₂ (t0 _) a21, od_nd₂ (t0 _) a20]
    rw [Fin.sum_univ_three]
    simp only [map_zsmul, Ψ₁, linearCombination_single, one_smul]
    show _ = ((-1 : ℤ) ^ ((0 : Fin 3) : ℕ)) • ψraw F K₁ K₂ K₃ g 0 +
      ((-1 : ℤ) ^ ((1 : Fin 3) : ℕ)) • ψraw F K₁ K₂ K₃ g 1 +
      ((-1 : ℤ) ^ ((2 : Fin 3) : ℕ)) • ψraw F K₁ K₂ K₃ g 2
    simp only [ψraw, CosetComplex.hi, CosetComplex.lo, Fin.isValue, Matrix.cons_val_zero,
      Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons, Fin.val_zero, Fin.val_one,
      Fin.val_two, pow_zero, pow_one, one_smul, neg_one_sq, neg_smul, smul_sub]
    abel

end Cells

/-! ### The maximal simplex `σ = (K < K₁₂ < K₁)` -/

section Sigma

variable {F : Set (Subgroup G)} {K₁ K₂ K₃ : Subgroup G} (D : Data54 F K₁ K₂ K₃)
include D

lemma Data54.lt₁ : Tv F K₁ K₂ K₃ 1 < Ev F K₁ K₂ K₃ 1 2 := by
  show conjugateBy 1 _ < conjugateBy 1 _
  rw [conjugateBy_one, conjugateBy_one]
  exact D.hlt₁

lemma Data54.lt₂ : Ev F K₁ K₂ K₃ 1 2 < Vv F K₁ K₂ K₃ 1 0 := by
  show conjugateBy 1 _ < conjugateBy 1 _
  rw [conjugateBy_one, conjugateBy_one]
  exact D.hlt₂

/-- The simplex `σ`. -/
def Data54.σ : Chain (A54 F K₁ K₂ K₃) 2 :=
  tri (Tv F K₁ K₂ K₃ 1) (Ev F K₁ K₂ K₃ 1 2) (Vv F K₁ K₂ K₃ 1 0) D.lt₁ D.lt₂

lemma Data54.σ0 : (D.σ.1 0).1 = K₁ ⊓ K₂ ⊓ K₃ := conjugateBy_one _
lemma Data54.σ1 : (D.σ.1 1).1 = K₁ ⊓ K₂ := conjugateBy_one _
lemma Data54.σ2 : (D.σ.1 2).1 = K₁ := conjugateBy_one _

open Classical in
/-- Coefficient of a subdivided triangle on `σ`. -/
lemma Data54.Ψraw_σ (g : G) :
    Ψraw F K₁ K₂ K₃ g D.σ = -(if g ∈ K₁ ⊓ K₂ ⊓ K₃ then 1 else 0) := by
  have hv : ∀ (e : Fin 3) (v : Fin 3), v ≠ 0 →
      nd₂ (Tv F K₁ K₂ K₃ g) (Ev F K₁ K₂ K₃ g e) (Vv F K₁ K₂ K₃ g v) D.σ = 0 := by
    intro e v hv0
    refine nd₂_apply_ne _ fun ⟨_, _, h⟩ => ?_
    have h' := congrArg Subtype.val h
    rw [D.σ2] at h'
    fin_cases v
    · exact hv0 rfl
    · exact D.hnc₂ g h'.symm
    · exact D.hnc₃ g h'.symm
  have h10 : nd₂ (Tv F K₁ K₂ K₃ g) (Ev F K₁ K₂ K₃ g 1) (Vv F K₁ K₂ K₃ g 0) D.σ = 0 := by
    refine nd₂_apply_ne _ fun ⟨h0, h1, h2⟩ => D.he ⟨g, ?_, ?_, ?_⟩
    · have := congrArg Subtype.val h2; rw [D.σ2] at this; exact this.symm
    · have := congrArg Subtype.val h1; rw [D.σ1] at this; exact this.symm
    · have := congrArg Subtype.val h0; rw [D.σ0] at this; exact this.symm
  have h20 : nd₂ (Tv F K₁ K₂ K₃ g) (Ev F K₁ K₂ K₃ g 2) (Vv F K₁ K₂ K₃ g 0) D.σ =
      if g ∈ K₁ ⊓ K₂ ⊓ K₃ then 1 else 0 := by
    split_ifs with hg
    · have hg' : (1 : G)⁻¹ * g ∈ triangleSubgroup (Kc K₁ K₂ K₃) := by
        rw [inv_one, one_mul]; exact hg
      have hT : Tv F K₁ K₂ K₃ g = Tv F K₁ K₂ K₃ 1 := (Subtype.ext (conjugateBy_eq_conjugateBy_of_inv_mul_mem hg')).symm
      have hE : Ev F K₁ K₂ K₃ g 2 = Ev F K₁ K₂ K₃ 1 2 :=
        (Subtype.ext (conjugateBy_eq_conjugateBy_of_inv_mul_mem (triangleSubgroup_le_edgeSubgroup _ 2 hg'))).symm
      have hV : Vv F K₁ K₂ K₃ g 0 = Vv F K₁ K₂ K₃ 1 0 :=
        (Subtype.ext (conjugateBy_eq_conjugateBy_of_inv_mul_mem (triangleSubgroup_le _ 0 hg'))).symm
      rw [hT, hE, hV]
      exact nd₂_apply_self D.lt₁ D.lt₂
    · refine nd₂_apply_ne _ fun ⟨h0, h1, h2⟩ => hg (D.hd g ?_ ?_ ?_)
      · have := congrArg Subtype.val h2; rw [D.σ2] at this; exact this.symm
      · have := congrArg Subtype.val h1; rw [D.σ1] at this; exact this.symm
      · have := congrArg Subtype.val h0; rw [D.σ0] at this; exact this.symm
  simp only [Ψraw, Finsupp.coe_sub, Finsupp.coe_add, Pi.sub_apply, Pi.add_apply,
    hv 0 2 (by decide), hv 0 1 (by decide), hv 1 2 (by decide), h10, hv 2 1 (by decide), h20]
  ring

open Classical in
/-- Coefficient of `Ψ₂ z` on `σ`. -/
lemma Data54.Ψ₂_σ (z : Triangle (Kc K₁ K₂ K₃) →₀ ℤ) :
    Ψ₂ F K₁ K₂ K₃ z D.σ = -z ((1 : G) : Triangle (Kc K₁ K₂ K₃)) := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, Finsupp.add_apply, hx, hy, Finsupp.add_apply, neg_add]
  | single t c =>
    induction t using QuotientGroup.induction_on with
    | H g =>
    rw [Ψ₂_single, Finsupp.smul_apply, D.Ψraw_σ, single_apply]
    have : ((g : Triangle (Kc K₁ K₂ K₃)) = ((1 : G) : Triangle (Kc K₁ K₂ K₃))) ↔
        g ∈ K₁ ⊓ K₂ ⊓ K₃ := by
      rw [QuotientGroup.eq, mul_one, inv_mem_iff]
      rfl
    by_cases hg : g ∈ K₁ ⊓ K₂ ⊓ K₃
    · rw [if_pos hg, if_pos (this.mpr hg)]; simp
    · rw [if_neg hg, if_neg (fun h => hg (this.mp h))]; simp

/-- **`σ` is a face of no `3`-simplex**, so boundaries vanish on `σ`. -/
lemma Data54.od_σ (w : Chain (A54 F K₁ K₂ K₃) 3 →₀ ℤ) : od (A54 F K₁ K₂ K₃) 4 w D.σ = 0 := by
  have hface : ∀ (τ : Chain (A54 F K₁ K₂ K₃) 3) (i : Fin 4), τ.face i ≠ D.σ := by
    intro τ i h
    have hk : ∀ k : Fin 3, (τ.1 (i.succAbove k)).1 = (D.σ.1 k).1 := fun k =>
      congrArg (fun s : Chain (A54 F K₁ K₂ K₃) 2 => (s.1 k).1) h
    have hlt : ∀ a b : Fin 4, a < b → (τ.1 a).1 < (τ.1 b).1 := fun a b hab => τ.2 hab
    fin_cases i
    · -- `τ₀ < K`
      have h1 : (τ.1 1).1 = K₁ ⊓ K₂ ⊓ K₃ := (hk 0).trans D.σ0
      obtain ⟨-, H, ⟨g, rfl⟩, hH0⟩ := (τ.1 0).2
      have hH : conjugateBy g (triangleSubgroup (Kc K₁ K₂ K₃)) ≤ (τ.1 0).1 := hH0
      have hl := hlt 0 1 (by decide)
      rw [h1] at hl
      have hle : conjugateBy g (triangleSubgroup (Kc K₁ K₂ K₃)) ≤ K₁ ⊓ K₂ ⊓ K₃ := hH.trans hl.le
      have heq := conjugateBy_eq_of_conjugateBy_le hle
      rw [heq] at hH
      exact absurd hH (not_le_of_gt hl)
    · -- `K < τ₁ < K₁₂`
      have h0 : (τ.1 0).1 = K₁ ⊓ K₂ ⊓ K₃ := (hk 0).trans D.σ0
      have h2 : (τ.1 2).1 = K₁ ⊓ K₂ := (hk 1).trans D.σ1
      have a := hlt 0 1 (by decide)
      have b := hlt 1 2 (by decide)
      rw [h0] at a; rw [h2] at b
      exact (D.hc _ (τ.1 1).2.1).1 ⟨a, b⟩
    · -- `K₁₂ < τ₂ < K₁`
      have h1 : (τ.1 1).1 = K₁ ⊓ K₂ := (hk 1).trans D.σ1
      have h3 : (τ.1 3).1 = K₁ := (hk 2).trans D.σ2
      have a := hlt 1 2 (by decide)
      have b := hlt 2 3 (by decide)
      rw [h1] at a; rw [h3] at b
      exact (D.hc _ (τ.1 2).2.1).2 ⟨a, b⟩
    · -- `K₁ < τ₃`
      have h2 : (τ.1 2).1 = K₁ := (hk 2).trans D.σ2
      have a := hlt 2 3 (by decide)
      rw [h2] at a
      exact a.ne (D.hmax.2 _ (D.sub (τ.1 3).2.1) a.le).symm
  induction w using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, Finsupp.add_apply, hx, hy, add_zero]
  | single τ c =>
    rw [od_two_single, Finsupp.smul_apply, bdChain, Finsupp.finsetSum_apply]
    rw [Finset.sum_eq_zero fun i _ => by
      rw [Finsupp.smul_apply, single_eq_of_ne (hface τ i).symm, smul_zero], smul_zero]

end Sigma

/-! ### [OS02, Prop. 5.4] -/

variable {F : Set (Subgroup G)} {K₁ K₂ K₃ : Subgroup G}

/-- The `2`-cycle of `Δ(F₀_{≥(K)})` is not a boundary. -/
theorem Data54.not_exactAt (D : Data54 F K₁ K₂ K₃) (ha : Coset.CountIneq (Kc K₁ K₂ K₃)) :
    ¬ ExactAt (C := fun n => oS (A54 F K₁ K₂ K₃) n →₀ ℤ) (od (A54 F K₁ K₂ K₃)) (fun _ => ⊤) 3 := by
  obtain ⟨z, hz1, hz⟩ := Coset.exists_cycle_one _ ha
  intro hex
  obtain ⟨w, -, hw⟩ := hex (Ψ₂ F K₁ K₂ K₃ z) Submodule.mem_top (by
    show od (A54 F K₁ K₂ K₃) 3 (Ψ₂ F K₁ K₂ K₃ z) = 0
    rw [od_Ψ₂, hz, map_zero])
  have := D.od_σ w
  rw [show od (A54 F K₁ K₂ K₃) 4 w = Ψ₂ F K₁ K₂ K₃ z from hw, D.Ψ₂_σ, neg_eq_zero] at this
  exact hz1 this

/-- **[OS02, Prop. 5.4], chain form**: `H₂(Δ(F_{≥(K)})) ≠ 0`. -/
theorem osProp54Chain (D : Data54 F K₁ K₂ K₃) (ha : Coset.CountIneq (Kc K₁ K₂ K₃)) :
    ¬ NerveHomDimLE (famGe F (conjClass (K₁ ⊓ K₂ ⊓ K₃))) 1 := fun hN =>
  not_exactAt_famGe_of_subtype D.sub Fc_sub54 (conjClass (K₁ ⊓ K₂ ⊓ K₃)) 3
    (D.not_exactAt ha) (hN.1 2 (by norm_num))

/-- **[OS02, Prop. 5.4]**: `(G, F) ∉ 𝒰`. -/
theorem osProp54 (D : Data54 F K₁ K₂ K₃) (ha : Coset.CountIneq (Kc K₁ K₂ K₃)) : ¬ InU G F :=
  fun hU => osProp54Chain D ha ((osCor110Chain_forward D.hF hU).2 _)

/-- **[OS02, Prop. 5.4]** for chain-level H-universal complexes. -/
theorem osProp54Perm (D : Data54 F K₁ K₂ K₃) (ha : Coset.CountIneq (Kc K₁ K₂ K₃)) :
    ¬ OSChain.InUPerm G F := fun hU =>
  osProp54Chain D ha ((OSChain.osCor110Perm_forward (D.hF.le_mem _ D.hK₂ ⊥ bot_le) hU).2 _)

end CDCompact.OS5
