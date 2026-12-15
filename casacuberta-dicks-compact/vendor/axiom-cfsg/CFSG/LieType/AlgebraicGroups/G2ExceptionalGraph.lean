/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/AlgebraicGroups/G2ExceptionalGraph.lean`.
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
public import CFSG.LieType.AlgebraicGroups.G2ExceptionalComorphism
public import CFSG.LieType.AlgebraicGroups.GLCoordBialgebra
public import CFSG.LieType.AlgebraicGroups.GLCoordDomain
public import CFSG.LieType.AlgebraicGroups.GLCoordHopf
public import CFSG.LieType.AlgebraicGroups.GLCoordPoints
public import CFSG.LieType.AlgebraicGroups.HopfTensorPoints
public import CFSG.LieType.AlgebraicGroups.RootWordBruhatCover
public import CFSG.LieType.AlgebraicGroups.RootWordRegular
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.AlgebraicGroups.ZariskiPoints
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LangG2Tangent
public import CFSG.LieType.Chevalley.NativeHolds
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
public import CFSG.LieType.Steinberg.Adjoint.RankOneString
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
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

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley WithConv TensorProduct

open scoped CFSG.ConvolutionPoints

@[expose] def g2LabelEquiv
    : Label Tag.G2 ≃ Fin 14 :=
  (Equiv.ofBijective g2FixedBasis g2FixedBasis_bijective).symm

section Graph

variable {L : Type} [Field L]

variable (L) in
@[expose] def IsG2Exceptional
    (Φ : MulAut (adjointGroup Tag.G2 L)) : Prop :=
  ∀ c : L, Φ (xElement ⟨0, by decide⟩ c) = xElement ⟨1, by decide⟩ c ∧
    Φ (yElement ⟨0, by decide⟩ c) = yElement ⟨1, by decide⟩ c ∧
    Φ (xElement ⟨1, by decide⟩ c) = xElement ⟨0, by decide⟩ (c ^ 3) ∧
    Φ (yElement ⟨1, by decide⟩ c) = yElement ⟨0, by decide⟩ (c ^ 3)

@[expose] def g2GraphHom
    (Φ : MulAut (adjointGroup Tag.G2 L)) :
    adjointGroup Tag.G2 L →* Matrix.GeneralLinearGroup (Fin 14) L :=
  (glReindex g2LabelEquiv).toMonoidHom.comp
    ((modGLEquivGL Tag.G2 L).toMonoidHom.comp ((adjointGroup Tag.G2 L).subtype.comp Φ.toMonoidHom))

theorem g2GraphHom_apply
    (Φ : MulAut (adjointGroup Tag.G2 L)) (g : adjointGroup Tag.G2 L) :
    g2GraphHom Φ g =
      glReindex g2LabelEquiv (modGLEquivGL Tag.G2 L ((Φ g : adjointGroup Tag.G2 L) :
        ModGL Tag.G2 L)) :=
  rfl

@[expose] def g2LetterCurveCo
    (l : Letter Tag.G2) (n : ℕ) :
    GLCoord L (Fin 14) →ₐ[L] Polynomial L :=
  (unitCo L (letterUnit Tag.G2 (Polynomial L) l (Polynomial.X ^ n))).comp
    (glReindexCo g2LabelEquiv)

theorem toConv_aeval_comp_g2LetterCurveCo
    (l : Letter Tag.G2) (n : ℕ) (c : L) :
    toConv ((Polynomial.aeval c).comp (g2LetterCurveCo l n)) =
      glPointEquiv (glReindex g2LabelEquiv
        (modGLEquivGL Tag.G2 L (letterUnit Tag.G2 L l (c ^ n)))) := by
  have hb := baseChange_letterUnit ((Polynomial.aeval c : Polynomial L →ₐ[L] L) :
    Polynomial L →+* L) l (Polynomial.X ^ n)
  have h1 := comp_unitCo_of_baseChange (Polynomial.aeval c) _ _ hb
  rw [g2LetterCurveCo, ← AlgHom.comp_assoc, h1]
  apply glPointEquiv.symm.injective
  have hm : ∀ g : ModGL Tag.G2 L, modGLPoint Tag.G2 L g = glPointEquiv (modGLEquivGL Tag.G2 L g) :=
    fun _ => rfl
  rw [glPointEquiv_symm_comp_glReindexCo, toConv_ofConv, MulEquiv.symm_apply_apply, hm,
    MulEquiv.symm_apply_apply]
  congr 2
  simp

theorem g2GraphHom_regular_x
    {Φ : MulAut (adjointGroup Tag.G2 L)} (hΦ : IsG2Exceptional L Φ) :
    ∀ i, ∃ φ : GLCoord L (Fin 14) →ₐ[L] Polynomial L, ∀ c,
      toConv ((Polynomial.aeval c).comp φ) = glPointEquiv (g2GraphHom Φ (adjX Tag.G2 L i c)) := by
  intro i
  fin_cases i
  · refine ⟨g2LetterCurveCo (⟨1, by decide⟩, true) 1, fun c => ?_⟩
    rw [toConv_aeval_comp_g2LetterCurveCo, g2GraphHom_apply, pow_one]
    change _ = glPointEquiv (glReindex g2LabelEquiv (modGLEquivGL Tag.G2 L
      ((Φ (xElement ⟨0, by decide⟩ c) : adjointGroup Tag.G2 L) : ModGL Tag.G2 L)))
    rw [(hΦ c).1]
    rfl
  · refine ⟨g2LetterCurveCo (⟨0, by decide⟩, true) 3, fun c => ?_⟩
    rw [toConv_aeval_comp_g2LetterCurveCo, g2GraphHom_apply]
    change _ = glPointEquiv (glReindex g2LabelEquiv (modGLEquivGL Tag.G2 L
      ((Φ (xElement ⟨1, by decide⟩ c) : adjointGroup Tag.G2 L) : ModGL Tag.G2 L)))
    rw [(hΦ c).2.2.1]
    rfl

theorem g2GraphHom_regular_y
    {Φ : MulAut (adjointGroup Tag.G2 L)} (hΦ : IsG2Exceptional L Φ) :
    ∀ i, ∃ φ : GLCoord L (Fin 14) →ₐ[L] Polynomial L, ∀ c,
      toConv ((Polynomial.aeval c).comp φ) = glPointEquiv (g2GraphHom Φ (adjY Tag.G2 L i c)) := by
  intro i
  fin_cases i
  · refine ⟨g2LetterCurveCo (⟨1, by decide⟩, false) 1, fun c => ?_⟩
    rw [toConv_aeval_comp_g2LetterCurveCo, g2GraphHom_apply, pow_one]
    change _ = glPointEquiv (glReindex g2LabelEquiv (modGLEquivGL Tag.G2 L
      ((Φ (yElement ⟨0, by decide⟩ c) : adjointGroup Tag.G2 L) : ModGL Tag.G2 L)))
    rw [(hΦ c).2.1]
    rfl
  · refine ⟨g2LetterCurveCo (⟨0, by decide⟩, false) 3, fun c => ?_⟩
    rw [toConv_aeval_comp_g2LetterCurveCo, g2GraphHom_apply]
    change _ = glPointEquiv (glReindex g2LabelEquiv (modGLEquivGL Tag.G2 L
      ((Φ (yElement ⟨1, by decide⟩ c) : adjointGroup Tag.G2 L) : ModGL Tag.G2 L)))
    rw [(hΦ c).2.2.2]
    rfl

end Graph

section GraphEquiv

variable {τ : Tag} {k : Type} [Field k] {M : ℕ}

@[expose] def graphSubgroupEquiv
    (ψ : adjointGroup τ k →* Matrix.GeneralLinearGroup (Fin M) k) :
    adjointGroup τ k ≃* graphSubgroup ψ :=
  MonoidHom.ofInjective (f := (adjointGroup τ k).subtype.prod ψ)
    fun _ _ h => Subtype.ext (congrArg Prod.fst h)

theorem coe_graphSubgroupEquiv_symm
    (ψ : adjointGroup τ k →* Matrix.GeneralLinearGroup (Fin M) k) (γ : graphSubgroup ψ) :
    ((graphSubgroupEquiv ψ).symm γ : ModGL τ k) =
      (γ : ModGL τ k × Matrix.GeneralLinearGroup (Fin M) k).1 := by
  conv_rhs => rw [← (graphSubgroupEquiv ψ).apply_symm_apply γ]
  rfl

end GraphEquiv

section QuotientPoints

variable {k : Type} [Field k] [IsAlgClosed k] {A : Type} [CommRing A] [HopfAlgebra k A]
  [Algebra.FiniteType k A] {G : Type} [Group G]

@[expose] def mapQuotientPointsEquiv (E : G ≃* WithConv (A →ₐ[k] k)) (H : Subgroup G)
    (h : pointsZero k (subgroupIdeal (H.map E.toMonoidHom)) =
      subgroupPoints (H.map E.toMonoidHom)) :
    WithConv ((A ⧸ subgroupIdeal (H.map E.toMonoidHom)) →ₐ[k] k) ≃* H :=
  (subgroupQuotientPointsEquiv _ h).trans (E.subgroupMap H).symm

theorem coe_mapQuotientPointsEquiv (E : G ≃* WithConv (A →ₐ[k] k)) (H : Subgroup G)
    (h : pointsZero k (subgroupIdeal (H.map E.toMonoidHom)) =
      subgroupPoints (H.map E.toMonoidHom))
    (φ : WithConv ((A ⧸ subgroupIdeal (H.map E.toMonoidHom)) →ₐ[k] k)) :
    ((mapQuotientPointsEquiv E H h φ : H) : G) =
      E.symm (toConv (φ.ofConv.comp (Ideal.Quotient.mkₐ k _))) :=
  rfl

end QuotientPoints

section Projection

variable {L : Type} [Field L]

theorem tmul_one_mem_subgroupIdeal_graph
    (Φ : MulAut (adjointGroup Tag.G2 L))
    {a : GLCoord L (Label Tag.G2)} (ha : a ∈ subgroupIdeal (adjointPointSubgroup Tag.G2 L)) :
    a ⊗ₜ (1 : GLCoord L (Fin 14)) ∈ subgroupIdeal (graphPointSubgroup (g2GraphHom Φ)) := by
  refine mem_pointsIdeal.2 fun y hy => ?_
  rw [subgroupPoints_map, transportPoints_graphSubgroup] at hy
  obtain ⟨g, rfl⟩ := hy
  rw [tensorPointEquiv_tmul, map_one, mul_one]
  refine mem_pointsIdeal.1 ha _ ((mem_subgroupPoints_adjointPointSubgroup Tag.G2 L).2 ?_)
  rw [toConv_ofConv, MulEquiv.symm_apply_apply]
  exact g.2

variable [IsAlgClosed L]

variable (L) in
abbrev g2GraphCoord
    (Φ : MulAut (adjointGroup Tag.G2 L)) : Type :=
  GLCoord L (Label Tag.G2) ⊗[L] GLCoord L (Fin 14) ⧸
    subgroupIdeal (graphPointSubgroup (g2GraphHom Φ))

theorem g2Graph_realization
    {Φ : MulAut (adjointGroup Tag.G2 L)} (hΦ : IsG2Exceptional L Φ) :
    IsPointClosed L (graphPoints Tag.G2 L (g2GraphHom Φ)) ∧
      IsConnectedAlgebraicSubgroup L (graphPointSubgroup (g2GraphHom Φ)) ∧
      Algebra.Smooth L (g2GraphCoord L Φ) ∧ IrreducibleSpace (PrimeSpectrum (g2GraphCoord L Φ)) :=
  let h := (exceptional_Lang_exact_affine_group_realization L Tag.G2).2 14 (g2GraphHom Φ)
    (g2GraphHom_regular_x hΦ) (g2GraphHom_regular_y hΦ)
  ⟨h.1, h.2.1, h.2.2.1, h.2.2.2.1⟩

@[expose] def g2GraphPointEquiv
    {Φ : MulAut (adjointGroup Tag.G2 L)}
    (hΦ : IsG2Exceptional L Φ) : WithConv (g2GraphCoord L Φ →ₐ[L] L) ≃* adjointGroup Tag.G2 L :=
  (mapQuotientPointsEquiv (modGLPairPoint Tag.G2 L 14) (graphSubgroup (g2GraphHom Φ))
    (g2Graph_realization hΦ).2.1.pointsZero_eq).trans (graphSubgroupEquiv _).symm

theorem coe_g2GraphPointEquiv
    {Φ : MulAut (adjointGroup Tag.G2 L)} (hΦ : IsG2Exceptional L Φ)
    (z : WithConv (g2GraphCoord L Φ →ₐ[L] L)) :
    (g2GraphPointEquiv hΦ z : ModGL Tag.G2 L) = (modGLPoint Tag.G2 L).symm
      (toConv ((z.ofConv.comp (Ideal.Quotient.mkₐ L _)).comp
        Algebra.TensorProduct.includeLeft)) := by
  rw [g2GraphPointEquiv, MulEquiv.trans_apply, coe_graphSubgroupEquiv_symm,
    coe_mapQuotientPointsEquiv]
  rfl

@[expose] def g2GraphProjCo
    (Φ : MulAut (adjointGroup Tag.G2 L)) :
    realizedCoord Tag.G2 L →ₐc[L] g2GraphCoord L Φ :=
  bialgHomQuotientLift (subgroupIdeal (adjointPointSubgroup Tag.G2 L))
    ((Bialgebra.Quotient.mkBialgHom (subgroupIdeal (graphPointSubgroup (g2GraphHom Φ)))).comp
      (includeLeftBialgHom L (GLCoord L (Label Tag.G2)) (GLCoord L (Fin 14))))
    (fun a ha => by
      rw [BialgHom.comp_apply, includeLeftBialgHom_apply]
      exact Ideal.Quotient.eq_zero_iff_mem.2 (tmul_one_mem_subgroupIdeal_graph Φ ha))

theorem g2GraphProjCo_mk
    (Φ : MulAut (adjointGroup Tag.G2 L)) (a : GLCoord L (Label Tag.G2)) :
    g2GraphProjCo Φ (Ideal.Quotient.mk _ a) = Ideal.Quotient.mk _ (a ⊗ₜ 1) := by
  rw [g2GraphProjCo, bialgHomQuotientLift_mk, BialgHom.comp_apply, includeLeftBialgHom_apply]
  rfl

theorem g2GraphProjCo_comp_mkₐ
    (Φ : MulAut (adjointGroup Tag.G2 L)) :
    (g2GraphProjCo Φ : realizedCoord Tag.G2 L →ₐ[L] g2GraphCoord L Φ).comp
        (Ideal.Quotient.mkₐ L _) =
      (Ideal.Quotient.mkₐ L _).comp Algebra.TensorProduct.includeLeft :=
  AlgHom.ext fun a => g2GraphProjCo_mk Φ a

theorem realizedPointEquiv_comp_g2GraphProjCo
    {Φ : MulAut (adjointGroup Tag.G2 L)}
    (hΦ : IsG2Exceptional L Φ) (z : WithConv (g2GraphCoord L Φ →ₐ[L] L)) :
    realizedPointEquiv Tag.G2 L
        (toConv (z.ofConv.comp (g2GraphProjCo Φ : realizedCoord Tag.G2 L →ₐ[L] _))) =
      g2GraphPointEquiv hΦ z := by
  apply Subtype.ext
  rw [coe_realizedPointEquiv, coe_g2GraphPointEquiv, ofConv_toConv, AlgHom.comp_assoc,
    g2GraphProjCo_comp_mkₐ, AlgHom.comp_assoc]

theorem bijective_g2GraphProjCo_points
    {Φ : MulAut (adjointGroup Tag.G2 L)}
    (hΦ : IsG2Exceptional L Φ) :
    Function.Bijective fun z : WithConv (g2GraphCoord L Φ →ₐ[L] L) =>
      toConv (z.ofConv.comp (g2GraphProjCo Φ : realizedCoord Tag.G2 L →ₐ[L] _)) := by
  have h : (fun z : WithConv (g2GraphCoord L Φ →ₐ[L] L) =>
      toConv (z.ofConv.comp (g2GraphProjCo Φ : realizedCoord Tag.G2 L →ₐ[L] _))) =
      (realizedPointEquiv Tag.G2 L).symm ∘ g2GraphPointEquiv hΦ := by
    funext z
    rw [Function.comp_apply, ← realizedPointEquiv_comp_g2GraphProjCo hΦ,
      MulEquiv.symm_apply_apply]
  rw [h]
  exact (realizedPointEquiv Tag.G2 L).symm.bijective.comp (g2GraphPointEquiv hΦ).bijective

end Projection

end CFSG.LieType.AlgebraicGroups
