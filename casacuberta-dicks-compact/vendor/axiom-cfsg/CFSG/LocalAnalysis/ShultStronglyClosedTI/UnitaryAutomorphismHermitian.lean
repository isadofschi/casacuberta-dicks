/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ShultStronglyClosedTI/UnitaryAutomorphismHermitian.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.ClassicalGroups.UnitaryFlag.GramForm
public import CFSG.ClassicalGroups.UnitaryFlag.GroupData
public import CFSG.ClassicalGroups.UnitaryFlag.HyperbolicData
public import CFSG.ClassicalGroups.UnitaryFlag.ModelTransport
public import CFSG.ClassicalGroups.UnitaryFlag.OrderSylow
public import CFSG.Fischer.F4
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearAction
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierAlternatingSixCount
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierAlternatingSixGenerators
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.LocalAnalysis.ComponentInitial.LinearUnitaryField
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherPointNormalizer
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherPolarRecovery
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherSemilinearData
public import CFSG.LocalAnalysis.ComponentInitial.UnitaryHigherSemilinearQuotient
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.UnitaryAutomorphismHyperbolic
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.MatrixGroups.Unitary
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Combinatorics.SimpleGraph.Bipartite
public import Mathlib.Combinatorics.SimpleGraph.Clique
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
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
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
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
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.Fin
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.Properties
public import Mathlib.LinearAlgebra.BilinearMap
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.IsDiag
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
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

namespace CFSG.ShultStronglyClosedTI.UnitaryAutomorphism

open Matrix CFSG.ClassicalGroups.UnitaryFlag CFSG.LocalAnalysis.ComponentInitial
open CFSG.LocalAnalysis.ComponentInitial.UnitaryHigher CFSG.BenderSuzuki.MatrixGroups

variable {p f : ℕ} {K : Type} [Field K]

@[expose] def hypFinEquiv : HypIndex 1 1 ≃ Fin 3 where
  toFun
    | .inl _ => 0
    | .inr (.inl _) => 1
    | .inr (.inr _) => 2
  invFun i := ![.inl 0, .inr (.inl 0), .inr (.inr 0)] i
  left_inv := by rintro (i | i | i) <;> fin_cases i <;> rfl
  right_inv i := by fin_cases i <;> rfl

@[expose] noncomputable def hypReindexGL : GL (HypIndex 1 1) K ≃* GL (Fin 3) K :=
  Units.mapEquiv (Matrix.reindexAlgEquiv K K hypFinEquiv).toMulEquiv

theorem coe_hypReindexGL (g : GL (HypIndex 1 1) K) :
    (hypReindexGL g : Matrix (Fin 3) (Fin 3) K) =
      Matrix.reindex hypFinEquiv hypFinEquiv (g : Matrix (HypIndex 1 1) (HypIndex 1 1) K) :=
  rfl

theorem reindex_mul (A B : Matrix (HypIndex 1 1) (HypIndex 1 1) K) :
    Matrix.reindex hypFinEquiv hypFinEquiv (A * B) =
      Matrix.reindex hypFinEquiv hypFinEquiv A * Matrix.reindex hypFinEquiv hypFinEquiv B := by
  simp only [reindex_apply, submatrix_mul_equiv]

omit [Field K] in
theorem reindex_map (φ : K → K) (A : Matrix (HypIndex 1 1) (HypIndex 1 1) K) :
    (Matrix.reindex hypFinEquiv hypFinEquiv A).map φ =
      Matrix.reindex hypFinEquiv hypFinEquiv (A.map φ) := by
  simp only [reindex_apply, submatrix_map]

omit [Field K] in
theorem reindex_injective :
    Function.Injective (Matrix.reindex hypFinEquiv hypFinEquiv :
      Matrix (HypIndex 1 1) (HypIndex 1 1) K → Matrix (Fin 3) (Fin 3) K) :=
  (Matrix.reindex hypFinEquiv hypFinEquiv).injective

theorem reindex_hypGram :
    Matrix.reindex hypFinEquiv hypFinEquiv (hypGram 1 1 K) = !![0, 0, 1; 0, 1, 0; 1, 0, 0] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [hypGram_apply, hypFinEquiv]

theorem glAut_hypReindexGL (σ : K ≃+* K) (g : GL (HypIndex 1 1) K) :
    glAut σ (hypReindexGL g) = hypReindexGL (glAut σ g) := by
  apply Units.ext
  rw [coe_glAut, coe_hypReindexGL, coe_hypReindexGL, coe_glAut, reindex_map]

variable (J : HermitianForm 3 K)

