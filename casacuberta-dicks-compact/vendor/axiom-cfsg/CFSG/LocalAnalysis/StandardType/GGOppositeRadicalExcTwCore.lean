/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/StandardType/GGOppositeRadicalExcTwCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.OppositeRadicals
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.GroupTheory.SolvableHallNodes
public import CFSG.LieType.BorelTits.Basic
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalKempf
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayer
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayerAction
public import CFSG.LieType.Chevalley.FoldedWeylData
public import CFSG.LieType.Chevalley.GraphFixedData
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedParabolicIntersection
public import CFSG.LieType.Chevalley.GraphFixedParabolicLevi
public import CFSG.LieType.Chevalley.GraphFixedParabolicNormalizer
public import CFSG.LieType.Chevalley.GraphFixedParabolicRootFactors
public import CFSG.LieType.Chevalley.GraphFixedRootBruhat
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedStandardParabolic
public import CFSG.LieType.Chevalley.GraphFixedSylowOpposition
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeHolds
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.ParabolicGradedAction
public import CFSG.LieType.Chevalley.ParabolicRadicalLevi
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.RootWeightFiltrationData
public import CFSG.LieType.Chevalley.RootWeightFiltrationSpace
public import CFSG.LieType.Chevalley.RootWeightStabilizersGrading
public import CFSG.LieType.Chevalley.SylowOpposition
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRootTransport
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Collection
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.StandardType.GGOppositeRadicalExcCore
public import CFSG.LocalAnalysis.StandardType.GGTwoSignalizerRadical
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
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
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.PUnit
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
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.Geometry.Euclidean.Volume.Basic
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
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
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
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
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
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

namespace CFSG.StandardType

namespace GGOppRadExc

open CFSG.Open CFSG.LieType.BorelTits CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley
  CFSG.LieType.Chevalley.EvenOddRadical

section General

variable {G : Type*} [Group G]

