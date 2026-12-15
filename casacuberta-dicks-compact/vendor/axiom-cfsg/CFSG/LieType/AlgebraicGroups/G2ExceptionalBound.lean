/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/AlgebraicGroups/G2ExceptionalBound.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupGL
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupIdeal
public import CFSG.LieType.AlgebraicGroups.ConvolutionPoints
public import CFSG.LieType.AlgebraicGroups.ExactAffineRealizationGroups
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramComorphism
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramRealized
public import CFSG.LieType.AlgebraicGroups.G2ExceptionalComorphism
public import CFSG.LieType.AlgebraicGroups.G2ExceptionalGraph
public import CFSG.LieType.AlgebraicGroups.GLCoordBialgebra
public import CFSG.LieType.AlgebraicGroups.GLCoordDomain
public import CFSG.LieType.AlgebraicGroups.GLCoordHopf
public import CFSG.LieType.AlgebraicGroups.HopfTensorPoints
public import CFSG.LieType.AlgebraicGroups.RootWordBruhatCover
public import CFSG.LieType.AlgebraicGroups.TangentDimensionBound
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.WeylInversion
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreUnipotent
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LocalAnalysis.ComponentClassification.CentralTwoKernelComponents
public import CFSG.LocalAnalysis.ComponentClassification.LocalComponents
public import CFSG.LocalAnalysis.ComponentClassification.OddKernelNormalizers
public import CFSG.LocalAnalysis.ComponentClassification.OddKernelTwoComponents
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Frobenius
public import Mathlib.Algebra.DualNumber
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Ext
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
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.AlgebraicGeometry.Group.Affine
public import Mathlib.AlgebraicGeometry.Group.Smooth
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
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
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.TranscendentalSeparable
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
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.MvPolynomial
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Bialgebra.Quotient
public import Mathlib.RingTheory.Etale.Kaehler
public import Mathlib.RingTheory.FiniteStability
public import Mathlib.RingTheory.FiniteType
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.HopfAlgebra.Convolution
public import Mathlib.RingTheory.HopfAlgebra.Quotient
public import Mathlib.RingTheory.HopfAlgebra.TensorProduct
public import Mathlib.RingTheory.Ideal.Quotient.Nilpotent
public import Mathlib.RingTheory.Jacobson.Ring
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.LocalRing.ResidueField.Ideal
public import Mathlib.RingTheory.Localization.Away.Basic
public import Mathlib.RingTheory.Localization.InvSubmonoid
public import Mathlib.RingTheory.MvPolynomial.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.RingTheory.RingHom.Etale
public import Mathlib.RingTheory.RingHom.Smooth
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.Smooth.Local
public import Mathlib.RingTheory.Spectrum.Prime.Chevalley
public import Mathlib.RingTheory.Spectrum.Prime.Jacobson
public import Mathlib.RingTheory.Spectrum.Prime.RingHom
public import Mathlib.RingTheory.Spectrum.Prime.Topology
public import Mathlib.RingTheory.TensorProduct.Free
public import Mathlib.RingTheory.TensorProduct.IsBaseChangeFree
public import Mathlib.RingTheory.TensorProduct.Nontrivial
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.JacobsonSpace
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Vanishing
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin
public import TauCeti.RingTheory.FiniteType.PointSeparation
public import TauCeti.RingTheory.TensorProduct.PointSeparation

public noncomputable section

namespace CFSG.LieType.AlgebraicGroups

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley WithConv TensorProduct

open scoped CFSG.ConvolutionPoints

section Cover

variable {k : Type} [Field k] [IsAlgClosed k] {A : Type} [CommRing A] [Algebra k A]

theorem finrank_tangentSpace_quotient_le (S : Set (A →ₐ[k] k))
    [Algebra.FiniteType k (A ⧸ pointsIdeal S)] [IsDomain (A ⧸ pointsIdeal S)]
    [Algebra.Smooth k (A ⧸ pointsIdeal S)] (hS : pointsZero k (pointsIdeal S) = S)
    {I : Type} [Finite I] [Nonempty I] (a b : I → ℕ) (f : ∀ i, A →ₐ[k] TorusAffine k (a i) (b i))
    (hcov : (⋃ i, Set.range fun z : TorusAffine k (a i) (b i) →ₐ[k] k => z.comp (f i)) = S)
    {n : ℕ} (hn : ∀ i, a i + b i ≤ n) (x : A ⧸ pointsIdeal S →ₐ[k] k) :
    Module.finrank k (TangentSpace k (A ⧸ pointsIdeal S) x) ≤ n := by
  have : Fintype I := Fintype.ofFinite I
  have hf : ∀ i, ∀ z : TorusAffine k (a i) (b i) →ₐ[k] k, z.comp (f i) ∈ S := fun i z =>
    (Set.ext_iff.1 hcov _).1 (Set.mem_iUnion.2 ⟨i, z, rfl⟩)
  have hcov' : ∀ y : A ⧸ pointsIdeal S →ₐ[k] k, ∃ i, ∃ z : TorusAffine k (a i) (b i) →ₐ[k] k,
      z.comp (liftOfPoints S (f i) (hf i)) = y := by
    intro y
    have hy : y.comp (Ideal.Quotient.mkₐ k (pointsIdeal S)) ∈ S := by
      refine (Set.ext_iff.1 hS _).1 fun c hc => ?_
      rw [AlgHom.comp_apply, Ideal.Quotient.mkₐ_eq_mk, Ideal.Quotient.eq_zero_iff_mem.2 hc,
        map_zero]
    obtain ⟨i, z, hz⟩ := Set.mem_iUnion.1 ((Set.ext_iff.1 hcov _).2 hy)
    refine ⟨i, z, Ideal.Quotient.algHom_ext k ?_⟩
    rw [AlgHom.comp_assoc, liftOfPoints_comp_mkₐ]
    exact hz
  obtain ⟨h1, h2⟩ := exceptional_Lang_finite_parameter_tangent_dimension_bound a b
    (fun i => liftOfPoints S (f i) (hf i)) hcov' x
  have h3 : (Module.finrank k (TangentSpace k (A ⧸ pointsIdeal S) x) : Cardinal) ≤ (n : ℕ) :=
    h1.le.trans (h2.trans (Nat.cast_le.2 (Finset.sup_le fun i _ => hn i)))
  exact_mod_cast h3

