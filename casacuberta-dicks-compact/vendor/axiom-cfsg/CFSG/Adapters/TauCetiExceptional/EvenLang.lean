/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Adapters/TauCetiExceptional/EvenLang.lean`.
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
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.BabyPrereqPerfectAwayFromTwo
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.E6GraphInvolutionFiniteReduction
public import CFSG.LieType.Chevalley.ExactNormalFormE
public import CFSG.LieType.Chevalley.GraphFixedF4GroupDescent
public import CFSG.LieType.Chevalley.GraphFixedF4GroupRestriction
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.IntrinsicSimplePairs
public import CFSG.LieType.Chevalley.LangFrobeniusFixedDerived
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.SingleEdgePerfect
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
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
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
public import Mathlib.Algebra.Ring.Subring.Basic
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
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.SimpleModule.Basic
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

namespace CFSG.TauCetiBridge.Even

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley
open scoped commutatorElement

theorem commutator_entrywiseFixedGroup_le
    (τ : Tag) (E : Type) [Field E] [Finite E]
    (σ : E ≃+* E) :
    ⁅entrywiseFixedGroup τ σ, entrywiseFixedGroup τ σ⁆ ≤ fixedFieldImage τ σ := by
  obtain ⟨-, -, -, hJΓ, -, hnormal, hcomm⟩ :=
    Chevalley_coordinate_field_fixed_normal_subgroup τ E σ
  rw [Subgroup.commutator_le]
  intro a ha b hb
  have hq := hcomm (QuotientGroup.mk ⟨a, ha⟩) (QuotientGroup.mk ⟨b, hb⟩)
  rw [← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul, QuotientGroup.eq] at hq
  have hmem := Subgroup.mem_subgroupOf.1 hq
  have e : (((⟨a, ha⟩ * ⟨b, hb⟩ : entrywiseFixedGroup τ σ)⁻¹ *
      (⟨b, hb⟩ * ⟨a, ha⟩) : entrywiseFixedGroup τ σ) : ModGL τ E) = b⁻¹ * a⁻¹ * b * a := by
    simp [mul_assoc]
  rw [e] at hmem
  have hinv : (b⁻¹ * a⁻¹ * b * a)⁻¹ ∈ fixedFieldImage τ σ := inv_mem hmem
  have hconj : b * a * (b⁻¹ * a⁻¹ * b * a)⁻¹ * (b * a)⁻¹ ∈ fixedFieldImage τ σ := by
    have := hnormal.conj_mem ⟨_, hJΓ hinv⟩ (Subgroup.mem_subgroupOf.2 hinv)
      (⟨b, hb⟩ * ⟨a, ha⟩)
    simpa [Subgroup.mem_subgroupOf, mul_assoc] using this
  have e2 : b * a * (b⁻¹ * a⁻¹ * b * a)⁻¹ * (b * a)⁻¹ = ⁅a, b⁆ := by
    rw [commutatorElement_def]
    group
  rwa [e2] at hconj

theorem Lang_Frobenius_fixed_derived_of_perfect
    (τ : Tag) (K : Type) [Field K] [Finite K]
    (hperf : ⁅adjointGroup τ K, adjointGroup τ K⁆ = adjointGroup τ K) (L : Type) [Field L]
    [Algebra K L] [IsAlgClosure K L] (Fr : L →+* L) (hFr : ∀ c, Fr c = c ^ Nat.card K) :
    (∃ F : MulAut (adjointGroup τ L), ∀ g : adjointGroup τ L,
      (F g : ModGL τ L) = Units.map (entrywiseHom Fr) (g : ModGL τ L)) ∧
    (adjointGroup τ K).map (baseChangeGL (algebraMap K L)) ≤
      adjointGroup τ L ⊓ (Units.map (entrywiseHom Fr)).eqLocus (MonoidHom.id _) ∧
    adjointGroup τ L ⊓ (Units.map (entrywiseHom Fr)).eqLocus (MonoidHom.id _) ≤
      Subgroup.normalizer
        ((adjointGroup τ K).map (baseChangeGL (algebraMap K L)) : Set (ModGL τ L)) ∧
    ⁅adjointGroup τ L ⊓ (Units.map (entrywiseHom Fr)).eqLocus (MonoidHom.id _),
        adjointGroup τ L ⊓ (Units.map (entrywiseHom Fr)).eqLocus (MonoidHom.id _)⁆ =
      (adjointGroup τ K).map (baseChangeGL (algebraMap K L)) := by
  classical
  have : Fintype K := Fintype.ofFinite K
  have : IsAlgClosed L := IsAlgClosure.isAlgClosed K
  have : Algebra.IsAlgebraic K L := IsAlgClosure.isAlgebraic
  set σ : L ≃+* L := RingEquiv.ofBijective Fr (frobenius_bijective (k := K) Fr hFr) with hσ
  have hσFr : σ.toRingHom = Fr := RingHom.ext fun _ => rfl
  set H := (adjointGroup τ K).map (baseChangeGL (algebraMap K L)) with hH
  set R := adjointGroup τ L ⊓ (Units.map (entrywiseHom Fr)).eqLocus (MonoidHom.id _) with hR
  have hHR : H ≤ R := by
    rintro _ ⟨g, hg, rfl⟩
    exact ⟨baseChangeGL_mem_adjointGroup _ hg,
      units_map_entrywiseHom_baseChangeGL_algebraMap Fr hFr g⟩
  have hconj : ∀ r ∈ R, ∀ h ∈ H, r * h * r⁻¹ ∈ H := by
    intro r hr h hh
    obtain ⟨S, hS⟩ := exists_finset_descent hr.1
    obtain ⟨E, hEf, hSE, hKE⟩ := exists_finite_subfield_of_finset (K := K) S
    obtain ⟨y, hy, rfl⟩ := hS E hSE
    obtain ⟨σE, -, hJ, hfix⟩ := exists_subfieldFrobenius_data (τ := τ) Fr hFr E hKE
    rw [← hH] at hJ
    have hyΓ := hfix y hy hr.2
    obtain ⟨-, -, -, hJΓ, -, hnormal, -⟩ :=
      Chevalley_coordinate_field_fixed_normal_subgroup τ E σE
    rw [← hJ] at hh ⊢
    obtain ⟨j, hj, rfl⟩ := hh
    have hmem := hnormal.conj_mem ⟨j, hJΓ hj⟩ (Subgroup.mem_subgroupOf.2 hj) ⟨y, hyΓ⟩
    refine ⟨y * j * y⁻¹, Subgroup.mem_subgroupOf.1 hmem, ?_⟩
    rw [map_mul, map_mul, map_inv]
  have hnorm : R ≤ Subgroup.normalizer (H : Set (ModGL τ L)) := by
    intro r hr
    rw [Subgroup.mem_normalizer_iff]
    intro h
    refine ⟨hconj r hr h, fun h' => ?_⟩
    have := hconj r⁻¹ (inv_mem hr) _ h'
    rwa [inv_inv, show r⁻¹ * (r * h * r⁻¹) * r = h by group] at this
  have hder : ⁅R, R⁆ = H := by
    refine le_antisymm ?_ ?_
    · rw [Subgroup.commutator_le]
      intro r hr s hs
      obtain ⟨S₁, hS₁⟩ := exists_finset_descent hr.1
      obtain ⟨S₂, hS₂⟩ := exists_finset_descent hs.1
      obtain ⟨E, hEf, hSE, hKE⟩ := exists_finite_subfield_of_finset (K := K) (S₁ ∪ S₂)
      rw [Finset.coe_union, Set.union_subset_iff] at hSE
      obtain ⟨y, hy, rfl⟩ := hS₁ E hSE.1
      obtain ⟨z, hz, rfl⟩ := hS₂ E hSE.2
      obtain ⟨σE, -, hJ, hfix⟩ := exists_subfieldFrobenius_data (τ := τ) Fr hFr E hKE
      rw [← hH] at hJ
      rw [← hJ, ← map_commutatorElement]
      refine Subgroup.mem_map_of_mem _ ?_
      exact commutator_entrywiseFixedGroup_le τ E σE
        (Subgroup.commutator_mem_commutator (hfix y hy hr.2) (hfix z hz hs.2))
    · have hperf' : ⁅H, H⁆ = H := by
        rw [hH, ← Subgroup.map_commutator, hperf]
      rw [← hperf']
      exact Subgroup.commutator_mono hHR hHR
  refine ⟨⟨mulAutRestrict (adjointGroup τ L) (exactEntrywiseAut τ σ)
    (map_exactEntrywiseAut σ (Or.inl rfl)), fun g => ?_⟩, hHR, hnorm, hder⟩
  rw [coe_mulAutRestrict, exactEntrywiseAut_apply, hσFr]

theorem commutator_adjointGroup_eq_of_top (τ : Tag) (K : Type) [Field K]
    (h : commutator (adjointGroup τ K) = ⊤) :
    ⁅adjointGroup τ K, adjointGroup τ K⁆ = adjointGroup τ K := by
  rw [commutator_def] at h
  have e := congrArg (Subgroup.map (adjointGroup τ K).subtype) h
  rwa [Subgroup.map_commutator, ← MonoidHom.range_eq_map, Subgroup.range_subtype] at e

theorem commutator_adjointGroup_eq_of_three_le
    (τ : Tag) (K : Type) [Field K] [Finite K]
    (hK : 3 ≤ Nat.card K) : ⁅adjointGroup τ K, adjointGroup τ K⁆ = adjointGroup τ K :=
  commutator_adjointGroup_eq_of_top τ K (generated_group_perfect_away_from_two τ K (by
    rw [ENat.card_eq_coe_natCard]
    exact_mod_cast hK))

theorem commutator_adjointGroup_eq_of_singleEdge
    (τ : Tag) (K : Type) [Field K]
    (hτ : τ = .F4 ∨ τ = .D4 ∨ τ = .E6 ∨ τ = .E7 ∨ τ = .E8) :
    ⁅adjointGroup τ K, adjointGroup τ K⁆ = adjointGroup τ K :=
  commutator_adjointGroup_eq_of_top τ K (single_edge_perfect τ K hτ)

end CFSG.TauCetiBridge.Even
