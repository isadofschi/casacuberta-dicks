/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/AlgebraicGroups/ExactAffineRealizationGroups.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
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
public import CFSG.LieType.AlgebraicGroups.GLCoordBialgebra
public import CFSG.LieType.AlgebraicGroups.GLCoordDomain
public import CFSG.LieType.AlgebraicGroups.GLCoordHopf
public import CFSG.LieType.AlgebraicGroups.GLCoordPoints
public import CFSG.LieType.AlgebraicGroups.HopfTensorPoints
public import CFSG.LieType.AlgebraicGroups.ReducedGroupSmooth
public import CFSG.LieType.AlgebraicGroups.RootWordRegular
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.AlgebraicGroups.ZariskiPoints
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.Open.OrderForm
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
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Ext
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
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.AlgebraicGeometry.Group.Affine
public import Mathlib.AlgebraicGeometry.Group.Smooth
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.IsAlgClosed.Basic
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
public import Mathlib.RingTheory.FiniteStability
public import Mathlib.RingTheory.FiniteType
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.HopfAlgebra.Convolution
public import Mathlib.RingTheory.HopfAlgebra.Quotient
public import Mathlib.RingTheory.HopfAlgebra.TensorProduct
public import Mathlib.RingTheory.Ideal.Quotient.Nilpotent
public import Mathlib.RingTheory.Jacobson.Ring
public import Mathlib.RingTheory.LocalRing.ResidueField.Ideal
public import Mathlib.RingTheory.Localization.Away.Basic
public import Mathlib.RingTheory.Localization.InvSubmonoid
public import Mathlib.RingTheory.MvPolynomial.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.RingTheory.RingHom.Smooth
public import Mathlib.RingTheory.SimpleModule.Basic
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
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.JacobsonSpace
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Vanishing
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.AlgebraicGroups

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley AlgebraicGeometry WithConv TensorProduct

open scoped CFSG.ConvolutionPoints

section Smooth

variable {k : Type} [Field k] [IsAlgClosed k] {A : Type} [CommRing A] [HopfAlgebra k A]
  [Algebra.FiniteType k A]

theorem IsConnectedAlgebraicSubgroup.smooth {H : Subgroup (WithConv (A →ₐ[k] k))}
    (h : IsConnectedAlgebraicSubgroup k H) :
    Algebra.Smooth k (A ⧸ subgroupIdeal H) ∧
      Smooth (Spec (CommRingCat.of (A ⧸ subgroupIdeal H)) ↘ Spec (CommRingCat.of k)) ∧
      IrreducibleSpace (PrimeSpectrum (A ⧸ subgroupIdeal H)) := by
  have := h.isReduced
  have := h.isDomain
  exact ⟨(smooth_of_hopfAlgebra_of_isReduced k _).1, (smooth_of_hopfAlgebra_of_isReduced k _).2,
    inferInstance⟩

end Smooth

section Adjoint

variable (τ : Tag) (k : Type) [Field k]

abbrev adjointPointSubgroup
    : Subgroup (WithConv (GLCoord k (Label τ) →ₐ[k] k)) :=
  (adjointGroup τ k).map (modGLPoint τ k).toMonoidHom

theorem transportPoints_modGLPoint :
    transportPoints (modGLPoint τ k) (adjointGroup τ k) =
      {y | (modGLPoint τ k).symm (toConv y) ∈ adjointGroup τ k} := by
  ext y
  constructor
  · rintro ⟨g, hg, rfl⟩
    rwa [Set.mem_ofPred_eq, toConv_ofConv, MulEquiv.symm_apply_apply]
  · intro h
    refine ⟨_, h, ?_⟩
    simp only [MulEquiv.apply_symm_apply, ofConv_toConv]

variable {τ k}

theorem adjointGroup_realization [IsAlgClosed k]
    (hcons : IsPointConstructible k
      {y : GLCoord k (Label τ) →ₐ[k] k | (modGLPoint τ k).symm (toConv y) ∈ adjointGroup τ k})
    (hirr : IsPointIrreducible k
      {y : GLCoord k (Label τ) →ₐ[k] k | (modGLPoint τ k).symm (toConv y) ∈ adjointGroup τ k}) :
    IsPointClosed k
        {y : GLCoord k (Label τ) →ₐ[k] k | (modGLPoint τ k).symm (toConv y) ∈ adjointGroup τ k} ∧
      IsConnectedAlgebraicSubgroup k (adjointPointSubgroup τ k) ∧
      Algebra.Smooth k (GLCoord k (Label τ) ⧸ subgroupIdeal (adjointPointSubgroup τ k)) ∧
      IrreducibleSpace
        (PrimeSpectrum (GLCoord k (Label τ) ⧸ subgroupIdeal (adjointPointSubgroup τ k))) ∧
      ∃ e : WithConv ((GLCoord k (Label τ) ⧸ subgroupIdeal (adjointPointSubgroup τ k)) →ₐ[k] k) ≃*
          adjointGroup τ k, ∀ φ,
        ((e φ : adjointGroup τ k) : ModGL τ k) =
          (modGLPoint τ k).symm (toConv (φ.ofConv.comp (Ideal.Quotient.mkₐ k _))) := by
  rw [← transportPoints_modGLPoint] at hcons hirr ⊢
  obtain ⟨hcl, h, he⟩ := isConnectedAlgebraicSubgroup_map (modGLPoint τ k) _ hcons hirr
  obtain ⟨hsm, -, hirrsp⟩ := h.smooth
  exact ⟨hcl, h, hsm, hirrsp, he⟩