end Cover

section Count

theorem le_six_of_injective_posRoot
    {n : ℕ} (f : Fin n → Fin Tag.G2.rank → ℤ)
    (hf : Function.Injective f) (hr : ∀ j, IsRoot Tag.G2 (f j) ∧ 0 < height (f j)) : n ≤ 6 :=
  calc n = (Finset.univ.image f).card := by
        rw [Finset.card_image_of_injective _ hf, Finset.card_univ, Fintype.card_fin]
    _ ≤ ((rootFinset Tag.G2).filter fun v => 0 < height v).card :=
        Finset.card_le_card fun v hv => by
          obtain ⟨j, -, rfl⟩ := Finset.mem_image.1 hv
          exact Finset.mem_filter.2 ⟨mem_rootFinset.2 (hr j).1, (hr j).2⟩
    _ = 6 := by decide

theorem rank_add_bruhatParam_le_G2
    {N : ℕ} {α : Fin N → Fin Tag.G2.rank → ℤ}
    (hα : Function.Injective α) (hαr : Set.range α = {β | IsRoot Tag.G2 β ∧ 0 < height β})
    {m : ℕ} {β : Fin m → Fin Tag.G2.rank → ℤ} (hβ : Function.Injective β) {w : WeylGroup Tag.G2}
    (hβr : Set.range β = inversionSet w) : Tag.G2.rank + (N + m) ≤ 14 := by
  have hN : N ≤ 6 := le_six_of_injective_posRoot α hα fun j => by
    have h : α j ∈ Set.range α := Set.mem_range_self j
    rw [hαr] at h
    exact h
  have hm : m ≤ 6 := le_six_of_injective_posRoot β hβ fun j => by
    have h : β j ∈ Set.range β := Set.mem_range_self j
    rw [hβr] at h
    exact ⟨h.1, h.2.1⟩
  have h2 : Tag.G2.rank = 2 := rfl
  omega

end Count

section Bound

variable {L : Type} [Field L] [IsAlgClosed L]

theorem finrank_tangentSpace_realizedCoord_G2_le
    (x : realizedCoord Tag.G2 L →ₐ[L] L) :
    Module.finrank L (TangentSpace L (realizedCoord Tag.G2 L) x) ≤ 14 := by
  have hreal := isConnectedAlgebraicSubgroup_adjointPointSubgroup Tag.G2 L
  have := hreal.finiteType
  obtain ⟨N, α, hα, hαr⟩ := exists_enum (finite_posRoots Tag.G2)
  choose m β hβ hβr using fun w : WeylGroup Tag.G2 => exists_enum (inversionSet_finite w)
  obtain ⟨-, -, hcov, -, -, -⟩ := exceptional_Lang_rootword_Bruhat_regular_cover Tag.G2 L
  refine finrank_tangentSpace_quotient_le (subgroupPoints (adjointPointSubgroup Tag.G2 L))
    hreal.pointsZero_eq (fun _ => Tag.G2.rank) (fun w => N + m w)
    (fun w => bruhatCo Tag.G2 L w α (β w)) ?_
    (fun w => rank_add_bruhatParam_le_G2 hα hαr (hβ w) (hβr w)) x
  rw [hcov α hα hαr m β hβ hβr, subgroupPoints_map, transportPoints_modGLPoint]
  rfl

theorem finrank_tangentSpace_g2GraphCoord_le
    {Φ : MulAut (adjointGroup Tag.G2 L)}
    (hΦ : IsG2Exceptional L Φ) (x : g2GraphCoord L Φ →ₐ[L] L) :
    Module.finrank L (TangentSpace L (g2GraphCoord L Φ) x) ≤ 14 := by
  have hreal := g2Graph_realization hΦ
  have := hreal.2.1.finiteType
  have := hreal.2.1.isDomain
  have := hreal.2.2.1
  obtain ⟨N, α, hα, hαr⟩ := exists_enum (finite_posRoots Tag.G2)
  choose m β hβ hβr using fun w : WeylGroup Tag.G2 => exists_enum (inversionSet_finite w)
  obtain ⟨-, -, -, hgraph, -, -⟩ := exceptional_Lang_rootword_Bruhat_regular_cover Tag.G2 L
  obtain ⟨ν, -, hcov, -, -⟩ := hgraph 14 (g2GraphHom Φ) (g2GraphHom_regular_x hΦ)
    (g2GraphHom_regular_y hΦ)
  refine finrank_tangentSpace_quotient_le (subgroupPoints (graphPointSubgroup (g2GraphHom Φ)))
    hreal.2.1.pointsZero_eq (fun _ => Tag.G2.rank) (fun w => N + m w)
    (fun w => Algebra.TensorProduct.productMap (bruhatCo Tag.G2 L w α (β w)) (ν w α (β w))) ?_
    (fun w => rank_add_bruhatParam_le_G2 hα hαr (hβ w) (hβr w)) x
  rw [hcov α hα hαr m β hβ hβr, subgroupPoints_map, transportPoints_graphSubgroup]
  rfl

end Bound

end CFSG.LieType.AlgebraicGroups
