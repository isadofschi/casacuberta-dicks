/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/SignalizerSpectrum.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.HallExistence
public import CFSG.LocalAnalysis.SignalizerFunctor.PrimeSubfunctorValues
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerImageIndices
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerImages
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerSubgroupIndices
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerSubgroups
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

universe groupUniverse imageUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {GroupType : Type groupUniverse} [Group GroupType]
variable {ImageType : Type imageUniverse} [Group ImageType]

@[expose] def signalizerSpectrum (prime rank : ℕ) (actor : Subgroup GroupType)
    (values : Subgroup GroupType → Subgroup GroupType) : Set ℕ :=
  {groupPrime | groupPrime.Prime ∧
    ∃ selected ∈ signalizerFunctorEk prime rank actor, groupPrime ∣ Nat.card (values selected)}

theorem signalizer_spectrum_finite [Finite GroupType] (prime rank : ℕ)
    (actor : Subgroup GroupType) (values : Subgroup GroupType → Subgroup GroupType) :
    (signalizerSpectrum prime rank actor values).Finite := by
  apply (Nat.card GroupType).primeFactors.finite_toSet.subset
  rintro groupPrime ⟨prime_prime, selected, _, divides⟩
  exact Nat.mem_primeFactors.mpr ⟨prime_prime,
    divides.trans (Subgroup.card_subgroup_dvd_card (values selected)), Nat.card_pos.ne'⟩

theorem signalizer_values_spectrum_supported (prime rank : ℕ)
    (actor : Subgroup GroupType) (values : Subgroup GroupType → Subgroup GroupType)
    (selected : Subgroup GroupType) (member : selected ∈ signalizerFunctorEk prime rank actor) :
    primeSupported (signalizerSpectrum prime rank actor values) (Nat.card (values selected)) := by
  intro groupPrime prime_prime divides
  exact ⟨prime_prime, selected, member, divides⟩

theorem signalizer_spectrum_subset_of_supported (prime rank : ℕ)
    (actor : Subgroup GroupType) (values : Subgroup GroupType → Subgroup GroupType)
    (primes : Set ℕ)
    (supported : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      primeSupported primes (Nat.card (values selected))) :
    signalizerSpectrum prime rank actor values ⊆ primes := by
  rintro groupPrime ⟨prime_prime, selected, member, divides⟩
  exact supported selected member groupPrime prime_prime divides

theorem signalizer_spectrum_of_le [Finite GroupType] (prime rank : ℕ)
    (actor : Subgroup GroupType) (values smallerValues : Subgroup GroupType → Subgroup GroupType)
    (contained : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      smallerValues selected ≤ values selected) :
    signalizerSpectrum prime rank actor smallerValues ⊆ signalizerSpectrum prime rank actor values := by
  rintro groupPrime ⟨prime_prime, selected, member, divides⟩
  exact ⟨prime_prime, selected, member,
    divides.trans (Subgroup.card_dvd_of_le (contained selected member))⟩

theorem signalizer_spectrum_prime_excluded (prime rank : ℕ)
    (prime_prime : prime.Prime) (actor : Subgroup GroupType)
    (values : Subgroup GroupType → Subgroup GroupType)
    (coprime : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      Nat.Coprime prime (Nat.card (values selected))) :
    prime ∉ signalizerSpectrum prime rank actor values := by
  rintro ⟨_, selected, member, divides⟩
  exact prime_prime.coprime_iff_not_dvd.mp (coprime selected member) divides

theorem signalizer_image_spectrum (prime rank : ℕ)
    (homomorphism : GroupType →* ImageType) (actor : Subgroup GroupType)
    (injective : Function.Injective (homomorphism.domRestrict actor))
    (values : Subgroup GroupType → Subgroup GroupType) :
    signalizerSpectrum prime rank (actor.map homomorphism)
      (signalizerImageValues homomorphism actor values) ⊆
        signalizerSpectrum prime rank actor values :=
  signalizer_spectrum_subset_of_supported prime rank _ _ _
    (signalizer_image_supported prime rank homomorphism actor injective values _
      (signalizer_values_spectrum_supported prime rank actor values))

theorem signalizer_subgroup_spectrum (prime rank : ℕ)
    (actor ambient : Subgroup GroupType) (contained : actor ≤ ambient)
    (values : Subgroup GroupType → Subgroup GroupType) :
    signalizerSpectrum prime rank (actor.subgroupOf ambient)
      (signalizerSubgroupValues ambient values) ⊆ signalizerSpectrum prime rank actor values :=
  signalizer_spectrum_subset_of_supported prime rank _ _ _
    (signalizer_subgroup_supported prime rank actor ambient contained values _
      (signalizer_values_spectrum_supported prime rank actor values))

theorem signalizer_prime_subfunctor_spectrum [Finite GroupType]
    (prime rank : ℕ) (prime_prime : prime.Prime)
    (actor : Subgroup GroupType) (elementary : IsElemAbelian prime actor)
    (values : Subgroup GroupType → Subgroup GroupType) (primes : Set ℕ)
    (coprime : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      Nat.Coprime prime (Nat.card (values selected)))
    (normalized : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      actor ≤ Subgroup.normalizer (values selected : Set GroupType))
    (balanced : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      ∀ other ∈ signalizerFunctorEk prime rank actor,
        values selected ⊓ Subgroup.centralizer (other : Set GroupType) ≤ values other)
    (solvable : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      Group.IsSolvable (values selected)) :
    signalizerSpectrum prime rank actor (signalizerPrimeValue prime rank actor values primes) ⊆
      signalizerSpectrum prime rank actor values ∩ primes := by
  intro groupPrime member
  refine ⟨signalizer_spectrum_of_le prime rank actor values _
    (fun selected _ => signalizer_prime_value_le prime rank actor values primes selected) member, ?_⟩
  exact signalizer_spectrum_subset_of_supported prime rank actor _ primes
    (fun selected selected_member => signalizer_prime_value_supported prime rank prime_prime actor
      elementary values primes balanced selected selected_member (coprime selected selected_member)
      (normalized selected selected_member) (solvable selected selected_member)) member

end CFSG.SignalizerFunctor.Helpers
