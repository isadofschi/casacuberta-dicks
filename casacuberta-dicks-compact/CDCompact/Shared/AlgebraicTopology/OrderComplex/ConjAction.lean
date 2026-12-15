/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.OrderComplex.OrderChains
import CDCompact.Shared.AlgebraicTopology.Smith.Complex
import CDCompact.Shared.AlgebraicTopology.CombComplex.Basic
import CDCompact.Shared.GroupTheory.SubgroupConj

/-!
# The order complex of a conjugation-invariant family, as a permutation complex

For a set `S` of subgroups closed under conjugation, `G` acts on `S` by conjugation, hence on
order chains of `S` (conjugation is an order automorphism). The order complex `Δ(S)` (augmented,
`oS S`, `od S`) is then a permutation complex `nerveC S hS`: a chain fixed by `g` is fixed
vertexwise, so its faces are fixed (Stab). Coning off a chain is equivariant: the cone with apex
`g • a` over `g • x` is `g •` the cone with apex `a` over `x` (`cone_act`).
-/

open Subgroup (conjugateBy conjugateBy_lt_conjugateBy conjugateBy_mul conjugateBy_one)
open Finsupp CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve

namespace CDCompact.Nerve

variable {G : Type} [Group G] (S : Set (Subgroup G)) (hS : ∀ H ∈ S, ∀ g : G, conjugateBy g H ∈ S)

/-- Conjugation on `S`. -/
@[reducible] def subAct : MulAction G ↥S where
  smul g H := ⟨conjugateBy g H.1, hS H.1 H.2 g⟩
  one_smul H := Subtype.ext (conjugateBy_one H.1)
  mul_smul g h H := Subtype.ext (conjugateBy_mul g h H.1)

/-- Conjugation on chains of `S`. -/
@[reducible] def chainAct (n : ℕ) : MulAction G (Chain ↥S n) :=
  letI := subAct S hS
  { smul := fun g σ => ⟨fun i => g • σ.1 i, fun _ _ h => conjugateBy_lt_conjugateBy (σ.2 h)⟩
    one_smul := fun σ => Subtype.ext (funext fun i => one_smul G (σ.1 i))
    mul_smul := fun g h σ => Subtype.ext (funext fun i => mul_smul g h (σ.1 i)) }

/-- Conjugation on the cells of `Δ(S)`. -/
@[reducible] def nerveAct : ∀ n, MulAction G (oS ↥S n)
  | 0 => Comb.CombComplex.trivAct PEmpty
  | 1 => Comb.CombComplex.trivAct PUnit
  | n + 2 => chainAct S hS n

lemma chain_smul_val (n : ℕ) (g : G) (σ : Chain ↥S n) (i : Fin (n + 1)) :
    ((@HSMul.hSMul G _ _ (@instHSMul G _ (chainAct S hS n).toSMul) g σ).1 i).1 = conjugateBy g (σ.1 i).1 :=
  rfl

lemma face_smul {n : ℕ} (g : G) (σ : Chain ↥S (n + 1)) (i : Fin (n + 2)) :
    (@HSMul.hSMul G _ _ (@instHSMul G _ (chainAct S hS (n + 1)).toSMul) g σ).face i =
      @HSMul.hSMul G _ _ (@instHSMul G _ (chainAct S hS n).toSMul) g (σ.face i) := rfl

/-- **`Δ(S)` as a permutation complex.** -/
noncomputable def nerveC : PermComplex.{0} G ℤ where
  S := oS ↥S
  mulAction := nerveAct S hS
  d := od ↥S
  dd := od_od
  equivariant n g x := by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | single σ c =>
      rcases n with _ | n
      · simp [act]
      · rcases n with _ | n
        · show od ↥S 1 (mapDomain _ (single σ c)) = mapDomain _ (od ↥S 1 (single σ c))
          rw [mapDomain_single, od_one_single, od_one_single, mapDomain_single]
        · show od ↥S (n + 2) (mapDomain _ (single σ c)) = mapDomain _ (od ↥S (n + 2) (single σ c))
          rw [mapDomain_single, od_two_single, od_two_single, bdChain, bdChain]
          rw [← lmapDomain_apply ℤ ℤ]
          simp only [Finset.smul_sum, map_sum, map_zsmul, lmapDomain_apply, mapDomain_single]
          rfl
  stab n g σ hσ := by
    rcases n with _ | n
    · simp
    · rcases n with _ | n
      · change od ↥S 1 (single σ 1) ∈ _
        rw [od_one_single]
        refine single_mem_supported ℤ _ ?_
        exact Subsingleton.elim _ _
      · change od ↥S (n + 2) (single σ 1) ∈ _
        rw [od_two_single, one_smul, bdChain]
        refine Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _
          (single_mem_supported ℤ _ ?_)
        show (@HSMul.hSMul G _ _ (@instHSMul G _ (chainAct S hS n).toSMul) g (σ.face i)) = σ.face i
        rw [← face_smul]
        exact congrArg (fun τ => Chain.face τ i) hσ

