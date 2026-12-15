/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Moduli.ULInst
import CDCompact.Shared.Geometry.Lie.UnitaryLieAlgebra
import CDCompact.CD.Lie.DimCommutant
import CDCompact.CD.Dimension.CentralizerDim
import CDCompact.CD.Dimension.GaugeDim
import CDCompact.Shared.LinearAlgebra.UnitaryGroup

/-!
# Centralizers in `U(m)`: commutants, characters, Schur ([SC25, Lemma 7.5, Rem. 7.4])

* `commutantOn ρ L`: the complex commutant of `ρ(L)`; `finrank_commutantOn`: its dimension is
  `⟨χ|_L, χ|_L⟩` (from `Comb.dimCommutant`);
* `scalar_of_charNorm_eq_one`: **Schur form** — if `⟨χ|_L, χ|_L⟩ = 1` every matrix commuting with
  `ρ(L)` is scalar (the hypothesis `hirr` of `universalIsUnique_UL`);
* monotonicity in `L`, `dimCent` of the trivial subgroup and of a subgroup acting by scalars.

## Source

[SC25, Lemma 7.5, Rem. 7.4], with Schur's lemma in the form used by [SC25, Prop. 5.5]. [PSC25, §4]
computes its centralizer dimensions with the same lemma.
-/

open scoped Manifold ContDiff Matrix Matrix.Norms.Operator CDCompact.ULInst
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
  LieGroup.minSmoothness_of_isRCLikeNormedField

namespace CDCompact

noncomputable section

open Module

variable {G : Type} [Group G] {m : ℕ}

/-! ### The complex commutant -/

/-- The complex commutant `{A | A ρ(g) = ρ(g) A for all g ∈ L}`. -/
def commutantOn (ρ : G →* U m) (L : Subgroup G) : Submodule ℂ (Matrix (Fin m) (Fin m) ℂ) :=
  Comb.commutant (ρ.comp L.subtype)

theorem mem_commutantOn {ρ : G →* U m} {L : Subgroup G} {A : Matrix (Fin m) (Fin m) ℂ} :
    A ∈ commutantOn ρ L ↔
      ∀ g ∈ L, A * (ρ g : Matrix (Fin m) (Fin m) ℂ) = (ρ g : Matrix (Fin m) (Fin m) ℂ) * A := by
  simp [commutantOn, Comb.commutant, Submodule.mem_iInf, sub_eq_zero]

/-- **[SC25, Lemma 7.5 + Rem. 7.4], complex form.** `dim_ℂ C(ρ(L)) = ⟨χ|_L, χ|_L⟩`. -/
theorem finrank_commutantOn (ρ : G →* U m) (L : Subgroup G) [Fintype L] :
    (finrank ℂ (commutantOn ρ L) : ℂ) =
      (Fintype.card L : ℂ)⁻¹ *
        ∑ g : L, Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ) *
          star (Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ)) :=
  Comb.dimCommutant L m (ρ.comp L.subtype)

/-- The same, with `|χ|²` as a real number. -/
theorem finrank_commutantOn_real (ρ : G →* U m) (L : Subgroup G) [Fintype L] :
    (finrank ℂ (commutantOn ρ L) : ℝ) =
      (Fintype.card L : ℝ)⁻¹ * ∑ g : L, ‖Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ)‖ ^ 2 := by
  have h := finrank_commutantOn ρ L
  apply Complex.ofReal_injective
  rw [Complex.ofReal_natCast, h]
  push_cast
  congr 1
  refine Finset.sum_congr rfl fun g _ => ?_
  rw [Complex.star_def, Complex.mul_conj, Complex.normSq_eq_norm_sq]
  push_cast; rfl

theorem one_mem_commutantOn (ρ : G →* U m) (L : Subgroup G) :
    (1 : Matrix (Fin m) (Fin m) ℂ) ∈ commutantOn ρ L :=
  mem_commutantOn.2 fun g _ => by simp

