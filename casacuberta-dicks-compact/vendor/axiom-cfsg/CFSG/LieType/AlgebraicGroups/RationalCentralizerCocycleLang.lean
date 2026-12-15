/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/AlgebraicGroups/RationalCentralizerCocycleLang.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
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
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramComorphism
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramRealized
public import CFSG.LieType.AlgebraicGroups.GLCoordBialgebra
public import CFSG.LieType.AlgebraicGroups.GLCoordDomain
public import CFSG.LieType.AlgebraicGroups.GLCoordHopf
public import CFSG.LieType.AlgebraicGroups.HopfTensorPoints
public import CFSG.LieType.AlgebraicGroups.InnerTwistDifferential
public import CFSG.LieType.AlgebraicGroups.RootWordRegular
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.AlgebraicGroups.TwistedOrbitSurjectivity
public import CFSG.LieType.AlgebraicGroups.ZariskiPoints
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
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
public import CFSG.LieType.Steinberg.Adjoint.Ops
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
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Frobenius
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

public noncomputable section

namespace CFSG.LieType.AlgebraicGroups

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley WithConv Topology

open scoped CFSG.ConvolutionPoints

section Lang

variable {τ : Tag} {k : Type} [Field k]

theorem mem_subgroupPoints_map_modGLPoint {H : Subgroup (ModGL τ k)}
    {y : GLCoord k (Label τ) →ₐ[k] k} :
    y ∈ subgroupPoints (H.map (modGLPoint τ k).toMonoidHom) ↔
      (modGLPoint τ k).symm (toConv y) ∈ H := by
  rw [subgroupPoints_map]
  constructor
  · rintro ⟨g, hg, rfl⟩
    rwa [toConv_ofConv, MulEquiv.symm_apply_apply]
  · intro h
    exact ⟨_, h, by simp only [MulEquiv.apply_symm_apply, ofConv_toConv]⟩

variable (p : ℕ) [Fact p.Prime] [CharP k p] [IsAlgClosed k]

theorem tangent_comp_quotientCo_frobTwistCoGL
    {e : ℕ} (he : 1 ≤ e) (Q : ModGL τ k)
    (Hp : Subgroup (WithConv (GLCoord k (Label τ) →ₐ[k] k)))
    (hφ : ∀ y ∈ subgroupPoints Hp, y.comp (frobTwistCoGL p e Q) ∈ subgroupPoints Hp)
    {Dt : (GLCoord k (Label τ) ⧸ subgroupIdeal Hp) →ₗ[k] k}
    (hDt : Dt ∈ tangentSpace k (GLCoord k (Label τ) ⧸ subgroupIdeal Hp)
      (Bialgebra.counitAlgHom k _)) :
    Dt ∘ₗ (quotientCo Hp (frobTwistCoGL p e Q) hφ).toLinearMap = 0 := by
  set π := Ideal.Quotient.mkₐ k (subgroupIdeal Hp)
  have hDπ : Dt ∘ₗ π.toLinearMap ∈
      tangentSpace k (GLCoord k (Label τ)) ((Bialgebra.counitAlgHom k _).comp π) :=
    (tangentMap π rfl ⟨Dt, hDt⟩).2
  have h0 := tangent_comp_frobCo p he hDπ
  refine LinearMap.ext fun b => ?_
  obtain ⟨a, rfl⟩ := Ideal.Quotient.mkₐ_surjective k _ b
  have h1 := congrArg (fun f : GLCoord k (Label τ) →ₗ[k] k =>
    f (innerCo (modGLPoint τ k Q) a)) h0
  simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, LinearMap.zero_apply] at h1
  rw [LinearMap.comp_apply, AlgHom.toLinearMap_apply, LinearMap.zero_apply]
  change Dt (quotientCo _ _ _ (π a)) = 0
  rw [← AlgHom.comp_apply (quotientCo _ _ _) π, quotientCo_comp_mkₐ, AlgHom.comp_apply,
    frobTwistCoGL, AlgHom.comp_apply]
  exact h1

