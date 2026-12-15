/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/HardMathSupport/Foote/Coordinator/SplitFrame/OuterSL.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `map_derivedSeries_*` → `Subgroup.map_derivedSeries_*` (ambiguous with the deprecated root aliases).
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.Assembly.Defs
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Components
public import CFSG.LinearAlgebra.LinearGroups.Elations
public import CFSG.LinearAlgebra.LinearGroups.Perfect
public import CFSG.LinearAlgebra.LinearGroups.ProjectiveSimple
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearAction
public import CFSG.LocalAnalysis.ComponentClassification.Helpers
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.LocalAnalysis.ComponentInitial.LinearHigherAutomorphismData
public import CFSG.LocalAnalysis.ComponentInitial.LinearHigherAutomorphismGeneration
public import CFSG.LocalAnalysis.ComponentInitial.LinearHigherOuterQuotients
public import CFSG.Open.Defs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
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
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Combinatorics.SimpleGraph.Bipartite
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Fixed
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.IsDiag
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Projectivization.PSL.Stabilizer
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Diagonal.Bruhat
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection

public section

namespace CFSG.HardMathSupport.Foote.Coordinator.SplitFrame

open Matrix Subgroup
open scoped MatrixGroups commutatorElement

variable {K : Type*} [Field K] {n : ℕ}

theorem isQuasisimple_SL (hn : 3 ≤ n) : CFSG.IsQuasisimple SL(n, K) := by
  have hperf := CFSG.LinearGroups.special_linear_dimension_at_least_three_perfect (K := K) hn
  obtain ⟨-, hsimple, -⟩ :=
    CFSG.LinearGroups.linear_projective_simple (K := K) (n := n) (by omega) (Or.inl hn)
  refine ⟨hperf, hsimple, ?_⟩
  by_contra h
  push Not at h
  have : IsMulCommutative (SL(n, K) ⧸ center SL(n, K)) := ⟨⟨h⟩⟩
  exact Group.IsPerfect.not_isMulCommutative (SL(n, K) ⧸ center SL(n, K)) this

open CFSG.LocalAnalysis.ComponentInitial.LinearFlag in
theorem descendAut_injective (hn : 3 ≤ n) : Function.Injective (descendAut n K) := by
  rw [injective_iff_map_eq_one]
  intro e he
  have hz : ∀ g : SL(n, K), g⁻¹ * e g ∈ center SL(n, K) := by
    intro g
    have h1 := congrArg (fun φ : MulAut (projectiveSL n K) => φ (proj n K g)) he
    simp only [descendAut_proj, MulAut.one_apply] at h1
    rw [← scalars_eq_center]
    exact (QuotientGroup.eq).1 h1.symm
  have hfix : ⁅(⊤ : Subgroup SL(n, K)), ⊤⁆ ≤ (e : SL(n, K) →* SL(n, K)).eqLocus (MonoidHom.id _) := by
    rw [commutator_le]
    intro a _ b _
    show e ⁅a, b⁆ = ⁅a, b⁆
    have ea : e a = a * (a⁻¹ * e a) := by group
    have eb : e b = b * (b⁻¹ * e b) := by group
    rw [map_commutatorElement, ea, eb]
    exact commutatorElement_mul_eq ((mem_center_iff.1 (hz a) b).symm)
      ((mem_center_iff.1 (hz b) a).symm) (mem_center_iff.1 (hz b) (a⁻¹ * e a))
  have hperf := CFSG.LinearGroups.special_linear_dimension_at_least_three_perfect (K := K) hn
  rw [← _root_.commutator_def, hperf.commutator_eq_top] at hfix
  refine MulEquiv.ext fun g => ?_
  rw [MulAut.one_apply]
  exact hfix (mem_top g)

open CFSG.LocalAnalysis.ComponentInitial.LinearFlag in
theorem descendAut_conj (g : SL(n, K)) :
    descendAut n K (MulAut.conj g) = MulAut.conj (proj n K g) := by
  ext x
  obtain ⟨h, rfl⟩ := proj_surjective n K x
  rw [descendAut_proj, MulAut.conj_apply, MulAut.conj_apply, map_mul, map_mul, map_inv]

open CFSG.LocalAnalysis.ComponentInitial.LinearFlag in
theorem Subgroup.derivedSeries_mulAut_SL_le [Finite K] (hn : 3 ≤ n) :
    Subgroup.derivedSeries (MulAut SL(n, K)) 3 ≤ (MulAut.conj : SL(n, K) →* MulAut SL(n, K)).range := by
  intro φ hφ
  have h1 : descendAut n K φ ∈ Subgroup.derivedSeries (MulAut (projectiveSL n K)) 3 :=
    Subgroup.map_derivedSeries_le_derivedSeries (descendAut n K) 3 ⟨φ, hφ, rfl⟩
  have htop := (CFSG.LocalAnalysis.ComponentInitial.LinearFlag.automorphism_generation
    (K := K) hn).1
  have hR := (standard_outer_quotients (n := n) (K := K)).2.2.2.2.2.2.2.2.2
  have h3 : Subgroup.derivedSeries (MulAut (projectiveSL n K)) 3 ≤
      (MulAut.conj : projectiveSL n K →* MulAut (projectiveSL n K)).range := by
    simp only [Subgroup.derivedSeries_succ, Subgroup.derivedSeries_zero]
    rw [← htop]
    exact hR
  obtain ⟨p, hp⟩ := h3 h1
  obtain ⟨g, rfl⟩ := proj_surjective n K p
  exact ⟨g, descendAut_injective hn (by rw [descendAut_conj, hp])⟩

theorem isSolvable_out_SL [Finite K] (hn : 3 ≤ n) :
    Group.IsSolvable (MulAut SL(n, K) ⧸ (MulAut.conj : SL(n, K) →* MulAut SL(n, K)).range) := by
  refine ⟨⟨3, ?_⟩⟩
  rw [← Subgroup.map_derivedSeries_eq (QuotientGroup.mk'_surjective _), eq_bot_iff]
  rintro _ ⟨φ, hφ, rfl⟩
  rw [mem_bot, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff]
  exact Subgroup.derivedSeries_mulAut_SL_le hn hφ

end CFSG.HardMathSupport.Foote.Coordinator.SplitFrame