/-- A commutant of complex dimension one consists of scalars. -/
theorem scalar_of_finrank_commutantOn_eq_one (ρ : G →* U m) (L : Subgroup G)
    (h : finrank ℂ (commutantOn ρ L) = 1) (A : Matrix (Fin m) (Fin m) ℂ)
    (hA : ∀ g ∈ L, A * (ρ g : Matrix (Fin m) (Fin m) ℂ) = (ρ g : Matrix (Fin m) (Fin m) ℂ) * A) :
    ∃ z : ℂ, A = z • (1 : Matrix (Fin m) (Fin m) ℂ) := by
  rcases Nat.eq_zero_or_pos m with rfl | hm
  · exact ⟨0, Subsingleton.elim _ _⟩
  have : Nonempty (Fin m) := ⟨⟨0, hm⟩⟩
  have hne : (⟨1, one_mem_commutantOn ρ L⟩ : commutantOn ρ L) ≠ 0 := by
    intro h0
    exact one_ne_zero (congrArg Subtype.val h0)
  obtain ⟨c, hc⟩ := (finrank_eq_one_iff_of_ne_zero' _ hne).1 h ⟨A, mem_commutantOn.2 hA⟩
  exact ⟨c, (congrArg Subtype.val hc).symm⟩

/-- **Schur form of irreducibility.** If `⟨χ|_L, χ|_L⟩ = 1`, every matrix commuting with `ρ(L)` is
scalar. This is the hypothesis `hirr` of `universalIsUnique_UL`. -/
theorem scalar_of_charNorm_eq_one (ρ : G →* U m) (L : Subgroup G) [Fintype L]
    (h : (Fintype.card L : ℂ)⁻¹ *
        ∑ g : L, Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ) *
          star (Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ)) = 1) :
    ∀ A : Matrix (Fin m) (Fin m) ℂ,
      (∀ g ∈ L, A * (ρ g : Matrix (Fin m) (Fin m) ℂ) = (ρ g : Matrix (Fin m) (Fin m) ℂ) * A) →
      ∃ z : ℂ, A = z • (1 : Matrix (Fin m) (Fin m) ℂ) := by
  have h1 : finrank ℂ (commutantOn ρ L) = 1 := by
    have := finrank_commutantOn ρ L
    rw [h] at this
    exact_mod_cast this
  exact scalar_of_finrank_commutantOn_eq_one ρ L h1

/-- Schur form, with the real average of `|χ|²`. -/
theorem scalar_of_charNorm_eq_one' (ρ : G →* U m) (L : Subgroup G) [Fintype L]
    (h : (Fintype.card L : ℝ)⁻¹ *
        ∑ g : L, ‖Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ)‖ ^ 2 = 1) :
    ∀ A : Matrix (Fin m) (Fin m) ℂ,
      (∀ g ∈ L, A * (ρ g : Matrix (Fin m) (Fin m) ℂ) = (ρ g : Matrix (Fin m) (Fin m) ℂ) * A) →
      ∃ z : ℂ, A = z • (1 : Matrix (Fin m) (Fin m) ℂ) := by
  have h1 : finrank ℂ (commutantOn ρ L) = 1 := by
    have := finrank_commutantOn_real ρ L
    rw [h] at this
    exact_mod_cast this
  exact scalar_of_finrank_commutantOn_eq_one ρ L h1

/-! ### Monotonicity -/

theorem commutantOn_antitone (ρ : G →* U m) {L₁ L₂ : Subgroup G} (h : L₁ ≤ L₂) :
    commutantOn ρ L₂ ≤ commutantOn ρ L₁ :=
  fun _ hA => mem_commutantOn.2 fun g hg => mem_commutantOn.1 hA g (h hg)

theorem finrank_commutantOn_antitone (ρ : G →* U m) {L₁ L₂ : Subgroup G} (h : L₁ ≤ L₂) :
    finrank ℂ (commutantOn ρ L₂) ≤ finrank ℂ (commutantOn ρ L₁) :=
  Submodule.finrank_mono (commutantOn_antitone ρ h)

theorem commutantOn_bot (ρ : G →* U m) : commutantOn ρ ⊥ = ⊤ :=
  eq_top_iff.2 fun A _ => mem_commutantOn.2 fun g hg => by
    rw [Subgroup.mem_bot] at hg; subst hg; simp

theorem commutantOn_eq_top_of_scalar (ρ : G →* U m) (L : Subgroup G)
    (hsc : ∀ g ∈ L, ∃ z : ℂ, (ρ g : Matrix (Fin m) (Fin m) ℂ) = z • 1) : commutantOn ρ L = ⊤ :=
  eq_top_iff.2 fun A _ => mem_commutantOn.2 fun g hg => by
    obtain ⟨z, hz⟩ := hsc g hg
    rw [hz, Matrix.mul_smul, Matrix.smul_mul, mul_one, one_mul]

theorem finrank_commutantOn_bot (ρ : G →* U m) : finrank ℂ (commutantOn ρ ⊥) = m ^ 2 := by
  rw [commutantOn_bot, finrank_top, Module.finrank_matrix, Module.finrank_self, Fintype.card_fin]
  ring

