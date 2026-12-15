/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentInitial/UnitaryHigherIntrinsicPoints.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.ClassicalGroups.UnitaryFlag.GramForm
public import CFSG.ClassicalGroups.UnitaryFlag.GroupData
public import CFSG.ClassicalGroups.UnitaryFlag.HyperbolicData
public import CFSG.ClassicalGroups.UnitaryFlag.ModelTransport
public import CFSG.ClassicalGroups.UnitaryFlag.OrderSylow
public import CFSG.Fischer.F4
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.LocalAnalysis.ComponentInitial.LinearHigherIncidenceGraph
public import CFSG.LocalAnalysis.ComponentInitial.LinearHigherParabolicData
public import CFSG.LocalAnalysis.ComponentInitial.LinearUnitaryField
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherFlagExtension
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherFlagSplitting
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherIndexComparison
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherInvariant
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherMaximalParabolics
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherParabolicData
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherPolarRecovery
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherStabilizerIndex
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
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
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Combinatorics.SimpleGraph.Bipartite
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Bilinear
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.Properties
public import Mathlib.LinearAlgebra.BilinearMap
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.IsDiag
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.BilinearForm.Isometry
public import TauCeti.LinearAlgebra.BilinearForm.SymplecticBasis
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Diagonal.Bruhat
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical

public section

namespace CFSG.LocalAnalysis.ComponentInitial.UnitaryHigher

open CFSG.ClassicalGroups.UnitaryFlag CFSG.LinearGroups CFSG.LocalAnalysis.ComponentInitial
open scoped Pointwise

variable {p f : ℕ} {K : Type} [Field K] {r ε : ℕ}

variable (h : UnitaryFieldData p f K)

