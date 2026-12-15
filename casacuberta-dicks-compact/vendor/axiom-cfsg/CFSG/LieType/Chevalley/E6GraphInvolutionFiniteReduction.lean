/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/E6GraphInvolutionFiniteReduction.lean`.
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
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldBaseChange
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.ExactNormalFormE
public import CFSG.LieType.Chevalley.GraphFixedF4Canonical
public import CFSG.LieType.Chevalley.GraphFixedF4GroupDescent
public import CFSG.LieType.Chevalley.GraphFixedF4GroupRestriction
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LangFiniteNormalizerOddIndex
public import CFSG.LieType.Chevalley.LangFiniteSubfieldCongruence
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SylowOpposition
public import CFSG.LieType.Chevalley.TwistMap
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FaithfulTriangular
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.RankOneString
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.BruhatExtras
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.Minuscule.Unipotent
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

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint CFSG.Blueprint.Chevalley

theorem exists_finset_descent
    {τ : Tag} {k : Type} [Field k] {x : ModGL τ k}
    (hx : x ∈ adjointGroup τ k) :
    ∃ E : Finset k, ∀ K : Subfield k, (E : Set k) ⊆ K →
      ∃ y ∈ adjointGroup τ K, baseChangeGL K.subtype y = x := by
  classical
  induction hx using Subgroup.closure_induction with
  | mem g hg =>
    obtain ⟨i, c, hc | hc⟩ := hg
    · refine ⟨{c}, fun K hK =>
        ⟨xUnit τ K i ⟨c, hK (Finset.mem_coe.2 (Finset.mem_singleton_self c))⟩,
          xUnit_mem_adjointGroup i _, ?_⟩⟩
      rw [baseChangeGL_xUnit]
      exact Units.ext hc.symm
    · refine ⟨{c}, fun K hK =>
        ⟨yUnit τ K i ⟨c, hK (Finset.mem_coe.2 (Finset.mem_singleton_self c))⟩,
          yUnit_mem_adjointGroup i _, ?_⟩⟩
      rw [baseChangeGL_yUnit]
      exact Units.ext hc.symm
  | one => exact ⟨∅, fun K _ => ⟨1, one_mem _, map_one _⟩⟩
  | mul g h _ _ ihg ihh =>
    obtain ⟨E₁, h₁⟩ := ihg
    obtain ⟨E₂, h₂⟩ := ihh
    refine ⟨E₁ ∪ E₂, fun K hK => ?_⟩
    rw [Finset.coe_union, Set.union_subset_iff] at hK
    obtain ⟨y₁, hy₁, e₁⟩ := h₁ K hK.1
    obtain ⟨y₂, hy₂, e₂⟩ := h₂ K hK.2
    exact ⟨y₁ * y₂, mul_mem hy₁ hy₂, by rw [map_mul, e₁, e₂]⟩
  | inv g _ ih =>
    obtain ⟨E, hE⟩ := ih
    refine ⟨E, fun K hK => ?_⟩
    obtain ⟨y, hy, e⟩ := hE K hK
    exact ⟨y⁻¹, inv_mem hy, by rw [map_inv, e]⟩

theorem baseChangeGL_weylElt_one
    {R S : Type} [Field R] [Field S] (f : R →+* S) {τ : Tag}
    (i : Fin τ.rank) : baseChangeGL f (weylElt τ R i 1) = weylElt τ S i 1 := by
  rw [weylElt_eq_xUnit_mul, map_mul, map_mul, baseChangeGL_xUnit, baseChangeGL_yUnit,
    weylElt_eq_xUnit_mul]
  simp

theorem baseChangeGL_mem_monomialSubgroup
    {R S : Type} [Field R] [Field S] (f : R →+* S)
    {τ : Tag} {g : ModGL τ R} (hg : g ∈ monomialSubgroup τ R) :
    baseChangeGL f g ∈ monomialSubgroup τ S := by
  have hle : monomialSubgroup τ R ≤ (monomialSubgroup τ S).comap (baseChangeGL f) := by
    rw [monomialSubgroup, sup_le_iff, torusGroup, Subgroup.closure_le, Subgroup.closure_le]
    constructor
    · rintro _ ⟨⟨i, t⟩, rfl⟩
      rw [SetLike.mem_coe, Subgroup.mem_comap, baseChangeGL_torusElt]
      exact torusElt_mem_monomialSubgroup i _
    · rintro _ ⟨i, rfl⟩
      rw [SetLike.mem_coe, Subgroup.mem_comap, baseChangeGL_weylElt_one]
      exact weylElt_mem_monomialSubgroup i
  exact hle hg

theorem diagramMap_conj_mem_monomialSubgroup
    {t : TwistTag} {K : Type} [Field K]
    {g : ModGL t.tag K} (hg : g ∈ monomialSubgroup t.tag K) :
    diagramMap t K * g * (diagramMap t K)⁻¹ ∈ monomialSubgroup t.tag K := by
  have hle : monomialSubgroup t.tag K ≤
      (monomialSubgroup t.tag K).comap (MulAut.conj (diagramMap t K)).toMonoidHom := by
    rw [monomialSubgroup, sup_le_iff, torusGroup, Subgroup.closure_le, Subgroup.closure_le,
      conj_diagramMap_eq_twistHom]
    constructor
    · rintro _ ⟨⟨i, s⟩, rfl⟩
      rw [SetLike.mem_coe, Subgroup.mem_comap, twistHom_torusElt]
      exact torusElt_mem_monomialSubgroup _ _
    · rintro _ ⟨i, rfl⟩
      rw [SetLike.mem_coe, Subgroup.mem_comap, twistHom_weylElt_one]
      exact weylElt_mem_monomialSubgroup _
  simpa using hle hg

theorem diagramMap_conj_mem_adjointGroup
    {t : TwistTag} {K : Type} [Field K]
    {g : ModGL t.tag K} (hg : g ∈ adjointGroup t.tag K) :
    diagramMap t K * g * (diagramMap t K)⁻¹ ∈ adjointGroup t.tag K := by
  have h := twistHom_mem_adjointGroup t K (RingHom.id K) hg
  rw [← conj_diagramMap_eq_twistHom] at h
  simpa using h

theorem exists_fixed_of_involutive_of_odd {α : Type*} [Finite α] {f : α → α}
    (hf : Function.Involutive f) (hodd : Odd (Nat.card α)) : ∃ a, f a = a := by
  set σ : Equiv.Perm α := hf.toPerm f with hσ
  have hσ2 : σ ^ 2 = 1 := by
    ext a
    simp [sq, hσ, hf a]
  have hpg : IsPGroup 2 (Subgroup.zpowers σ) := by
    rintro ⟨g, j, rfl⟩
    refine ⟨1, Subtype.ext ?_⟩
    change (σ ^ j) ^ 2 ^ 1 = 1
    rw [pow_one, ← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast, hσ2, one_zpow]
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨a, ha⟩ := hpg.nonempty_fixed_point_of_prime_not_dvd_card α
    (Nat.two_dvd_ne_zero.2 (Nat.odd_iff.1 hodd))
  exact ⟨a, ha ⟨σ, Subgroup.mem_zpowers σ⟩⟩

theorem E6_graph_involution_finite_extension_monomial_reduction
    {p : ℕ} [hp : Fact p.Prime]
    (hp2 : p ≠ 2) (k : Type) [Field k] [IsAlgClosed k] [CharP k p]
    (halg : letI := ZMod.algebra k p; Algebra.IsAlgebraic (ZMod p) k)
    {x : ModGL TwistTag.E6.tag k} (hx : x ∈ adjointGroup TwistTag.E6.tag k)
    (hx2 : (x * diagramMap TwistTag.E6 k) ^ 2 = 1) :
    ∃ u ∈ adjointGroup TwistTag.E6.tag k, ∃ n ∈ monomialSubgroup TwistTag.E6.tag k,
      u * (x * diagramMap TwistTag.E6 k) * u⁻¹ = n * diagramMap TwistTag.E6 k := by
  classical
  let := ZMod.algebra k p
  obtain ⟨E, hE⟩ := exists_finset_descent hx
  set M := Nat.card (WeylGroup TwistTag.E6.tag) with hMdef
  have hM : 1 ≤ M := Nat.card_pos
  have hWM : ¬ 2 ^ M ∣ M := fun h => absurd (Nat.le_of_dvd (by omega) h) (by
    have := Nat.lt_two_pow_self (n := M)
    omega)
  obtain ⟨K, hKfin, hEK, hKq⟩ := exceptional_Lang_finite_subfield_congruence_enlargement hp2 E
    (fun z _ => Algebra.IsAlgebraic.isAlgebraic z) hM
  have hKodd : Odd (Nat.card K) := by
    have h2 : Nat.card K ≡ 1 [MOD 2] := Nat.ModEq.of_dvd (dvd_pow_self 2 (by omega)) hKq
    exact Nat.odd_iff.2 h2
  obtain ⟨y, hyC, hyx⟩ := hE K hEK
  set ι := K.subtype with hι
  set P := diagramMap TwistTag.E6 K with hP
  have hy2 : (y * P) ^ 2 = 1 := by
    apply baseChangeGL_injective ι
    rw [map_pow, map_mul, hyx, hP, baseChangeGL_diagramMap, hx2, map_one]
  have hPP : P * P = 1 := diagramMap_E6_mul_self
  have hyγ : y * (P * y * P⁻¹) = 1 := by
    calc y * (P * y * P⁻¹) = (y * P) * (y * P) * (P * P)⁻¹ := by group
      _ = 1 := by rw [← sq, hy2, hPP, inv_one, one_mul]
  set C := adjointGroup TwistTag.E6.tag K with hC
  set N := (monomialSubgroup TwistTag.E6.tag K).subgroupOf C with hN
  have hγC : ∀ z : ModGL TwistTag.E6.tag K, z ∈ C → P * z * P⁻¹ ∈ C := fun z hz =>
    diagramMap_conj_mem_adjointGroup hz
  let γ : C → C := fun z => ⟨P * (z : ModGL TwistTag.E6.tag K) * P⁻¹, hγC z z.2⟩
  have hγmul : ∀ a b : C, γ (a * b) = γ a * γ b := fun a b => Subtype.ext (by
    change P * ((a : ModGL TwistTag.E6.tag K) * b) * P⁻¹ =
      (P * (a : ModGL TwistTag.E6.tag K) * P⁻¹) * (P * (b : ModGL TwistTag.E6.tag K) * P⁻¹)
    group)
  have hγinv : ∀ a : C, γ a⁻¹ = (γ a)⁻¹ := fun a => Subtype.ext (by
    change P * ((a : ModGL TwistTag.E6.tag K))⁻¹ * P⁻¹ = (P * (a : ModGL TwistTag.E6.tag K) * P⁻¹)⁻¹
    group)
  have hγN : ∀ a : C, a ∈ N → γ a ∈ N := fun a ha =>
    Subgroup.mem_subgroupOf.2 (diagramMap_conj_mem_monomialSubgroup (Subgroup.mem_subgroupOf.1 ha))
  set y' : C := ⟨y, hyC⟩ with hy'
  let T : C ⧸ N → C ⧸ N := Quotient.map' (fun z => y' * γ z) (fun a b hab => by
    rw [QuotientGroup.leftRel_apply] at hab ⊢
    rw [mul_inv_rev, mul_assoc, inv_mul_cancel_left, ← hγinv, ← hγmul]
    exact hγN _ hab)
  have hT : ∀ z : C, T (z : C ⧸ N) = ((y' * γ z : C) : C ⧸ N) := fun z => rfl
  have hγγ : ∀ z : C, γ (γ z) = z := fun z => Subtype.ext (by
    change P * (P * (z : ModGL TwistTag.E6.tag K) * P⁻¹) * P⁻¹ = (z : ModGL TwistTag.E6.tag K)
    calc P * (P * (z : ModGL TwistTag.E6.tag K) * P⁻¹) * P⁻¹ =
          (P * P) * (z : ModGL TwistTag.E6.tag K) * (P * P)⁻¹ := by group
      _ = z := by rw [hPP, one_mul, inv_one, mul_one])
  have hyγ' : y' * γ y' = 1 := Subtype.ext hyγ
  have hTinv : Function.Involutive T := by
    intro q
    obtain ⟨z, rfl⟩ := QuotientGroup.mk_surjective q
    rw [hT, hT, hγmul, hγγ, ← mul_assoc, hyγ', one_mul]
  have : Finite (ModGL TwistTag.E6.tag K) := finite_modGL
  have hodd : Odd (Nat.card (C ⧸ N)) := by
    have h := (exceptional_Lang_finite_normalizer_odd_index_involutions TwistTag.E6.tag K hKodd hM
      hKq hWM).1
    exact h
  obtain ⟨q, hq⟩ := exists_fixed_of_involutive_of_odd hTinv hodd
  obtain ⟨z, rfl⟩ := QuotientGroup.mk_surjective q
  rw [hT, QuotientGroup.eq] at hq
  have hn : (z : ModGL TwistTag.E6.tag K)⁻¹ * y * (P * (z : ModGL TwistTag.E6.tag K) * P⁻¹) ∈
      monomialSubgroup TwistTag.E6.tag K := by
    have h1 := inv_mem hq
    rw [mul_inv_rev, inv_inv] at h1
    have h2 := Subgroup.mem_subgroupOf.1 h1
    have e : ((z⁻¹ * (y' * γ z) : C) : ModGL TwistTag.E6.tag K) =
        (z : ModGL TwistTag.E6.tag K)⁻¹ * y * (P * (z : ModGL TwistTag.E6.tag K) * P⁻¹) := by
      simp only [Subgroup.coe_mul, Subgroup.coe_inv]
      rw [mul_assoc]
    rw [← e]
    exact h2
  have hKeq : (z : ModGL TwistTag.E6.tag K)⁻¹ * (y * P) * ((z : ModGL TwistTag.E6.tag K)⁻¹)⁻¹ =
      ((z : ModGL TwistTag.E6.tag K)⁻¹ * y * (P * (z : ModGL TwistTag.E6.tag K) * P⁻¹)) * P := by
    group
  refine ⟨baseChangeGL ι (z : ModGL TwistTag.E6.tag K)⁻¹,
    baseChangeGL_mem_adjointGroup ι (inv_mem z.2),
    baseChangeGL ι ((z : ModGL TwistTag.E6.tag K)⁻¹ * y *
      (P * (z : ModGL TwistTag.E6.tag K) * P⁻¹)),
    baseChangeGL_mem_monomialSubgroup ι hn, ?_⟩
  calc baseChangeGL ι (z : ModGL TwistTag.E6.tag K)⁻¹ * (x * diagramMap TwistTag.E6 k) *
        (baseChangeGL ι (z : ModGL TwistTag.E6.tag K)⁻¹)⁻¹ =
      baseChangeGL ι ((z : ModGL TwistTag.E6.tag K)⁻¹ * (y * P) *
        ((z : ModGL TwistTag.E6.tag K)⁻¹)⁻¹) := by
        rw [← hyx, ← baseChangeGL_diagramMap ι TwistTag.E6]
        simp only [map_mul, map_inv, inv_inv]
        rfl
    _ = _ := by rw [hKeq, map_mul, baseChangeGL_diagramMap]

end CFSG.LieType.Chevalley