namespace Comb

/-- `V^L` is antitone in `L`. -/
theorem fixedSub_antitone {Γ k V : Type} [Group Γ] [CommRing k] [AddCommGroup V] [Module k V]
    (ρ : Representation k Γ V) {L₁ L₂ : Subgroup Γ} (h : L₁ ≤ L₂) :
    fixedSub ρ L₂ ≤ fixedSub ρ L₁ :=
  le_iInf fun x => iInf_le (fun y : L₂ => LinearMap.ker (ρ y - LinearMap.id)) ⟨x.1, h x.2⟩

variable {E H 𝔾 Γ : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾] [T2Space 𝔾]
  [IsTopologicalGroup 𝔾] [Group Γ]

/-- `dim C(ρ₀(L))` is antitone in `L` (any Lie group). -/
theorem dimCent_antitone (ρ₀ : Γ →* 𝔾) {L₁ L₂ : Subgroup Γ} [Finite L₁] [Finite L₂]
    (h : L₁ ≤ L₂) : dimCent I ρ₀ L₂ ≤ dimCent I ρ₀ L₁ := by
  rw [dimCent_eq, dimCent_eq]
  exact Submodule.finrank_mono (fixedSub_antitone _ h)

/-- If `ρ₀(L)` is central, `dim C(ρ₀(L)) = dim 𝔾` (any Lie group). -/
theorem dimCent_eq_of_central (ρ₀ : Γ →* 𝔾) (L : Subgroup Γ) [Finite L]
    (hc : ∀ g ∈ L, ∀ x : 𝔾, ρ₀ g * x = x * ρ₀ g) : dimCent I ρ₀ L = finrank ℝ E := by
  rw [dimCent_eq]
  have : fixedSub (adRep I ρ₀) L = ⊤ := by
    refine eq_top_iff.2 fun v _ => ?_
    simp only [fixedSub, Submodule.mem_iInf, LinearMap.mem_ker]
    rintro ⟨g, hg⟩
    have hfun : (fun h : 𝔾 => ρ₀ g * h * (ρ₀ g)⁻¹) = fun h => h := by
      funext x; rw [hc g hg x, mul_inv_cancel_right]
    show (Ad I (ρ₀ g)) v - v = 0
    unfold Ad
    rw [hfun, sub_eq_zero]
    exact congrArg (fun f : E →L[ℝ] E => f v) (mfderiv_id (I := I) (M := 𝔾) (x := 1))
  rw [this, finrank_top]

/-- `dim C(ρ₀(1)) = dim 𝔾` (any Lie group). -/
theorem dimCent_bot (ρ₀ : Γ →* 𝔾) : dimCent I ρ₀ ⊥ = finrank ℝ E :=
  dimCent_eq_of_central ρ₀ ⊥ fun g hg x => by
    rw [Subgroup.mem_bot] at hg; subst hg; simp

end Comb

theorem dimCent_UL_bot (ρ : G →* UL m) : Comb.dimCent (ULI m) ρ ⊥ = m ^ 2 := by
  rw [Comb.dimCent_bot, finrank_ULModel]

/-- If `ρ` is scalar on `L`, `dim C_{U(m)}(ρ(L)) = m²`. -/
theorem dimCent_UL_of_scalar (ρ : G →* U m) (L : Subgroup G) [Finite L]
    (hsc : ∀ g ∈ L, ∃ z : ℂ, (ρ g : Matrix (Fin m) (Fin m) ℂ) = z • 1) :
    Comb.dimCent (ULI m) (toUL ρ) L = m ^ 2 := by
  rw [Comb.dimCent_eq_of_central, finrank_ULModel]
  intro g hg x
  obtain ⟨z, hz⟩ := hsc g hg
  apply Subtype.ext; apply Units.ext
  show (ρ g : Matrix (Fin m) (Fin m) ℂ) * ((x : GLm m) : Matrix (Fin m) (Fin m) ℂ) =
    ((x : GLm m) : Matrix (Fin m) (Fin m) ℂ) * (ρ g : Matrix (Fin m) (Fin m) ℂ)
  rw [hz, Matrix.smul_mul, Matrix.mul_smul, mul_one, one_mul]

section Lie

/-! ### Fixed vectors of `Ad ∘ ρ` = skew-Hermitian part of the commutant -/

