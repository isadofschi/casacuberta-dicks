/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/LangStronglyOrthogonalCommute.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentRoots
public import CFSG.LieType.Chevalley.LangRootRankOne
public import CFSG.LieType.Chevalley.LangRootRankOneTorus
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootCommutator
public import CFSG.LieType.Chevalley.RootCommutatorPairs
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Form
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Pairs
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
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
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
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
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Nat.Choose.Factorization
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
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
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
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LieType.Steinberg.Adjoint

variable {τ : Tag}

theorem iform_neg_left (x y : Fin τ.rank → ℤ) : iform (-x) y = -iform x y := by
  simp [iform, Finset.sum_neg_distrib]

theorem iform_neg_right
    (x y : Fin τ.rank → ℤ) : iform x (-y) = -iform x y := by
  rw [iform_comm, iform_neg_left, iform_comm]

theorem symmetrizer_le_three (τ : Tag) (j : Fin τ.rank) : τ.symmetrizer j j ≤ 3 := by
  cases τ <;> fin_cases j <;> decide

theorem iform_self_bounds_of_isRoot
    {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) :
    2 ≤ iform α α ∧ iform α α ≤ 6 := by
  obtain ⟨j, hj⟩ := iform_self_of_isRoot hα
  have h1 := symmetrizer_pos τ j
  have h2 := symmetrizer_le_three τ j
  omega

theorem not_isRoot_nsmul_add_nsmul
    {α β : Fin τ.rank → ℤ} (hα : IsRoot τ α) (hβ : IsRoot τ β)
    (h0 : iform α β = 0) (hp : ¬ IsRoot τ (α + β)) {a b : ℕ} (ha : 0 < a) (hb : 0 < b) :
    ¬ IsRoot τ (a • α + b • β) := by
  intro h
  have hn := iform_nsmul_add_nsmul a b α β
  rw [h0, mul_zero, add_zero] at hn
  obtain ⟨hα2, -⟩ := iform_self_bounds_of_isRoot hα
  obtain ⟨hβ2, -⟩ := iform_self_bounds_of_isRoot hβ
  obtain ⟨-, h6⟩ := iform_self_bounds_of_isRoot h
  by_cases h11 : a = 1 ∧ b = 1
  · obtain ⟨rfl, rfl⟩ := h11
    exact hp (by simpa using h)
  have hA : (1 : ℤ) ≤ a := by exact_mod_cast ha
  have hB : (1 : ℤ) ≤ b := by exact_mod_cast hb
  have h1A : (1 : ℤ) ≤ (a : ℤ) ^ 2 := by nlinarith
  have h1B : (1 : ℤ) ≤ (b : ℤ) ^ 2 := by nlinarith
  rcases (show (2 : ℤ) ≤ a ∨ (2 : ℤ) ≤ b by omega) with h2 | h2
  · have h4 : (4 : ℤ) ≤ (a : ℤ) ^ 2 := by nlinarith
    nlinarith [mul_le_mul h4 hα2 (by norm_num) (by positivity),
      mul_le_mul h1B hβ2 (by norm_num) (by positivity)]
  · have h4 : (4 : ℤ) ≤ (b : ℤ) ^ 2 := by nlinarith
    nlinarith [mul_le_mul h4 hβ2 (by norm_num) (by positivity),
      mul_le_mul h1A hα2 (by norm_num) (by positivity)]

theorem pinnedX_commute_of_iform_eq_zero
    (K : Type) [Field K] {α β : Fin τ.rank → ℤ}
    (hα : IsRoot τ α) (hβ : IsRoot τ β) (h0 : iform α β = 0) (hp : ¬ IsRoot τ (α + β))
    (c d : K) : pinnedX τ K α c * pinnedX τ K β d = pinnedX τ K β d * pinnedX τ K α c := by
  have hne : α ≠ β := by
    rintro rfl
    have := iform_self_pos_of_isRoot hα
    omega
  have hne' : α ≠ -β := by
    rintro rfl
    rw [iform_neg_left] at h0
    have := iform_self_pos_of_isRoot hβ
    omega
  obtain ⟨-, hmem, -, -, hF⟩ := root_commutator_formula τ hα hβ hne hne'
  have hnil : commPairs τ α β = [] := by
    rw [List.eq_nil_iff_forall_not_mem]
    intro p hp'
    obtain ⟨h1, h2, h3⟩ := (hmem p).1 hp'
    exact not_isRoot_nsmul_add_nsmul hα hβ h0 hp h1 h2 h3
  have h := hF K c d
  rw [hnil, List.map_nil, List.prod_nil, ← pinnedX_neg, ← pinnedX_neg] at h
  calc pinnedX τ K α c * pinnedX τ K β d =
        (pinnedX τ K α c * pinnedX τ K β d * (pinnedX τ K α c)⁻¹ * (pinnedX τ K β d)⁻¹) *
          pinnedX τ K β d * pinnedX τ K α c := by group
    _ = pinnedX τ K β d * pinnedX τ K α c := by rw [h, one_mul]

