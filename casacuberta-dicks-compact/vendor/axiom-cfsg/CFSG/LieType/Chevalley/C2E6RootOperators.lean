/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/C2E6RootOperators.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `set_option synthInstance.maxSize 1024 in` for `e6_root_strings_list` (`decide` instance).

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootArtifact
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyStrings
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.C2E6SubsystemBruhatDefs
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Mirror
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Universal.RootData
public import CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
public import CFSG.Open.MatrixModelCore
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
public import Certificates.Certificate113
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

namespace CFSG.LieType.Chevalley.C2E6Std

open CFSG.Blueprint CFSG.Blueprint.Chevalley

@[expose] def e6Root (k : Fin 72) : Fin Tag.E6.rank → ℤ := e6Certificate.root k

theorem length_e6Certificate : e6Certificate.roots.length = 72 := by decide

theorem isRoot_e6Root (k : Fin 72) : IsRoot Tag.E6 (e6Root k) :=
  RootCertificate.isRoot_root e6Certificate_check k (by rw [length_e6Certificate]; exact k.2)

theorem exists_e6Root_eq
    {v : Fin Tag.E6.rank → ℤ} (hv : IsRoot Tag.E6 v) :
    ∃ k : Fin 72, e6Root k = v := by
  obtain ⟨k, hk, rfl⟩ := RootCertificate.exists_root_eq e6Certificate_check hv
  exact ⟨⟨k, length_e6Certificate ▸ hk⟩, rfl⟩

theorem isRoot_iff_exists_e6Root {v : Fin Tag.E6.rank → ℤ} :
    IsRoot Tag.E6 v ↔ ∃ k : Fin 72, e6Root k = v :=
  ⟨exists_e6Root_eq, fun ⟨k, hk⟩ => hk ▸ isRoot_e6Root k⟩

set_option synthInstance.maxSize 1024 in
theorem e6_root_strings_list : ∀ (k : Fin 72) (i : Fin Tag.E6.rank),
    List.ofFn (e6Root k) ≠ List.ofFn (Pi.single i 1 : Fin Tag.E6.rank → ℤ) →
    List.ofFn (e6Root k) ≠ List.ofFn (-Pi.single i 1 : Fin Tag.E6.rank → ℤ) →
      List.ofFn (e6Root k + (2 : ℤ) • Pi.single i 1) ∉ e6ArtifactRoots ∧
      List.ofFn (e6Root k - (2 : ℤ) • Pi.single i 1) ∉ e6ArtifactRoots ∧
      ¬(List.ofFn (e6Root k + Pi.single i 1) ∈ e6ArtifactRoots ∧
        List.ofFn (e6Root k - Pi.single i 1) ∈ e6ArtifactRoots) := by
  decide +kernel

theorem e6_root_strings : ∀ (k : Fin 72) (i : Fin Tag.E6.rank),
    e6Root k ≠ Pi.single i 1 → e6Root k ≠ -Pi.single i 1 →
      (¬∃ k', e6Root k' = e6Root k + (2 : ℤ) • Pi.single i 1) ∧
      (¬∃ k', e6Root k' = e6Root k - (2 : ℤ) • Pi.single i 1) ∧
      ¬((∃ k', e6Root k' = e6Root k + Pi.single i 1) ∧
        (∃ k', e6Root k' = e6Root k - Pi.single i 1)) := by
  intro k i h₁ h₂
  have hex : ∀ w : Fin Tag.E6.rank → ℤ, (∃ k', e6Root k' = w) → List.ofFn w ∈ e6ArtifactRoots :=
    fun w hw => isRoot_iff_mem_artifactRoots.mp (isRoot_iff_exists_e6Root.mpr hw)
  obtain ⟨hp, hq, hpq⟩ := e6_root_strings_list k i (fun h => h₁ (List.ofFn_injective h))
    (fun h => h₂ (List.ofFn_injective h))
  exact ⟨fun h => hp (hex _ h), fun h => hq (hex _ h), fun h => hpq ⟨hex _ h.1, hex _ h.2⟩⟩

theorem stringUp_add_stringDown_E6
    {α : Fin Tag.E6.rank → ℤ} (hα : IsRoot Tag.E6 α)
    {i : Fin Tag.E6.rank} (h₁ : α ≠ Pi.single i 1) (h₂ : α ≠ -Pi.single i 1) :
    stringUp Tag.E6 i α ≤ 1 ∧ stringDown Tag.E6 i α ≤ 1 ∧
      stringUp Tag.E6 i α + stringDown Tag.E6 i α ≤ 1 := by
  obtain ⟨-, hs⟩ := isRoot_add_smul_single_iff hα i h₁ h₂
  obtain ⟨k, rfl⟩ := exists_e6Root_eq hα
  obtain ⟨hp2, hq2, hpq⟩ := e6_root_strings k i h₁ h₂
  have hp : stringUp Tag.E6 i (e6Root k) ≤ 1 := by
    by_contra h
    refine hp2 (isRoot_iff_exists_e6Root.mp ((hs 2).mpr ⟨by omega, by omega⟩))
  have hq : stringDown Tag.E6 i (e6Root k) ≤ 1 := by
    by_contra h
    have := (hs (-2)).mpr ⟨by omega, by omega⟩
    rw [neg_smul, ← sub_eq_add_neg] at this
    exact hq2 (isRoot_iff_exists_e6Root.mp this)
  refine ⟨hp, hq, ?_⟩
  by_contra h
  have h1 : stringUp Tag.E6 i (e6Root k) = 1 := by omega
  have h2 : stringDown Tag.E6 i (e6Root k) = 1 := by omega
  have hu := (hs 1).mpr ⟨by omega, by omega⟩
  have hd := (hs (-1)).mpr ⟨by omega, by omega⟩
  rw [one_smul] at hu
  rw [neg_smul, one_smul, ← sub_eq_add_neg] at hd
  exact hpq ⟨isRoot_iff_exists_e6Root.mp hu, isRoot_iff_exists_e6Root.mp hd⟩

