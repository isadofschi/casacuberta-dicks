/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/CurtisTits/ExceptionalQuasisimple.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.CurtisTits.Perfect
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.Minuscule.BruhatExtras
public import CFSG.LieType.Steinberg.Minuscule.ChevExtras
public import CFSG.LieType.Steinberg.Minuscule.Datum
public import CFSG.LieType.Steinberg.Minuscule.Form
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.Valid
public import CFSG.LieType.Steinberg.OfCartan
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LieType.Universal.RootData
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
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Matrix.Basic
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
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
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
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public section

namespace CFSG.LieType.CurtisTits

open CFSG.LieType.Steinberg CFSG.LieType.Steinberg.Minuscule CFSG.LieType.Universal
  CFSG.LieType.TitsSimplicity CFSG.Blueprint.Chevalley
open scoped commutatorElement

variable (k : Type*) [Field k]

theorem isPerfect_e6 : Group.IsPerfect ↥(e6Data_valid.minGroup k) := by
  have hΦ := roots_eq isFiniteType_cartan_E6
  obtain ⟨O⟩ := e6_nonempty_commOrder k
  obtain ⟨C, -, hC⟩ := e6Datum_commutatorFormula k _ hΦ O
  have hext := e6_chevalleyExtras k O C hC
  refine isPerfect_of_rootGroup_single_le_commutator (e6Datum_isCTGroupDatum k)
    (e6Datum_steinbergExtras k).two_smul_le fun i => ?_
  obtain ⟨δ, hδ, γ, hγ, hne, j, hj, heq, hunit⟩ := hext.rankTwo i
  have hroots : (e6Datum k).roots = {γ | IsRoot .E6 γ} := hΦ
  have hδ' : IsRoot .E6 δ := by rw [hroots] at hδ; exact hδ
  have hγ' : IsRoot .E6 γ := by rw [hroots] at hγ; exact hγ
  have hsingle : IsRoot .E6 (Pi.single i 1) := IsRoot.basis (τ := .E6) i
  have hj1 : j = 1 := by
    have h := eq_one_of_isRoot_nsmul_add_nsmul posDef_cartan_E6 hδ' hγ' hne one_pos
      (show 0 < j by omega) (by rw [one_smul, ← heq]; exact hsingle)
    exact h.2
  subst hj1
  rw [one_smul] at heq
  have hroot : IsRoot .E6 (δ + γ) := heq ▸ hsingle
  have hlist := list_eq_singleton_of_isRoot posDef_cartan_E6 hΦ O hδ hγ hne hroot
  intro g hg
  have hsmem : Pi.single i 1 ∈ (RootSystem.ofCartan (e6Datum k).isFiniteType
      (e6Datum k).divisible).roots := by
    change Pi.single i 1 ∈ (e6Datum k).roots
    rw [hroots]; exact hsingle
  obtain ⟨u, rfl⟩ := ((hext.param _ hsmem).1 g).1 hg
  obtain ⟨c, hc⟩ := hunit
  have hform := hC δ hδ γ hγ hne ((c⁻¹ : kˣ) * u) 1
  rw [hlist, List.map_singleton, List.prod_singleton, one_smul, one_smul, ← heq, pow_one,
    pow_one, mul_one, ← hc, ← mul_assoc, Units.mul_inv, one_mul] at hform
  rw [← hform]
  exact Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)

theorem isPerfect_e7 : Group.IsPerfect ↥(e7Data_valid.minGroup k) := by
  have hΦ := roots_eq isFiniteType_cartan_E7
  obtain ⟨O⟩ := e7_nonempty_commOrder k
  obtain ⟨C, -, hC⟩ := e7Datum_commutatorFormula k _ hΦ O
  have hext := e7_chevalleyExtras k O C hC
  refine isPerfect_of_rootGroup_single_le_commutator (e7Datum_isCTGroupDatum k)
    (e7Datum_steinbergExtras k).two_smul_le fun i => ?_
  obtain ⟨δ, hδ, γ, hγ, hne, j, hj, heq, hunit⟩ := hext.rankTwo i
  have hroots : (e7Datum k).roots = {γ | IsRoot .E7 γ} := hΦ
  have hδ' : IsRoot .E7 δ := by rw [hroots] at hδ; exact hδ
  have hγ' : IsRoot .E7 γ := by rw [hroots] at hγ; exact hγ
  have hsingle : IsRoot .E7 (Pi.single i 1) := IsRoot.basis (τ := .E7) i
  have hj1 : j = 1 := by
    have h := eq_one_of_isRoot_nsmul_add_nsmul posDef_cartan_E7 hδ' hγ' hne one_pos
      (show 0 < j by omega) (by rw [one_smul, ← heq]; exact hsingle)
    exact h.2
  subst hj1
  rw [one_smul] at heq
  have hroot : IsRoot .E7 (δ + γ) := heq ▸ hsingle
  have hlist := list_eq_singleton_of_isRoot posDef_cartan_E7 hΦ O hδ hγ hne hroot
  intro g hg
  have hsmem : Pi.single i 1 ∈ (RootSystem.ofCartan (e7Datum k).isFiniteType
      (e7Datum k).divisible).roots := by
    change Pi.single i 1 ∈ (e7Datum k).roots
    rw [hroots]; exact hsingle
  obtain ⟨u, rfl⟩ := ((hext.param _ hsmem).1 g).1 hg
  obtain ⟨c, hc⟩ := hunit
  have hform := hC δ hδ γ hγ hne ((c⁻¹ : kˣ) * u) 1
  rw [hlist, List.map_singleton, List.prod_singleton, one_smul, one_smul, ← heq, pow_one,
    pow_one, mul_one, ← hc, ← mul_assoc, Units.mul_inv, one_mul] at hform
  rw [← hform]
  exact Subgroup.commutator_mem_commutator (Subgroup.mem_top _) (Subgroup.mem_top _)