theorem map_mem_maxParabolics (α : hypPSU h r ε ≃* hypPSU h r ε)
    {M : Subgroup (hypPSU h r ε)} (hM : M ∈ maxParabolics h r ε) :
    M.map (α : hypPSU h r ε →* hypPSU h r ε) ∈ maxParabolics h r ε := by
  obtain ⟨hM, hmax⟩ := hM
  refine ⟨LinearFlag.map_mem_maximalParabolics α hM, fun M' hM' => ?_⟩
  have h1 := hmax _ (LinearFlag.map_mem_maximalParabolics α.symm hM')
  rw [Subgroup.index_map_equiv] at h1 ⊢
  exact h1

theorem map_mem_intrinsicParabolics (α : hypPSU h r ε ≃* hypPSU h r ε)
    {M : Subgroup (hypPSU h r ε)} (hM : M ∈ intrinsicParabolics h r ε) :
    M.map (α : hypPSU h r ε →* hypPSU h r ε) ∈ intrinsicParabolics h r ε := by
  by_cases hn : 2 * r + ε = 4
  · rw [intrinsicParabolics_of_eq_four hn] at hM ⊢
    exact map_mem_maxParabolics h α hM
  · rw [intrinsicParabolics_of_ne_four hn] at hM ⊢
    exact LinearFlag.map_mem_extremalParabolics α hM

theorem ne_bot_and_isotropic_of_mem_hypIsotropicLines {L : Submodule K (HypIndex r ε → K)}
    (hL : L ∈ hypIsotropicLines h r ε) :
    L ≠ ⊥ ∧ ∀ x ∈ L, ∀ y ∈ L, hypForm h r ε x y = 0 := by
  refine ⟨fun h0 => ?_, isTotIso_of_mem_isoLines (B := hypForm h r ε) hL⟩
  have h1 := hL.1
  rw [h0, finrank_bot] at h1
  exact zero_ne_one h1

theorem index_projIsoStabilizer_eq {W : Submodule K (HypIndex r ε → K)}
    (hW : ∀ x ∈ W, ∀ y ∈ W, hypForm h r ε x y = 0) :
    ((projIsoStabilizer h r ε W).index : ℚ) =
      isoIndexCount (p ^ f) (2 * r + ε) (Module.finrank K W) := by
  obtain ⟨h1, h2, -⟩ := isotropic_stabilizer_index h W hW
  rw [h1, h2]

theorem intrinsicParabolics_eq (hr : 1 ≤ r) (hε : ε ≤ 1) :
    intrinsicParabolics h r ε = Set.range fun L : hypIsotropicLines h r ε =>
      projIsoStabilizer h r ε (L : Submodule K (HypIndex r ε → K)) := by
  obtain ⟨hmax, -, -⟩ := unitary_maximal_parabolics h hr hε
  have hq : 2 ≤ p ^ f :=
    h.prime.two_le.trans (Nat.le_self_pow (by have := h.one_le; omega) p)
  obtain ⟨-, hcmp5, hcmp4, hcmp23⟩ := isotropic_index_comparison (n := 2 * r + ε) hq
  have hdimr : ∀ {W : Submodule K (HypIndex r ε → K)}, W ≠ ⊥ →
      (∀ x ∈ W, ∀ y ∈ W, hypForm h r ε x y = 0) →
      1 ≤ Module.finrank K W ∧ Module.finrank K W ≤ (2 * r + ε) / 2 := fun hW0 hW => by
    obtain ⟨h1, h2, -⟩ := exists_smul_hypFlag_eq h hε hW0 hW
    exact ⟨h1, by omega⟩
  have hF1 : hypFlag h r ε 1 ∈ hypIsotropicLines h r ε := by
    rw [hypFlag_eq_posFlag h hε (by omega)]
    refine ⟨finrank_posFlag hr, fun a ha => posFlag_isotropic h hr a ha a ha⟩
  have hF1' := ne_bot_and_isotropic_of_mem_hypIsotropicLines h hF1
  have hF1dim : Module.finrank K (hypFlag h r ε 1) = 1 := hF1.1
  have hmemM : ∀ {W : Submodule K (HypIndex r ε → K)}, W ≠ ⊥ →
      (∀ x ∈ W, ∀ y ∈ W, hypForm h r ε x y = 0) →
      projIsoStabilizer h r ε W ∈ maximalParabolics h r ε := fun hW0 hW => by
    rw [hmax]
    exact ⟨_, ⟨hW0, hW⟩, rfl⟩
  have hline : ∀ {W : Submodule K (HypIndex r ε → K)},
      (∀ x ∈ W, ∀ y ∈ W, hypForm h r ε x y = 0) → Module.finrank K W = 1 →
      W ∈ hypIsotropicLines h r ε := fun hW hd => ⟨hd, fun a ha => hW a ha a ha⟩
  ext M
  constructor
  · intro hM
    have hM𝓜 : M ∈ maximalParabolics h r ε := by
      by_cases hn : 2 * r + ε = 4
      · rw [intrinsicParabolics_of_eq_four hn] at hM
        exact hM.1
      · rw [intrinsicParabolics_of_ne_four hn] at hM
        exact hM.1
    rw [hmax] at hM𝓜
    obtain ⟨W, ⟨hW0, hW⟩, rfl⟩ := hM𝓜
    obtain ⟨hd1, hdr⟩ := hdimr hW0 hW
    suffices hd : Module.finrank K W = 1 from ⟨⟨W, hline hW hd⟩, rfl⟩
    by_contra hd
    have hd2 : 2 ≤ Module.finrank K W := by omega
    have hiW := index_projIsoStabilizer_eq h hW
    have hiF := index_projIsoStabilizer_eq h hF1'.2
    rw [hF1dim] at hiF
    by_cases hn : 2 * r + ε = 4
    · rw [intrinsicParabolics_of_eq_four hn] at hM
      have hle := hM.2 _ (hmemM hF1'.1 hF1'.2)
      have hle' : ((projIsoStabilizer h r ε (hypFlag h r ε 1)).index : ℚ) ≤
          ((projIsoStabilizer h r ε W).index : ℚ) := by exact_mod_cast hle
      rw [hiW, hiF] at hle'
      have hk : Module.finrank K W = 2 := by omega
      rw [hk] at hle'
      obtain ⟨-, -, hlt⟩ := hcmp4 hn
      rw [hn] at hle'
      exact absurd hle' (not_le.mpr hlt)
    · rw [intrinsicParabolics_of_ne_four hn] at hM
      have hle := hM.2 _ (hmemM hF1'.1 hF1'.2)
      have hle' : ((projIsoStabilizer h r ε W).index : ℚ) ≤
          ((projIsoStabilizer h r ε (hypFlag h r ε 1)).index : ℚ) := by exact_mod_cast hle
      rw [hiW, hiF] at hle'
      by_cases hn5 : 5 ≤ 2 * r + ε
      · exact absurd hle' (not_le.mpr (hcmp5 hn5 _ hd2 hdr))
      · have := hcmp23 (by omega) _ hd1 hdr
        omega
  · rintro ⟨L, rfl⟩
    obtain ⟨hL0, hL⟩ := ne_bot_and_isotropic_of_mem_hypIsotropicLines h L.2
    have hLdim : Module.finrank K (L : Submodule K (HypIndex r ε → K)) = 1 := L.2.1
    have hiL := index_projIsoStabilizer_eq h hL
    rw [hLdim] at hiL
    by_cases hn : 2 * r + ε = 4
    · rw [intrinsicParabolics_of_eq_four hn]
      refine ⟨hmemM hL0 hL, fun M' hM' => ?_⟩
      rw [hmax] at hM'
      obtain ⟨W, ⟨hW0, hW⟩, rfl⟩ := hM'
      obtain ⟨hd1, hdr⟩ := hdimr hW0 hW
      have hiW := index_projIsoStabilizer_eq h hW
      suffices hq' : ((projIsoStabilizer h r ε W).index : ℚ) ≤
          ((projIsoStabilizer h r ε (L : Submodule K (HypIndex r ε → K))).index : ℚ) by
        exact_mod_cast hq'
      rw [hiW, hiL]
      rcases Nat.lt_or_ge (Module.finrank K W) 2 with hk | hk
      · rw [show Module.finrank K W = 1 by omega]
      · obtain ⟨-, -, hlt⟩ := hcmp4 hn
        rw [show Module.finrank K W = 2 by omega, hn]
        exact hlt.le
    · rw [intrinsicParabolics_of_ne_four hn]
      refine ⟨hmemM hL0 hL, fun M' hM' => ?_⟩
      have hM'' : M' ∈ maximalParabolics h r ε := hM'
      rw [hmax] at hM''
      obtain ⟨W, ⟨hW0, hW⟩, rfl⟩ := hM''
      obtain ⟨hd1, hdr⟩ := hdimr hW0 hW
      have hiW := index_projIsoStabilizer_eq h hW
      suffices hq' : ((projIsoStabilizer h r ε (L : Submodule K (HypIndex r ε → K))).index : ℚ) ≤
          ((projIsoStabilizer h r ε W).index : ℚ) by
        exact_mod_cast hq'
      rw [hiW, hiL]
      rcases Nat.lt_or_ge (Module.finrank K W) 2 with hk | hk
      · rw [show Module.finrank K W = 1 by omega]
      · by_cases hn5 : 5 ≤ 2 * r + ε
        · exact (hcmp5 hn5 _ hk hdr).le
        · have := hcmp23 (by omega) _ hd1 hdr
          omega

theorem unitary_intrinsic_point_stabilizers (hr : 1 ≤ r) (hε : ε ≤ 1) :
    intrinsicParabolics h r ε = Set.range (fun L : hypIsotropicLines h r ε =>
      projIsoStabilizer h r ε (L : Submodule K (HypIndex r ε → K))) ∧
    (intrinsicParabolics h r ε).Nonempty ∧
    (∀ α : hypPSU h r ε ≃* hypPSU h r ε, ∀ M : Subgroup (hypPSU h r ε),
      M ∈ intrinsicParabolics h r ε ↔
        M.map (α : hypPSU h r ε →* hypPSU h r ε) ∈ intrinsicParabolics h r ε) ∧
    ∀ α : hypPSU h r ε ≃* hypPSU h r ε, ∃ φ : Equiv.Perm (hypIsotropicLines h r ε),
      ∀ L L' : hypIsotropicLines h r ε,
        (projIsoStabilizer h r ε (L : Submodule K (HypIndex r ε → K))).map
            (α : hypPSU h r ε →* hypPSU h r ε) =
          projIsoStabilizer h r ε (L' : Submodule K (HypIndex r ε → K)) ↔ L' = φ L := by
  classical
  have hE := intrinsicParabolics_eq h hr hε
  obtain ⟨-, -, hinj⟩ := unitary_maximal_parabolics h hr hε
  have hinj' : Function.Injective fun L : hypIsotropicLines h r ε =>
      projIsoStabilizer h r ε (L : Submodule K (HypIndex r ε → K)) := by
    intro L L' hLL'
    have h1 := ne_bot_and_isotropic_of_mem_hypIsotropicLines h L.2
    have h2 := ne_bot_and_isotropic_of_mem_hypIsotropicLines h L'.2
    exact Subtype.ext (hinj h1 h2 hLL')
  have hperm : ∀ α : hypPSU h r ε ≃* hypPSU h r ε, ∀ M : Subgroup (hypPSU h r ε),
      M ∈ intrinsicParabolics h r ε ↔
        M.map (α : hypPSU h r ε →* hypPSU h r ε) ∈ intrinsicParabolics h r ε := by
    intro α M
    refine ⟨map_mem_intrinsicParabolics h α, fun hM => ?_⟩
    have := map_mem_intrinsicParabolics h α.symm hM
    rwa [show (M.map (α : hypPSU h r ε →* hypPSU h r ε)).map
      (α.symm : hypPSU h r ε →* hypPSU h r ε) = M from
      (MulEquiv.mapSubgroup α).symm_apply_apply M] at this
  have hF1 : hypFlag h r ε 1 ∈ hypIsotropicLines h r ε := by
    rw [hypFlag_eq_posFlag h hε (by omega)]
    exact ⟨finrank_posFlag hr, fun a ha => posFlag_isotropic h hr a ha a ha⟩
  have hmemE : ∀ L : hypIsotropicLines h r ε,
      projIsoStabilizer h r ε (L : Submodule K (HypIndex r ε → K)) ∈
        intrinsicParabolics h r ε := fun L => by
    rw [hE]
    exact ⟨L, rfl⟩
  refine ⟨hE, ⟨_, hmemE ⟨_, hF1⟩⟩, hperm, fun α => ?_⟩
  have himg : ∀ L : hypIsotropicLines h r ε, ∃ L' : hypIsotropicLines h r ε,
      (projIsoStabilizer h r ε (L : Submodule K (HypIndex r ε → K))).map
          (α : hypPSU h r ε →* hypPSU h r ε) =
        projIsoStabilizer h r ε (L' : Submodule K (HypIndex r ε → K)) := by
    intro L
    have hmem := (hperm α _).mp (hmemE L)
    rw [hE] at hmem
    obtain ⟨L', hL'⟩ := hmem
    exact ⟨L', hL'.symm⟩
  choose φf hφf using himg
  have := h.finite
  have : Finite (HypIndex r ε → K) := inferInstance
  have hφinj : Function.Injective φf := by
    intro L₁ L₂ h12
    apply hinj'
    have h1 := hφf L₁
    have h2 := hφf L₂
    rw [h12] at h1
    exact (MulEquiv.mapSubgroup α).injective (h1.trans h2.symm)
  set φ : Equiv.Perm (hypIsotropicLines h r ε) :=
    Equiv.ofBijective φf (Finite.injective_iff_bijective.mp hφinj)
  refine ⟨φ, fun L L' => ⟨fun hLL' => hinj' (hLL'.symm.trans (hφf L)), fun hLL' => ?_⟩⟩
  rw [hLL']
  exact hφf L

end CFSG.LocalAnalysis.ComponentInitial.UnitaryHigher
