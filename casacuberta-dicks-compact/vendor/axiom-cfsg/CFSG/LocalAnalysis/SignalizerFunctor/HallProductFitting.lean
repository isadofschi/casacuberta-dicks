/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/HallProductFitting.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.FittingCore
public import CFSG.LocalAnalysis.SignalizerFunctor.FixedGrowth
public import CFSG.LocalAnalysis.SignalizerFunctor.HallProductCore
public import CFSG.LocalAnalysis.SignalizerFunctor.InvariantSylowAmbient
public import CFSG.LocalAnalysis.SignalizerFunctor.PrimeSetCore
public import CFSG.LocalAnalysis.SignalizerFunctor.SolvableFitting
public import CFSG.LocalAnalysis.SignalizerFunctor.SubgroupProductCardinality
public import CFSG.LocalAnalysis.SignalizerFunctor.TwoStageCore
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

universe groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]

theorem corefree_hall_product_normalized_complement_trivial
    (prime : ℕ) (prime_prime : prime.Prime) (complement factor target : Subgroup GroupType)
    (complement_coprime : Nat.Coprime prime (Nat.card complement))
    (factor_pgroup : IsPGroup prime factor) (whole : subgroupProduct complement factor = Set.univ)
    (corefree : complement.normalCore = ⊥) (target_coprime : Nat.Coprime prime (Nat.card target))
    (normalized : factor ≤ Subgroup.normalizer (target : Set GroupType)) : target = ⊥ := by
  have contained := hall_product_normalized_complement_le_core prime prime_prime complement factor target
    complement_coprime factor_pgroup whole target_coprime normalized
  rw [corefree] at contained
  exact le_bot_iff.mp contained

theorem corefree_hall_product_fitting_le_factor
    (prime : ℕ) (prime_prime : prime.Prime) (complement factor parent : Subgroup GroupType)
    (complement_coprime : Nat.Coprime prime (Nat.card complement))
    (factor_pgroup : IsPGroup prime factor) (whole : subgroupProduct complement factor = Set.univ)
    (corefree : complement.normalCore = ⊥) (factor_le : factor ≤ parent) :
    (fittingSubgroup (GroupType := parent)).map parent.subtype ≤ factor := by
  obtain ⟨ambientSylow, sylow_eq⟩ :=
    (hall_product_orders prime prime_prime complement factor complement_coprime factor_pgroup whole).2.2.2
  have ambient_le : (ambientSylow : Subgroup GroupType) ≤ parent := by
    rw [sylow_eq]
    exact factor_le
  have fitting_prime_le : ∀ other : {other : ℕ // other.Prime},
      (primeSetCore (GroupType := parent) {other.val}).map parent.subtype ≤ factor := by
    intro other
    let internal := primeSetCore (GroupType := parent) {other.val}
    let embedded := internal.map parent.subtype
    let _internalCharacteristic : internal.Characteristic := prime_set_core_characteristic {other.val}
    have normalized : factor ≤ Subgroup.normalizer (embedded : Set GroupType) :=
      factor_le.trans (characteristic_subgroup_map_normalized parent parent Subgroup.le_normalizer internal)
    by_cases same : other.val = prime
    · let _internalNormal : internal.Normal := prime_set_core_normal {other.val}
      have internal_pgroup : IsPGroup prime internal := by
        rw [← same]
        exact prime_core_isPGroup other.val other.property
      have contained := internal_pgroup.le_sylow_of_normal (ambientSylow.subtype ambient_le)
      rw [Sylow.coe_subtype] at contained
      have mapped_le := Subgroup.map_mono (f := parent.subtype) contained
      rwa [Subgroup.subgroupOf_map_subtype, sylow_eq, inf_eq_left.mpr factor_le] at mapped_le
    · have coprime : Nat.Coprime prime (Nat.card embedded) := by
        rw [Subgroup.card_map_of_injective parent.subtype_injective]
        exact prime_coprime_pgroup_card prime other.val prime_prime other.property (Ne.symm same)
          (prime_core_isPGroup other.val other.property)
      have trivial := corefree_hall_product_normalized_complement_trivial prime prime_prime complement factor
        embedded complement_coprime factor_pgroup whole corefree coprime normalized
      change embedded ≤ factor
      rw [trivial]
      exact bot_le
  rw [fitting_subgroup_eq_prime_cores, Subgroup.map_iSup]
  exact iSup_le fitting_prime_le

theorem corefree_abelian_hall_product_fitting_eq_factor
    (prime : ℕ) (prime_prime : prime.Prime) (complement factor parent : Subgroup GroupType)
    (complement_coprime : Nat.Coprime prime (Nat.card complement))
    (factor_pgroup : IsPGroup prime factor) (whole : subgroupProduct complement factor = Set.univ)
    (corefree : complement.normalCore = ⊥) (factor_le : factor ≤ parent)
    (abelian : IsMulCommutative factor) (solvable : Group.IsSolvable parent) :
    (fittingSubgroup (GroupType := parent)).map parent.subtype = factor ∧
      (factor.subgroupOf parent).Normal := by
  let := solvable
  let := abelian
  have fitting_le := corefree_hall_product_fitting_le_factor prime prime_prime complement factor parent
    complement_coprime factor_pgroup whole corefree factor_le
  have factor_le_fitting : factor ≤ (fittingSubgroup (GroupType := parent)).map parent.subtype := by
    intro element member
    have centralizes : (⟨element, factor_le member⟩ : parent) ∈
        Subgroup.centralizer (fittingSubgroup (GroupType := parent) : Set parent) := by
      apply Subgroup.mem_centralizer_iff.mpr
      intro other other_member
      apply Subtype.ext
      exact Subgroup.mem_centralizer_iff.mp (Subgroup.le_centralizer factor member) other.val
        (fitting_le (Subgroup.mem_map_of_mem parent.subtype other_member))
    exact Subgroup.mem_map_of_mem parent.subtype (solvable_fitting_centralizer_le centralizes)
  have equal := le_antisymm fitting_le factor_le_fitting
  refine ⟨equal, ?_⟩
  have internal_eq : factor.subgroupOf parent = fittingSubgroup := by
    apply Subgroup.map_subtype_inj.mp
    rw [Subgroup.subgroupOf_map_subtype, inf_eq_left.mpr factor_le]
    exact equal.symm
  rw [internal_eq]
  exact fitting_subgroup_normal

end CFSG.SignalizerFunctor.Helpers