/-! ### Cones commute with conjugation -/

section ConeAct

variable (P : Set (Subgroup G)) (hP : ∀ H ∈ P, ∀ g : G, conjugateBy g H ∈ P)

/-- The action on `oS ↥P n`. -/
@[reducible] noncomputable def actN (n : ℕ) (g : G) : (oS ↥P n →₀ ℤ) →ₗ[ℤ] (oS ↥P n →₀ ℤ) :=
  @act G _ (oS ↥P n) (nerveAct P hP n) ℤ _ g

lemma chainAct_smul_cons {n : ℕ} (g : G) (a : ↥P) (σ : Chain ↥P n) (h : a < σ.1 0)
    (h' : @HSMul.hSMul G _ _ (@instHSMul G _ (subAct P hP).toSMul) g a <
      (@HSMul.hSMul G _ _ (@instHSMul G _ (chainAct P hP n).toSMul) g σ).1 0) :
    @HSMul.hSMul G _ _ (@instHSMul G _ (chainAct P hP (n + 1)).toSMul) g (Chain.cons a σ h) =
      Chain.cons _ _ h' := by
  refine Subtype.ext (funext fun i => ?_)
  refine Fin.cases rfl (fun j => rfl) i

lemma subAct_smul_lt_iff (g : G) (a b : ↥P) :
    @HSMul.hSMul G _ _ (@instHSMul G _ (subAct P hP).toSMul) g a <
      @HSMul.hSMul G _ _ (@instHSMul G _ (subAct P hP).toSMul) g b ↔ a < b := by
  change conjugateBy g a.1 < conjugateBy g b.1 ↔ a.1 < b.1
  exact Subgroup.conjugateBy_lt_conjugateBy_iff

/-- **Cones are equivariant.** -/
lemma cone_act (g : G) (a : ↥P) : ∀ (m : ℕ) (x : oS ↥P m →₀ ℤ),
    cone (@HSMul.hSMul G _ _ (@instHSMul G _ (subAct P hP).toSMul) g a) m (actN P hP m g x) =
      actN P hP (m + 1) g (cone a m x)
  | 0, x => by simp [cone]
  | 1, x => by
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | single u c =>
      simp only [actN, act, lmapDomain_apply, mapDomain_single, cone, linearCombination_single,
        mapDomain_smul]
      rfl
  | n + 2, x => by
    classical
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => simp only [map_add, hx, hy]
    | single σ c =>
      rw [← smul_single_one σ c]
      simp only [map_zsmul]
      congr 1
      simp only [actN, act, lmapDomain_apply, mapDomain_single]
      by_cases h : a < σ.1 0
      · have h' : @HSMul.hSMul G _ _ (@instHSMul G _ (subAct P hP).toSMul) g a <
            (@HSMul.hSMul G _ _ (@instHSMul G _ (chainAct P hP n).toSMul) g σ).1 0 :=
          (subAct_smul_lt_iff P hP g a (σ.1 0)).mpr h
        rw [cone_single_pos _ h, cone_single_pos _ h']
        rw [mapDomain_single]; exact congrArg (single · (1 : ℤ)) (chainAct_smul_cons P hP g a σ h h').symm
      · have h' : ¬ @HSMul.hSMul G _ _ (@instHSMul G _ (subAct P hP).toSMul) g a <
            (@HSMul.hSMul G _ _ (@instHSMul G _ (chainAct P hP n).toSMul) g σ).1 0 :=
          fun h' => h ((subAct_smul_lt_iff P hP g a (σ.1 0)).mp h')
        rw [cone_single_neg _ h, cone_single_neg _ h', mapDomain_zero]

end ConeAct

end CDCompact.Nerve
