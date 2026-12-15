/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Simplicity/RankOne.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.FullStandardCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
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
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic

public section

namespace CFSG.LieType.Simplicity

open CFSG.LieType.TitsSimplicity

variable {Γ : Type*} [Group Γ]

theorem eq_top_of_le_of_not_le {B P : Subgroup Γ} {n : Γ}
    (hbruhat : ∀ g, g ∈ B ∨ ∃ b₁ ∈ B, ∃ b₂ ∈ B, g = b₁ * n * b₂) (hBP : B ≤ P)
    (hP : ¬ P ≤ B) : P = ⊤ := by
  obtain ⟨g, hgP, hgB⟩ := Set.not_subset.1 hP
  rcases hbruhat g with h | ⟨b₁, hb₁, b₂, hb₂, rfl⟩
  · exact absurd h hgB
  · have hn : n ∈ P := by
      have e : n = b₁⁻¹ * (b₁ * n * b₂) * b₂⁻¹ := by group
      rw [e]
      exact mul_mem (mul_mem (inv_mem (hBP hb₁)) hgP) (inv_mem (hBP hb₂))
    rw [eq_top_iff]
    intro x _
    rcases hbruhat x with h | ⟨c₁, hc₁, c₂, hc₂, rfl⟩
    · exact hBP h
    · exact mul_mem (mul_mem (hBP hc₁) hn) (hBP hc₂)

theorem le_normalCore_or_eq_top_of_rankOne {B : Subgroup Γ} {n : Γ}
    (hbruhat : ∀ g, g ∈ B ∨ ∃ b₁ ∈ B, ∃ b₂ ∈ B, g = b₁ * n * b₂) (hperf : Group.IsPerfect Γ)
    (hB : Group.IsSolvable B) (M : Subgroup Γ) [M.Normal] : M ≤ B.normalCore ∨ M = ⊤ := by
  by_cases hMB : M ≤ B
  · exact .inl (Subgroup.normal_le_normalCore.2 hMB)
  · exact .inr (eq_top_of_sup_eq_top hperf hB
      (eq_top_of_le_of_not_le hbruhat le_sup_right fun h => hMB (le_sup_left.trans h)))

theorem le_center_of_inf_eq_bot {B U C : Subgroup Γ} [hC : C.Normal] (hCB : C ≤ B)
    (hUB : ∀ b ∈ B, ∀ u ∈ U, b * u * b⁻¹ ∈ U) (hCU : C ⊓ U = ⊥)
    (hgen : Subgroup.normalClosure (U : Set Γ) = ⊤) : C ≤ Subgroup.center Γ := by
  have hcomm : ∀ c ∈ C, ∀ u ∈ U, c * u = u * c := by
    intro c hc u hu
    have h1 : c * u * c⁻¹ * u⁻¹ ∈ C := by
      have : u * c⁻¹ * u⁻¹ ∈ C := hC.conj_mem _ (inv_mem hc) u
      have e : c * u * c⁻¹ * u⁻¹ = c * (u * c⁻¹ * u⁻¹) := by group
      rw [e]
      exact mul_mem hc this
    have h2 : c * u * c⁻¹ * u⁻¹ ∈ U := mul_mem (hUB c (hCB hc) u hu) (inv_mem hu)
    have h3 : c * u * c⁻¹ * u⁻¹ = 1 := by
      have : c * u * c⁻¹ * u⁻¹ ∈ C ⊓ U := ⟨h1, h2⟩
      rw [hCU] at this
      exact this
    calc c * u = c * u * c⁻¹ * u⁻¹ * (u * c) := by group
      _ = u * c := by rw [h3, one_mul]
  have hconj : (U : Set Γ) ⊆ (Subgroup.centralizer (C : Set Γ) : Set Γ) := by
    intro u hu
    rw [SetLike.mem_coe, Subgroup.mem_centralizer_iff]
    intro c hc
    exact hcomm c hc u hu
  have hle : Subgroup.normalClosure (U : Set Γ) ≤ Subgroup.centralizer (C : Set Γ) :=
    Subgroup.normalClosure_le_normal hconj
  rw [hgen, top_le_iff] at hle
  intro c hc
  rw [Subgroup.mem_center_iff]
  intro g
  have hg : g ∈ Subgroup.centralizer (C : Set Γ) := hle ▸ Subgroup.mem_top g
  exact (Subgroup.mem_centralizer_iff.1 hg c hc).symm

theorem isSimpleGroup_quotient_center_of_rankOne [Nontrivial Γ] {B U : Subgroup Γ} {n : Γ}
    (hbruhat : ∀ g, g ∈ B ∨ ∃ b₁ ∈ B, ∃ b₂ ∈ B, g = b₁ * n * b₂) (hperf : Group.IsPerfect Γ)
    (hB : Group.IsSolvable B) (hUB : ∀ b ∈ B, ∀ u ∈ U, b * u * b⁻¹ ∈ U)
    (hCU : B.normalCore ⊓ U = ⊥) (hgen : Subgroup.normalClosure (U : Set Γ) = ⊤) :
    IsSimpleGroup (Γ ⧸ Subgroup.center Γ) := by
  have hcore : B.normalCore ≤ Subgroup.center Γ :=
    le_center_of_inf_eq_bot (Subgroup.normalCore_le B) hUB hCU hgen
  refine isSimpleGroup_quotient_center_of_forall hperf fun M hM => ?_
  rcases le_normalCore_or_eq_top_of_rankOne hbruhat hperf hB M with h | h
  · exact .inl (h.trans hcore)
  · exact .inr h

end CFSG.LieType.Simplicity