theorem rootGroupCommutators_e6 : RootGroupCommutators (e6Datum k) := by
  refine .of_divisible_eq_empty rfl fun γ hγ x hx y hy => ?_
  have hpar := e6Datum_isParametrization k
    (RootSystem.ofCartan (e6Datum k).isFiniteType (e6Datum k).divisible)
    (roots_eq isFiniteType_cartan_E6) γ hγ
  obtain ⟨a, rfl⟩ := (hpar.1 x).1 hx
  obtain ⟨b, rfl⟩ := (hpar.1 y).1 hy
  rw [Commute, SemiconjBy, ← hpar.2.1, ← hpar.2.1, add_comm]

theorem nontrivial_e6 : Nontrivial ↥(e6Data_valid.minGroup k) := by
  have hr : (e6Datum k).rank = 6 := rfl
  have hmem : Pi.single (⟨0, by rw [hr]; norm_num⟩ : Fin (e6Datum k).rank) 1 ∈ (e6Datum k).roots :=
    Or.inl ⟨1, ⟨0, by rw [hr]; norm_num⟩, by simp⟩
  obtain ⟨x, hx⟩ := (Subgroup.ne_bot_iff_exists_ne_one).1
    ((e6Datum_steinbergExtras k).ne_bot _ hmem)
  exact nontrivial_of_ne (x : ↥(e6Data_valid.minGroup k)) 1 fun h => hx (Subtype.ext h)

theorem isQuasisimple_e6 : IsQuasisimple ↥(e6Data_valid.minGroup k) := by
  have := nontrivial_e6 k
  exact TitsSimplicity.isQuasisimple (e6Datum_isCTGroupDatum k) (e6Datum_steinbergExtras k)
    (e6Datum_bruhatExtras k) (rootGroupCommutators_e6 k)
    (by change IsIndecomposable (Tag.cartan .E6); decide +kernel) (isPerfect_e6 k)

theorem rootGroupCommutators_e7 : RootGroupCommutators (e7Datum k) := by
  refine .of_divisible_eq_empty rfl fun γ hγ x hx y hy => ?_
  have hpar := e7Datum_isParametrization k
    (RootSystem.ofCartan (e7Datum k).isFiniteType (e7Datum k).divisible)
    (roots_eq isFiniteType_cartan_E7) γ hγ
  obtain ⟨a, rfl⟩ := (hpar.1 x).1 hx
  obtain ⟨b, rfl⟩ := (hpar.1 y).1 hy
  rw [Commute, SemiconjBy, ← hpar.2.1, ← hpar.2.1, add_comm]

theorem nontrivial_e7 : Nontrivial ↥(e7Data_valid.minGroup k) := by
  have hr : (e7Datum k).rank = 7 := rfl
  have hmem : Pi.single (⟨0, by rw [hr]; norm_num⟩ : Fin (e7Datum k).rank) 1 ∈ (e7Datum k).roots :=
    Or.inl ⟨1, ⟨0, by rw [hr]; norm_num⟩, by simp⟩
  obtain ⟨x, hx⟩ := (Subgroup.ne_bot_iff_exists_ne_one).1
    ((e7Datum_steinbergExtras k).ne_bot _ hmem)
  exact nontrivial_of_ne (x : ↥(e7Data_valid.minGroup k)) 1 fun h => hx (Subtype.ext h)

theorem isQuasisimple_e7 : IsQuasisimple ↥(e7Data_valid.minGroup k) := by
  have := nontrivial_e7 k
  exact TitsSimplicity.isQuasisimple (e7Datum_isCTGroupDatum k) (e7Datum_steinbergExtras k)
    (e7Datum_bruhatExtras k) (rootGroupCommutators_e7 k)
    (by change IsIndecomposable (Tag.cartan .E7); decide +kernel) (isPerfect_e7 k)
end CFSG.LieType.CurtisTits