variable {R : Type*} [CommRing R]

theorem rootVec_eq_single {β : Fin Tag.E6.rank → ℤ} (hβ : IsRoot Tag.E6 β) :
    rootVec Tag.E6 R β = Finsupp.single (Sum.inr ⟨β, hβ⟩) 1 := by
  rw [rootVec, dite_eq_left hβ]

theorem rootVec_eq_zero_of_not {β : Fin Tag.E6.rank → ℤ} (hβ : ¬IsRoot Tag.E6 β) :
    rootVec Tag.E6 R β = 0 := by
  rw [rootVec, dite_eq_right hβ]

theorem xOp_rootVec_E6
    (i : Fin Tag.E6.rank) (c : R) {α : Fin Tag.E6.rank → ℤ}
    (hα : IsRoot Tag.E6 α) (h₁ : α ≠ Pi.single i 1) (h₂ : α ≠ -Pi.single i 1) :
    xOp Tag.E6 R i c (rootVec Tag.E6 R α) =
      rootVec Tag.E6 R α + c • rootVec Tag.E6 R (α + Pi.single i 1) := by
  obtain ⟨hp, -, hpq⟩ := stringUp_add_stringDown_E6 hα h₁ h₂
  rw [rootVec_eq_single hα, xOp, Finsupp.linearCombination_single, one_smul]
  simp only [ite_eq_right h₁, ite_eq_right h₂]
  rw [← rootVec_eq_single hα]
  rcases Nat.le_one_iff_eq_zero_or_eq_one.mp hp with h0 | h1
  · rw [h0, Finset.sum_range_one]
    have hnot : ¬IsRoot Tag.E6 (α + Pi.single i 1) := by
      intro h
      obtain ⟨-, hs⟩ := isRoot_add_smul_single_iff hα i h₁ h₂
      have := (hs 1).mp (by rwa [one_smul])
      omega
    simp [rootVec_eq_zero_of_not hnot]
  · have hq : stringDown Tag.E6 i α = 0 := by omega
    rw [h1, Finset.sum_range_succ, Finset.sum_range_one, hq]
    simp

theorem yOp_rootVec_E6
    (i : Fin Tag.E6.rank) (c : R) {α : Fin Tag.E6.rank → ℤ}
    (hα : IsRoot Tag.E6 α) (h₁ : α ≠ Pi.single i 1) (h₂ : α ≠ -Pi.single i 1) :
    yOp Tag.E6 R i c (rootVec Tag.E6 R α) =
      rootVec Tag.E6 R α + c • rootVec Tag.E6 R (α - Pi.single i 1) := by
  obtain ⟨-, hq, hpq⟩ := stringUp_add_stringDown_E6 hα h₁ h₂
  rw [rootVec_eq_single hα, yOp, Finsupp.linearCombination_single, one_smul]
  simp only [ite_eq_right h₁, ite_eq_right h₂]
  rw [← rootVec_eq_single hα]
  rcases Nat.le_one_iff_eq_zero_or_eq_one.mp hq with h0 | h1
  · rw [h0, Finset.sum_range_one]
    have hnot : ¬IsRoot Tag.E6 (α - Pi.single i 1) := by
      intro h
      obtain ⟨-, hs⟩ := isRoot_add_smul_single_iff hα i h₁ h₂
      have := (hs (-1)).mp (by rwa [neg_smul, one_smul, ← sub_eq_add_neg])
      omega
    simp [rootVec_eq_zero_of_not hnot]
  · have hp : stringUp Tag.E6 i α = 0 := by omega
    rw [h1, Finset.sum_range_succ, Finset.sum_range_one, hp]
    simp

theorem mem_of_mem_subsystemGroup
    {K : Type} [Field K] {X : Set (Fin Tag.E6.rank)}
    {M : Submodule K (RootModule Tag.E6 K)}
    (hx : ∀ i ∈ X, ∀ c : K, ∀ v ∈ M, xOp Tag.E6 K i c v ∈ M)
    (hy : ∀ i ∈ X, ∀ c : K, ∀ v ∈ M, yOp Tag.E6 K i c v ∈ M)
    {g : ModGL Tag.E6 K} (hg : g ∈ subsystemGroup Tag.E6 K X) :
    ∀ v ∈ M, (g : Module.End K (RootModule Tag.E6 K)) v ∈ M := by
  induction hg using Subgroup.closure_induction'' with
  | mem g hg =>
    obtain ⟨i, hi, c, rfl | rfl⟩ := hg
    · exact hx i hi c
    · exact hy i hi c
  | inv_mem g hg =>
    obtain ⟨i, hi, c, rfl | rfl⟩ := hg
    · intro v hv
      rw [coe_xUnit_inv]
      exact hx i hi (-c) v hv
    · intro v hv
      rw [coe_yUnit_inv]
      exact hy i hi (-c) v hv
  | one => exact fun v hv => hv
  | mul g h _ _ hg hh => exact fun v hv => hg _ (hh v hv)

end CFSG.LieType.Chevalley.C2E6Std