theorem exists_eq_inv_mul_frobTwistGL
    {e : ℕ} (he : 1 ≤ e) (Q : ModGL τ k)
    {M : Subgroup (ModGL τ k)}
    (hM : IsConnectedAlgebraicSubgroup k (M.map (modGLPoint τ k).toMonoidHom))
    (hsm : Algebra.Smooth k
      (GLCoord k (Label τ) ⧸ subgroupIdeal (M.map (modGLPoint τ k).toMonoidHom)))
    (hMS : ∀ g ∈ M, frobTwistGL τ k p e Q g ∈ M) {m : ModGL τ k} (hm : m ∈ M) :
    ∃ z ∈ M, m = z⁻¹ * frobTwistGL τ k p e Q z := by
  set Mp := M.map (modGLPoint τ k).toMonoidHom with hMp
  have hφ : ∀ y ∈ subgroupPoints Mp, y.comp (frobTwistCoGL p e Q) ∈ subgroupPoints Mp := by
    intro y hy
    rw [mem_subgroupPoints_map_modGLPoint] at hy ⊢
    rw [modGLPoint_symm_comp_frobTwistCoGL]
    exact hMS _ hy
  have := hM.isReduced
  have := hM.connectedSpace
  let σ := bialgHomOfPointMul (quotientCo Mp (frobTwistCoGL p e Q) hφ)
    (quotientCo_pointMul Mp _ hφ (frobTwistCoGL_pointMul p e Q))
  let eM := (subgroupQuotientPointsEquiv Mp hM.pointsZero_eq).trans
    ((modGLPoint τ k).subgroupMap M).symm
  have heM : ∀ ψ, ((eM ψ : M) : ModGL τ k) =
      (modGLPoint τ k).symm (toConv (ψ.ofConv.comp (Ideal.Quotient.mkₐ k _))) := fun _ => rfl
  have hpm : ∀ ψ, ((eM (pointMap σ ψ) : M) : ModGL τ k) = frobTwistGL τ k p e Q (eM ψ) := by
    intro ψ
    rw [heM, heM, pointMap_apply, ofConv_toConv]
    have e1 : (ψ.ofConv.comp (σ : _ →ₐ[k] _)).comp (Ideal.Quotient.mkₐ k (subgroupIdeal Mp)) =
        (ψ.ofConv.comp (Ideal.Quotient.mkₐ k _)).comp (frobTwistCoGL p e Q) :=
      comp_quotientCo_comp_mkₐ Mp (frobTwistCoGL p e Q) hφ ψ.ofConv
    rw [e1]
    exact modGLPoint_symm_comp_frobTwistCoGL p e Q _
  obtain ⟨h, hh⟩ := exceptional_Lang_connected_twisted_orbit_surjectivity σ (le_refl 1)
    (fun Dt hDt => by
      rw [pow_one]
      exact tangent_comp_quotientCo_frobTwistCoGL p he Q Mp hφ hDt)
    (eM.symm ⟨m, hm⟩)
  refine ⟨eM h, (eM h).2, ?_⟩
  have h2 := congrArg (fun w => ((eM w : M) : ModGL τ k)) hh
  simp only [MulEquiv.apply_symm_apply, map_mul, map_inv, Subgroup.coe_mul,
    Subgroup.coe_inv] at h2
  rw [h2, hpm]

omit [IsAlgClosed k] in
theorem frobTwistGL_mem_of_connectedComponentIn
    (e : ℕ) (Q : ModGL τ k)
    {Z M : Subgroup (ModGL τ k)}
    (hM : IsConnectedAlgebraicSubgroup k (M.map (modGLPoint τ k).toMonoidHom))
    (hZM : connectedComponentIn (PrimeSpectrum.zeroLocus
        (subgroupIdeal (Z.map (modGLPoint τ k).toMonoidHom) : Set (GLCoord k (Label τ))))
        (pointSpec (1 : WithConv (GLCoord k (Label τ) →ₐ[k] k)).ofConv) =
      PrimeSpectrum.zeroLocus
        (subgroupIdeal (M.map (modGLPoint τ k).toMonoidHom) : Set (GLCoord k (Label τ))))
    (hMZ : ∀ g ∈ M, frobTwistGL τ k p e Q g ∈ Z) {g : ModGL τ k} (hg : g ∈ M) :
    frobTwistGL τ k p e Q g ∈ M := by
  set Mp := M.map (modGLPoint τ k).toMonoidHom
  set Zp := Z.map (modGLPoint τ k).toMonoidHom
  set φ := frobTwistCoGL p e Q
  set Y := PrimeSpectrum.comap (φ : GLCoord k (Label τ) →+* GLCoord k (Label τ)) ''
    (pointSpec '' subgroupPoints Mp)
  have hirr : IsIrreducible (pointSpec '' subgroupPoints Mp) :=
    PrimeSpectrum.isIrreducible_iff_vanishingIdeal_isPrime.2 hM.isPrime
  have hY : IsIrreducible Y := hirr.image _ (PrimeSpectrum.continuous_comap _).continuousOn
  have h1 : pointSpec (1 : WithConv (GLCoord k (Label τ) →ₐ[k] k)).ofConv ∈ Y := by
    refine ⟨pointSpec (1 : WithConv (GLCoord k (Label τ) →ₐ[k] k)).ofConv,
      ⟨_, Mp.one_mem, rfl⟩, ?_⟩
    rw [comap_pointSpec]
    congr 1
    exact congrArg ofConv (one_comp_of_pointMul φ (frobTwistCoGL_pointMul p e Q))
  have hYZ : Y ⊆ PrimeSpectrum.zeroLocus (subgroupIdeal Zp : Set (GLCoord k (Label τ))) := by
    rintro _ ⟨_, ⟨y, hy, rfl⟩, rfl⟩
    rw [comap_pointSpec, pointSpec_mem_zeroLocus]
    refine subset_pointsZero_pointsIdeal _ ?_
    rw [mem_subgroupPoints_map_modGLPoint] at hy ⊢
    rw [modGLPoint_symm_comp_frobTwistCoGL]
    exact hMZ _ hy
  have hYM := hY.2.isPreconnected.subset_connectedComponentIn h1 hYZ
  rw [hZM] at hYM
  have hy : (modGLPoint τ k g).ofConv ∈ subgroupPoints Mp := by
    rw [mem_subgroupPoints_map_modGLPoint, toConv_ofConv, MulEquiv.symm_apply_apply]
    exact hg
  have := hYM ⟨_, ⟨_, hy, rfl⟩, rfl⟩
  rw [comap_pointSpec, pointSpec_mem_zeroLocus, hM.pointsZero_eq,
    mem_subgroupPoints_map_modGLPoint, modGLPoint_symm_comp_frobTwistCoGL, toConv_ofConv,
    MulEquiv.symm_apply_apply] at this
  exact this

end Lang

end CFSG.LieType.AlgebraicGroups
