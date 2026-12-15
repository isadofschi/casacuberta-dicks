/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/AlgebraicGroups/G2ExceptionalRegularity.lean`.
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
public import CFSG.LieType.AlgebraicGroups.AffinePointGeometry
public import CFSG.LieType.AlgebraicGroups.BijectiveTangentIsomorphism
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupGL
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupIdeal
public import CFSG.LieType.AlgebraicGroups.ConvolutionPoints
public import CFSG.LieType.AlgebraicGroups.ExactAffineRealizationGroups
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagram
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramComorphism
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramRealized
public import CFSG.LieType.AlgebraicGroups.G2ExceptionalComorphism
public import CFSG.LieType.AlgebraicGroups.G2ExceptionalGraph
public import CFSG.LieType.AlgebraicGroups.G2ExceptionalProjection
public import CFSG.LieType.AlgebraicGroups.GLCoordBialgebra
public import CFSG.LieType.AlgebraicGroups.GLCoordDomain
public import CFSG.LieType.AlgebraicGroups.GLCoordHopf
public import CFSG.LieType.AlgebraicGroups.GLCoordPoints
public import CFSG.LieType.AlgebraicGroups.HopfTensorPoints
public import CFSG.LieType.AlgebraicGroups.InnerTwistDifferential
public import CFSG.LieType.AlgebraicGroups.RootWordRegular
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeHolds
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
public import Mathlib.RingTheory.RingHom.FaithfullyFlat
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
public import Mathlib.RingTheory.Unramified.Basic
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

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree WithConv TensorProduct

open scoped CFSG.ConvolutionPoints

section Points

variable {L : Type} [Field L] [CharP L 3]

theorem g2Exceptional_comp_self
    {Φ : MulAut (adjointGroup Tag.G2 L)}
    (hΦ : IsG2Exceptional L Φ) :
    Φ.toMonoidHom.comp Φ.toMonoidHom = frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1) := by
  refine adjointGroup_hom_ext (fun i c => ?_) (fun i c => ?_)
  · fin_cases i
    · show Φ (Φ (xElement ⟨0, by decide⟩ c)) =
        frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1) (xElement ⟨0, by decide⟩ c)
      rw [(hΦ c).1, (hΦ c).2.2.1, frobeniusTwist_xElement]
      simp only [iterateFrobenius_def, pow_one]
    · show Φ (Φ (xElement ⟨1, by decide⟩ c)) =
        frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1) (xElement ⟨1, by decide⟩ c)
      rw [(hΦ c).2.2.1, (hΦ (c ^ 3)).1, frobeniusTwist_xElement]
      simp only [iterateFrobenius_def, pow_one]
  · fin_cases i
    · show Φ (Φ (yElement ⟨0, by decide⟩ c)) =
        frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1) (yElement ⟨0, by decide⟩ c)
      rw [(hΦ c).2.1, (hΦ c).2.2.2, frobeniusTwist_yElement]
      simp only [iterateFrobenius_def, pow_one]
    · show Φ (Φ (yElement ⟨1, by decide⟩ c)) =
        frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1) (yElement ⟨1, by decide⟩ c)
      rw [(hΦ c).2.2.2, (hΦ (c ^ 3)).2.1, frobeniusTwist_yElement]
      simp only [iterateFrobenius_def, pow_one]

theorem g2Exceptional_comm_frobeniusTwist
    {Φ : MulAut (adjointGroup Tag.G2 L)}
    (hΦ : IsG2Exceptional L Φ) :
    Φ.toMonoidHom.comp (frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1)) =
      (frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1)).comp Φ.toMonoidHom := by
  refine adjointGroup_hom_ext (fun i c => ?_) (fun i c => ?_)
  · fin_cases i
    · show Φ (frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1) (xElement ⟨0, by decide⟩ c)) =
        frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1) (Φ (xElement ⟨0, by decide⟩ c))
      rw [frobeniusTwist_xElement, (hΦ (iterateFrobenius L 3 1 c)).1, (hΦ c).1,
        frobeniusTwist_xElement]
    · show Φ (frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1) (xElement ⟨1, by decide⟩ c)) =
        frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1) (Φ (xElement ⟨1, by decide⟩ c))
      rw [frobeniusTwist_xElement, (hΦ (iterateFrobenius L 3 1 c)).2.2.1, (hΦ c).2.2.1,
        frobeniusTwist_xElement]
      simp only [iterateFrobenius_def, pow_one]
  · fin_cases i
    · show Φ (frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1) (yElement ⟨0, by decide⟩ c)) =
        frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1) (Φ (yElement ⟨0, by decide⟩ c))
      rw [frobeniusTwist_yElement, (hΦ (iterateFrobenius L 3 1 c)).2.1, (hΦ c).2.1,
        frobeniusTwist_yElement]
    · show Φ (frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1) (yElement ⟨1, by decide⟩ c)) =
        frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1) (Φ (yElement ⟨1, by decide⟩ c))
      rw [frobeniusTwist_yElement, (hΦ (iterateFrobenius L 3 1 c)).2.2.2, (hΦ c).2.2.2,
        frobeniusTwist_yElement]
      simp only [iterateFrobenius_def, pow_one]

end Points

section Second

variable {L : Type} [Field L] [IsAlgClosed L]

omit [IsAlgClosed L] in
theorem snd_modGLPairPoint_symm {τ : Tag} {M : ℕ}
    (y : WithConv (GLCoord L (Label τ) ⊗[L] GLCoord L (Fin M) →ₐ[L] L)) :
    ((modGLPairPoint τ L M).symm y).2 =
      glPointEquiv.symm (toConv (y.ofConv.comp Algebra.TensorProduct.includeRight)) :=
  rfl

@[expose] def g2GraphSndCoGL
    (Φ : MulAut (adjointGroup Tag.G2 L)) :
    GLCoord L (Label Tag.G2) →ₐ[L] g2GraphCoord L Φ :=
  ((Ideal.Quotient.mkₐ L _).comp Algebra.TensorProduct.includeRight).comp
    (glReindexCo g2LabelEquiv.symm)

theorem toConv_comp_g2GraphSndCoGL
    {Φ : MulAut (adjointGroup Tag.G2 L)}
    (hΦ : IsG2Exceptional L Φ) (w : g2GraphCoord L Φ →ₐ[L] L) :
    toConv (w.comp (g2GraphSndCoGL Φ)) =
      modGLPoint Tag.G2 L (Φ (g2GraphPointEquiv hΦ (toConv w))) := by
  have h2 : glPointEquiv.symm (toConv ((w.comp (Ideal.Quotient.mkₐ L _)).comp
      Algebra.TensorProduct.includeRight)) = g2GraphHom Φ (g2GraphPointEquiv hΦ (toConv w)) :=
    congrArg Prod.snd (modGLPairPoint_symm_g2Graph hΦ (toConv w))
  have hm : ∀ g : ModGL Tag.G2 L,
      modGLPoint Tag.G2 L g = glPointEquiv (modGLEquivGL Tag.G2 L g) := fun _ => rfl
  apply glPointEquiv.symm.injective
  rw [g2GraphSndCoGL, ← AlgHom.comp_assoc, ← AlgHom.comp_assoc,
    glPointEquiv_symm_comp_glReindexCo, h2, g2GraphHom_apply, glReindex_symm_glReindex, hm,
    MulEquiv.symm_apply_apply]

theorem comp_g2GraphSndCoGL_mem
    {Φ : MulAut (adjointGroup Tag.G2 L)}
    (hΦ : IsG2Exceptional L Φ) (w : g2GraphCoord L Φ →ₐ[L] L) :
    w.comp (g2GraphSndCoGL Φ) ∈ subgroupPoints (adjointPointSubgroup Tag.G2 L) := by
  rw [mem_subgroupPoints_adjointPointSubgroup, toConv_comp_g2GraphSndCoGL hΦ,
    MulEquiv.symm_apply_apply]
  exact (Φ _).2

@[expose] def g2GraphSndCo0
    {Φ : MulAut (adjointGroup Tag.G2 L)} (hΦ : IsG2Exceptional L Φ) :
    realizedCoord Tag.G2 L →ₐ[L] g2GraphCoord L Φ :=
  haveI := (g2Graph_realization hΦ).2.1.finiteType
  haveI := (g2Graph_realization hΦ).2.1.isReduced
  liftOfPoints _ (g2GraphSndCoGL Φ) (comp_g2GraphSndCoGL_mem hΦ)

theorem realizedPointEquiv_comp_g2GraphSndCo0
    {Φ : MulAut (adjointGroup Tag.G2 L)}
    (hΦ : IsG2Exceptional L Φ) (w : WithConv (g2GraphCoord L Φ →ₐ[L] L)) :
    realizedPointEquiv Tag.G2 L (toConv (w.ofConv.comp (g2GraphSndCo0 hΦ))) =
      Φ (g2GraphPointEquiv hΦ w) := by
  have := (g2Graph_realization hΦ).2.1.finiteType
  have := (g2Graph_realization hΦ).2.1.isReduced
  have h : (g2GraphSndCo0 hΦ).comp (Ideal.Quotient.mkₐ L _) = g2GraphSndCoGL Φ :=
    liftOfPoints_comp_mkₐ _ _ _
  apply Subtype.ext
  rw [coe_realizedPointEquiv, ofConv_toConv, AlgHom.comp_assoc, h, toConv_comp_g2GraphSndCoGL hΦ,
    toConv_ofConv, MulEquiv.symm_apply_apply]

@[expose] def g2GraphSndCo
    {Φ : MulAut (adjointGroup Tag.G2 L)} (hΦ : IsG2Exceptional L Φ) :
    realizedCoord Tag.G2 L →ₐc[L] g2GraphCoord L Φ :=
  haveI := (g2Graph_realization hΦ).2.1.finiteType
  haveI := (g2Graph_realization hΦ).2.1.isReduced
  bialgHomOfPointMulTo (g2GraphSndCo0 hΦ) fun y z => by
    apply (realizedPointEquiv Tag.G2 L).injective
    rw [map_mul, realizedPointEquiv_comp_g2GraphSndCo0, realizedPointEquiv_comp_g2GraphSndCo0,
      realizedPointEquiv_comp_g2GraphSndCo0, map_mul, map_mul]

theorem realizedPointEquiv_comp_g2GraphSndCo
    {Φ : MulAut (adjointGroup Tag.G2 L)}
    (hΦ : IsG2Exceptional L Φ) (w : WithConv (g2GraphCoord L Φ →ₐ[L] L)) :
    realizedPointEquiv Tag.G2 L
        (toConv (w.ofConv.comp (g2GraphSndCo hΦ : realizedCoord Tag.G2 L →ₐ[L] _))) =
      Φ (g2GraphPointEquiv hΦ w) :=
  realizedPointEquiv_comp_g2GraphSndCo0 hΦ w

end Second


theorem pointMap_mul {k : Type} [Field k] {A : Type} [CommRing A] [HopfAlgebra k A]
    (σ₁ σ₂ : A →ₐc[k] A) (φ : WithConv (A →ₐ[k] k)) :
    pointMap (σ₁ * σ₂) φ = pointMap σ₂ (pointMap σ₁ φ) :=
  rfl

theorem exceptional_Lang_G2_exceptional_map_regularity
    (L : Type) [Field L] [IsAlgClosed L]
    [CharP L 3] (Φ : MulAut (adjointGroup Tag.G2 L)) (hΦ : IsG2Exceptional L Φ) :
    ∃ σ : realizedCoord Tag.G2 L →ₐc[L] realizedCoord Tag.G2 L,
      (∀ φ, realizedPointEquiv Tag.G2 L (pointMap σ φ) = Φ (realizedPointEquiv Tag.G2 L φ)) ∧
      (∀ σ' : realizedCoord Tag.G2 L →ₐc[L] realizedCoord Tag.G2 L,
        (∀ φ, realizedPointEquiv Tag.G2 L (pointMap σ' φ) = Φ (realizedPointEquiv Tag.G2 L φ)) →
          σ' = σ) ∧
      (∃ Fr : realizedCoord Tag.G2 L →ₐc[L] realizedCoord Tag.G2 L,
        ∀ φ, (realizedPointEquiv Tag.G2 L (pointMap Fr φ) : ModGL Tag.G2 L) =
          Units.map (entrywiseHom (iterateFrobenius L 3 1)) (realizedPointEquiv Tag.G2 L φ)) ∧
      ∀ Fr : realizedCoord Tag.G2 L →ₐc[L] realizedCoord Tag.G2 L,
        (∀ φ, (realizedPointEquiv Tag.G2 L (pointMap Fr φ) : ModGL Tag.G2 L) =
          Units.map (entrywiseHom (iterateFrobenius L 3 1)) (realizedPointEquiv Tag.G2 L φ)) →
        σ * σ = Fr ∧ σ * Fr = Fr * σ ∧
        ∀ a : ℕ, (Fr ^ a * σ) * (Fr ^ a * σ) = Fr ^ (2 * a + 1) ∧
          ∀ D ∈ tangentSpace L (realizedCoord Tag.G2 L) (Bialgebra.counitAlgHom L _),
            D ∘ₗ (((Fr ^ a * σ) * (Fr ^ a * σ) : realizedCoord Tag.G2 L →ₐc[L] _) :
              realizedCoord Tag.G2 L →ₐ[L] realizedCoord Tag.G2 L).toLinearMap = 0 := by
  have hG := isConnectedAlgebraicSubgroup_adjointPointSubgroup Tag.G2 L
  have hΓ := g2Graph_realization hΦ
  have := hG.finiteType
  have := hΓ.2.1.finiteType
  have := hΓ.2.2.1
  obtain ⟨-, -, -, hpt, htan, -, -⟩ :=
    exceptional_Lang_G2_exceptional_graph_tangent_projection L Φ hΦ
  obtain ⟨ψ, hψ, -⟩ := exceptional_Lang_bijective_tangent_group_map_isomorphism
    (g2GraphProjCo Φ) hpt htan
  have hdet : ∀ σ₁ σ₂ : realizedCoord Tag.G2 L →ₐc[L] realizedCoord Tag.G2 L,
      (∀ φ, realizedPointEquiv Tag.G2 L (pointMap σ₁ φ) =
        realizedPointEquiv Tag.G2 L (pointMap σ₂ φ)) → σ₁ = σ₂ := by
    intro σ₁ σ₂ h
    have h' : (σ₁ : realizedCoord Tag.G2 L →ₐ[L] realizedCoord Tag.G2 L) = σ₂ :=
      (exceptional_Lang_affine_point_and_product_geometry L).2.2.2.2.1 _ _ _ _ fun x =>
        congrArg ofConv ((realizedPointEquiv Tag.G2 L).injective (h (toConv x)))
    exact BialgHom.ext fun x => DFunLike.congr_fun h' x
  have hσ : ∀ φ, realizedPointEquiv Tag.G2 L (pointMap (ψ.comp (g2GraphSndCo hΦ)) φ) =
      Φ (realizedPointEquiv Tag.G2 L φ) := by
    intro φ
    have hw : g2GraphPointEquiv hΦ (toConv (φ.ofConv.comp (ψ : g2GraphCoord L Φ →ₐ[L] _))) =
        realizedPointEquiv Tag.G2 L φ := by
      rw [← realizedPointEquiv_comp_g2GraphProjCo hΦ, ofConv_toConv]
      congr 2
      exact AlgHom.ext fun x => congrArg φ.ofConv (DFunLike.congr_fun hψ x)
    rw [← hw, ← realizedPointEquiv_comp_g2GraphSndCo hΦ, ofConv_toConv]
    rfl
  obtain ⟨σF, hσF, hdF, -⟩ :=
    (exceptional_Lang_ordinary_Frobenius_diagram_morphisms 3 L).1 Tag.G2 1 le_rfl
  refine ⟨ψ.comp (g2GraphSndCo hΦ), hσ, fun σ' h => hdet _ _ fun φ => (h φ).trans (hσ φ).symm,
    ⟨σF, hσF⟩, fun Fr hFr => ?_⟩
  set σ := ψ.comp (g2GraphSndCo hΦ)
  have hFr' : ∀ φ, realizedPointEquiv Tag.G2 L (pointMap Fr φ) =
      frobeniusTwist Tag.G2 L (iterateFrobenius L 3 1) (realizedPointEquiv Tag.G2 L φ) :=
    fun φ => Subtype.ext (hFr φ)
  have hFrF : Fr = σF := hdet _ _ fun φ => Subtype.ext ((hFr φ).trans (hσF φ).symm)
  have hsq : σ * σ = Fr := hdet _ _ fun φ => by
    rw [pointMap_mul, hσ, hσ, hFr']
    exact DFunLike.congr_fun (g2Exceptional_comp_self hΦ) _
  have hcomm : σ * Fr = Fr * σ := hdet _ _ fun φ => by
    rw [pointMap_mul, pointMap_mul, hFr', hσ, hσ, hFr']
    exact (DFunLike.congr_fun (g2Exceptional_comm_frobeniusTwist hΦ) _).symm
  have hpow : ∀ a : ℕ, (Fr ^ a * σ) * (Fr ^ a * σ) = Fr ^ (2 * a + 1) := fun a => by
    have hc : σ * Fr ^ a = Fr ^ a * σ := (Commute.pow_right hcomm a).eq
    calc (Fr ^ a * σ) * (Fr ^ a * σ) = Fr ^ a * (σ * Fr ^ a) * σ := by
          simp only [mul_assoc]
      _ = Fr ^ a * (Fr ^ a * σ) * σ := by rw [hc]
      _ = Fr ^ (a + a) * (σ * σ) := by rw [pow_add]; simp only [mul_assoc]
      _ = Fr ^ (2 * a + 1) := by rw [hsq, ← pow_succ, two_mul]
  refine ⟨hsq, hcomm, fun a => ⟨hpow a, fun D hD => ?_⟩⟩
  rw [hpow, pow_succ', hFrF]
  change D ∘ₗ ((σF : realizedCoord Tag.G2 L →ₐ[L] _).comp
    ((σF ^ (2 * a) : realizedCoord Tag.G2 L →ₐc[L] _) :
      realizedCoord Tag.G2 L →ₐ[L] _)).toLinearMap = 0
  rw [AlgHom.comp_toLinearMap, ← LinearMap.comp_assoc, hdF D hD, LinearMap.zero_comp]

end CFSG.LieType.AlgebraicGroups