theorem closure_commute {G : Type*} [Group G] {S T : Set G}
    (h : ∀ x ∈ S, ∀ y ∈ T, x * y = y * x) :
    ∀ x ∈ Subgroup.closure S, ∀ y ∈ Subgroup.closure T, x * y = y * x := by
  have hle : Subgroup.closure S ≤ Subgroup.centralizer (Subgroup.closure T : Set G) := by
    rw [Subgroup.closure_le]
    intro x hx
    rw [SetLike.mem_coe, Subgroup.mem_centralizer_iff]
    intro y hy
    have hT : Subgroup.closure T ≤ Subgroup.centralizer {x} := by
      rw [Subgroup.closure_le]
      intro z hz
      rw [SetLike.mem_coe, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      exact (h x hx z hz).symm
    exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 (hT hy)
  intro x hx y hy
  exact (Subgroup.mem_centralizer_iff.1 (hle hx) y hy).symm

theorem exceptional_Lang_strongly_orthogonal_root_rank_one_commutation
    (τ : Tag) (K : Type)
    [Field K] {β γ : Fin τ.rank → ℤ} (hβ : IsRoot τ β) (hγ : IsRoot τ γ) (h0 : iform β γ = 0)
    (hp : ¬ IsRoot τ (β + γ)) (hm : ¬ IsRoot τ (β - γ)) :
    ∀ g ∈ rootRankOneGroup τ K β, ∀ h ∈ rootRankOneGroup τ K γ, g * h = h * g := by
  have hL : ∀ {δ : Fin τ.rank → ℤ}, IsRoot τ δ → rootRankOneGroup τ K δ =
      Subgroup.closure (Set.range (pinnedX τ K δ) ∪ Set.range (pinnedX τ K (-δ))) := fun hδ => by
    rw [(exceptional_Lang_root_rank_one_torus_transport τ K hδ).1, rootSubgroup, rootSubgroup,
      Subgroup.closure_union]
  have hneg : ∀ {δ : Fin τ.rank → ℤ}, ¬ IsRoot τ δ → ¬ IsRoot τ (-δ) := fun hδ h =>
    hδ (by simpa using IsRoot.neg h)
  rw [hL hβ, hL hγ]
  refine closure_commute ?_
  rintro _ (⟨c, rfl⟩ | ⟨c, rfl⟩) _ (⟨d, rfl⟩ | ⟨d, rfl⟩)
  · exact pinnedX_commute_of_iform_eq_zero K hβ hγ h0 hp c d
  · refine pinnedX_commute_of_iform_eq_zero K hβ (IsRoot.neg hγ) ?_ ?_ c d
    · rw [iform_neg_right, h0, neg_zero]
    · rwa [← sub_eq_add_neg]
  · refine pinnedX_commute_of_iform_eq_zero K (IsRoot.neg hβ) hγ ?_ ?_ c d
    · rw [iform_neg_left, h0, neg_zero]
    · rw [show -β + γ = -(β - γ) by abel]
      exact hneg hm
  · refine pinnedX_commute_of_iform_eq_zero K (IsRoot.neg hβ) (IsRoot.neg hγ) ?_ ?_ c d
    · rw [iform_neg_left, iform_neg_right, h0, neg_zero, neg_zero]
    · rw [show -β + -γ = -(β + γ) by abel]
      exact hneg hp

end CFSG.LieType.Chevalley
