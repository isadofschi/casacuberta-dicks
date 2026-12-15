/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/AlgebraicGroups/G2ExceptionalProjection.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupClosed
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupGL
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupIdeal
public import CFSG.LieType.AlgebraicGroups.ConvolutionPoints
public import CFSG.LieType.AlgebraicGroups.ExactAffineRealization
public import CFSG.LieType.AlgebraicGroups.ExactAffineRealizationGroups
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramComorphism
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramRealized
public import CFSG.LieType.AlgebraicGroups.G2ExceptionalBound
public import CFSG.LieType.AlgebraicGroups.G2ExceptionalComorphism
public import CFSG.LieType.AlgebraicGroups.G2ExceptionalCurves
public import CFSG.LieType.AlgebraicGroups.G2ExceptionalGraph
public import CFSG.LieType.AlgebraicGroups.GLCoordBialgebra
public import CFSG.LieType.AlgebraicGroups.GLCoordDomain
public import CFSG.LieType.AlgebraicGroups.GLCoordHopf
public import CFSG.LieType.AlgebraicGroups.HopfTensorPoints
public import CFSG.LieType.AlgebraicGroups.RootWordBruhatCover
public import CFSG.LieType.AlgebraicGroups.RootWordRegular
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.AlgebraicGroups.ZariskiPoints
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LangG2Tangent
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
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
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

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley WithConv TensorProduct Module

open scoped CFSG.ConvolutionPoints