theorem conjTranspose_eq_transpose_map (h : UnitaryFieldData p f K)
    (hconj : ∀ c, J.conj c = h.bar c) (M : Matrix (Fin 3) (Fin 3) K) :
    J.conjTranspose M = (M.map h.bar)ᵀ := by
  ext i j
  simp [HermitianForm.conjTranspose, hconj]

variable {J}

theorem hypReindexGL_unitary_iff (h : UnitaryFieldData p f K) (hconj : ∀ c, J.conj c = h.bar c)
    (hJ : J.form = !![0, 0, 1; 0, 1, 0; 1, 0, 0]) (g : GL (HypIndex 1 1) K) :
    hypReindexGL g ∈ J.unitarySubgroup ↔
      ((g : Matrix (HypIndex 1 1) (HypIndex 1 1) K).map h.bar)ᵀ * hypGram 1 1 K *
        (g : Matrix (HypIndex 1 1) (HypIndex 1 1) K) = hypGram 1 1 K := by
  rw [HermitianForm.mem_unitarySubgroup_iff, conjTranspose_eq_transpose_map J h hconj, hJ,
    ← reindex_hypGram, coe_hypReindexGL, reindex_map, transpose_reindex, ← reindex_mul,
    ← reindex_mul]
  exact reindex_injective.eq_iff

theorem hypReindexGL_mem_iff (h : UnitaryFieldData p f K) (hconj : ∀ c, J.conj c = h.bar c)
    (hJ : J.form = !![0, 0, 1; 0, 1, 0; 1, 0, 0]) (g : GL (HypIndex 1 1) K) :
    hypReindexGL g ∈ J.specialSubgroup ↔ g ∈ hypSU h 1 1 := by
  have hdet : GeneralLinearGroup.det (hypReindexGL g) = 1 ↔
      (g : Matrix (HypIndex 1 1) (HypIndex 1 1) K).det = 1 := by
    rw [Units.ext_iff, GeneralLinearGroup.val_det_apply, coe_hypReindexGL, det_reindex_self,
      Units.val_one]
  have hU := hypReindexGL_unitary_iff h hconj hJ g
  rw [HermitianForm.mem_unitarySubgroup_iff] at hU
  rw [HermitianForm.mem_specialSubgroup_iff, hU, hdet, mem_hypSU]

@[expose] noncomputable def hypSUEquiv (h : UnitaryFieldData p f K)
    (hconj : ∀ c, J.conj c = h.bar c) (hJ : J.form = !![0, 0, 1; 0, 1, 0; 1, 0, 0]) :
    hypSU h 1 1 ≃* J.specialSubgroup :=
  (hypReindexGL.subgroupMap (hypSU h 1 1)).trans (MulEquiv.subgroupCongr (by
    ext x
    constructor
    · rintro ⟨g, hg, rfl⟩
      exact (hypReindexGL_mem_iff h hconj hJ g).mpr hg
    · intro hx
      refine ⟨hypReindexGL.symm x, (hypReindexGL_mem_iff h hconj hJ _).mp ?_,
        MulEquiv.apply_symm_apply _ _⟩
      rwa [MulEquiv.apply_symm_apply]))

theorem coe_hypSUEquiv (h : UnitaryFieldData p f K) (hconj : ∀ c, J.conj c = h.bar c)
    (hJ : J.form = !![0, 0, 1; 0, 1, 0; 1, 0, 0]) (g : hypSU h 1 1) :
    ((hypSUEquiv h hconj hJ g : J.specialSubgroup) : GL (Fin 3) K) = hypReindexGL g :=
  rfl

variable (J) in
noncomputable abbrev psuMk : J.specialSubgroup →* ProjectiveSpecialUnitaryMatrixGroup J :=
  ProjGenLinGroup.mk.subgroupMap J.specialSubgroup

theorem psuMk_surjective : Function.Surjective (psuMk J) :=
  MonoidHom.subgroupMap_surjective _ _

theorem coe_psuMk (g : J.specialSubgroup) :
    ((psuMk J g : ProjectiveSpecialUnitaryMatrixGroup J) : ProjGenLinGroup (Fin 3) K) =
      ProjGenLinGroup.mk (g : GL (Fin 3) K) :=
  rfl

