/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/EvenOddCentralizerRadicalPairing.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyInfinitesimals
public import CFSG.Blueprint.ChevalleyParameterAddition
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyUnits
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayer
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayerAction
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalRoots
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.ParabolicGradedAction
public import CFSG.LieType.Chevalley.ParabolicRadicalLeviRoots
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SimpleRootSubgroups
public import CFSG.LieType.Chevalley.SylowOpposition
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley.EvenOddRadical

open CFSG.Blueprint.Chevalley

variable {τ : Tag} {K : Type} [Field K]

variable (τ K) in
@[expose] def rootPairing
    : LinearMap.BilinForm K (RootModule τ K) :=
  LinearMap.mk₂ K
    (fun x y => ∑ β : {v // IsRoot τ v}, x (Sum.inr β) * y (Sum.inr ⟨-β.1, IsRoot.neg β.2⟩))
    (fun x x' y => by simp only [Finsupp.add_apply, add_mul, Finset.sum_add_distrib])
    (fun c x y => by simp only [Finsupp.smul_apply, smul_eq_mul, Finset.mul_sum, mul_assoc])
    (fun x y y' => by simp only [Finsupp.add_apply, mul_add, Finset.sum_add_distrib])
    (fun c x y => by simp only [Finsupp.smul_apply, smul_eq_mul, Finset.mul_sum, mul_left_comm])

theorem rootPairing_apply
    (x y : RootModule τ K) :
    rootPairing τ K x y =
      ∑ β : {v // IsRoot τ v}, x (Sum.inr β) * y (Sum.inr ⟨-β.1, IsRoot.neg β.2⟩) :=
  rfl

theorem rootVec_apply_inr (δ : Fin τ.rank → ℤ) (β : {v // IsRoot τ v}) :
    rootVec τ K δ (Sum.inr β) = if β.1 = δ then 1 else 0 := by
  classical
  by_cases hδ : IsRoot τ δ
  · rw [rootVec_of_isRoot hδ, Finsupp.single_apply]
    by_cases h : β.1 = δ
    · rw [ite_eq_left (congrArg Sum.inr (Subtype.ext h.symm)), ite_eq_left h]
    · rw [ite_eq_right fun h' => h (congrArg Subtype.val (Sum.inr_injective h')).symm,
        ite_eq_right h]
  · rw [rootVec_of_not hδ, ite_eq_right fun h : β.1 = δ => hδ (h ▸ β.2)]
    rfl

theorem rootPairing_rootVec_neg
    {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) (x : RootModule τ K) :
    rootPairing τ K x (rootVec τ K (-α)) = x (Sum.inr ⟨α, hα⟩) := by
  rw [rootPairing_apply, Fintype.sum_eq_single (⟨α, hα⟩ : {v // IsRoot τ v})]
  · rw [rootVec_apply_inr, ite_eq_left rfl, mul_one]
  · intro β hβ
    rw [rootVec_apply_inr, ite_eq_right, mul_zero]
    intro h
    exact hβ (Subtype.ext (neg_inj.1 h))

open _root_.Classical in
theorem rootPairing_rootVec
    (γ δ : Fin τ.rank → ℤ) :
    rootPairing τ K (rootVec τ K γ) (rootVec τ K δ) =
      if IsRoot τ γ ∧ γ + δ = 0 then 1 else 0 := by
  by_cases hγ : IsRoot τ γ
  · rw [rootVec_of_isRoot hγ, rootPairing_apply,
      Fintype.sum_eq_single (⟨γ, hγ⟩ : {v // IsRoot τ v})]
    · rw [Finsupp.single_eq_same, one_mul, rootVec_apply_inr]
      by_cases h : -γ = δ
      · rw [ite_eq_left h, ite_eq_left ⟨hγ, by rw [← h, add_neg_cancel]⟩]
      · rw [ite_eq_right h, ite_eq_right fun h' => h (neg_eq_of_add_eq_zero_right h'.2)]
    · intro β hβ
      rw [Finsupp.single_eq_of_ne fun h => hβ (Sum.inr_injective h), zero_mul]
  · rw [ite_eq_right fun h => hγ h.1, rootVec_of_not hγ, map_zero, LinearMap.zero_apply]

theorem not_isRoot_two_smul
    (hτ : τ = .D4 ∨ τ = .E6 ∨ τ = .E7 ∨ τ = .E8)
    {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) (j : Fin τ.rank) {m : ℤ} (hm : m ≠ 0)
    (h₁ : IsRoot τ (α + m • Pi.single j 1)) (h₂ : IsRoot τ (α + (2 * m) • Pi.single j 1)) :
    False := by
  have e₁ := mul_add_eq_zero_of_isRoot hτ hα j h₁
  have e₂ := mul_add_eq_zero_of_isRoot hτ hα j h₂
  rcases mul_eq_zero.1 e₁ with h | h
  · exact hm h
  · rcases mul_eq_zero.1 e₂ with h' | h'
    · exact hm (by omega)
    · exact hm (by omega)

theorem rootPairing_torusElt
    (i : Fin τ.rank) (t : Kˣ) {α β : Fin τ.rank → ℤ}
    (hα : IsRoot τ α) (hβ : IsRoot τ β) :
    rootPairing τ K ((torusElt τ K i t : Module.End K (RootModule τ K)) (rootVec τ K α))
        ((torusElt τ K i t : Module.End K (RootModule τ K)) (rootVec τ K (-β))) =
      rootPairing τ K (rootVec τ K α) (rootVec τ K (-β)) := by
  rw [torusElt_rootVec i t hα, torusElt_rootVec i t (IsRoot.neg hβ)]
  simp only [map_smul, LinearMap.smul_apply, smul_eq_mul, rootPairing_rootVec]
  split_ifs with h
  · have hαβ : α = β := add_neg_eq_zero.1 h.2
    have e : (∑ j, τ.cartan i j * (-α) j) = -∑ j, τ.cartan i j * α j := by
      simp only [Pi.neg_apply, mul_neg, Finset.sum_neg_distrib]
    rw [← hαβ, e]
    simp only [zpow_neg, Units.val_inv_eq_inv_val, mul_one]
    exact inv_mul_cancel₀ (Units.ne_zero _)
  · simp

theorem rootPairing_rootOp
    (hτ : τ = .D4 ∨ τ = .E6 ∨ τ = .E7 ∨ τ = .E8) (h2 : (2 : K) = 0)
    {J : Set (Fin τ.rank)} {n : ℕ} {j : Fin τ.rank} (hj : j ∈ J) {m : ℤ} (hm : m = 1 ∨ m = -1)
    (f : Module.End K (RootModule τ K)) (c : K)
    (hf : ∀ γ, IsRoot τ γ → γ ≠ Pi.single j 1 → γ ≠ -Pi.single j 1 →
      f (rootVec τ K γ) = rootVec τ K γ + c • rootVec τ K (γ + m • Pi.single j 1))
    {α β : Fin τ.rank → ℤ} (hα : α ∈ layerRoots τ J (n + 1)) (hβ : β ∈ layerRoots τ J (n + 1)) :
    rootPairing τ K (f (rootVec τ K α)) (f (rootVec τ K (-β))) =
      rootPairing τ K (rootVec τ K α) (rootVec τ K (-β)) := by
  obtain ⟨h₁, h₂, -, -, -, -⟩ := ne_single_of_mem_layerRoots hj hα
  obtain ⟨h₃, h₄, -, -, -, -⟩ := ne_single_of_mem_layerRoots hj hβ
  have h₃' : -β ≠ Pi.single j 1 := fun h => h₄ (by rw [← h, neg_neg])
  have h₄' : -β ≠ -Pi.single j 1 := fun h => h₃ (neg_inj.1 h)
  have hm0 : m ≠ 0 := by omega
  rw [hf α hα.1 h₁ h₂, hf (-β) (IsRoot.neg hβ.1) h₃' h₄']
  simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul,
    rootPairing_rootVec]
  set e : Fin τ.rank → ℤ := m • Pi.single j 1 with he
  have hD : ¬(IsRoot τ (α + e) ∧ α + e + (-β + e) = 0) := by
    rintro ⟨hr, hsum⟩
    have hβ' : β = α + (2 * m) • Pi.single j 1 := by
      rw [mul_smul, two_smul, ← he]
      linear_combination (exp := 1) -hsum
    exact not_isRoot_two_smul hτ hα.1 j hm0 hr (hβ' ▸ hβ.1)
  have hBC : (IsRoot τ α ∧ α + (-β + e) = 0) ↔ (IsRoot τ (α + e) ∧ α + e + -β = 0) := by
    constructor
    · rintro ⟨-, h⟩
      have hb : α + e = β := by linear_combination (exp := 1) h
      exact ⟨hb ▸ hβ.1, by rw [hb, add_neg_cancel]⟩
    · rintro ⟨-, h⟩
      exact ⟨hα.1, by linear_combination (exp := 1) h⟩
  rw [ite_eq_right hD]
  by_cases hB : IsRoot τ α ∧ α + (-β + e) = 0
  · rw [ite_eq_left hB, ite_eq_left (hBC.1 hB)]
    linear_combination c * h2
  · rw [ite_eq_right hB, ite_eq_right (mt hBC.2 hB)]
    ring

theorem rootPairing_map_of_basis
    {J : Set (Fin τ.rank)} {n : ℕ}
    (f : Module.End K (RootModule τ K))
    (hf : ∀ α ∈ layerRoots τ J (n + 1), ∀ β ∈ layerRoots τ J (n + 1),
      rootPairing τ K (f (rootVec τ K α)) (f (rootVec τ K (-β))) =
        rootPairing τ K (rootVec τ K α) (rootVec τ K (-β)))
    {x y : RootModule τ K} (hx : x ∈ parabolicGraded τ K J (n + 1))
    (hy : y ∈ parabolicGraded τ K J (-(n + 1))) :
    rootPairing τ K (f x) (f y) = rootPairing τ K x y := by
  unfold parabolicGraded at hx hy
  induction hx using Submodule.span_induction with
  | mem x hx' =>
    rcases hx' with ⟨α, hα, hd, rfl⟩ | ⟨hd, -, -⟩
    · have hαL : α ∈ layerRoots τ J (n + 1) :=
        ⟨hα, height_pos_of_degree (J := J) hα (by omega), hd⟩
      induction hy using Submodule.span_induction with
      | mem y hy' =>
        rcases hy' with ⟨γ, hγ, hdγ, rfl⟩ | ⟨hdγ, -, -⟩
        · have hd' : parabolicDegree τ J (-γ) = n + 1 := by rw [parabolicDegree_neg, hdγ]; ring
          have hβ : -γ ∈ layerRoots τ J (n + 1) :=
            ⟨IsRoot.neg hγ, height_pos_of_degree (J := J) (IsRoot.neg hγ) (by omega), hd'⟩
          have h := hf α hαL (-γ) hβ
          rwa [neg_neg] at h
        · omega
      | zero => simp only [map_zero]
      | add y y' _ _ h h' => simp only [map_add, h, h']
      | smul c y _ h => simp only [map_smul, h]
    · omega
  | zero => simp only [map_zero, LinearMap.zero_apply]
  | add x x' _ _ h h' => simp only [map_add, LinearMap.add_apply, h, h']
  | smul c x _ h => simp only [map_smul, LinearMap.smul_apply, h]

theorem rootPairing_parabolicLevi
    (hτ : τ = .D4 ∨ τ = .E6 ∨ τ = .E7 ∨ τ = .E8)
    (h2 : (2 : K) = 0) (J : Set (Fin τ.rank)) (n : ℕ) {g : ModGL τ K}
    (hg : g ∈ parabolicLevi τ K J) {x y : RootModule τ K}
    (hx : x ∈ parabolicGraded τ K J (n + 1)) (hy : y ∈ parabolicGraded τ K J (-(n + 1))) :
    rootPairing τ K ((g : Module.End K (RootModule τ K)) x)
        ((g : Module.End K (RootModule τ K)) y) = rootPairing τ K x y := by
  have hM : parabolicLevi τ K J = Subgroup.closure
      (Set.range (fun p : Fin τ.rank × Kˣ => torusElt τ K p.1 p.2) ∪
        {g | ∃ j ∈ J, ∃ c : K, g = xUnit τ K j c ∨ g = yUnit τ K j c}) := by
    rw [Subgroup.closure_union]
    rfl
  have hgen : ∀ g ∈ Set.range (fun p : Fin τ.rank × Kˣ => torusElt τ K p.1 p.2) ∪
      {g | ∃ j ∈ J, ∃ c : K, g = xUnit τ K j c ∨ g = yUnit τ K j c},
      ∀ x ∈ parabolicGraded τ K J (n + 1), ∀ y ∈ parabolicGraded τ K J (-(n + 1)),
        rootPairing τ K ((g : Module.End K (RootModule τ K)) x)
          ((g : Module.End K (RootModule τ K)) y) = rootPairing τ K x y := by
    rintro g (⟨⟨i, t⟩, rfl⟩ | ⟨j, hj, c, rfl | rfl⟩) x hx y hy
    · exact rootPairing_map_of_basis _ (fun α hα β hβ => rootPairing_torusElt i t hα.1 hβ.1) hx hy
    · refine rootPairing_map_of_basis _ (fun α hα β hβ => ?_) hx hy
      refine rootPairing_rootOp hτ h2 hj (Or.inl rfl) _ c (fun γ hγ h₁ h₂ => ?_) hα hβ
      rw [coe_xUnit, xOp_rootVec hτ j c hγ h₁ h₂, one_smul]
    · refine rootPairing_map_of_basis _ (fun α hα β hβ => ?_) hx hy
      refine rootPairing_rootOp hτ h2 hj (Or.inr rfl) _ c (fun γ hγ h₁ h₂ => ?_) hα hβ
      rw [coe_yUnit, yOp_rootVec hτ j c hγ h₁ h₂, neg_smul, one_smul, sub_eq_add_neg]
  have hinv : ∀ g ∈ Set.range (fun p : Fin τ.rank × Kˣ => torusElt τ K p.1 p.2) ∪
      {g | ∃ j ∈ J, ∃ c : K, g = xUnit τ K j c ∨ g = yUnit τ K j c},
      g⁻¹ ∈ Set.range (fun p : Fin τ.rank × Kˣ => torusElt τ K p.1 p.2) ∪
        {g | ∃ j ∈ J, ∃ c : K, g = xUnit τ K j c ∨ g = yUnit τ K j c} := by
    rintro g (⟨⟨i, t⟩, rfl⟩ | ⟨j, hj, c', rfl | rfl⟩)
    · refine Or.inl ⟨⟨i, t⁻¹⟩, ?_⟩
      simp only
      rw [eq_inv_iff_mul_eq_one, ← torusElt_mul, inv_mul_cancel, torusElt_one]
    · exact Or.inr ⟨j, hj, -c', Or.inl (xUnit_neg j c').symm⟩
    · exact Or.inr ⟨j, hj, -c', Or.inr (yUnit_neg j c').symm⟩
  rw [hM] at hg
  induction hg using Subgroup.closure_induction'' generalizing x y with
  | mem g hgs => exact hgen g hgs x hx y hy
  | inv_mem g hgs => exact hgen g⁻¹ (hinv g hgs) x hx y hy
  | one => simp only [Units.val_one, Module.End.one_apply]
  | mul g h hg₁ hh₁ ihg ihh =>
    have hhM : h ∈ parabolicLevi τ K J := by rw [hM]; exact hh₁
    rw [Units.val_mul, Module.End.mul_apply, Module.End.mul_apply,
      ihg (parabolicLevi_preserves hhM _ hx) (parabolicLevi_preserves hhM _ hy), ihh hx hy]

theorem natCast_eq_one_of_odd (h2 : (2 : K) = 0) {m : ℕ} (hm : Odd m) : (m : K) = 1 := by
  obtain ⟨k, rfl⟩ := hm
  push_cast
  rw [h2, zero_mul, zero_add]

theorem exists_fixed_neg_of_fixed
    [Finite K] (hτ : τ = .D4 ∨ τ = .E6 ∨ τ = .E7 ∨ τ = .E8)
    (h2 : (2 : K) = 0) (J : Set (Fin τ.rank)) (n : ℕ) {S : Subgroup (ModGL τ K)}
    (hS : S ≤ parabolicLevi τ K J) (hodd : Odd (Nat.card S)) {x : RootModule τ K}
    (hx : x ∈ parabolicGraded τ K J (n + 1)) (hx0 : x ≠ 0)
    (hfix : ∀ s ∈ S, (s : Module.End K (RootModule τ K)) x = x) :
    ∃ y ∈ parabolicGraded τ K J (-(n + 1)), y ≠ 0 ∧
      ∀ s ∈ S, (s : Module.End K (RootModule τ K)) y = y := by
  classical
  have := finite_modGL (τ := τ) (K := K)
  let _ : Fintype S := Fintype.ofFinite S
  obtain ⟨b, hb⟩ : ∃ b, x b ≠ 0 := by
    by_contra h
    push Not at h
    exact hx0 (Finsupp.ext h)
  have hbL : b ∈ gradedLabels τ J (n + 1) := by
    have hx' := hx
    rw [parabolicGraded_eq_supported] at hx'
    exact (Finsupp.mem_supported K x).1 hx' (Finsupp.mem_support_iff.2 hb)
  obtain ⟨α, hα, rfl⟩ := mem_layerRoots_of_mem_gradedLabels hbL
  have hy₀ : rootVec τ K (-α) ∈ parabolicGraded τ K J (-(n + 1)) :=
    rootVec_mem_parabolicGraded (IsRoot.neg hα.1) (by rw [parabolicDegree_neg, hα.2.2])
  set y : RootModule τ K := ∑ s : S, ((s : ModGL τ K) : Module.End K (RootModule τ K))
    (rootVec τ K (-α)) with hy
  refine ⟨y, Submodule.sum_mem _ fun s _ => parabolicLevi_preserves (hS s.2) _ hy₀, ?_, ?_⟩
  · intro h0
    have hpair : rootPairing τ K x y = x (Sum.inr ⟨α, hα.1⟩) := by
      rw [hy, map_sum]
      have hterm : ∀ s : S, rootPairing τ K x (((s : ModGL τ K) : Module.End K (RootModule τ K))
          (rootVec τ K (-α))) = x (Sum.inr ⟨α, hα.1⟩) := fun s => by
        conv_lhs => rw [← hfix s s.2]
        rw [rootPairing_parabolicLevi hτ h2 J n (hS s.2) hx hy₀, rootPairing_rootVec_neg hα.1]
      rw [Finset.sum_congr rfl fun s _ => hterm s, Finset.sum_const, Finset.card_univ,
        nsmul_eq_mul, Fintype.card_eq_nat_card, natCast_eq_one_of_odd h2 hodd, one_mul]
    rw [h0, map_zero] at hpair
    exact hb hpair.symm
  · intro s hs
    rw [hy, map_sum]
    refine Fintype.sum_equiv (Equiv.mulLeft (⟨s, hs⟩ : S)) _ _ fun t => ?_
    simp only [Equiv.coe_mulLeft, Subgroup.coe_mul, Units.val_mul, Module.End.mul_apply]

end CFSG.LieType.Chevalley.EvenOddRadical
