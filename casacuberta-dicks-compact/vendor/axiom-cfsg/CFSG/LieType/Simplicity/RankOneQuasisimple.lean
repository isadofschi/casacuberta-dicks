/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Simplicity/RankOneQuasisimple.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Simplicity.RankOne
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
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

theorem isQuasisimple_of_rankOne [Nontrivial Γ] {B U : Subgroup Γ} {n : Γ}
    (hbruhat : ∀ g, g ∈ B ∨ ∃ b₁ ∈ B, ∃ b₂ ∈ B, g = b₁ * n * b₂) (hperf : Group.IsPerfect Γ)
    (hB : Group.IsSolvable B) (hUB : ∀ b ∈ B, ∀ u ∈ U, b * u * b⁻¹ ∈ U)
    (hUn : ∀ u ∈ U, n * u * n⁻¹ ∈ B → u = 1) (hU : U ≠ ⊥) : IsQuasisimple Γ := by
  have hCU : B.normalCore ⊓ U = ⊥ := by
    rw [eq_bot_iff]
    rintro u ⟨hc, hu⟩
    rw [Subgroup.mem_bot]
    exact hUn u hu (Subgroup.normalCore_le B ((Subgroup.normalCore_normal B).conj_mem u hc n))
  have hgen : Subgroup.normalClosure (U : Set Γ) = ⊤ := by
    rcases le_normalCore_or_eq_top_of_rankOne hbruhat hperf hB
        (Subgroup.normalClosure (U : Set Γ)) with h | h
    · refine absurd (eq_bot_iff.2 fun u hu => ?_) hU
      have : u ∈ B.normalCore ⊓ U := ⟨h (Subgroup.subset_normalClosure hu), hu⟩
      rwa [hCU] at this
    · exact h
  have hcore : B.normalCore ≤ Subgroup.center Γ :=
    le_center_of_inf_eq_bot (Subgroup.normalCore_le B) hUB hCU hgen
  refine isQuasisimple_of_forall hperf fun M hM => ?_
  rcases le_normalCore_or_eq_top_of_rankOne hbruhat hperf hB M with h | h
  · exact .inl (h.trans hcore)
  · exact .inr h

theorem isQuasisimple_of_rankOne_subgroup {D B U : Subgroup Γ} {n : Γ} (hn : n ∈ D)
    (hBD : B ≤ D) (hUD : U ≤ D) (hbruhat : ∀ g ∈ D, g ∈ B ∨ ∃ b₁ ∈ B, ∃ b₂ ∈ B, g = b₁ * n * b₂)
    (hperf : Group.IsPerfect D) (hB : Group.IsSolvable B)
    (hUB : ∀ b ∈ B, ∀ u ∈ U, b * u * b⁻¹ ∈ U) (hUn : ∀ u ∈ U, n * u * n⁻¹ ∈ B → u = 1)
    (hU : U ≠ ⊥) : IsQuasisimple D := by
  obtain ⟨u₀, hu₀, hu₀1⟩ := (Subgroup.bot_or_exists_ne_one U).resolve_left hU
  have : Nontrivial D :=
    ⟨⟨⟨u₀, hUD hu₀⟩, 1, fun h => hu₀1 (by simpa using congrArg Subtype.val h)⟩⟩
  have hB' : Group.IsSolvable (B.subgroupOf D) :=
    Group.isSolvable_of_isSolvable_injective
      (f := (Subgroup.subgroupOfEquivOfLe hBD).toMonoidHom)
      (Subgroup.subgroupOfEquivOfLe hBD).injective
  refine isQuasisimple_of_rankOne (B := B.subgroupOf D) (U := U.subgroupOf D) (n := ⟨n, hn⟩)
    (fun g => ?_) hperf hB' (fun b hb u hu => ?_) (fun u hu h => ?_) ?_
  · rcases hbruhat g g.2 with h | ⟨b₁, hb₁, b₂, hb₂, h⟩
    · exact .inl h
    · exact .inr ⟨⟨b₁, hBD hb₁⟩, hb₁, ⟨b₂, hBD hb₂⟩, hb₂, Subtype.ext h⟩
  · exact hUB b hb u hu
  · exact Subtype.ext (hUn u hu h)
  · intro h
    have : (⟨u₀, hUD hu₀⟩ : D) ∈ U.subgroupOf D := hu₀
    rw [h, Subgroup.mem_bot] at this
    exact hu₀1 (congrArg Subtype.val this)

theorem isPerfect_commutator_of_le {S : Subgroup Γ} (hS : S ≤ Subgroup.derivedSeries Γ 2)
    (hX : commutator Γ ≤ Subgroup.normalClosure (S : Set Γ)) : Group.IsPerfect (commutator Γ) := by
  rw [Subgroup.isPerfect_iff]
  refine le_antisymm (Subgroup.commutator_le_left _ _) ?_
  have h2 : Subgroup.normalClosure (S : Set Γ) ≤ Subgroup.derivedSeries Γ 2 :=
    Subgroup.normalClosure_le_normal hS
  have := hX.trans h2
  rwa [Subgroup.derivedSeries_succ, Subgroup.derivedSeries_one] at this

theorem bruhat_of_le {B S A D : Subgroup Γ} {n n' a₀ : Γ}
    (hbruhat : ∀ g, g ∈ B ∨ ∃ b₁ ∈ B, ∃ b₂ ∈ B, g = b₁ * n * b₂) (hSD : S ≤ D) (hSB : S ≤ B)
    (hAB : A ≤ B) (hBSA : ∀ b ∈ B, ∃ s ∈ S, ∃ c ∈ A, b = s * c)
    (hnA : ∀ c ∈ A, n⁻¹ * c * n ∈ A) (hn' : n' ∈ D) (ha₀ : a₀ ∈ A) (hn : n = n' * a₀)
    {g : Γ} (hg : g ∈ D) :
    g ∈ B ⊓ D ∨ ∃ b₁ ∈ B ⊓ D, ∃ b₂ ∈ B ⊓ D, g = b₁ * n' * b₂ := by
  rcases hbruhat g with h | ⟨b₁, hb₁, b₂, hb₂, rfl⟩
  · exact .inl ⟨h, hg⟩
  obtain ⟨s, hs, c, hc, rfl⟩ := hBSA b₁ hb₁
  set b := a₀ * (n⁻¹ * c * n) * b₂ with hb
  have he : s * c * n * b₂ = s * n' * b := by
    rw [hb, hn]
    group
  have hbB : b ∈ B := mul_mem (mul_mem (hAB ha₀) (hAB (hnA c hc))) hb₂
  have hbD : b ∈ D := by
    have e : b = n'⁻¹ * s⁻¹ * (s * c * n * b₂) := by
      rw [he]
      group
    rw [e]
    exact mul_mem (mul_mem (inv_mem hn') (inv_mem (hSD hs))) hg
  exact .inr ⟨s, ⟨hSB hs, hSD hs⟩, b, ⟨hbB, hbD⟩, he⟩

end CFSG.LieType.Simplicity
