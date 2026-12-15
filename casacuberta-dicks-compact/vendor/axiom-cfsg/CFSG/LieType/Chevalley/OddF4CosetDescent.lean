/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/OddF4CosetDescent.lean`.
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
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.LangNormOneDescent
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.AlgebraicGroups.AllCharacteristicLang
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupGL
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupIdeal
public import CFSG.LieType.AlgebraicGroups.ConvolutionPoints
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramComorphism
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramRealized
public import CFSG.LieType.AlgebraicGroups.GLCoordBialgebra
public import CFSG.LieType.AlgebraicGroups.GLCoordDomain
public import CFSG.LieType.AlgebraicGroups.GLCoordHopf
public import CFSG.LieType.AlgebraicGroups.HopfTensorPoints
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.Chevalley.AdjointCenter
public import CFSG.LieType.Chevalley.ChevalleyFrobeniusFixedNormalizer
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.E6CanonicalFieldGraphFixed
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedF4GroupRestriction
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.IntrinsicSimplePairs
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddF4G2AutomorphismNormalForm
public import CFSG.LieType.Chevalley.OppositeBorel
public import CFSG.LieType.Chevalley.RootCharacterConjugation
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
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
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
public import CFSG.LocalAnalysis.ComponentInitial.BasicFacts
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.FieldFiniteAutomorphism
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
public import Mathlib.Algebra.BigOperators.Group.List.Defs
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Frobenius
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Ext
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Submonoid.Operations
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
public import Mathlib.Data.Finset.Attr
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

public noncomputable section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LocalAnalysis.ComponentInitial CFSG.LieType.AlgebraicGroups
open CFSG.GroupTheory

theorem conj_mul_pow {C : Type*} [Group C] (x : C) (T : MulAut C) (n : ℕ) :
    (MulAut.conj x * T) ^ n =
      MulAut.conj (((List.range n).map fun i => (T ^ i) x).prod) * T ^ n := by
  induction n with
  | zero => simp
  | succ n ih =>
    have hT : T ^ n * MulAut.conj x = MulAut.conj ((T ^ n) x) * T ^ n := by
      ext u
      simp [MulAut.conj_apply, map_mul, map_inv]
    rw [pow_succ, ih, List.range_succ, List.map_append, List.prod_append, List.map_singleton,
      List.prod_singleton, map_mul, mul_assoc, ← mul_assoc (T ^ n), hT, pow_succ]
    simp only [mul_assoc]

section Entrywise

variable {τ : Tag} {K : Type} [Field K]

theorem entrywiseAdjointAut_mul
    (σ σ' : K ≃+* K) :
    entrywiseAdjointAut τ (σ * σ') = entrywiseAdjointAut τ σ * entrywiseAdjointAut τ σ' := by
  have hσ : (σ * σ').toRingHom = σ.toRingHom.comp σ'.toRingHom := RingHom.ext fun _ => rfl
  refine MulEquiv.ext fun g => Subtype.ext (Units.ext ?_)
  rw [MulAut.mul_apply, coe_entrywiseAdjointAut, coe_entrywiseAdjointAut,
    coe_entrywiseAdjointAut, Units.coe_map, Units.coe_map, Units.coe_map, hσ]
  exact (entrywise_entrywise (R := K) _ _ _).symm

theorem entrywiseAdjointAut_one
    : entrywiseAdjointAut τ (1 : K ≃+* K) = 1 := by
  have h1 : (1 : K ≃+* K).toRingHom = RingHom.id K := RingHom.ext fun _ => rfl
  refine MulEquiv.ext fun g => Subtype.ext (Units.ext ?_)
  rw [coe_entrywiseAdjointAut, MulAut.one_apply, Units.coe_map, h1]
  exact entrywise_id (R := K) _

@[expose] def entrywiseAdjointAutHom
    : (K ≃+* K) →* MulAut (adjointGroup τ K) where
  toFun := entrywiseAdjointAut τ
  map_one' := entrywiseAdjointAut_one
  map_mul' := entrywiseAdjointAut_mul

theorem entrywiseAdjointAut_pow
    (σ : K ≃+* K) (n : ℕ) :
    entrywiseAdjointAut τ (σ ^ n) = entrywiseAdjointAut τ σ ^ n :=
  map_pow (entrywiseAdjointAutHom (τ := τ)) σ n

theorem units_map_entrywiseHom_eq_baseChangeGL
    (σ : K →+* K) (g : ModGL τ K) :
    Units.map (entrywiseHom σ) g = baseChangeGL σ g :=
  Units.ext ((baseChange_entrywise σ _).unique (baseChange_baseChangeEnd σ _))

end Entrywise

theorem ringEquiv_pow_apply {K : Type} [Field K] (T : K ≃+* K) (n : ℕ) (c : K) :
    (T ^ n) c = (⇑T)^[n] c := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [pow_succ', Function.iterate_succ_apply', ← ih]
    rfl

theorem exists_conj_eq_entrywiseAdjointAut
    (τ : Tag) {ℓ f e p : ℕ} [Fact ℓ.Prime] (K : Type)
    [Field K] [Finite K] [CharP K ℓ] (hK : Nat.card K = ℓ ^ f) (he : 1 ≤ e) (hp : 1 ≤ p)
    (hep : e * p = f) (T : K ≃+* K) (hT : ∀ c, T c = c ^ (ℓ ^ e)) (L : Type) [Field L]
    [Algebra K L] [IsAlgClosure K L] (x : adjointGroup τ K)
    (hβp : (MulAut.conj x * entrywiseAdjointAut τ T) ^ p = 1) :
    ∃ δ : MulAut (adjointGroup τ K),
      δ * (MulAut.conj x * entrywiseAdjointAut τ T) * δ⁻¹ = entrywiseAdjointAut τ T := by
  classical
  have : Fintype K := Fintype.ofFinite K
  have : IsAlgClosed L := IsAlgClosure.isAlgClosed K
  have : CharP L ℓ := charP_of_injective_algebraMap (algebraMap K L).injective ℓ
  have hTp : T ^ p = 1 := by
    refine RingEquiv.ext fun c => ?_
    rw [ringEquiv_pow_apply, RingAut.one_apply]
    have hit : ∀ n : ℕ, (⇑T)^[n] c = c ^ ((ℓ ^ e) ^ n) := by
      intro n
      induction n with
      | zero => simp
      | succ n ih => rw [Function.iterate_succ_apply', ih, hT, pow_succ, pow_mul]
    rw [hit, ← pow_mul, hep, ← hK, Nat.card_eq_fintype_card]
    exact FiniteField.pow_card c
  have hβp' := hβp
  rw [conj_mul_pow, ← entrywiseAdjointAut_pow, hTp, entrywiseAdjointAut_one, mul_one] at hβp'
  generalize hNdef : ((List.range p).map fun i => (entrywiseAdjointAut τ T ^ i) x).prod = N
    at hβp'
  have hN1 : N = 1 := by
    have hc : N ∈ Subgroup.center (adjointGroup τ K) := by
      refine Subgroup.mem_center_iff.2 fun g => ?_
      have h1 : N * g * N⁻¹ = g := by
        have := congrArg (fun φ : MulAut (adjointGroup τ K) => φ g) hβp'
        simpa only [MulAut.conj_apply, MulAut.one_apply] using this
      calc g * N = N * g * N⁻¹ * N := by rw [h1]
        _ = N * g := by group
    rw [center_adjointGroup_eq_bot] at hc
    exact Subgroup.mem_bot.1 hc
  obtain ⟨S, hS, hLang⟩ := (exceptional_all_characteristic_field_Lang_surjectivity ℓ L e he).1 τ
  have hS1 : ∀ g, ((S.toMonoidHom g : adjointGroup τ L) : ModGL τ L) =
      Units.map (entrywiseHom (iterateFrobenius L ℓ e)) g := hS
  let ι : adjointGroup τ K →* adjointGroup τ L :=
    ((baseChangeGL (algebraMap K L)).comp (adjointGroup τ K).subtype).codRestrict
      (adjointGroup τ L) fun u => baseChangeGL_mem_adjointGroup (algebraMap K L) u.2
  have hι : ∀ u, (ι u : ModGL τ L) = baseChangeGL (algebraMap K L) u := fun _ => rfl
  have hFrc : (iterateFrobenius L ℓ e).comp (algebraMap K L) =
      (algebraMap K L).comp T.toRingHom := by
    ext c
    simp [iterateFrobenius_def, hT, map_pow]
  have hSι : ∀ u, S (ι u) = ι (entrywiseAdjointAut τ T u) := by
    intro u
    apply Subtype.ext
    rw [hS, hι, hι, coe_entrywiseAdjointAut, units_map_entrywiseHom_eq_baseChangeGL,
      units_map_entrywiseHom_eq_baseChangeGL, baseChangeGL_baseChangeGL,
      baseChangeGL_baseChangeGL, hFrc]
  have hSιi : ∀ (i : ℕ) (u : adjointGroup τ K),
      (⇑S.toMonoidHom)^[i] (ι u) = ι ((entrywiseAdjointAut τ T ^ i) u) := by
    intro i
    induction i with
    | zero => intro u; rfl
    | succ i ih =>
      intro u
      rw [Function.iterate_succ_apply', ih, pow_succ', MulAut.mul_apply]
      exact hSι _
  have hnorm : ((List.range p).map fun i => (⇑S.toMonoidHom)^[i] (ι x)).prod = 1 := by
    have h1 : ((List.range p).map fun i => (⇑S.toMonoidHom)^[i] (ι x)) =
        ((List.range p).map fun i => (entrywiseAdjointAut τ T ^ i) x).map ι := by
      rw [List.map_map]
      exact List.map_congr_left fun i _ => hSιi i x
    rw [h1, ← map_list_prod, hNdef, hN1, map_one]
  obtain ⟨h, hR, hxh, -⟩ := exceptional_Lang_norm_one_descent S.toMonoidHom hp hLang (ι x) hnorm
  have hFrK : ∀ c : L, ((iterateFrobenius L ℓ e) ^ p) c = c ^ Nat.card K := by
    intro c
    rw [RingHom.coe_pow]
    have hit : ∀ n : ℕ, (⇑(iterateFrobenius L ℓ e))^[n] c = c ^ ((ℓ ^ e) ^ n) := by
      intro n
      induction n with
      | zero => simp
      | succ n ih =>
        rw [Function.iterate_succ_apply', ih, iterateFrobenius_def, pow_succ, pow_mul]
    rw [hit, ← pow_mul, hep, hK]
  have hiterS : ∀ (n : ℕ) (g : adjointGroup τ L), (((⇑S.toMonoidHom)^[n] g : adjointGroup τ L) :
      ModGL τ L) = Units.map (entrywiseHom ((iterateFrobenius L ℓ e) ^ n)) g := by
    intro n
    induction n with
    | zero =>
      intro g
      refine Units.ext ?_
      rw [Function.iterate_zero, id_eq, Units.coe_map, pow_zero, RingHom.one_def]
      exact (entrywise_id (R := L) _).symm
    | succ n ih =>
      intro g
      rw [Function.iterate_succ_apply', hS1, ih]
      refine Units.ext ?_
      rw [Units.coe_map, Units.coe_map, Units.coe_map, pow_succ', RingHom.mul_def]
      exact entrywise_entrywise (R := L) _ _ _
  have hhfix : (h : ModGL τ L) ∈ adjointGroup τ L ⊓
      (Units.map (entrywiseHom ((iterateFrobenius L ℓ e) ^ p))).eqLocus (MonoidHom.id _) := by
    refine ⟨h.2, ?_⟩
    change Units.map (entrywiseHom ((iterateFrobenius L ℓ e) ^ p)) (h : ModGL τ L) = h
    rw [← hiterS p h, mem_iterateFixedSubgroup.1 hR]
  obtain ⟨-, -, hnorml⟩ := Chevalley_Frobenius_fixed_ambient_normalizer τ K L _ hFrK
  have hmap : ((adjointGroup τ K).map (baseChangeGL (algebraMap K L))).map
      (MulAut.conj (h : ModGL τ L)).toMonoidHom =
        (adjointGroup τ K).map (baseChangeGL (algebraMap K L)) :=
    map_conj_eq_of_mem_normalizer (hnorml hhfix)
  let eH : adjointGroup τ K ≃* (adjointGroup τ K).map (baseChangeGL (algebraMap K L)) :=
    Subgroup.equivMapOfInjective (adjointGroup τ K) (baseChangeGL (algebraMap K L))
      (baseChangeGL_injective _)
  have heH : ∀ u, ((eH u : (adjointGroup τ K).map (baseChangeGL (algebraMap K L))) :
      ModGL τ L) = baseChangeGL (algebraMap K L) u := fun u =>
    Subgroup.coe_equivMapOfInjective_apply _ _ _ _
  let δ : MulAut (adjointGroup τ K) :=
    eH.trans ((mulAutRestrict _ (MulAut.conj (h : ModGL τ L)) hmap).trans eH.symm)
  have hδ : ∀ u, baseChangeGL (algebraMap K L) (δ u : ModGL τ K) =
      (h : ModGL τ L) * baseChangeGL (algebraMap K L) u * (h : ModGL τ L)⁻¹ := by
    intro u
    rw [← heH, ← heH]
    change ((eH (eH.symm (mulAutRestrict _ (MulAut.conj (h : ModGL τ L)) hmap (eH u))) :
      (adjointGroup τ K).map (baseChangeGL (algebraMap K L))) : ModGL τ L) = _
    rw [MulEquiv.apply_symm_apply, coe_mulAutRestrict, MulAut.conj_apply]
  have hδinv : ∀ u, baseChangeGL (algebraMap K L) (δ⁻¹ u : ModGL τ K) =
      (h : ModGL τ L)⁻¹ * baseChangeGL (algebraMap K L) u * (h : ModGL τ L) := by
    intro u
    have h1 := hδ (δ⁻¹ u)
    rw [MulAut.apply_inv_self] at h1
    rw [h1]
    group
  refine ⟨δ, MulEquiv.ext fun u => Subtype.ext (baseChangeGL_injective (algebraMap K L) ?_)⟩
  have hxh' : baseChangeGL (algebraMap K L) (x : ModGL τ K) =
      (h : ModGL τ L)⁻¹ * ((S h : adjointGroup τ L) : ModGL τ L) := by
    rw [← hι, hxh]
    rfl
  have hT' : ∀ w, baseChangeGL (algebraMap K L) ((entrywiseAdjointAut τ T w :
      adjointGroup τ K) : ModGL τ K) = ((S (ι w) : adjointGroup τ L) : ModGL τ L) := by
    intro w
    rw [hSι, hι]
  have hSh : ∀ w : adjointGroup τ L, ((S w : adjointGroup τ L) : ModGL τ L) =
      Units.map (entrywiseHom (iterateFrobenius L ℓ e)) w := hS
  rw [MulAut.mul_apply, MulAut.mul_apply, MulAut.mul_apply, hδ, MulAut.conj_apply,
    Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, map_mul, map_mul, map_inv, hxh', hT',
    hT', hSh (ι (δ⁻¹ u)), hι, hδinv, hSh h, hSh (ι u), hι, map_mul, map_mul, map_inv]
  group


theorem odd_F4_prime_field_coset_descent
    {ℓ f : ℕ} (hℓ : ℓ.Prime) (hℓ2 : ℓ ≠ 2) (hf : 1 ≤ f)
    (K : Type) [Field K] (hK : Nat.card K = ℓ ^ f) {p : ℕ} (hp : p.Prime)
    (α : MulAut (adjointGroup .F4 K)) (hαp : orderOf α = p)
    (hαinn : α ∉ (MulAut.conj : adjointGroup .F4 K →* MulAut (adjointGroup .F4 K)).range) :
    ∃ (x : adjointGroup .F4 K) (σ : K ≃+* K) (δ : MulAut (adjointGroup .F4 K)),
      orderOf σ = p ∧ α = MulAut.conj x * entrywiseAdjointAut .F4 σ ∧
      δ * α * δ⁻¹ = entrywiseAdjointAut .F4 σ ∧ p ∣ f ∧
      Nat.card (fixSubfield σ) = ℓ ^ (f / p) := by
  classical
  have : Finite K := Nat.finite_of_card_ne_zero (by rw [hK]; exact (pow_pos hℓ.pos f).ne')
  have : Fact ℓ.Prime := ⟨hℓ⟩
  have : CharP K ℓ := finite_field_prime_power_characteristic hℓ hf hK
  obtain ⟨hNF, Θ, hΘ, -, hΘker, -⟩ :=
    odd_F4_and_nonexceptional_G2_automorphism_normal_form hℓ hℓ2 hf K hK .F4 (Or.inl rfl)
  obtain ⟨⟨x, σ⟩, hxσ, -⟩ := hNF α
  have hασ : α = MulAut.conj x * entrywiseAdjointAut .F4 σ := by
    refine MulEquiv.ext fun u => Subtype.ext ?_
    rw [MulAut.mul_apply, MulAut.conj_apply, Subgroup.coe_mul, Subgroup.coe_mul,
      Subgroup.coe_inv, coe_entrywiseAdjointAut]
    exact hxσ u
  have hΘα : Θ α = σ := hΘ α x σ hxσ
  have hαpow : α ^ p = 1 := by rw [← hαp]; exact pow_orderOf_eq_one α
  have hσp : orderOf σ = p := by
    have h1 : σ ^ p = 1 := by rw [← hΘα, ← map_pow, hαpow, map_one]
    have h2 : σ ≠ 1 := fun h1 => hαinn (by rw [← hΘker, MonoidHom.mem_ker, hΘα, h1])
    have : Fact p.Prime := ⟨hp⟩
    exact orderOf_eq_prime h1 h2
  obtain ⟨φ, hφ, hφord, hφgen, hcard, hfix⟩ :=
    finite_field_automorphism_fixed_field_cardinality hℓ hf hK
  have : Finite (K ≃+* K) := Nat.finite_of_card_ne_zero (by rw [hcard]; omega)
  have hpf : p ∣ f := by
    rw [← hcard, ← hσp]
    exact orderOf_dvd_natCard σ
  have hfixcard : Nat.card (fixSubfield σ) = ℓ ^ (f / p) := by
    obtain ⟨-, S, hS, hScard⟩ := hfix (Subgroup.zpowers σ)
    rw [Nat.card_zpowers, hσp] at hScard
    rw [← hScard]
    have hset : (fixSubfield σ : Set K) = (S : Set K) := by
      rw [hS]
      ext c
      change σ c = c ↔ ∀ τ' ∈ Subgroup.zpowers σ, τ' c = c
      constructor
      · intro hc τ' hτ'
        obtain ⟨n, -, rfl⟩ := Finset.mem_image.1 (mem_zpowers_iff_mem_range_orderOf.1 hτ')
        rw [ringEquiv_pow_apply]
        exact Function.iterate_fixed hc n
      · intro hc
        exact hc σ (Subgroup.mem_zpowers σ)
    rw [show fixSubfield σ = S from SetLike.coe_injective hset]
  set e := f / p with he
  have hep : e * p = f := Nat.div_mul_cancel hpf
  have he1 : 1 ≤ e := Nat.div_pos (Nat.le_of_dvd (by omega) hpf) hp.pos
  have hT : ∀ c, (φ ^ e) c = c ^ (ℓ ^ e) := by
    intro c
    rw [ringEquiv_pow_apply]
    have hit : ∀ n : ℕ, (⇑φ)^[n] c = c ^ (ℓ ^ n) := by
      intro n
      induction n with
      | zero => simp
      | succ n ih => rw [Function.iterate_succ_apply', ih, hφ, pow_succ, pow_mul]
    exact hit e
  have hσmem : σ ∈ Subgroup.zpowers φ := by rw [hφgen]; exact Subgroup.mem_top σ
  obtain ⟨k, -, hk⟩ := Finset.mem_image.1 (mem_zpowers_iff_mem_range_orderOf.1 hσmem)
  replace hk : φ ^ k = σ := hk
  have hk0 : k ≠ 0 := by
    rintro rfl
    rw [pow_zero] at hk
    rw [← hk, orderOf_one] at hσp
    exact hp.one_lt.ne hσp
  have hgcd : Nat.gcd f k = e := by
    have h1 := orderOf_pow' φ hk0
    rw [hk, hσp, hφord] at h1
    rw [he, h1, Nat.div_div_self (Nat.gcd_dvd_left f k) (by omega)]
  have hzp : Subgroup.zpowers σ = Subgroup.zpowers (φ ^ e) := by
    rw [← hk, ← zpow_natCast, ← zpow_natCast φ e, Subgroup.zpowers_eq_zpowers_iff', hφord,
      Int.gcd_natCast_natCast, Int.gcd_natCast_natCast, Nat.gcd_comm, hgcd,
      Nat.gcd_eq_left ⟨p, hep.symm⟩]
  have hTσ : φ ^ e ∈ Subgroup.zpowers σ := by rw [hzp]; exact Subgroup.mem_zpowers _
  have hσT : σ ∈ Subgroup.zpowers (φ ^ e) := by rw [← hzp]; exact Subgroup.mem_zpowers _
  obtain ⟨j', -, hj'⟩ := Finset.mem_image.1 (mem_zpowers_iff_mem_range_orderOf.1 hTσ)
  replace hj' : σ ^ j' = φ ^ e := hj'
  obtain ⟨j, -, hj⟩ := Finset.mem_image.1 (mem_zpowers_iff_mem_range_orderOf.1 hσT)
  replace hj : (φ ^ e) ^ j = σ := hj
  have hjj : α ^ (j' * j) = α := by
    have h1 : σ ^ (j' * j) = σ ^ 1 := by rw [pow_mul, hj', hj, pow_one]
    rw [pow_eq_pow_iff_modEq, hσp] at h1
    have h2 : α ^ (j' * j) = α ^ 1 := by rw [pow_eq_pow_iff_modEq, hαp]; exact h1
    rwa [pow_one] at h2
  have hβ : α ^ j' = MulAut.conj (((List.range j').map fun i =>
      (entrywiseAdjointAut .F4 σ ^ i) x).prod) * entrywiseAdjointAut .F4 (φ ^ e) := by
    rw [hασ, conj_mul_pow, ← entrywiseAdjointAut_pow, hj']
  have hβp : (MulAut.conj (((List.range j').map fun i =>
      (entrywiseAdjointAut .F4 σ ^ i) x).prod) * entrywiseAdjointAut .F4 (φ ^ e)) ^ p = 1 := by
    rw [← hβ, ← pow_mul, mul_comm, pow_mul, hαpow, one_pow]
  obtain ⟨δ, hδ⟩ := exists_conj_eq_entrywiseAdjointAut .F4 K hK he1 hp.one_lt.le hep (φ ^ e) hT
    (AlgebraicClosure K) _ hβp
  refine ⟨x, σ, δ, hσp, hασ, ?_, hpf, hfixcard⟩
  have hαβ : α = (α ^ j') ^ j := by rw [← pow_mul, hjj]
  rw [hαβ, ← conj_pow, hβ, hδ, ← entrywiseAdjointAut_pow, hj]

end CFSG.LieType.Chevalley