theorem bijective_of_linearIndependent_comp {K V W : Type} [Field K] [AddCommGroup V]
    [Module K V] [AddCommGroup W] [Module K W] [FiniteDimensional K V] [FiniteDimensional K W]
    {n : ℕ} (hV : finrank K V ≤ n) (hW : finrank K W ≤ n) (f : V →ₗ[K] W) {ι : Type} [Fintype ι]
    (hι : Fintype.card ι = n) {v : ι → V} (hv : LinearIndependent K (f ∘ v)) :
    Function.Bijective f ∧ finrank K V = n ∧ finrank K W = n := by
  have hW' : finrank K W = n := le_antisymm hW (hι ▸ hv.fintype_card_le_finrank)
  have hV' : finrank K V = n := le_antisymm hV (hι ▸ (hv.of_comp f).fintype_card_le_finrank)
  have hspan := hv.span_eq_top_of_card_eq_finrank' (hι.trans hW'.symm)
  have hsurj : Function.Surjective f := by
    rw [← LinearMap.range_eq_top, eq_top_iff, ← hspan, Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    exact ⟨v i, rfl⟩
  exact ⟨⟨(LinearMap.injective_iff_surjective_of_finrank_eq_finrank (hV'.trans hW'.symm)).2
    hsurj, hsurj⟩, hV', hW'⟩

section Entries

variable {τ : Tag} {L : Type} [Field L]

@[expose] def tangentEntries
    (x : realizedCoord τ L →ₐ[L] L) :
    TangentSpace L (realizedCoord τ L) x →ₗ[L] Matrix (Label τ) (Label τ) L where
  toFun D := Matrix.of fun a b =>
    (D : realizedCoord τ L →ₗ[L] L) (Ideal.Quotient.mk _ (glEntry L (Label τ) a b))
  map_add' _ _ := rfl
  map_smul' _ _ := rfl

theorem tangentEntries_apply
    (x : realizedCoord τ L →ₐ[L] L)
    (D : TangentSpace L (realizedCoord τ L) x) (a b : Label τ) :
    tangentEntries x D a b =
      (D : realizedCoord τ L →ₗ[L] L) (Ideal.Quotient.mk _ (glEntry L (Label τ) a b)) :=
  rfl

end Entries

section G2

variable {L : Type} [Field L] [IsAlgClosed L]

theorem modGLPairPoint_symm_g2Graph
    {Φ : MulAut (adjointGroup Tag.G2 L)}
    (hΦ : IsG2Exceptional L Φ) (z : WithConv (g2GraphCoord L Φ →ₐ[L] L)) :
    (modGLPairPoint Tag.G2 L 14).symm (toConv (z.ofConv.comp (Ideal.Quotient.mkₐ L _))) =
      ((g2GraphPointEquiv hΦ z : ModGL Tag.G2 L), g2GraphHom Φ (g2GraphPointEquiv hΦ z)) := by
  rw [← coe_mapQuotientPointsEquiv (modGLPairPoint Tag.G2 L 14) (graphSubgroup (g2GraphHom Φ))
    (g2Graph_realization hΦ).2.1.pointsZero_eq z]
  conv_lhs => rw [← (graphSubgroupEquiv (g2GraphHom Φ)).apply_symm_apply
    (mapQuotientPointsEquiv _ _ (g2Graph_realization hΦ).2.1.pointsZero_eq z)]
  rfl

theorem exists_linearIndependent_g2GraphProj
    [CharP L 3] {Φ : MulAut (adjointGroup Tag.G2 L)}
    (hΦ : IsG2Exceptional L Φ) :
    ∃ v : {α // IsRoot Tag.G2 α} ⊕ Fin Tag.G2.rank →
        TangentSpace L (g2GraphCoord L Φ) (Bialgebra.counitAlgHom L _),
      LinearIndependent L (tangentMap (g2GraphProjCo Φ : realizedCoord Tag.G2 L →ₐ[L] _)
        (BialgHom.counitAlgHom_comp (g2GraphProjCo Φ)) ∘ v) := by
  choose φx hφx using g2GraphHom_regular_x hΦ
  choose φy hφy using g2GraphHom_regular_y hΦ
  let v : {α // IsRoot Tag.G2 α} ⊕ Fin Tag.G2.rank →
      TangentSpace L (g2GraphCoord L Φ) (Bialgebra.counitAlgHom L _) :=
    Sum.elim (fun α => ⟨_, pinnedCurve_mem φx φy (g2GraphHom Φ) hφx hφy α.1⟩)
      (fun i => ⟨_, torusCurve_mem φx φy (g2GraphHom Φ) hφx hφy i⟩)
  refine ⟨v, LinearIndependent.of_comp (tangentEntries _) ?_⟩
  have hli := (linearIndependent_pinnedE_tangentH L).map'
    (LinearMap.toMatrixAlgEquiv (Finsupp.basisSingleOne (R := L)
      (ι := Label Tag.G2))).toLinearEquiv.toLinearMap (LinearEquiv.ker _)
  convert hli using 1
  funext x
  ext a b
  rcases x with α | i
  · show dualTangent ((Polynomial.aeval (DualNumber.eps : DualNumber L)).comp
        (graphCurveCo φx φy (g2GraphHom Φ) hφx hφy
          (pinnedWord Tag.G2 (Polynomial L) α.1 Polynomial.X)))
        (g2GraphProjCo Φ (Ideal.Quotient.mk _ (glEntry L (Label Tag.G2) a b))) =
      endMatrix Tag.G2 (pinnedE Tag.G2 L α.1) a b
    rw [g2GraphProjCo_mk, pinnedCurve_mk, endMatrix_apply]
  · show dualTangent ((torusDualPoint L).comp (graphCurveCo φx φy (g2GraphHom Φ) hφx hφy
        (torusWord Tag.G2 (TorusAffine L 1 0) i (torusUnit L 1 0 0))))
        (g2GraphProjCo Φ (Ideal.Quotient.mk _ (glEntry L (Label Tag.G2) a b))) =
      endMatrix Tag.G2 (tangentH Tag.G2 L i) a b
    rw [g2GraphProjCo_mk, torusCurve_mk, endMatrix_apply]

end G2

theorem exceptional_Lang_G2_exceptional_graph_tangent_projection
    (L : Type) [Field L]
    [IsAlgClosed L] [CharP L 3] (Φ : MulAut (adjointGroup Tag.G2 L)) (hΦ : IsG2Exceptional L Φ) :
    (IsPointClosed L (groupPoints Tag.G2 L) ∧
      IsConnectedAlgebraicSubgroup L (adjointPointSubgroup Tag.G2 L) ∧
      Algebra.Smooth L (realizedCoord Tag.G2 L) ∧
      IrreducibleSpace (PrimeSpectrum (realizedCoord Tag.G2 L))) ∧
    (IsPointClosed L (graphPoints Tag.G2 L (g2GraphHom Φ)) ∧
      IsConnectedAlgebraicSubgroup L (graphPointSubgroup (g2GraphHom Φ)) ∧
      Algebra.Smooth L (g2GraphCoord L Φ) ∧ IrreducibleSpace (PrimeSpectrum (g2GraphCoord L Φ)) ∧
      ∀ z : WithConv (g2GraphCoord L Φ →ₐ[L] L),
        (modGLPairPoint Tag.G2 L 14).symm (toConv (z.ofConv.comp (Ideal.Quotient.mkₐ L _))) =
          ((g2GraphPointEquiv hΦ z : ModGL Tag.G2 L), g2GraphHom Φ (g2GraphPointEquiv hΦ z))) ∧
    (∀ z : WithConv (g2GraphCoord L Φ →ₐ[L] L),
      realizedPointEquiv Tag.G2 L
          (toConv (z.ofConv.comp (g2GraphProjCo Φ : realizedCoord Tag.G2 L →ₐ[L] _))) =
        g2GraphPointEquiv hΦ z) ∧
    Function.Bijective (fun z : WithConv (g2GraphCoord L Φ →ₐ[L] L) =>
      toConv (z.ofConv.comp (g2GraphProjCo Φ : realizedCoord Tag.G2 L →ₐ[L] _))) ∧
    Function.Bijective (tangentMap
      (g2GraphProjCo Φ : realizedCoord Tag.G2 L →ₐ[L] g2GraphCoord L Φ)
      (BialgHom.counitAlgHom_comp (g2GraphProjCo Φ))) ∧
    finrank L (TangentSpace L (realizedCoord Tag.G2 L) (Bialgebra.counitAlgHom L _)) = 14 ∧
    finrank L (TangentSpace L (g2GraphCoord L Φ) (Bialgebra.counitAlgHom L _)) = 14 := by
  have hG := (exceptional_Lang_exact_affine_group_realization L Tag.G2).1
  have hΓ := g2Graph_realization hΦ
  have := hG.2.1.finiteType
  have := hΓ.2.1.finiteType
  have : FiniteDimensional L
      (TangentSpace L (realizedCoord Tag.G2 L) (Bialgebra.counitAlgHom L _)) :=
    finiteDimensional_tangentSpace _
  have : FiniteDimensional L
      (TangentSpace L (g2GraphCoord L Φ) (Bialgebra.counitAlgHom L _)) :=
    finiteDimensional_tangentSpace _
  have hcard : Fintype.card ({α // IsRoot Tag.G2 α} ⊕ Fin Tag.G2.rank) = 14 := by
    rw [Fintype.card_sum, Fintype.card_fin,
      Fintype.card_of_subtype (rootFinset Tag.G2) fun _ => mem_rootFinset]
    decide
  obtain ⟨v, hv⟩ := exists_linearIndependent_g2GraphProj hΦ
  obtain ⟨hbij, hΓ14, hG14⟩ := bijective_of_linearIndependent_comp
    (finrank_tangentSpace_g2GraphCoord_le hΦ _) (finrank_tangentSpace_realizedCoord_G2_le _) _
    hcard hv
  exact ⟨⟨hG.1, hG.2.1, hG.2.2.1, hG.2.2.2.1⟩,
    ⟨hΓ.1, hΓ.2.1, hΓ.2.2.1, hΓ.2.2.2, modGLPairPoint_symm_g2Graph hΦ⟩,
    realizedPointEquiv_comp_g2GraphProjCo hΦ, bijective_g2GraphProjCo_points hΦ, hbij, hG14,
    hΓ14⟩

end CFSG.LieType.AlgebraicGroups
