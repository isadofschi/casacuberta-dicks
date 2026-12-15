/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Disk
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Collapse

/-!
# The comparison complex `N`

A based complex containing both the triangulation `K.tri` and the coarse complex `K`. Its cells,
in the shifted indexing (`∅, pt, 0-cells, 1-cells, …`):
* `0`-cells: the vertices of `K.tri`;
* `1`-cells: the edges of `K.tri`, and the coarse edges `e`;
* `2`-cells: the triangles of `K.tri`; a square `ρ e` with `∂ ρ e = phiE e - e`; and the coarse
  2-cells `σ'` with `∂ σ' = walkChain (walk σ)`;
* `3`-cells: `τ σ` with `∂ τ σ = disk σ - σ' - Σ ρ` (along the walk).

`N` collapses onto `K.tri` (remove `(τ σ, σ')`, then `(ρ e, e)`) and onto `K`, which compares
the two (`Stages.lean`).
-/

open Finsupp TauCeti CDCompact.Comb.Realization

noncomputable section

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

open TV

/-- The cells of `N`. -/
abbrev NA : ℕ → Type
  | 0 => PEmpty
  | 1 => PUnit
  | 2 => AbstractSimplicialComplex.RealizationCell K.tri 0
  | 3 => AbstractSimplicialComplex.RealizationCell K.tri 1 ⊕ K.E
  | 4 => AbstractSimplicialComplex.RealizationCell K.tri 2 ⊕ (K.E ⊕ K.F)
  | 5 => K.F
  | _ + 6 => PEmpty

/-- Inclusions of chains along `Sum.inl`, `Sum.inr`. -/
abbrev inlC {X Y : Type} : (X →₀ ℤ) →ₗ[ℤ] (X ⊕ Y →₀ ℤ) := lmapDomain ℤ ℤ Sum.inl
abbrev inrC {X Y : Type} : (Y →₀ ℤ) →ₗ[ℤ] (X ⊕ Y →₀ ℤ) := lmapDomain ℤ ℤ Sum.inr

/-- Boundaries of the `1`-cells. -/
def nd2 : K.NA 3 → (K.NA 2 →₀ ℤ)
  | Sum.inl c => OrderedSimplicialChain.boundary ℤ 0 (single c 1)
  | Sum.inr e => os0 K.tri (v (K.tgt e)) - os0 K.tri (v (K.src e))

/-- Boundaries of the `2`-cells. -/
def nd3 : K.NA 4 → (K.NA 3 →₀ ℤ)
  | Sum.inl t => inlC (OrderedSimplicialChain.boundary ℤ 1 (single t 1))
  | Sum.inr (Sum.inl e) => inlC (K.phiE e) - single (Sum.inr e) 1
  | Sum.inr (Sum.inr σ) => inrC (walkChain (K.walk σ))

/-- Boundaries of the `3`-cells. -/
def nd4 (σ : K.F) : K.NA 4 →₀ ℤ :=
  inlC (K.disk σ) - single (Sum.inr (Sum.inr σ)) 1 -
    lmapDomain ℤ ℤ (fun e => (Sum.inr (Sum.inl e) : K.NA 4)) (walkChain (K.walk σ))

/-- The differential of `N`. -/
def nd : ∀ n, (K.NA (n + 1) →₀ ℤ) →ₗ[ℤ] (K.NA n →₀ ℤ)
  | 0 => 0
  | 1 => linearCombination ℤ fun _ => single PUnit.unit 1
  | 2 => linearCombination ℤ K.nd2
  | 3 => linearCombination ℤ K.nd3
  | 4 => linearCombination ℤ K.nd4
  | _ + 5 => 0

/-! ### `∂ ∂ = 0` -/

lemma nd2_inl (y : OrderedSimplicialChain K.tri ℤ 1) :
    K.nd 2 (inlC y) = OrderedSimplicialChain.boundary ℤ 0 y := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add]
  | single c a =>
    change linearCombination ℤ K.nd2 (lmapDomain ℤ ℤ Sum.inl (single c a)) = _
    rw [lmapDomain_apply, mapDomain_single, linearCombination_single, nd2,
      ← map_smul, smul_single_one]

lemma nd2_inr (w : K.E →₀ ℤ) :
    K.nd 2 (inrC w) = K.phi0 (CDCompact.Tree.bd K.src K.tgt w) := by
  induction w using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  | single e a =>
    change linearCombination ℤ K.nd2 (lmapDomain ℤ ℤ Sum.inr (single e a)) = _
    rw [lmapDomain_apply, mapDomain_single, linearCombination_single, nd2,
      CDCompact.Tree.bd_single, map_zsmul, map_sub, phi0, linearCombination_single,
      linearCombination_single, one_smul, one_smul]

