/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/SignalizerImageLifting.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.CompatibleProduct
public import CFSG.LocalAnalysis.SignalizerFunctor.CompatibleSubgroups
public import CFSG.LocalAnalysis.SignalizerFunctor.Coprime
public import CFSG.LocalAnalysis.SignalizerFunctor.Helpers
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerImageIndices
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerImages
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
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open CFSG.Open

universe groupUniverse imageUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {GroupType : Type groupUniverse} [Group GroupType]
variable {ImageType : Type imageUniverse} [Group ImageType]

theorem actor_image_injective_of_coprime_kernel [Finite GroupType]
    (prime : ℕ) (prime_prime : prime.Prime) (homomorphism : GroupType →* ImageType)
    (actor : Subgroup GroupType) (actor_pgroup : IsPGroup prime actor)
    (coprime : Nat.Coprime prime (Nat.card homomorphism.ker)) :
    Function.Injective (homomorphism.domRestrict actor) := by
  let : Fact prime.Prime := ⟨prime_prime⟩
  obtain ⟨exponent, actor_card⟩ := actor_pgroup.exists_card_eq
  have intersection_disjoint : Disjoint homomorphism.ker actor := by
    apply Subgroup.disjoint_of_coprime_natCard
    rw [actor_card]
    exact coprime.symm.pow_right exponent
  apply (homomorphism.domRestrict actor).ker_eq_bot_iff.mp
  rw [MonoidHom.ker_domRestrict, Subgroup.subgroupOf_eq_bot]
  exact intersection_disjoint

theorem signalizer_compatible_image_comap (prime rank : ℕ) (prime_prime : prime.Prime)
    (homomorphism : GroupType →* ImageType) (actor : Subgroup GroupType)
    (elementary : IsElemAbelian prime actor)
    (injective : Function.Injective (homomorphism.domRestrict actor))
    (values : Subgroup GroupType → Subgroup GroupType)
    (coprime : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
      Nat.Coprime prime (Nat.card (values subgroup)))
    (normalized : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
      actor ≤ Subgroup.normalizer (values subgroup : Set GroupType))
    (kernel_compatible : signalizerCompatible prime rank actor values homomorphism.ker)
    (imageTarget : Subgroup ImageType)
    (image_compatible : signalizerCompatible prime rank (actor.map homomorphism)
      (signalizerImageValues homomorphism actor values) imageTarget) :
    signalizerCompatible prime rank actor values (imageTarget.comap homomorphism) := by
  refine ⟨?_, ?_⟩
  · apply Subgroup.le_normalizer_iff.mpr
    intro actorElement actor_member element member
    change homomorphism (actorElement * element * actorElement⁻¹) ∈ imageTarget
    rw [map_mul, map_mul, map_inv]
    exact Subgroup.le_normalizer_iff.mp image_compatible.1 (homomorphism actorElement)
      (Subgroup.mem_map_of_mem homomorphism actor_member) (homomorphism element) member
  · intro subgroup member element element_member
    have image_member := signalizer_image_member prime rank homomorphism actor injective subgroup member
    have image_fixed : homomorphism element ∈
        Subgroup.centralizer (subgroup.map homomorphism : Set ImageType) := by
      apply Subgroup.mem_centralizer_iff.mpr
      rintro imageActor ⟨actorElement, actor_member, rfl⟩
      simpa only [map_mul] using congrArg homomorphism
        (Subgroup.mem_centralizer_iff.mp element_member.2 actorElement actor_member)
    have image_in_value := image_compatible.2 (subgroup.map homomorphism) image_member
      ⟨element_member.1, image_fixed⟩
    rw [signalizer_image_value_of_map homomorphism actor subgroup values injective member.1]
      at image_in_value
    have in_product : element ∈ values subgroup ⊔ homomorphism.ker := by
      rw [← Subgroup.comap_map_eq homomorphism (values subgroup)]
      exact image_in_value
    have fixed_product : element ∈ (homomorphism.ker ⊔ values subgroup) ⊓
        Subgroup.centralizer (subgroup : Set GroupType) :=
      ⟨(sup_comm (values subgroup) homomorphism.ker) ▸ in_product, element_member.2⟩
    rw [centralizer_sup_of_normalizing prime prime_prime subgroup homomorphism.ker
      (values subgroup)
      (elementary_abelian_isPGroup prime subgroup
        (elementary_abelian_of_le prime elementary member.1))
      (member.1.trans kernel_compatible.1) (member.1.trans (normalized subgroup member))
      Subgroup.le_normalizer_of_normal (coprime subgroup member)] at fixed_product
    exact sup_le (kernel_compatible.2 subgroup member)
      (inf_le_left : values subgroup ⊓ Subgroup.centralizer (subgroup : Set GroupType) ≤
        values subgroup) fixed_product

theorem signalizer_compatible_image_iff [Finite GroupType]
    (prime rank : ℕ) (prime_prime : prime.Prime)
    (homomorphism : GroupType →* ImageType) (actor target : Subgroup GroupType)
    (elementary : IsElemAbelian prime actor)
    (large : prime ^ (rank + 1) ≤ Nat.card actor)
    (values : Subgroup GroupType → Subgroup GroupType)
    (coprime : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
      Nat.Coprime prime (Nat.card (values subgroup)))
    (normalized : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
      actor ≤ Subgroup.normalizer (values subgroup : Set GroupType))
    (kernel_compatible : signalizerCompatible prime rank actor values homomorphism.ker)
    (contains_kernel : homomorphism.ker ≤ target) :
    signalizerCompatible prime rank actor values target ↔
      signalizerCompatible prime rank (actor.map homomorphism)
        (signalizerImageValues homomorphism actor values) (target.map homomorphism) := by
  have rank_large : prime ^ rank ≤ Nat.card actor := by
    apply le_trans _ large
    rw [pow_succ]
    exact Nat.le_mul_of_pos_right _ prime_prime.pos
  have kernel_coprime := signalizer_subgroup_coprime prime rank prime_prime actor elementary
    rank_large values coprime homomorphism.ker kernel_compatible.1 kernel_compatible.2
  have injective := actor_image_injective_of_coprime_kernel prime prime_prime homomorphism actor
    (elementary_abelian_isPGroup prime actor elementary) kernel_coprime
  constructor
  · intro compatible
    exact signalizer_compatible_image prime rank prime_prime homomorphism actor target elementary
      injective values compatible (signalizer_subgroup_coprime prime rank prime_prime actor
        elementary rank_large values coprime target compatible.1 compatible.2)
  · intro image_compatible
    have compatible := signalizer_compatible_image_comap prime rank prime_prime homomorphism actor
      elementary injective values coprime normalized kernel_compatible
      (target.map homomorphism) image_compatible
    rw [Subgroup.comap_map_eq_self contains_kernel] at compatible
    exact compatible

end CFSG.SignalizerFunctor.Helpers