/-- The skew-Hermitian part of the commutant, a real form of it. -/
def skewCommutantOn (ρ : G →* U m) (L : Subgroup G) :
    Submodule ℝ (Matrix (Fin m) (Fin m) ℂ) :=
  skewAdjoint.submodule ℝ (Matrix (Fin m) (Fin m) ℂ) ⊓ (commutantOn ρ L).restrictScalars ℝ

theorem map_fixedSub_dUL (ρ : G →* U m) (L : Subgroup G) :
    (Comb.fixedSub (adRep (ULI m) (toUL ρ)) L).map
        (dUL m : ULModel m →ₗ[ℝ] Matrix (Fin m) (Fin m) ℂ) = skewCommutantOn ρ L := by
  have hfix : ∀ v : ULModel m, v ∈ Comb.fixedSub (adRep (ULI m) (toUL ρ)) L ↔
      ∀ g ∈ L, dUL m v * (ρ g : Matrix (Fin m) (Fin m) ℂ) =
        (ρ g : Matrix (Fin m) (Fin m) ℂ) * dUL m v := by
    intro v
    simp only [Comb.fixedSub, Submodule.mem_iInf, LinearMap.mem_ker, LinearMap.sub_apply,
      LinearMap.id_apply, sub_eq_zero, Subtype.forall]
    refine forall₂_congr fun g _ => ?_
    rw [← Matrix.UnitaryGroup.mul_mul_star_eq_iff_commute (ρ g)]
    show Ad (ULI m) (toUL ρ g) v = v ↔ _
    rw [← (injective_dUL m).eq_iff, dUL_Ad, Ad_GLm]
    rfl
  ext X
  simp only [Submodule.mem_map, skewCommutantOn, Submodule.mem_inf, Submodule.restrictScalars_mem,
    mem_commutantOn]
  constructor
  · rintro ⟨v, hv, rfl⟩
    refine ⟨?_, (hfix v).1 hv⟩
    have : dUL m v ∈ LinearMap.range (dUL m : ULModel m →ₗ[ℝ] Matrix (Fin m) (Fin m) ℂ) :=
      ⟨v, rfl⟩
    rwa [range_dUL] at this
  · rintro ⟨hs, hc⟩
    have : X ∈ LinearMap.range (dUL m : ULModel m →ₗ[ℝ] Matrix (Fin m) (Fin m) ℂ) := by
      rw [range_dUL]; exact hs
    obtain ⟨v, rfl⟩ := this
    exact ⟨v, (hfix v).2 hc, rfl⟩

/-- `dim C_{U(m)}(ρ(L)) = dim_ℝ` of the skew-Hermitian part of the commutant. -/
theorem dimCent_UL_eq_finrank_skewCommutantOn (ρ : G →* U m) (L : Subgroup G) [Finite L] :
    Comb.dimCent (ULI m) (toUL ρ) L = finrank ℝ (skewCommutantOn ρ L) := by
  rw [Comb.dimCent_eq, ← map_fixedSub_dUL]
  exact (Submodule.equivMapOfInjective _ (injective_dUL m) _).finrank_eq

/-! ### The skew-Hermitian part is a real form of the commutant -/

theorem star_mem_commutantOn {ρ : G →* U m} {L : Subgroup G} {A : Matrix (Fin m) (Fin m) ℂ}
    (hA : A ∈ commutantOn ρ L) : star A ∈ commutantOn ρ L := by
  rw [mem_commutantOn] at hA ⊢
  intro g hg
  have h := hA g⁻¹ (L.inv_mem hg)
  have hinv : ((ρ g⁻¹ : U m) : Matrix (Fin m) (Fin m) ℂ) =
      star (ρ g : Matrix (Fin m) (Fin m) ℂ) := by
    rw [map_inv]; rfl
  rw [hinv] at h
  have := congrArg star h
  simp only [star_mul, star_star] at this
  exact this.symm

private theorem star_I_smul (X : Matrix (Fin m) (Fin m) ℂ) :
    star (Complex.I • X) = -(Complex.I • star X) := by
  rw [star_smul, Complex.star_def, Complex.conj_I, neg_smul]

/-- The skew-Hermitian part `(B - B*)/2`. -/
def skewPart (B : Matrix (Fin m) (Fin m) ℂ) : Matrix (Fin m) (Fin m) ℂ :=
  (2 : ℂ)⁻¹ • (B - star B)

