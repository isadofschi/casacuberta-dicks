/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/E6GraphLeviUnitary.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.ClassicalGroups.Unitary.Form
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Foundations.QuasisimpleMulEquiv
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.UnitaryForm
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.E6GraphLeviRealization
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOneString
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.Twist
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LieType.Universal.Unitary.Basic
public import CFSG.LieType.Universal.Unitary.Clause0
public import CFSG.LieType.Universal.Unitary.Comparison
public import CFSG.LieType.Universal.Unitary.Model
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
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
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley.E6GraphLevi

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley.E6GraphHighestRoot
open Matrix

variable {K : Type} [Field K]

theorem antiId_transpose : (antiId K)ᵀ = antiId K := by
  ext i j
  simp only [Matrix.transpose_apply, antiId, Matrix.of_apply]
  by_cases h : j = Fin.rev i
  · rw [ite_eq_left h, ite_eq_left (by rw [h, Fin.rev_rev])]
  · rw [ite_eq_right h, ite_eq_right (fun h' => h (by rw [h', Fin.rev_rev]))]

theorem antiId_map {K' : Type} [Field K'] (σ : K →+* K') : (antiId K).map σ = antiId K' := by
  ext i j
  simp only [Matrix.map_apply, antiId, Matrix.of_apply]
  split_ifs <;> simp

theorem map_graphSL {K' : Type} [Field K'] (σ : K →+* K') (B : SpecialLinearGroup (Fin 6) K) :
    Matrix.SpecialLinearGroup.map σ (graphSL K B) =
      graphSL K' (Matrix.SpecialLinearGroup.map σ B) := by
  apply Subtype.ext
  rw [Matrix.SpecialLinearGroup.map_apply_coe, coe_graphSL, coe_graphSL, ← map_inv,
    Matrix.SpecialLinearGroup.map_apply_coe, RingHom.mapMatrix_apply, RingHom.mapMatrix_apply,
    Matrix.map_mul, Matrix.map_mul, antiId_map, Matrix.transpose_map]

theorem graphSL_graphSL (B : SpecialLinearGroup (Fin 6) K) : graphSL K (graphSL K B) = B := by
  apply Subtype.ext
  rw [coe_graphSL, ← map_inv, coe_graphSL, inv_inv, Matrix.transpose_mul, Matrix.transpose_mul,
    Matrix.transpose_transpose, antiId_transpose]
  simp only [Matrix.mul_assoc]
  rw [antiId_mul_self, Matrix.mul_one, ← Matrix.mul_assoc, antiId_mul_self, Matrix.one_mul]

variable (σ : K →+* K)

@[expose] def unitaryTwist : SpecialLinearGroup (Fin 6) K →* SpecialLinearGroup (Fin 6) K :=
  (graphSL K).comp (Matrix.SpecialLinearGroup.map σ)

@[expose] def unitarySL : Subgroup (SpecialLinearGroup (Fin 6) K) :=
  MonoidHom.eqLocus (unitaryTwist σ) (MonoidHom.id _)

variable {σ}

theorem mem_unitarySL_iff_unitaryTwist {B : SpecialLinearGroup (Fin 6) K} :
    B ∈ unitarySL σ ↔ unitaryTwist σ B = B :=
  Iff.rfl

theorem mem_unitarySL_iff {B : SpecialLinearGroup (Fin 6) K} :
    B ∈ unitarySL σ ↔
      ((B : Matrix (Fin 6) (Fin 6) K).map σ)ᵀ * antiId K * (B : Matrix (Fin 6) (Fin 6) K) =
        antiId K := by
  rw [mem_unitarySL_iff_unitaryTwist]
  set N := ((Matrix.SpecialLinearGroup.map σ B : SpecialLinearGroup (Fin 6) K) :
    Matrix (Fin 6) (Fin 6) K) with hN
  set N' := (((Matrix.SpecialLinearGroup.map σ B)⁻¹ : SpecialLinearGroup (Fin 6) K) :
    Matrix (Fin 6) (Fin 6) K) with hN'
  have hNN : N * N' = 1 := by
    rw [hN, hN', ← Matrix.SpecialLinearGroup.coe_mul, mul_inv_cancel,
      Matrix.SpecialLinearGroup.coe_one]
  have hN'N : N' * N = 1 := by
    rw [hN, hN', ← Matrix.SpecialLinearGroup.coe_mul, inv_mul_cancel,
      Matrix.SpecialLinearGroup.coe_one]
  have hNmap : N = (B : Matrix (Fin 6) (Fin 6) K).map σ := by
    rw [hN, Matrix.SpecialLinearGroup.map_apply_coe, RingHom.mapMatrix_apply]
  have hψ : ((unitaryTwist σ B : SpecialLinearGroup (Fin 6) K) : Matrix (Fin 6) (Fin 6) K) =
      antiId K * N'ᵀ * antiId K := coe_graphSL _
  rw [← hNmap]
  constructor
  · intro h
    have h' := congrArg (fun B : SpecialLinearGroup (Fin 6) K => (B : Matrix (Fin 6) (Fin 6) K)) h
    rw [← h', hψ]
    calc Nᵀ * antiId K * (antiId K * N'ᵀ * antiId K) =
          Nᵀ * (antiId K * antiId K) * N'ᵀ * antiId K := by simp only [Matrix.mul_assoc]
      _ = (N' * N)ᵀ * antiId K := by
          rw [antiId_mul_self, Matrix.mul_one, Matrix.transpose_mul]
      _ = antiId K := by rw [hN'N, Matrix.transpose_one, Matrix.one_mul]
  · intro h
    apply Subtype.ext
    rw [hψ]
    calc antiId K * N'ᵀ * antiId K = antiId K * N'ᵀ * (Nᵀ * antiId K *
          (B : Matrix (Fin 6) (Fin 6) K)) := by rw [h]
      _ = antiId K * (N * N')ᵀ * antiId K * (B : Matrix (Fin 6) (Fin 6) K) := by
          rw [Matrix.transpose_mul]
          simp only [Matrix.mul_assoc]
      _ = (B : Matrix (Fin 6) (Fin 6) K) := by
          rw [hNN, Matrix.transpose_one, Matrix.mul_one, antiId_mul_self, Matrix.one_mul]

theorem map_map_of_involutive (hσσ : ∀ c, σ (σ c) = c) (B : SpecialLinearGroup (Fin 6) K) :
    Matrix.SpecialLinearGroup.map σ (Matrix.SpecialLinearGroup.map σ B) = B := by
  apply Subtype.ext
  rw [Matrix.SpecialLinearGroup.map_apply_coe, Matrix.SpecialLinearGroup.map_apply_coe,
    RingHom.mapMatrix_apply, RingHom.mapMatrix_apply, Matrix.map_map]
  ext i j
  exact hσσ _

theorem unitaryTwist_unitaryTwist (hσσ : ∀ c, σ (σ c) = c) (B : SpecialLinearGroup (Fin 6) K) :
    unitaryTwist σ (unitaryTwist σ B) = B := by
  change graphSL K (Matrix.SpecialLinearGroup.map σ (graphSL K
    (Matrix.SpecialLinearGroup.map σ B))) = B
  rw [map_graphSL, graphSL_graphSL, map_map_of_involutive hσσ]

theorem graphSL_of_mem_unitarySL {B : SpecialLinearGroup (Fin 6) K} (hB : B ∈ unitarySL σ) :
    graphSL K B = Matrix.SpecialLinearGroup.map σ B := by
  have h : graphSL K (Matrix.SpecialLinearGroup.map σ B) = B := hB
  rw [← h, graphSL_graphSL, h]

theorem map_mem_unitarySL (hσσ : ∀ c, σ (σ c) = c) {B : SpecialLinearGroup (Fin 6) K}
    (hB : B ∈ unitarySL σ) : Matrix.SpecialLinearGroup.map σ B ∈ unitarySL σ := by
  change graphSL K (Matrix.SpecialLinearGroup.map σ (Matrix.SpecialLinearGroup.map σ B)) =
    Matrix.SpecialLinearGroup.map σ B
  rw [map_map_of_involutive hσσ, graphSL_of_mem_unitarySL hB]

variable (σ) in
theorem twistHom_realize
    (h2 : (2 : K) = 0) (B : SpecialLinearGroup (Fin 6) K) :
    twistHom TwistTag.E6 K σ (realize h2 B) = realize h2 (unitaryTwist σ B) := by
  rw [twistHom_apply]
  have e : Units.map (entrywiseHom σ) (realize h2 B) = baseChangeGL σ (realize h2 B) := rfl
  rw [e, baseChangeGL_realize, diagramMap_conj_realize]
  rfl

theorem diagramMap_conj_realize_of_mem_unitarySL
    (h2 : (2 : K) = 0)
    {B : SpecialLinearGroup (Fin 6) K} (hB : B ∈ unitarySL σ) :
    diagramMap TwistTag.E6 K * realize h2 B * (diagramMap TwistTag.E6 K)⁻¹ =
      realize h2 (Matrix.SpecialLinearGroup.map σ B) := by
  rw [diagramMap_conj_realize, graphSL_of_mem_unitarySL hB]

theorem pow_three_eq_one_of_mem_ker
    (h2 : (2 : K) = 0) {z : SpecialLinearGroup (Fin 6) K}
    (hz : z ∈ (realize h2).ker) : z ^ 3 = 1 := by
  obtain ⟨l, hl3, hl⟩ := (mem_ker_realize h2 z).1 hz
  apply Subtype.ext
  rw [Matrix.SpecialLinearGroup.coe_pow, hl, ← map_pow, hl3, map_one,
    Matrix.SpecialLinearGroup.coe_one]

theorem exists_mem_unitarySL_of_twistHom
    (h2 : (2 : K) = 0) (hσσ : ∀ c, σ (σ c) = c)
    (B : SpecialLinearGroup (Fin 6) K)
    (hB : twistHom TwistTag.E6 K σ (realize h2 B) = realize h2 B) :
    ∃ B' ∈ unitarySL σ, realize h2 B' = realize h2 B := by
  rw [twistHom_realize] at hB
  set z := unitaryTwist σ B * B⁻¹ with hz
  have hzk : z ∈ (realize h2).ker := by
    rw [MonoidHom.mem_ker, hz, map_mul, map_inv, hB, mul_inv_cancel]
  have hψB : unitaryTwist σ B = z * B := by rw [hz, inv_mul_cancel_right]
  have hψz : unitaryTwist σ z = z⁻¹ := by
    have h := unitaryTwist_unitaryTwist hσσ B
    rw [hψB, map_mul, hψB] at h
    refine eq_inv_of_mul_eq_one_left ?_
    calc unitaryTwist σ z * z = unitaryTwist σ z * (z * B) * B⁻¹ := by group
      _ = 1 := by rw [h, mul_inv_cancel]
  have hz3 := pow_three_eq_one_of_mem_ker h2 hzk
  have hzinv : z⁻¹ = z ^ 2 :=
    (eq_inv_of_mul_eq_one_left (by rw [← pow_succ, hz3])).symm
  refine ⟨z ^ 2 * B, ?_, ?_⟩
  · change unitaryTwist σ (z ^ 2 * B) = z ^ 2 * B
    rw [map_mul, map_pow, hψz, hψB, ← mul_assoc]
    congr 1
    calc z⁻¹ ^ 2 * z = z⁻¹ := by group
      _ = z ^ 2 := hzinv
  · rw [map_mul, map_pow, MonoidHom.mem_ker.1 hzk, one_pow, one_mul]

theorem conj_mem_center_iff {G : Type*} [Group G] (P g : G) :
    P * g * P⁻¹ ∈ Subgroup.center G ↔ g ∈ Subgroup.center G := by
  constructor
  · intro h
    have := (Subgroup.center G).normal_of_characteristic.conj_mem _ h P⁻¹
    rwa [show P⁻¹ * (P * g * P⁻¹) * P⁻¹⁻¹ = g by group] at this
  · intro h
    exact (Subgroup.center G).normal_of_characteristic.conj_mem _ h P

section Finite

open CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CFSG.Assembly.LowTwoRank

variable [Finite K] {f : ℕ} [Fact (Nat.Prime 2)] [CharP K 2]

theorem conjTr_unitaryInvolution (hσ : ∀ c, σ c = c ^ 2 ^ f) (M : Matrix (Fin 6) (Fin 6) K) :
    conjTr (unitaryInvolution K 2 f) M = (M.map σ)ᵀ := by
  rw [conjTr]
  congr 1
  ext i j
  rw [Matrix.map_apply, Matrix.map_apply, unitaryInvolution_apply, hσ]

theorem map_toGL_unitarySL (hσ : ∀ c, σ c = c ^ 2 ^ f) :
    (unitarySL σ).map Matrix.SpecialLinearGroup.toGL = SU (unitaryInvolution K 2 f) 6 := by
  ext g
  constructor
  · rintro ⟨B, hB, rfl⟩
    refine ⟨B.2, ?_⟩
    rw [Matrix.SpecialLinearGroup.coe_GL_coe_matrix, conjTr_unitaryInvolution hσ]
    exact mem_unitarySL_iff.1 hB
  · rintro ⟨hdet, hiso⟩
    rw [conjTr_unitaryInvolution hσ] at hiso
    exact ⟨⟨(g : Matrix (Fin 6) (Fin 6) K), hdet⟩, mem_unitarySL_iff.2 hiso, Units.ext rfl⟩

@[expose] def unitarySLEquiv (hσ : ∀ c, σ c = c ^ 2 ^ f) :
    unitarySL σ ≃* SU (unitaryInvolution K 2 f) 6 :=
  ((unitarySL σ).equivMapOfInjective _ Matrix.SpecialLinearGroup.toGL_injective).trans
    (MulEquiv.subgroupCongr (map_toGL_unitarySL hσ))

theorem coe_unitarySLEquiv (hσ : ∀ c, σ c = c ^ 2 ^ f) (B : unitarySL σ) :
    ((unitarySLEquiv hσ B : SU (unitaryInvolution K 2 f) 6) : GL (Fin 6) K) =
      Matrix.SpecialLinearGroup.toGL (B : SpecialLinearGroup (Fin 6) K) :=
  rfl

theorem isPerfect_unitarySL (hK : Nat.card K = (2 ^ f) ^ 2) (hσ : ∀ c, σ c = c ^ 2 ^ f) :
    Group.IsPerfect (unitarySL σ) := by
  have : Group.IsPerfect (SU (unitaryInvolution K 2 f) 6) :=
    (isQuasisimple_SU hK (n := 6) (by norm_num) (by simp)).1
  exact Group.IsPerfect.ofSurjective (f := (unitarySLEquiv hσ).symm.toMonoidHom)
    (unitarySLEquiv hσ).symm.surjective

theorem mem_center_unitarySL_iff (hK : Nat.card K = (2 ^ f) ^ 2) (hσ : ∀ c, σ c = c ^ 2 ^ f)
    (B : unitarySL σ) : B ∈ Subgroup.center (unitarySL σ) ↔
      ∃ l : K, ((B : SpecialLinearGroup (Fin 6) K) : Matrix (Fin 6) (Fin 6) K) =
        Matrix.scalar (Fin 6) l := by
  set P := (exists_wittMatrix hK 6).choose with hP
  set e := (unitarySLEquiv hσ).trans ((conjEquiv P (exists_wittMatrix hK 6).choose_spec).trans
    (MulEquiv.subgroupCongr (SUid_eq_statedSU hK 6))) with he
  have hZ := (isQuasisimple_statedSU_of_card hK (n := 6) (by norm_num) (by simp)).2
  have hcen : B ∈ Subgroup.center (unitarySL σ) ↔
      e B ∈ Subgroup.center (StatedSU 6 (2 ^ f) K) := by
    rw [← map_center_mulEquiv e]
    constructor
    · intro hB
      exact ⟨B, hB, rfl⟩
    · rintro ⟨B', hB', hBB'⟩
      rwa [← e.injective hBB']
  have hcoe : ((e B : StatedSU 6 (2 ^ f) K) : GL (Fin 6) K) =
      P * Matrix.SpecialLinearGroup.toGL (B : SpecialLinearGroup (Fin 6) K) * P⁻¹ := rfl
  rw [hcen, hZ, Subgroup.mem_subgroupOf, StatedScalars,
    ← Matrix.GeneralLinearGroup.center_eq_range_scalar, hcoe, conj_mem_center_iff,
    Matrix.GeneralLinearGroup.center_eq_range_scalar]
  constructor
  · rintro ⟨u, hu⟩
    refine ⟨(u : K), ?_⟩
    have := congrArg (fun g : GL (Fin 6) K => (g : Matrix (Fin 6) (Fin 6) K)) hu
    simp only [Matrix.GeneralLinearGroup.coe_scalar] at this
    exact this.symm
  · rintro ⟨l, hl⟩
    have hl0 : l ≠ 0 := by
      rintro rfl
      have hdet := (B : SpecialLinearGroup (Fin 6) K).2
      rw [hl, Matrix.scalar_apply, Matrix.det_diagonal] at hdet
      simp at hdet
    refine ⟨Units.mk0 l hl0, Units.ext ?_⟩
    rw [Matrix.GeneralLinearGroup.coe_scalar, Units.val_mk0,
      Matrix.SpecialLinearGroup.coe_GL_coe_matrix, hl]

end Finite

end CFSG.LieType.Chevalley.E6GraphLevi
