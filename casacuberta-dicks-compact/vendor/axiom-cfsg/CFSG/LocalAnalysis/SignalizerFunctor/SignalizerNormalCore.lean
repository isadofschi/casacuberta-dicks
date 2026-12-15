/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/SignalizerNormalCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.CompatibleProductCentralizers
public import CFSG.LocalAnalysis.SignalizerFunctor.MinimalIncompleteSolvable
public import CFSG.LocalAnalysis.SignalizerFunctor.SolvableCompatibility
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.SignalizerFunctorTheoremMilestoneDefs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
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
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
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
public import Mathlib.GroupTheory.Schreier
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
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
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
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open CFSG.Open

universe groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]

omit [Finite GroupType] in
theorem normal_core_map_automorphism (subgroup : Subgroup GroupType) (equivalence : GroupType ≃* GroupType) :
    subgroup.normalCore.map equivalence.toMonoidHom = (subgroup.map equivalence.toMonoidHom).normalCore := by
  have map_le : ∀ candidate : Subgroup GroupType, ∀ isomorphism : GroupType ≃* GroupType,
      candidate.normalCore.map isomorphism.toMonoidHom ≤ (candidate.map isomorphism.toMonoidHom).normalCore := by
    intro candidate isomorphism
    let _normal := (inferInstance : candidate.normalCore.Normal).map isomorphism.toMonoidHom isomorphism.surjective
    exact Subgroup.normal_le_normalCore.mpr (Subgroup.map_mono candidate.normalCore_le)
  apply le_antisymm (map_le subgroup equivalence)
  have inverse_le := Subgroup.map_mono (f := equivalence.toMonoidHom)
    (map_le (subgroup.map equivalence.toMonoidHom) equivalence.symm)
  have identity_first : equivalence.symm.toMonoidHom.comp equivalence.toMonoidHom = MonoidHom.id GroupType := by
    ext element
    exact equivalence.symm_apply_apply element
  have identity_second : equivalence.toMonoidHom.comp equivalence.symm.toMonoidHom = MonoidHom.id GroupType := by
    ext element
    exact equivalence.apply_symm_apply element
  simp only [Subgroup.map_map, identity_first, Subgroup.map_id, identity_second,
    Subgroup.map_id] at inverse_le
  exact inverse_le

omit [Finite GroupType] in
theorem normal_core_normalized (actor subgroup : Subgroup GroupType)
    (normalized : actor ≤ Subgroup.normalizer (subgroup : Set GroupType)) :
    actor ≤ Subgroup.normalizer (subgroup.normalCore : Set GroupType) := by
  intro element member
  apply Subgroup.mem_normalizer_iff_map_conj_eq.mpr
  change subgroup.normalCore.map (MulAut.conj element).toMonoidHom = subgroup.normalCore
  have subgroup_eq : subgroup.map (MulAut.conj element).toMonoidHom = subgroup :=
    Subgroup.mem_normalizer_iff_map_conj_eq.mp (normalized member)
  rw [normal_core_map_automorphism subgroup (MulAut.conj element), subgroup_eq]

theorem incomplete_full_centralizers_normal_compatible_trivial
    (prime rank : ℕ) (prime_prime : prime.Prime) (actor target : Subgroup GroupType)
    (elementary : IsElemAbelian prime actor) (large : prime ^ (rank + 1) ≤ Nat.card actor)
    (values : Subgroup GroupType → Subgroup GroupType) (coprime : Nat.Coprime prime (Nat.card GroupType))
    (full : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      values selected = Subgroup.centralizer (selected : Set GroupType))
    (locally_complete : solvableSignalizerLocallyComplete prime rank actor values)
    (incomplete : ¬ solvableSignalizerCompatible prime rank actor values
      (⨆ selected ∈ signalizerFunctorEk prime rank actor, values selected))
    (compatible : solvableSignalizerCompatible prime rank actor values target) [target.Normal] : target = ⊥ := by
  by_contra nontrivial
  have complete := full_centralizers_locally_complete_normalizer_solvable prime rank prime_prime actor target
    elementary large values coprime full locally_complete compatible nontrivial
  rw [Subgroup.normalizer_eq_top] at complete
  have completion_top := full_centralizers_completion_eq_top prime rank prime_prime actor elementary large
    values coprime full
  apply incomplete
  rwa [completion_top]

theorem incomplete_full_centralizers_compatible_normal_core_trivial
    (prime rank : ℕ) (prime_prime : prime.Prime) (actor target : Subgroup GroupType)
    (elementary : IsElemAbelian prime actor) (large : prime ^ (rank + 1) ≤ Nat.card actor)
    (values : Subgroup GroupType → Subgroup GroupType) (coprime : Nat.Coprime prime (Nat.card GroupType))
    (full : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      values selected = Subgroup.centralizer (selected : Set GroupType))
    (locally_complete : solvableSignalizerLocallyComplete prime rank actor values)
    (incomplete : ¬ solvableSignalizerCompatible prime rank actor values
      (⨆ selected ∈ signalizerFunctorEk prime rank actor, values selected))
    (compatible : solvableSignalizerCompatible prime rank actor values target) : target.normalCore = ⊥ := by
  have core_compatible := solvable_signalizer_compatible_of_le prime rank actor values target target.normalCore
    compatible target.normalCore_le (normal_core_normalized actor target compatible.1.1)
  exact incomplete_full_centralizers_normal_compatible_trivial prime rank prime_prime actor target.normalCore
    elementary large values coprime full locally_complete incomplete core_compatible

end CFSG.SignalizerFunctor.Helpers