theorem psuMk_eq_psuMk_iff {g g' : J.specialSubgroup} :
    psuMk J g = psuMk J g' ↔
      ∃ u : Kˣ, (g : GL (Fin 3) K) * GeneralLinearGroup.scalar (Fin 3) u = g' := by
  rw [← ProjGenLinGroup.mk_eq_mk_iff, ← coe_psuMk, ← coe_psuMk, Subtype.coe_inj]

theorem psuMk_eq_one_iff {g : J.specialSubgroup} :
    psuMk J g = 1 ↔ ∃ u : Kˣ, GeneralLinearGroup.scalar (Fin 3) u = (g : GL (Fin 3) K) := by
  rw [← Subtype.coe_inj, coe_psuMk, Subgroup.coe_one, ProjGenLinGroup.mk_eq_one,
    GeneralLinearGroup.center_eq_range_scalar, MonoidHom.mem_range]

theorem hypReindexGL_scalar (u : Kˣ) :
    hypReindexGL (GeneralLinearGroup.scalar (HypIndex 1 1) u) =
      GeneralLinearGroup.scalar (Fin 3) u := by
  apply Units.ext
  rw [coe_hypReindexGL, GeneralLinearGroup.coe_scalar, GeneralLinearGroup.coe_scalar,
    scalar_apply, scalar_apply, reindex_apply, submatrix_diagonal_equiv]
  rfl

theorem mem_hypScalars_of_scalar (h : UnitaryFieldData p f K) {g : hypSU h 1 1} {u : Kˣ}
    (hg : GeneralLinearGroup.scalar (HypIndex 1 1) u = (g : GL (HypIndex 1 1) K)) :
    g ∈ hypScalars h 1 1 := by
  obtain ⟨hgram, hdet⟩ := mem_hypSU.mp g.2
  rw [← hg, GeneralLinearGroup.coe_scalar] at hgram hdet
  refine mem_normOneScalars.mpr ⟨u, ?_, ?_, hg.symm⟩
  · have h1 := congrFun (congrFun hgram (.inl 0)) (.inr (.inr 0))
    simpa [hypGram_apply, scalar_apply, Matrix.mul_apply, diagonal_apply, UnitaryFieldData.norm,
      mul_comm] using h1
  · rw [scalar_apply, det_diagonal, Finset.prod_const, Finset.card_univ, card_hypIndex] at hdet
    exact Units.ext (by simpa using hdet)

@[expose] noncomputable def hypToPSU (h : UnitaryFieldData p f K)
    (hconj : ∀ c, J.conj c = h.bar c) (hJ : J.form = !![0, 0, 1; 0, 1, 0; 1, 0, 0]) :
    hypSU h 1 1 →* ProjectiveSpecialUnitaryMatrixGroup J :=
  (psuMk J).comp (hypSUEquiv h hconj hJ).toMonoidHom

theorem hypToPSU_surjective (h : UnitaryFieldData p f K) (hconj : ∀ c, J.conj c = h.bar c)
    (hJ : J.form = !![0, 0, 1; 0, 1, 0; 1, 0, 0]) : Function.Surjective (hypToPSU h hconj hJ) :=
  psuMk_surjective.comp (hypSUEquiv h hconj hJ).surjective

theorem ker_hypToPSU (h : UnitaryFieldData p f K) (hconj : ∀ c, J.conj c = h.bar c)
    (hJ : J.form = !![0, 0, 1; 0, 1, 0; 1, 0, 0]) :
    (hypToPSU h hconj hJ).ker = hypScalars h 1 1 := by
  ext g
  rw [MonoidHom.mem_ker]
  change psuMk J (hypSUEquiv h hconj hJ g) = 1 ↔ _
  rw [psuMk_eq_one_iff, coe_hypSUEquiv]
  constructor
  · rintro ⟨u, hu⟩
    refine mem_hypScalars_of_scalar h (u := u) (hypReindexGL.injective ?_)
    rw [hypReindexGL_scalar, hu]
  · intro hg
    obtain ⟨u, -, -, hu⟩ := mem_normOneScalars.mp hg
    exact ⟨u, by rw [hu, hypReindexGL_scalar]⟩

@[expose] noncomputable def hypPSUEquivPSU (h : UnitaryFieldData p f K)
    (hconj : ∀ c, J.conj c = h.bar c) (hJ : J.form = !![0, 0, 1; 0, 1, 0; 1, 0, 0]) :
    hypPSU h 1 1 ≃* ProjectiveSpecialUnitaryMatrixGroup J :=
  (QuotientGroup.quotientMulEquivOfEq (ker_hypToPSU h hconj hJ)).symm.trans
    (QuotientGroup.quotientKerEquivOfSurjective _ (hypToPSU_surjective h hconj hJ))

theorem hypPSUEquivPSU_hypProj (h : UnitaryFieldData p f K) (hconj : ∀ c, J.conj c = h.bar c)
    (hJ : J.form = !![0, 0, 1; 0, 1, 0; 1, 0, 0]) (g : hypSU h 1 1) :
    hypPSUEquivPSU h hconj hJ (hypProj h 1 1 g) = psuMk J (hypSUEquiv h hconj hJ g) :=
  rfl

theorem exists_isometry_psu (h : UnitaryFieldData p f K) (hq : 2 < p ^ f)
    (hconj : ∀ c, J.conj c = h.bar c) (hJ : J.form = !![0, 0, 1; 0, 1, 0; 1, 0, 0])
    (β : MulAut (ProjectiveSpecialUnitaryMatrixGroup J)) :
    ∃ (σ : K ≃+* K) (A : GL (Fin 3) K), A ∈ J.unitarySubgroup ∧
      ∀ g : J.specialSubgroup,
        ∃ hg : A * glAut σ (g : GL (Fin 3) K) * A⁻¹ ∈ J.specialSubgroup,
          β (psuMk J g) = psuMk J ⟨_, hg⟩ := by
  set Φ := hypPSUEquivPSU h hconj hJ
  obtain ⟨σ, B, hB, hBg⟩ := exists_isometry_hypPSU h hq ((Φ.trans β).trans Φ.symm)
  refine ⟨σ, hypReindexGL B, (hypReindexGL_unitary_iff h hconj hJ B).mpr hB, fun g' => ?_⟩
  set g := (hypSUEquiv h hconj hJ).symm g'
  have hg' : hypSUEquiv h hconj hJ g = g' := MulEquiv.apply_symm_apply _ _
  obtain ⟨hg, hα⟩ := hBg g
  have hconjB : hypReindexGL (B * glAut σ (g : GL (HypIndex 1 1) K) * B⁻¹) =
      hypReindexGL B * glAut σ (g' : GL (Fin 3) K) * (hypReindexGL B)⁻¹ := by
    rw [map_mul, map_mul, map_inv, ← hg', coe_hypSUEquiv, glAut_hypReindexGL]
  have hmem : hypReindexGL B * glAut σ (g' : GL (Fin 3) K) * (hypReindexGL B)⁻¹ ∈
      J.specialSubgroup := by
    rw [← hconjB]
    exact (hypReindexGL_mem_iff h hconj hJ _).mpr hg
  refine ⟨hmem, ?_⟩
  have h1 : psuMk J g' = Φ (hypProj h 1 1 g) := by
    rw [hypPSUEquivPSU_hypProj, hg']
  have h2 : Φ.symm (β (Φ (hypProj h 1 1 g))) = hypProj h 1 1 ⟨_, hg⟩ := hα
  rw [h1, ← Φ.apply_symm_apply (β (Φ (hypProj h 1 1 g))), h2, hypPSUEquivPSU_hypProj]
  exact congrArg (psuMk J) (Subtype.ext hconjB)

theorem unitaryFieldData_of_card {p f : ℕ} (hp : p.Prime) (hq : 2 < p ^ f)
    (hcard : Nat.card K = (p ^ f) ^ 2) : UnitaryFieldData p f K := by
  refine ⟨hp, ?_, by rw [hcard, ← pow_mul, mul_comm]⟩
  rcases Nat.eq_zero_or_pos f with rfl | hf
  · simp at hq
  · exact hf

theorem exists_isometry_psu_of_card [Finite K] {p f : ℕ} (hp : p.Prime) (hq : 2 < p ^ f)
    (hcard : Nat.card K = (p ^ f) ^ 2) (hfixed : Nat.card {x : K // J.conj x = x} = p ^ f)
    (hJ : J.form = !![0, 0, 1; 0, 1, 0; 1, 0, 0])
    (β : MulAut (ProjectiveSpecialUnitaryMatrixGroup J)) :
    ∃ (σ : K ≃+* K) (A : GL (Fin 3) K), A ∈ J.unitarySubgroup ∧
      ∀ g : J.specialSubgroup,
        ∃ hg : A * glAut σ (g : GL (Fin 3) K) * A⁻¹ ∈ J.specialSubgroup,
          β (psuMk J g) = psuMk J ⟨_, hg⟩ := by
  have h := unitaryFieldData_of_card (K := K) hp hq hcard
  have hconj : ∀ c, J.conj c = h.bar c := fun c => by
    rw [CFSG.BenderSuzuki.External.huppert_II_10_4_conj_eq_frobenius J (p ^ f) hcard hfixed,
      UnitaryFieldData.bar_apply]
  exact exists_isometry_psu h hq hconj hJ β

end CFSG.ShultStronglyClosedTI.UnitaryAutomorphism
