/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/AlgebraicGroups/G2ExceptionalCurves.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyWeyl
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
public import CFSG.LieType.AlgebraicGroups.GLCoordBialgebra
public import CFSG.LieType.AlgebraicGroups.GLCoordDomain
public import CFSG.LieType.AlgebraicGroups.GLCoordHopf
public import CFSG.LieType.AlgebraicGroups.GLCoordPoints
public import CFSG.LieType.AlgebraicGroups.HopfTensorPoints
public import CFSG.LieType.AlgebraicGroups.InnerTwistDifferential
public import CFSG.LieType.AlgebraicGroups.RootWordBruhatCover
public import CFSG.LieType.AlgebraicGroups.RootWordRegular
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.AlgebraicGroups.ZariskiPoints
public import CFSG.LieType.Chevalley.AllRootWeylInfinitesimal
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LangG2Tangent
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.RootPairCommonField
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
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.TwistedE6.Generation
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

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Steinberg.Adjoint WithConv
  TensorProduct

open scoped CFSG.ConvolutionPoints

section Dual

variable {τ : Tag}

theorem baseChange_tangentH {R S : Type} [CommRing R] [CommRing S] (f : R →+* S)
    (i : Fin τ.rank) : BaseChange f (tangentH τ R i) (tangentH τ S i) := by
  intro b
  rcases b with j | α
  · simp [tangentH]
  · simp [tangentH, Finsupp.mapRange_single]

variable {k : Type} [Field k]

theorem snd_single_one (a b : Label τ) :
    ((Finsupp.single b (1 : DualNumber k) : RootModule τ (DualNumber k)) a).snd = 0 := by
  rw [Finsupp.single_apply]
  split_ifs <;> simp

theorem snd_one_add_eps_smul_apply (E : Module.End (DualNumber k) (RootModule τ (DualNumber k)))
    (a b : Label τ) :
    ((((1 : Module.End (DualNumber k) (RootModule τ (DualNumber k))) +
        (DualNumber.eps : DualNumber k) • E) (Finsupp.single b 1)) a).snd =
      (E (Finsupp.single b 1) a).fst := by
  rw [LinearMap.add_apply, Module.End.one_apply, LinearMap.smul_apply, Finsupp.add_apply,
    Finsupp.smul_apply, smul_eq_mul, TrivSqZeroExt.snd_add, snd_single_one, DualNumber.snd_mul,
    DualNumber.fst_eps, DualNumber.snd_eps]
  ring