end Adjoint

section Graph

variable {τ : Tag} {k : Type} [Field k] {M : ℕ}

@[expose] def graphSubgroup
    (ψ : adjointGroup τ k →* Matrix.GeneralLinearGroup (Fin M) k) :
    Subgroup (ModGL τ k × Matrix.GeneralLinearGroup (Fin M) k) :=
  ((adjointGroup τ k).subtype.prod ψ).range

theorem mem_graphSubgroup
    {ψ : adjointGroup τ k →* Matrix.GeneralLinearGroup (Fin M) k}
    {p : ModGL τ k × Matrix.GeneralLinearGroup (Fin M) k} :
    p ∈ graphSubgroup ψ ↔ ∃ g : adjointGroup τ k, ((g : ModGL τ k), ψ g) = p :=
  MonoidHom.mem_range

variable (τ k M) in
@[expose] def modGLPairPoint :
    ModGL τ k × Matrix.GeneralLinearGroup (Fin M) k ≃*
      WithConv (GLCoord k (Label τ) ⊗[k] GLCoord k (Fin M) →ₐ[k] k) :=
  ((modGLEquivGL τ k).prodCongr (MulEquiv.refl _)).trans glPairPointEquiv

theorem modGLPairPoint_apply
    (p : ModGL τ k × Matrix.GeneralLinearGroup (Fin M) k) :
    (modGLPairPoint τ k M p).ofConv =
      tensorPointEquiv ((modGLPoint τ k p.1).ofConv, (glPointEquiv p.2).ofConv) :=
  rfl

abbrev graphPointSubgroup
    (ψ : adjointGroup τ k →* Matrix.GeneralLinearGroup (Fin M) k) :
    Subgroup (WithConv (GLCoord k (Label τ) ⊗[k] GLCoord k (Fin M) →ₐ[k] k)) :=
  (graphSubgroup ψ).map (modGLPairPoint τ k M).toMonoidHom

theorem transportPoints_graphSubgroup
    (ψ : adjointGroup τ k →* Matrix.GeneralLinearGroup (Fin M) k) :
    transportPoints (modGLPairPoint τ k M) (graphSubgroup ψ) = Set.range fun g : adjointGroup τ k =>
      tensorPointEquiv ((modGLPoint τ k g).ofConv, (glPointEquiv (ψ g)).ofConv) := by
  ext y
  constructor
  · rintro ⟨_, ⟨g, rfl⟩, rfl⟩
    exact ⟨g, rfl⟩
  · rintro ⟨g, rfl⟩
    exact ⟨_, ⟨g, rfl⟩, rfl⟩

theorem graphSubgroup_realization [IsAlgClosed k]
    (ψ : adjointGroup τ k →* Matrix.GeneralLinearGroup (Fin M) k)
    (hcons : IsPointConstructible k (Set.range fun g : adjointGroup τ k =>
      tensorPointEquiv ((modGLPoint τ k g).ofConv, (glPointEquiv (ψ g)).ofConv)))
    (hirr : IsPointIrreducible k (Set.range fun g : adjointGroup τ k =>
      tensorPointEquiv ((modGLPoint τ k g).ofConv, (glPointEquiv (ψ g)).ofConv))) :
    IsPointClosed k (Set.range fun g : adjointGroup τ k =>
        tensorPointEquiv ((modGLPoint τ k g).ofConv, (glPointEquiv (ψ g)).ofConv)) ∧
      IsConnectedAlgebraicSubgroup k (graphPointSubgroup ψ) ∧
      Algebra.Smooth k
        (GLCoord k (Label τ) ⊗[k] GLCoord k (Fin M) ⧸ subgroupIdeal (graphPointSubgroup ψ)) ∧
      IrreducibleSpace (PrimeSpectrum
        (GLCoord k (Label τ) ⊗[k] GLCoord k (Fin M) ⧸ subgroupIdeal (graphPointSubgroup ψ))) ∧
      ∃ e : WithConv ((GLCoord k (Label τ) ⊗[k] GLCoord k (Fin M) ⧸
          subgroupIdeal (graphPointSubgroup ψ)) →ₐ[k] k) ≃* graphSubgroup ψ, ∀ φ,
        ((e φ : graphSubgroup ψ) : ModGL τ k × Matrix.GeneralLinearGroup (Fin M) k) =
          (modGLPairPoint τ k M).symm (toConv (φ.ofConv.comp (Ideal.Quotient.mkₐ k _))) := by
  rw [← transportPoints_graphSubgroup] at hcons hirr ⊢
  obtain ⟨hcl, h, he⟩ := isConnectedAlgebraicSubgroup_map (modGLPairPoint τ k M) _ hcons hirr
  obtain ⟨hsm, -, hirrsp⟩ := h.smooth
  exact ⟨hcl, h, hsm, hirrsp, he⟩

end Graph

end CFSG.LieType.AlgebraicGroups