lemma nd3_inl (y : OrderedSimplicialChain K.tri ℤ 2) :
    K.nd 3 (inlC y) = inlC (OrderedSimplicialChain.boundary ℤ 1 y) := by
  induction y using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  | single c a =>
    change linearCombination ℤ K.nd3 (lmapDomain ℤ ℤ Sum.inl (single c a)) = _
    rw [lmapDomain_apply, mapDomain_single, linearCombination_single, nd3,
      ← smul_single_one c a, map_smul, map_smul]

lemma nd3_rho (w : K.E →₀ ℤ) :
    K.nd 3 (lmapDomain ℤ ℤ (fun e => (Sum.inr (Sum.inl e) : K.NA 4)) w) =
      inlC (K.phi1 w) - inrC w := by
  induction w using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, map_add, map_add, map_add]; abel
  | single e a =>
    change linearCombination ℤ K.nd3 (lmapDomain ℤ ℤ _ (single e a)) = _
    rw [lmapDomain_apply, mapDomain_single, linearCombination_single, nd3, phi1_single,
      map_smul, smul_sub, smul_single_one]
    simp [lmapDomain_apply, mapDomain_single]

lemma nd_nd : ∀ n (x : K.NA (n + 2) →₀ ℤ), K.nd n (K.nd (n + 1) x) = 0
  | 0, _ => rfl
  | 1, x => by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | single c a =>
      change linearCombination ℤ _ (linearCombination ℤ K.nd2 (single c a)) = 0
      rw [linearCombination_single, map_smul]
      rcases c with c | e
      · have h := LinearMap.congr_fun (OrderedSimplicialChain.augmentation_comp_boundary
          (K := K.tri) ℤ) (single c 1)
        simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.zero_apply] at h
        have : ∀ z : OrderedSimplicialChain K.tri ℤ 0,
            linearCombination ℤ (fun _ => single PUnit.unit (1 : ℤ)) z =
              single PUnit.unit (linearCombination ℤ (fun _ => (1 : ℤ)) z) := by
          intro z
          induction z using Finsupp.induction_linear with
          | zero => simp
          | add x y hx hy => rw [map_add, hx, hy, map_add, single_add]
          | single b c => simp
        change a • linearCombination ℤ (fun _ => single PUnit.unit (1 : ℤ))
          (OrderedSimplicialChain.boundary ℤ 0 (single c 1)) = 0
        rw [this, h, single_zero, smul_zero]
      · simp [nd2, os0]
  | 2, x => by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | single c a =>
      change K.nd 2 (linearCombination ℤ K.nd3 (single c a)) = 0
      rw [linearCombination_single, map_smul]
      rcases c with t | e | σ
      · rw [nd3, nd2_inl]
        have h := LinearMap.congr_fun (OrderedSimplicialChain.boundary_boundary (K := K.tri)
          ℤ 0) (single t 1)
        simp only [LinearMap.coe_comp, Function.comp_apply, LinearMap.zero_apply] at h
        rw [h, smul_zero]
      · rw [nd3, map_sub, nd2_inl, K.boundary_phiE]
        change a • (_ - linearCombination ℤ K.nd2 (single (Sum.inr e) 1)) = 0
        rw [linearCombination_single, one_smul, nd2, sub_self, smul_zero]
      · rw [nd3, nd2_inr, K.bd_walkChain _ _ (K.isWalk σ), K.closed, sub_self, map_zero,
          smul_zero]
  | 3, x => by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | single σ a =>
      change K.nd 3 (linearCombination ℤ K.nd4 (single σ a)) = 0
      rw [linearCombination_single, map_smul, nd4, map_sub, map_sub, nd3_inl, K.boundary_disk,
        nd3_rho]
      change a • (inlC (K.phi1 (walkChain (K.walk σ))) -
        linearCombination ℤ K.nd3 (single (Sum.inr (Sum.inr σ)) 1) -
        (inlC (K.phi1 (walkChain (K.walk σ))) - inrC (walkChain (K.walk σ)))) = 0
      rw [linearCombination_single, one_smul, nd3, sub_sub_sub_cancel_left, sub_self,
        smul_zero]
  | 4, x => by
    change K.nd 4 0 = 0
    rw [map_zero]
  | _ + 5, x => rfl

end CDCompact.Comb.CombComplex