theorem fst_apply_of_baseChange {E : Module.End (DualNumber k) (RootModule τ (DualNumber k))}
    {E' : Module.End k (RootModule τ k)}
    (h : BaseChange (TrivSqZeroExt.fstHom k k k : DualNumber k →+* k) E E') (a b : Label τ) :
    (E (Finsupp.single b 1) a).fst = E' (Finsupp.single b 1) a := by
  rw [← h b, Finsupp.mapRange_apply]
  rfl

theorem tensorPointEquiv_one {A B : Type} [CommRing A] [HopfAlgebra k A] [CommRing B]
    [HopfAlgebra k B] :
    tensorPointEquiv ((1 : WithConv (A →ₐ[k] k)).ofConv, (1 : WithConv (B →ₐ[k] k)).ofConv) =
      (1 : WithConv (A ⊗[k] B →ₐ[k] k)).ofConv := by
  rw [← tensorPointMulEquiv_symm_apply]
  exact congrArg ofConv
    (map_one (tensorPointMulEquiv : WithConv (A ⊗[k] B →ₐ[k] k) ≃* _).symm)

variable (k) in
@[expose] def torusDualPoint : TorusAffine k 1 0 →ₐ[k] DualNumber k :=
  IsLocalization.Away.liftAlgHom (torusAffineDet k 1 0)
    (f := MvPolynomial.aeval (Sum.elim (fun _ => ((dualOneAddEps k : (DualNumber k)ˣ) :
      DualNumber k)) Fin.elim0)) (by
      rw [torusAffineDet, map_prod]
      exact IsUnit.prod_univ_iff.2 fun _ => by
        rw [MvPolynomial.aeval_X, Sum.elim_inl]
        exact (dualOneAddEps k).isUnit)

theorem torusDualPoint_torusCoord :
    torusDualPoint k (torusCoord k 1 0 0) = 1 + DualNumber.eps := by
  rw [torusDualPoint, IsLocalization.Away.liftAlgHom_apply, torusCoord,
    IsLocalization.Away.lift_eq]
  simp [dualOneAddEps]

end Dual

section GraphWord

variable {τ : Tag} {k : Type} [Field k] {M : ℕ}
  (φx φy : Fin τ.rank → (GLCoord k (Fin M) →ₐ[k] Polynomial k)) {D : Type} [CommRing D]
  [Algebra k D]

@[expose] def graphWordCo
    (w : List (Letter τ × D)) :
    GLCoord k (Label τ) ⊗[k] GLCoord k (Fin M) →ₐ[k] D :=
  Algebra.TensorProduct.productMap (unitCo k (wordUnit τ D w)) (psiWordCo φx φy w).ofConv

theorem graphWordCo_tmul_one
    (w : List (Letter τ × D)) (a b : Label τ) :
    graphWordCo φx φy w (glEntry k (Label τ) a b ⊗ₜ 1) =
      (wordUnit τ D w : Module.End D (RootModule τ D)) (Finsupp.single b 1) a := by
  rw [graphWordCo, Algebra.TensorProduct.productMap_apply_tmul, map_one, mul_one, unitCo,
    GLCoord.lift_glEntry, endMatrix_apply]

theorem comp_graphWordCo
    (ψ : adjointGroup τ k →* Matrix.GeneralLinearGroup (Fin M) k)
    (hx : ∀ i c, toConv ((Polynomial.aeval c).comp (φx i)) = glPointEquiv (ψ (adjX τ k i c)))
    (hy : ∀ i c, toConv ((Polynomial.aeval c).comp (φy i)) = glPointEquiv (ψ (adjY τ k i c)))
    (z : D →ₐ[k] k) (w : List (Letter τ × D)) :
    z.comp (graphWordCo φx φy w) = tensorPointEquiv
      ((modGLPoint τ k (wordElt τ (mapWord (z : D →+* k) w))).ofConv,
        (glPointEquiv (ψ (wordElt τ (mapWord (z : D →+* k) w)))).ofConv) := by
  rw [graphWordCo, comp_productMap, comp_unitCo_wordUnit, coe_wordElt,
    ← point_psiWordCo ψ φx φy hx hy z w, ofConv_toConv]

theorem comp_graphWordCo_mem
    (ψ : adjointGroup τ k →* Matrix.GeneralLinearGroup (Fin M) k)
    (hx : ∀ i c, toConv ((Polynomial.aeval c).comp (φx i)) = glPointEquiv (ψ (adjX τ k i c)))
    (hy : ∀ i c, toConv ((Polynomial.aeval c).comp (φy i)) = glPointEquiv (ψ (adjY τ k i c)))
    (z : D →ₐ[k] k) (w : List (Letter τ × D)) :
    z.comp (graphWordCo φx φy w) ∈ subgroupPoints (graphPointSubgroup ψ) := by
  rw [subgroupPoints_map, transportPoints_graphSubgroup, comp_graphWordCo φx φy ψ hx hy]
  exact ⟨_, rfl⟩

variable [IsAlgClosed k] [Algebra.FiniteType k D] [IsReduced D]

@[expose] def graphCurveCo
    (ψ : adjointGroup τ k →* Matrix.GeneralLinearGroup (Fin M) k)
    (hx : ∀ i c, toConv ((Polynomial.aeval c).comp (φx i)) = glPointEquiv (ψ (adjX τ k i c)))
    (hy : ∀ i c, toConv ((Polynomial.aeval c).comp (φy i)) = glPointEquiv (ψ (adjY τ k i c)))
    (w : List (Letter τ × D)) :
    (GLCoord k (Label τ) ⊗[k] GLCoord k (Fin M) ⧸ subgroupIdeal (graphPointSubgroup ψ)) →ₐ[k] D :=
  liftOfPoints _ (graphWordCo φx φy w) fun z => comp_graphWordCo_mem φx φy ψ hx hy z w

variable
    (ψ : adjointGroup τ k →* Matrix.GeneralLinearGroup (Fin M) k)
  (hx : ∀ i c, toConv ((Polynomial.aeval c).comp (φx i)) = glPointEquiv (ψ (adjX τ k i c)))
  (hy : ∀ i c, toConv ((Polynomial.aeval c).comp (φy i)) = glPointEquiv (ψ (adjY τ k i c)))

theorem comp_graphCurveCo_eq_counit
    {w : List (Letter τ × D)} {z : D →ₐ[k] k}
    (h1 : wordElt τ (mapWord (z : D →+* k) w) = 1) :
    z.comp (graphCurveCo φx φy ψ hx hy w) = Bialgebra.counitAlgHom k
      (GLCoord k (Label τ) ⊗[k] GLCoord k (Fin M) ⧸ subgroupIdeal (graphPointSubgroup ψ)) := by
  refine Ideal.Quotient.algHom_ext k ?_
  rw [AlgHom.comp_assoc, graphCurveCo, liftOfPoints_comp_mkₐ, comp_graphWordCo φx φy ψ hx hy, h1,
    OneMemClass.coe_one, map_one, map_one, map_one, tensorPointEquiv_one,
    convOne_ofConv_eq_counit]
  exact AlgHom.ext fun _ => rfl

theorem dualTangent_graphCurveCo_mem
    {w : List (Letter τ × D)} (e : D →ₐ[k] DualNumber k)
    (h1 : wordElt τ (mapWord (((TrivSqZeroExt.fstHom k k k).comp e : D →ₐ[k] k) : D →+* k) w) =
      1) :
    dualTangent (e.comp (graphCurveCo φx φy ψ hx hy w)) ∈ tangentSpace k _
      (Bialgebra.counitAlgHom k
        (GLCoord k (Label τ) ⊗[k] GLCoord k (Fin M) ⧸ subgroupIdeal (graphPointSubgroup ψ))) := by
  have h := dualTangent_mem (e.comp (graphCurveCo φx φy ψ hx hy w))
  rwa [← AlgHom.comp_assoc, comp_graphCurveCo_eq_counit φx φy ψ hx hy h1] at h

theorem dualTangent_graphCurveCo_mk
    (w : List (Letter τ × D)) (e : D →ₐ[k] DualNumber k)
    (a b : Label τ) :
    dualTangent (e.comp (graphCurveCo φx φy ψ hx hy w))
        (Ideal.Quotient.mk _ (glEntry k (Label τ) a b ⊗ₜ 1)) =
      ((wordUnit τ (DualNumber k) (mapWord (e : D →+* DualNumber k) w) :
        Module.End (DualNumber k) (RootModule τ (DualNumber k))) (Finsupp.single b 1) a).snd := by
  rw [dualTangent_apply, AlgHom.comp_apply, graphCurveCo, liftOfPoints_mk, graphWordCo_tmul_one,
    ← baseChange_wordUnit (e : D →+* DualNumber k) w b, Finsupp.mapRange_apply]
  rfl

end GraphWord

section Curves

variable
    {τ : Tag} {k : Type} [Field k] [IsAlgClosed k] {M : ℕ}
  (φx φy : Fin τ.rank → (GLCoord k (Fin M) →ₐ[k] Polynomial k))
  (ψ : adjointGroup τ k →* Matrix.GeneralLinearGroup (Fin M) k)
  (hx : ∀ i c, toConv ((Polynomial.aeval c).comp (φx i)) = glPointEquiv (ψ (adjX τ k i c)))
  (hy : ∀ i c, toConv ((Polynomial.aeval c).comp (φy i)) = glPointEquiv (ψ (adjY τ k i c)))

theorem pinnedCurve_mem
    (α : Fin τ.rank → ℤ) :
    dualTangent ((Polynomial.aeval (DualNumber.eps : DualNumber k)).comp
      (graphCurveCo φx φy ψ hx hy (pinnedWord τ (Polynomial k) α Polynomial.X))) ∈
      tangentSpace k _ (Bialgebra.counitAlgHom k
        (GLCoord k (Label τ) ⊗[k] GLCoord k (Fin M) ⧸ subgroupIdeal (graphPointSubgroup ψ))) := by
  refine dualTangent_graphCurveCo_mem φx φy ψ hx hy _ (Subtype.ext ?_)
  have h0 : (((TrivSqZeroExt.fstHom k k k).comp (Polynomial.aeval DualNumber.eps) :
      Polynomial k →ₐ[k] k) : Polynomial k →+* k) Polynomial.X = 0 := by
    simp
  rw [mapWord_pinnedWord, coe_wordElt, wordUnit_pinnedWord, OneMemClass.coe_one, h0, pinnedX_zero]

theorem torusCurve_mem
    (i : Fin τ.rank) :
    dualTangent ((torusDualPoint k).comp (graphCurveCo φx φy ψ hx hy
      (torusWord τ (TorusAffine k 1 0) i (torusUnit k 1 0 0)))) ∈
      tangentSpace k _ (Bialgebra.counitAlgHom k
        (GLCoord k (Label τ) ⊗[k] GLCoord k (Fin M) ⧸ subgroupIdeal (graphPointSubgroup ψ))) := by
  refine dualTangent_graphCurveCo_mem φx φy ψ hx hy _ (Subtype.ext ?_)
  have h1 : Units.map (((TrivSqZeroExt.fstHom k k k).comp (torusDualPoint k) :
      TorusAffine k 1 0 →ₐ[k] k) : TorusAffine k 1 0 →+* k).toMonoidHom
        (torusUnit k 1 0 0) = 1 := by
    ext
    simp [coe_torusUnit, torusDualPoint_torusCoord]
  rw [mapWord_torusWord, coe_wordElt, wordUnit_torusWord, OneMemClass.coe_one, h1, torusElt_one]

theorem pinnedCurve_mk
    (α : Fin τ.rank → ℤ) (a b : Label τ) :
    dualTangent ((Polynomial.aeval (DualNumber.eps : DualNumber k)).comp
      (graphCurveCo φx φy ψ hx hy (pinnedWord τ (Polynomial k) α Polynomial.X)))
        (Ideal.Quotient.mk _ (glEntry k (Label τ) a b ⊗ₜ 1)) =
      pinnedE τ k α (Finsupp.single b 1) a := by
  have hε : ((Polynomial.aeval (DualNumber.eps : DualNumber k) :
      Polynomial k →ₐ[k] DualNumber k) : Polynomial k →+* DualNumber k) Polynomial.X =
        DualNumber.eps :=
    Polynomial.aeval_X _
  rw [dualTangent_graphCurveCo_mk, mapWord_pinnedWord, wordUnit_pinnedWord, hε,
    pinnedX_of_mul_self_eq_zero α DualNumber.eps_mul_eps, snd_one_add_eps_smul_apply,
    fst_apply_of_baseChange (baseChange_pinnedE _ α)]

theorem torusCurve_mk
    (i : Fin τ.rank) (a b : Label τ) :
    dualTangent ((torusDualPoint k).comp (graphCurveCo φx φy ψ hx hy
      (torusWord τ (TorusAffine k 1 0) i (torusUnit k 1 0 0))))
        (Ideal.Quotient.mk _ (glEntry k (Label τ) a b ⊗ₜ 1)) =
      tangentH τ k i (Finsupp.single b 1) a := by
  have hu : ((Units.map ((torusDualPoint k : TorusAffine k 1 0 →ₐ[k] DualNumber k) :
      TorusAffine k 1 0 →+* DualNumber k).toMonoidHom (torusUnit k 1 0 0) : (DualNumber k)ˣ) :
        DualNumber k) = 1 + DualNumber.eps := by
    simp [coe_torusUnit, torusDualPoint_torusCoord]
  rw [dualTangent_graphCurveCo_mk, mapWord_torusWord, wordUnit_torusWord,
    torusElt_of_eq_one_add i hu DualNumber.eps_mul_eps, snd_one_add_eps_smul_apply,
    fst_apply_of_baseChange (baseChange_tangentH _ i)]

end Curves

end CFSG.LieType.AlgebraicGroups