theorem skewPart_mem (B : Matrix (Fin m) (Fin m) ℂ) : skewPart B ∈ skewAdjoint _ := by
  rw [skewAdjoint.mem_iff, skewPart, star_smul, star_sub, star_star,
    show star ((2 : ℂ)⁻¹) = (2 : ℂ)⁻¹ by simp, ← smul_neg, neg_sub]

theorem skewPart_mem_commutantOn {ρ : G →* U m} {L : Subgroup G} {B : Matrix (Fin m) (Fin m) ℂ}
    (hB : B ∈ commutantOn ρ L) : skewPart B ∈ commutantOn ρ L :=
  Submodule.smul_mem _ _ (sub_mem hB (star_mem_commutantOn hB))

theorem mem_skewCommutantOn {ρ : G →* U m} {L : Subgroup G} {X : Matrix (Fin m) (Fin m) ℂ} :
    X ∈ skewCommutantOn ρ L ↔ X ∈ skewAdjoint _ ∧ X ∈ commutantOn ρ L :=
  Submodule.mem_inf

/-- `(a, b) ↦ a - i b`, a real isomorphism `C_skew × C_skew ≅ C`. -/
def skewPairMap (ρ : G →* U m) (L : Subgroup G) :
    (skewCommutantOn ρ L × skewCommutantOn ρ L) →ₗ[ℝ] Matrix (Fin m) (Fin m) ℂ where
  toFun p := (p.1 : Matrix (Fin m) (Fin m) ℂ) - Complex.I • (p.2 : Matrix (Fin m) (Fin m) ℂ)
  map_add' p q := by
    show ((p.1 : Matrix (Fin m) (Fin m) ℂ) + q.1) - Complex.I • ((p.2 : Matrix (Fin m) (Fin m) ℂ) + q.2) =
      ((p.1 : Matrix (Fin m) (Fin m) ℂ) - Complex.I • (p.2 : Matrix (Fin m) (Fin m) ℂ)) +
        ((q.1 : Matrix (Fin m) (Fin m) ℂ) - Complex.I • (q.2 : Matrix (Fin m) (Fin m) ℂ))
    rw [smul_add]; abel
  map_smul' r p := by
    show r • (p.1 : Matrix (Fin m) (Fin m) ℂ) - Complex.I • (r • (p.2 : Matrix (Fin m) (Fin m) ℂ)) =
      r • ((p.1 : Matrix (Fin m) (Fin m) ℂ) - Complex.I • (p.2 : Matrix (Fin m) (Fin m) ℂ))
    rw [smul_sub, smul_comm Complex.I r]

theorem skewPairMap_apply (ρ : G →* U m) (L : Subgroup G)
    (p : skewCommutantOn ρ L × skewCommutantOn ρ L) :
    skewPairMap ρ L p = (p.1 : Matrix (Fin m) (Fin m) ℂ) - Complex.I • (p.2 : Matrix (Fin m) (Fin m) ℂ) :=
  rfl

theorem injective_skewPairMap (ρ : G →* U m) (L : Subgroup G) :
    Function.Injective (skewPairMap ρ L) := by
  rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
  rintro ⟨a, b⟩ h
  rw [skewPairMap_apply, sub_eq_zero] at h
  have ha := skewAdjoint.mem_iff.1 (mem_skewCommutantOn.1 a.2).1
  have hb := skewAdjoint.mem_iff.1 (mem_skewCommutantOn.1 b.2).1
  have h1 : star (a : Matrix (Fin m) (Fin m) ℂ) = a := by
    rw [h, star_I_smul, hb, smul_neg, neg_neg]
  have h2 : (a : Matrix (Fin m) (Fin m) ℂ) = 0 := by
    have h3 : (2 : ℂ) • (a : Matrix (Fin m) (Fin m) ℂ) = 0 := by
      rw [two_smul]
      nth_rewrite 1 [← h1]
      rw [ha, neg_add_cancel]
    exact (smul_eq_zero.1 h3).resolve_left two_ne_zero
  have h4 : (b : Matrix (Fin m) (Fin m) ℂ) = 0 := by
    rw [h2, eq_comm] at h
    exact (smul_eq_zero.1 h).resolve_left Complex.I_ne_zero
  ext1
  · exact Subtype.ext h2
  · exact Subtype.ext h4

