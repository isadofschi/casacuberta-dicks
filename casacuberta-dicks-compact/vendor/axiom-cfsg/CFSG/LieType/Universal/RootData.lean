/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Universal/RootData.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.FullStandardCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.CurtisTits.Amalgam
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.RootSystem.Basic
public import CFSG.LieType.RootSystem.Cartan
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
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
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
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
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
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic

public section

namespace CFSG.LieType.Universal

open CFSG.LieType.RootSystem CFSG.LieType.CurtisTits

universe u w

structure UniversalRootDatum (K : Type u) [Group K] where
  rank : ℕ
  cartan : Matrix (Fin rank) (Fin rank) ℤ
  isFiniteType : TauCeti.IsFiniteType cartan
  divisible : Set (Fin rank)
  rootGroup : (Fin rank → ℤ) → Subgroup K

@[expose] def IsNegMultiple {ι : Type*} (α β : ι → ℤ) : Prop :=
  ∃ a b : ℕ, 0 < a ∧ 0 < b ∧ a • β = -(b • α)

namespace UniversalRootDatum

variable {K : Type u} [Group K] (D : UniversalRootDatum K)

abbrev roots : Set (Fin D.rank → ℤ) := RootSystem.roots D.isFiniteType D.divisible

@[expose] def cone (α β : Fin D.rank → ℤ) : Set (Fin D.rank → ℤ) :=
  {γ | γ ∈ D.roots ∧ ∃ a b : ℕ, γ = a • α + b • β}

@[expose] def relsR1 : Set (Set (Fin D.rank → ℤ)) :=
  {S | ∃ α ∈ D.roots, ∃ β ∈ D.roots, ¬ IsNegMultiple α β ∧ S = D.cone α β}

@[expose] def relsR2 : Set (Set (Fin D.rank → ℤ)) :=
  {S | ∃ i : Fin D.rank, S = {Pi.single i 1, -Pi.single i 1}}

abbrev levi (J : Finset (Fin D.rank)) : Subgroup K := CurtisTits.levi D.rootGroup J

abbrev leviAmalgam : {J : Finset (Fin D.rank) // J.card ≤ 2} → Subgroup K :=
  CurtisTits.leviAmalgam D.rootGroup

@[expose] def SteinbergPresentation : Prop :=
  (⨆ γ ∈ D.roots, D.rootGroup γ = ⊤) ∧
    IsPresentedBy.{u, w} D.roots D.rootGroup (D.relsR1 ∪ D.relsR2)

theorem rels_conj (S : Set (Fin D.rank → ℤ)) (hS : S ∈ D.relsR1 ∪ D.relsR2) :
    S ⊆ D.roots ∧ ∃ (u : (coxeterMatrix D.isFiniteType).Group) (J : Finset (Fin D.rank)),
      J.card ≤ 2 ∧ ∀ γ ∈ S, ∀ k ∉ J, weylAction D.isFiniteType u γ k = 0 := by
  rcases hS with ⟨α, hα, β, hβ, -, rfl⟩ | ⟨i, rfl⟩
  · refine ⟨fun γ hγ => hγ.1, ?_⟩
    obtain ⟨u, J, hJ, hu⟩ := exists_weylAction_support_subset D.isFiniteType D.divisible hα hβ
    refine ⟨u, J, hJ, fun γ hγ => hu γ hγ.1 ?_⟩
    obtain ⟨-, a, b, rfl⟩ := hγ
    exact ⟨a, b, fun k => by simp⟩
  · have hΦ := isCTRootSystem D.isFiniteType D.divisible
    have hneg : -Pi.single i 1 ∈ D.roots := by
      have := hΦ.smul_mem ((coxeterMatrix D.isFiniteType).toCoxeterSystem.simple i) _
        (hΦ.single_mem i)
      rwa [hΦ.simple_single] at this
    refine ⟨?_, 1, {i}, by simp, ?_⟩
    · rintro γ (rfl | rfl)
      exacts [hΦ.single_mem i, hneg]
    · rintro γ (rfl | rfl) k hk
      · simp [Pi.single_eq_of_ne (by simpa using hk : k ≠ i)]
      · simp [Pi.single_eq_of_ne (by simpa using hk : k ≠ i)]

theorem isUniversalCompletion_of_steinbergPresentation {n : Fin D.rank → K}
    {H : Fin D.rank → Subgroup K}
    (hK : IsCTGroupDatum (coxeterMatrix D.isFiniteType).toCoxeterSystem
      (weylAction D.isFiniteType) D.roots D.rootGroup n H)
    (hSt : SteinbergPresentation.{u, max w u} D) :
    IsUniversalCompletion.{u, 0, w} D.leviAmalgam :=
  isUniversalCompletion_levi (isCTRootSystem D.isFiniteType D.divisible) hK _ D.rels_conj hSt.2

end UniversalRootDatum

end CFSG.LieType.Universal