theorem eq_map_conj_of_optimal_prime [Finite G] {p : ℕ} [Fact p.Prime] {C P Q R : Subgroup G}
    (hQp : IsPGroup p Q) (hQC : Q ≤ C) (hPQ : P ≤ Subgroup.normalizer (Q : Set G))
    (hRad : CFSG.GroupTheory.IsRadicalPGroup p C R) {g : G} (hg : g ∈ C)
    (hN : ∀ x ∈ C, x ∈ Subgroup.normalizer (R : Set G) → g⁻¹ * x * g ∈ P)
    (hRQ : ∀ q ∈ R, g⁻¹ * q * g ∈ Q) : R = Q.map (MulAut.conj g).toMonoidHom := by
  set R' := R.map (MulAut.conj g⁻¹).toMonoidHom with hR'def
  have hgN : g⁻¹ ∈ Subgroup.normalizer (C : Set G) := Subgroup.le_normalizer (inv_mem hg)
  have hR'rad : CFSG.GroupTheory.IsRadicalPGroup p C R' :=
    hRad.map_mulAut (MulAut.conj g⁻¹) (Subgroup.mem_normalizer_iff_map_conj_eq.mp hgN)
  have hR'Q : R' ≤ Q := by
    rintro _ ⟨q, hq, rfl⟩
    have := hRQ q hq
    simpa [MulAut.conj_apply] using this
  have hN' : C ⊓ Subgroup.normalizer (R' : Set G) ≤ P := by
    intro x hx
    obtain ⟨hxC, hxN⟩ := Subgroup.mem_inf.mp hx
    have hgx : g * x * g⁻¹ ∈ Subgroup.normalizer (R : Set G) := by
      have h1 : R = R'.map (MulAut.conj g).toMonoidHom := by
        rw [hR'def, ← GGTwoSig.map_conj_mul, mul_inv_cancel, GGTwoSig.map_conj_one]
      rw [h1, ← GGTwoSig.map_conj_normalizer]
      exact ⟨x, hxN, rfl⟩
    have := hN _ (mul_mem (mul_mem hg hxC) (inv_mem hg)) hgx
    simpa [mul_assoc] using this
  have hRQ' : R' = Q := by
    refine eq_of_inf_normalizer_le hQp hR'Q ?_
    have hle : Q ⊓ (C ⊓ Subgroup.normalizer (R' : Set G)) ≤
        pCoreOf p (C ⊓ Subgroup.normalizer (R' : Set G)) :=
      le_pCoreOf_of_le_normalizer p inf_le_right (fun x hx => mem_normalizer_inf
        (hPQ (hN' hx)) (Subgroup.le_normalizer hx)) (hQp.to_le inf_le_left)
    have hR'eq : pCoreOf p (C ⊓ Subgroup.normalizer (R' : Set G)) = R' := hR'rad
    rw [hR'eq] at hle
    intro x hx
    obtain ⟨hxQ, hxN⟩ := Subgroup.mem_inf.mp hx
    exact hle (Subgroup.mem_inf.mpr ⟨hxQ, Subgroup.mem_inf.mpr ⟨hQC hxQ, hxN⟩⟩)
  rw [← hRQ', hR'def, ← GGTwoSig.map_conj_mul, mul_inv_cancel, GGTwoSig.map_conj_one]

end General

variable {t : TwistTag} {K : Type} [Field K]

open CFSG.Blueprint CFSG.Blueprint.Chevalley RootWeightSpace RootWeight in
open scoped RealInnerProductSpace in
theorem exists_optimal_radical_fixed_prime [Finite K] (p : ℕ) [Fact p.Prime] [CharP K p]
    (σ : K ≃+* K) (hσ : σ ^ t.order = 1) {R : Subgroup (ModGL t.tag K)}
    (hRG : R ≤ graphFixedRootGroup t K σ.toRingHom) (hRp : IsPGroup p R) (hR : R ≠ ⊥) :
    ∃ g ∈ graphFixedRootGroup t K σ.toRingHom, ∃ J : Set (Fin t.foldedTag.rank),
      (∀ x ∈ graphFixedRootGroup t K σ.toRingHom,
        x ∈ Subgroup.normalizer (R : Set (ModGL t.tag K)) →
          g⁻¹ * x * g ∈ graphFixedParabolic t K σ.toRingHom J) ∧
      ∀ q ∈ R, g⁻¹ * q * g ∈ graphFixedParabolicRadical t K σ.toRingHom J := by
  obtain ⟨g, hg, l, hl, M, hM0, hP, hraise⟩ : ∃ g ∈ graphFixedRootGroup t K σ.toRingHom,
      ∃ l ∈ (RootWeightDatum.fixed t σ hσ).dominant, ∃ M : ℝ, 0 < M ∧
        (∀ x ∈ graphFixedRootGroup t K σ.toRingHom,
          x ∈ Subgroup.normalizer (R : Set (ModGL t.tag K)) →
          g⁻¹ * x * g ∈
            graphFixedParabolic t K σ.toRingHom ((RootWeightDatum.fixed t σ hσ).face l)) ∧
        ∀ q ∈ R, LabelRaises (latticeGrade (τ := t.tag) l.1) M
          (((g⁻¹ * q * g : ModGL t.tag K) : Module.End K (RootModule t.tag K)) -
            (1 : Module.End K (RootModule t.tag K))) :=
    exists_optimal_parabolic_prime p (RootWeightDatum.fixed t σ hσ) hRG hRp hR
  set J := (RootWeightDatum.fixed t σ hσ).face l with hJ
  refine ⟨g, hg, J, hP, fun q hq => ?_⟩
  obtain ⟨hl', hA⟩ := fixed_dominant_unfold t σ hσ hl
  obtain ⟨qm, ⟨hu, hm, hy⟩, -⟩ :=
    (diagram_fixed_parabolic_root_radical_Levi_factors t K σ J).2.2.2.2.2.2.2.2.2.2.2.1 _
      (hP q (hRG hq) (Subgroup.le_normalizer hq))
  have h := hraise q hq
  rw [hy] at h
  have hm1 := eq_one_of_labelRaises_mul hl' hA (Subgroup.mem_inf.1 hu).1
    (Subgroup.mem_inf.1 hm).1 hM0 h
  rw [hy, hm1, mul_one]
  exact hu

theorem pCoreOf_graphFixedParabolic_prime [Finite K] (r : ℕ) [Fact r.Prime] [CharP K r]
    (σ : K ≃+* K) (J : Set (Fin t.foldedTag.rank)) :
    pCoreOf r (graphFixedParabolic t K σ.toRingHom J) =
      graphFixedParabolicRadical t K σ.toRingHom J := by
  have := finite_modGL (τ := t.tag) (K := K)
  obtain ⟨-, -, -, -, -, -, -, -, hQP, hQnorm, hLP, huniq, -, -, -, -, hfin, -⟩ :=
    diagram_fixed_parabolic_root_radical_Levi_factors t K σ J
  obtain ⟨-, -, -, -, hwA⟩ := diagram_fixed_parabolic_intersection t K σ J
  obtain ⟨wA, ⟨hwA1, hwA2⟩, -⟩ := (diagram_fixed_parabolic_intersection t K σ J).2.2.2.1
  obtain ⟨-, hnMP, -, hnV⟩ := hwA wA hwA1 hwA2
  set A := t.orbitUnion J with hA
  set P := graphFixedParabolic t K σ.toRingHom J with hPdef
  set Q := graphFixedParabolicRadical t K σ.toRingHom J with hQdef
  set L := graphFixedParabolicLevi t K σ.toRingHom J with hLdef
  set C₀ := graphFixedRootGroup t K σ.toRingHom with hC₀
  set U₀ := graphFixedPosUnipotent t K σ.toRingHom with hU₀
  set O := pCoreOf r P with hOdef
  have hO2 : IsPGroup r O := pCoreOf_isPGroup r P
  have hPO : P ≤ Subgroup.normalizer (O : Set (ModGL t.tag K)) := le_normalizer_pCoreOf r P
  have hPQ : P ≤ Subgroup.normalizer (Q : Set (ModGL t.tag K)) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hQP).1 hQnorm
  have hQO : Q ≤ O := le_pCoreOf_of_le_normalizer r hQP hPQ (hfin r)
  refine le_antisymm ?_ hQO
  obtain ⟨w₀, hmax, -⟩ := weyl_longest_element t.tag
  obtain ⟨⟨S, hS⟩, -⟩ := exceptional_fixed_Sylow_opposition t K r σ w₀ hmax
  have hPC : P ≤ C₀ := graphFixedParabolic_le t K σ.toRingHom J
  have hU₀P : U₀ ≤ P := graphFixedPosUnipotent_le_graphFixedRootBorel.trans le_sup_left
  have hU₀C : U₀ ≤ C₀ := hU₀P.trans hPC
  have hU₀2 : IsPGroup r U₀ := by
    have h := S.isPGroup
    rw [hS] at h
    exact h.of_equiv (Subgroup.subgroupOfEquivOfLe hU₀C)
  have hOU2 : IsPGroup r (O ⊔ U₀ : Subgroup (ModGL t.tag K)) :=
    IsPGroup.to_sup_of_normal_left' hO2 hU₀2 (hU₀P.trans hPO)
  have hOUC : O ⊔ U₀ ≤ C₀ := sup_le ((pCoreOf_le r P).trans hPC) hU₀C
  have hmax' : ((O ⊔ U₀).subgroupOf C₀ : Subgroup C₀) = S :=
    S.maximal_isPGroup.eq_of_ge hOU2.comap_subtype (by
      rw [hS]
      exact fun x hx => Subgroup.mem_subgroupOf.mpr
        (Subgroup.mem_sup_right (Subgroup.mem_subgroupOf.mp hx)))
  rw [hS] at hmax'
  have hOU : O ≤ U₀ := by
    intro x hx
    have hxC : x ∈ C₀ := hOUC (Subgroup.mem_sup_left hx)
    have : (⟨x, hxC⟩ : C₀) ∈ (O ⊔ U₀).subgroupOf C₀ :=
      Subgroup.mem_subgroupOf.mpr (Subgroup.mem_sup_left hx)
    rw [hmax'] at this
    exact Subgroup.mem_subgroupOf.mp this
  have hOUa : O ≤ posUnipotent t.tag K := fun x hx => (Subgroup.mem_inf.mp (hOU hx)).1
  set n := canonicalRep (coxeterSystem t.tag) K wA with hn
  have hnM : n ∈ parabolicLevi t.tag K A := (Subgroup.mem_inf.mp hnMP).1
  have hnP : n ∈ P := (Subgroup.mem_inf.mp hnMP).2
  have hnL : n ∈ L := Subgroup.mem_inf.mpr ⟨hnM, hPC hnP⟩
  have hOL : O ⊓ L = ⊥ := by
    have hV : ∀ z ∈ O, z ∈ parabolicLevi t.tag K A → z ∈ parabolicLeviUnipotent t.tag K A := by
      intro z hzO hzM
      obtain ⟨q, hq, v, hv, rfl⟩ := exists_mul_of_mem_posUnipotent A (hOUa hzO)
      have hqM : q ∈ parabolicLevi t.tag K A := by
        have : q = q * v * v⁻¹ := by group
        rw [this]
        exact mul_mem hzM (inv_mem (parabolicLeviUnipotent_le_parabolicLevi A hv))
      have hq1 : q ∈ parabolicRadical t.tag K A ⊓ parabolicLevi t.tag K A :=
        Subgroup.mem_inf.mpr ⟨hq, hqM⟩
      rw [parabolicRadical_inf_parabolicLevi, Subgroup.mem_bot] at hq1
      rw [hq1, one_mul]
      exact hv
    refine eq_bot_iff.mpr fun y hy => ?_
    obtain ⟨hyO, hyL⟩ := Subgroup.mem_inf.mp hy
    have hyM : y ∈ parabolicLevi t.tag K A := (Subgroup.mem_inf.mp hyL).1
    have hy' : n⁻¹ * y * n ∈ parabolicLeviUnipotent t.tag K A := by
      refine hV _ ?_ (mul_mem (mul_mem (inv_mem hnM) hyM) hnM)
      have := (Subgroup.mem_normalizer_iff.mp (hPO (inv_mem hnP)) y).mp hyO
      rwa [inv_inv] at this
    have hyN : y ∈ negUnipotent t.tag K := by
      have hmem : (MulAut.conj n).toMonoidHom (n⁻¹ * y * n) ∈
          (parabolicLeviUnipotent t.tag K A).map (MulAut.conj n).toMonoidHom :=
        Subgroup.mem_map_of_mem _ hy'
      rw [hnV] at hmem
      have e : (MulAut.conj n).toMonoidHom (n⁻¹ * y * n) = y := by
        simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
        group
      rw [e] at hmem
      refine rootSpan_le_negUnipotent (fun α hα => ?_) hmem
      obtain ⟨β, hβ, rfl⟩ := hα
      exact ⟨IsRoot.neg hβ.1.1, by rw [height_neg]; have := hβ.2.2; omega⟩
    have h1 : y ∈ posUnipotent t.tag K ⊓ negUnipotent t.tag K :=
      Subgroup.mem_inf.mpr ⟨hOUa hyO, hyN⟩
    rwa [CFSG.LieType.Chevalley.posUnipotent_inf_negUnipotent] at h1
  intro x hx
  obtain ⟨⟨q, m⟩, ⟨hq, hm, rfl⟩, -⟩ := huniq x ((pCoreOf_le r P) hx)
  have hmO : m ∈ O := by
    have : m = q⁻¹ * (q * m) := by group
    rw [this]
    exact mul_mem (inv_mem (hQO hq)) hx
  have hm1 : m ∈ O ⊓ L := Subgroup.mem_inf.mpr ⟨hmO, hm⟩
  rw [hOL, Subgroup.mem_bot] at hm1
  rw [hm1, mul_one]
  exact hq

theorem pCoreOf_graphFixedParabolic [Finite K] [CharP K 2] (σ : K ≃+* K)
    (J : Set (Fin t.foldedTag.rank)) :
    pCoreOf 2 (graphFixedParabolic t K σ.toRingHom J) =
      graphFixedParabolicRadical t K σ.toRingHom J := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  exact pCoreOf_graphFixedParabolic_prime 2 σ J

theorem isRadicalPGroup_graphFixedParabolicRadical_prime [Finite K] (r : ℕ) [Fact r.Prime]
    [CharP K r] (σ : K ≃+* K) (J : Set (Fin t.foldedTag.rank)) :
    CFSG.GroupTheory.IsRadicalPGroup r (graphFixedRootGroup t K σ.toRingHom)
      (graphFixedParabolicRadical t K σ.toRingHom J) := by
  unfold CFSG.GroupTheory.IsRadicalPGroup
  rw [diagram_fixed_parabolic_root_radical_normalizers, pCoreOf_graphFixedParabolic_prime]

theorem graphFixedParabolicRadical_univ (σ : K ≃+* K) :
    graphFixedParabolicRadical t K σ.toRingHom Set.univ = ⊥ := by
  have hA : t.orbitUnion Set.univ = Set.univ :=
    Set.eq_univ_of_forall fun i => mem_orbitUnion_iff_orbitIndex.mpr (Set.mem_univ _)
  rw [graphFixedParabolicRadical, hA, parabolicRadical_univ, bot_inf_eq]

theorem exists_eq_map_conj_graphFixedParabolicRadical_prime [Finite K] (r : ℕ) [Fact r.Prime]
    [CharP K r] (σ : K ≃+* K) (hσ : σ ^ t.order = 1) {R : Subgroup (ModGL t.tag K)}
    (hR : R ≠ ⊥)
    (hRad : CFSG.GroupTheory.IsRadicalPGroup r (graphFixedRootGroup t K σ.toRingHom) R) :
    ∃ g ∈ graphFixedRootGroup t K σ.toRingHom, ∃ J : Set (Fin t.foldedTag.rank),
      R = (graphFixedParabolicRadical t K σ.toRingHom J).map (MulAut.conj g).toMonoidHom := by
  have := finite_modGL (τ := t.tag) (K := K)
  obtain ⟨g, hg, J, hN, hQ⟩ := exists_optimal_radical_fixed_prime r σ hσ hRad.le hRad.isPGroup hR
  obtain ⟨-, -, -, -, -, -, -, -, hQP, hQnorm, -, -, -, -, -, -, hfin, -⟩ :=
    diagram_fixed_parabolic_root_radical_Levi_factors t K σ J
  exact ⟨g, hg, J, eq_map_conj_of_optimal_prime (hfin r)
    (hQP.trans (graphFixedParabolic_le t K σ.toRingHom J))
    ((Subgroup.normal_subgroupOf_iff_le_normalizer hQP).1 hQnorm) hRad hg hN hQ⟩

theorem exists_eq_map_conj_graphFixedParabolicRadical [Finite K] [CharP K 2] (σ : K ≃+* K)
    (hσ : σ ^ t.order = 1) {R : Subgroup (ModGL t.tag K)} (hR : R ≠ ⊥)
    (hRad : GGRadicalTwo (graphFixedRootGroup t K σ.toRingHom) R) :
    ∃ g ∈ graphFixedRootGroup t K σ.toRingHom, ∃ J : Set (Fin t.foldedTag.rank),
      R = (graphFixedParabolicRadical t K σ.toRingHom J).map (MulAut.conj g).toMonoidHom := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  exact exists_eq_map_conj_graphFixedParabolicRadical_prime 2 σ hσ hR hRad

end GGOppRadExc

end CFSG.StandardType