theorem range_skewPairMap (ρ : G →* U m) (L : Subgroup G) :
    LinearMap.range (skewPairMap ρ L) = (commutantOn ρ L).restrictScalars ℝ := by
  apply le_antisymm
  · rintro _ ⟨⟨a, b⟩, rfl⟩
    rw [skewPairMap_apply]
    exact sub_mem (mem_skewCommutantOn.1 a.2).2
      (Submodule.smul_mem _ Complex.I (mem_skewCommutantOn.1 b.2).2)
  · intro A hA
    have hA' : A ∈ commutantOn ρ L := hA
    refine ⟨(⟨skewPart A, mem_skewCommutantOn.2 ⟨skewPart_mem A, skewPart_mem_commutantOn hA'⟩⟩,
      ⟨skewPart (Complex.I • A), mem_skewCommutantOn.2 ⟨skewPart_mem _,
        skewPart_mem_commutantOn (Submodule.smul_mem _ _ hA')⟩⟩), ?_⟩
    rw [skewPairMap_apply]
    show skewPart A - Complex.I • skewPart (Complex.I • A) = A
    simp only [skewPart, star_I_smul]
    match_scalars <;> (ring_nf; try simp only [Complex.I_sq]; try ring_nf)

/-- `dim_ℝ C_skew = dim_ℂ C`. -/
theorem finrank_skewCommutantOn (ρ : G →* U m) (L : Subgroup G) :
    finrank ℝ (skewCommutantOn ρ L) = finrank ℂ (commutantOn ρ L) := by
  have h1 : finrank ℝ (skewCommutantOn ρ L × skewCommutantOn ρ L) =
      finrank ℝ ((commutantOn ρ L).restrictScalars ℝ) := by
    rw [← range_skewPairMap, LinearMap.finrank_range_of_inj (injective_skewPairMap ρ L)]
  have h2 : finrank ℝ ((commutantOn ρ L).restrictScalars ℝ) = finrank ℝ (commutantOn ρ L) :=
    ((Submodule.restrictScalarsEquiv ℝ ℂ _ (commutantOn ρ L)).restrictScalars ℝ).finrank_eq
  have h3 := Module.finrank_mul_finrank ℝ ℂ (commutantOn ρ L)
  rw [Complex.finrank_real_complex] at h3
  rw [Module.finrank_prod] at h1
  omega

/-- **[SC25, Lemma 7.5], Lie half.** `dim C_{U(m)}(ρ(L)) = dim_ℂ` of the commutant of `ρ(L)`. -/
theorem dimCent_UL_eq_finrank_commutantOn (ρ : G →* U m) (L : Subgroup G) [Finite L] :
    Comb.dimCent (ULI m) (toUL ρ) L = finrank ℂ (commutantOn ρ L) := by
  rw [dimCent_UL_eq_finrank_skewCommutantOn, finrank_skewCommutantOn]

/-- **[SC25, Lemma 7.5 + Rem. 7.4].** `dim C_{U(m)}(ρ(L)) = ⟨χ|_L, χ|_L⟩`. -/
theorem dimCent_UL_eq_charNorm (ρ : G →* U m) (L : Subgroup G) [Fintype L] :
    (Comb.dimCent (ULI m) (toUL ρ) L : ℂ) =
      (Fintype.card L : ℂ)⁻¹ *
        ∑ g : L, Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ) *
          star (Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ)) := by
  rw [dimCent_UL_eq_finrank_commutantOn, finrank_commutantOn]

/-- The same with real `|χ|²`. -/
theorem dimCent_UL_eq_charNorm_real (ρ : G →* U m) (L : Subgroup G) [Fintype L] :
    (Comb.dimCent (ULI m) (toUL ρ) L : ℝ) =
      (Fintype.card L : ℝ)⁻¹ * ∑ g : L, ‖Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ)‖ ^ 2 := by
  rw [dimCent_UL_eq_finrank_commutantOn, finrank_commutantOn_real]

/-- Schur form in terms of `dimCent`: `dim C_{U(m)}(ρ(L)) = 1` forces the commutant to be scalar. -/
theorem scalar_of_dimCent_UL_eq_one (ρ : G →* U m) (L : Subgroup G) [Finite L]
    (h : Comb.dimCent (ULI m) (toUL ρ) L = 1) (A : Matrix (Fin m) (Fin m) ℂ)
    (hA : ∀ g ∈ L, A * (ρ g : Matrix (Fin m) (Fin m) ℂ) = (ρ g : Matrix (Fin m) (Fin m) ℂ) * A) :
    ∃ z : ℂ, A = z • (1 : Matrix (Fin m) (Fin m) ℂ) :=
  scalar_of_finrank_commutantOn_eq_one ρ L ((dimCent_UL_eq_finrank_commutantOn ρ L).symm.trans h) A hA

end Lie

end

end CDCompact
