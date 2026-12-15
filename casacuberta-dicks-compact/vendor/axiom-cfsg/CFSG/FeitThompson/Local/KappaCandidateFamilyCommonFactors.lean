/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaCandidateFamilyCommonFactors.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.LocalTypeI
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.KappaFixedPrimeCentralizerSylowUnique
import CFSG.FeitThompson.Local.KappaGlobalPairExhaustion
import CFSG.FeitThompson.Local.KappaHallThirdFactorSupportedComplement
import CFSG.FeitThompson.Local.KappaNormalizerReflection
import CFSG.FeitThompson.Local.KappaReflectedCommonNormalizer
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.NormalBetaSylowControlsFittingPrimes
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
import CFSG.FeitThompson.OddOrder.MaximalOvergroupExistence
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Rat
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.GCD.BigOperators
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.Ring
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop

namespace CFSG.FeitThompson.Prep03

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {G : Type*} [Group G] {X Y W : Subgroup G}

theorem IsDirect.symm (h : IsDirect X Y W) : IsDirect X W Y := by
  refine ⟨h.2.1, h.1, ?_, ?_, ?_⟩
  · rw [sup_comm]; exact h.2.2.1
  · rw [inf_comm]; exact h.2.2.2.1
  · rw [Subgroup.commutator_comm]; exact h.2.2.2.2

theorem IsDirect.relIndex_left [Finite G] (h : IsDirect X Y W) :
    Y.relIndex (Y ⊔ W) = Nat.card ↥W := by
  have h' := h.symm.relIndex_right
  rwa [sup_comm] at h'

theorem IsDirect.le_normalizer_left (h : IsDirect X Y W) :
    Y ⊔ W ≤ Subgroup.normalizer (Y : Set G) := by
  have h' := h.symm.le_normalizer_right
  rwa [sup_comm] at h'

end

end CFSG.FeitThompson.Prep03

namespace CFSG.FeitThompson

public section

open _root_.Subgroup CFSG.FeitThompson.Prep03

variable {G : Type*} [Group G]

theorem isHallPiOf_of_isDirect [Finite G] {T L B Z : Subgroup G}
    (hdir : IsDirect Z L B) (hL : ∀ r ∈ (Nat.card ↥L).primeFactors, r ∈ kappaPrimes T)
    (hB : B ≤ sigmaCore T) :
    IsHallPiOf (sigmaPrimes T)ᶜ L Z ∧ Z ≤ Subgroup.normalizer (L : Set G) ∧
      IsHallPiOf (sigmaPrimes T) B Z ∧ Z ≤ Subgroup.normalizer (B : Set G) := by
  have hBσ : ∀ r ∈ (Nat.card ↥B).primeFactors, r ∈ sigmaPrimes T := fun r hr =>
    isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore T) r
      (Nat.mem_primeFactors.2 ⟨Nat.prime_of_mem_primeFactors hr,
        (Nat.dvd_of_mem_primeFactors hr).trans (Subgroup.card_dvd_of_le hB), Nat.card_pos.ne'⟩)
  have hsup : L ⊔ B = Z := hdir.2.2.1
  refine ⟨⟨hdir.1, fun r hr => notMem_sigmaPrimes_of_mem_kappaPrimes (hL r hr), fun r hr => ?_⟩,
    ?_, ⟨hdir.2.1, hBσ, fun r hr => ?_⟩, ?_⟩
  · rw [← hsup, hdir.relIndex_left] at hr
    exact not_not.2 (hBσ r hr)
  · rw [← hsup]; exact hdir.le_normalizer_left
  · rw [← hsup, hdir.relIndex_right] at hr
    exact notMem_sigmaPrimes_of_mem_kappaPrimes (hL r hr)
  · rw [← hsup]; exact hdir.le_normalizer_right

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup CFSG.FeitThompson
open CFSG.FeitThompson
open CFSG.FeitThompson.Prep03

universe u

theorem FNI_kappa_candidate_family_common_factors
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FBG_tau_two_hall_abelian.{u})
    (h₃ : Statements.FNI_kappa_normalizer_centralizer_structure.{u})
    (h₄ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₅ : Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₆ : Statements.FTS_sigma_prime_separation.{u})
    (h₇ : Statements.FTS_tau_one_fixed_line_centralizer_unique.{u}) :
    Statements.FNI_kappa_candidate_family_common_factors.{u} := by
  classical
  intro G _ _ M K A Z I hsetup hI
  have hamb := hsetup.ambient
  have hM := hsetup.isCoatom
  have hsimple := hamb.isSimpleGroup
  have hna := hamb.not_isMulCommutative
  have hrefl := FNI_kappa_normalizer_reflection h₁ h₂ h₃ h₄ h₅ h₆ h₇
  have hcomm := FNI_kappa_reflected_common_normalizer h₁ h₂ h₃ h₄ h₅ h₆ h₇
  have hfixed := FNI_kappa_fixed_prime_centralizer_and_sylow_uniqueness h₁ h₄ h₇
  obtain ⟨hdirM, -, hprimeM⟩ := h₃ G M K A Z hsetup
  have hmemI : ∀ T ∈ I, T = M ∨ (IsCoatom T ∧ ∃ X : Subgroup G, X ≤ K ∧ (Nat.card ↥X).Prime ∧
      Subgroup.normalizer (X : Set G) ≤ T) := by
    intro T hT
    rw [hI] at hT
    exact hT
  have hMI : M ∈ I := by rw [hI]; exact Or.inl rfl
  have hIcoatom : ∀ T ∈ I, IsCoatom T := by
    intro T hT
    rcases hmemI T hT with h | ⟨hTc, -⟩
    · exact h ▸ hM
    · exact hTc
  have hlast : ∀ X : Subgroup G, X ≤ K → (Nat.card ↥X).Prime →
      ∃ T ∈ I, T ≠ M ∧ Subgroup.normalizer (X : Set G) ≤ T ∧ X ≤ sigmaCore T := by
    intro X hXK hXp
    obtain ⟨T, hT, hle⟩ := exists_isCoatom_ge_of_ne_top
      (normalizer_ne_top_of_natCard_eq_prime hna hXp rfl)
    have hTI : T ∈ I := by rw [hI]; exact Or.inr ⟨hT, X, hXK, hXp, hle⟩
    obtain ⟨hnc, -, -, -, -⟩ := hrefl G M K A Z hsetup X T hXK hXp hT hle
    have hTM : T ≠ M := fun h => hnc ⟨1, by rw [conjSub_one]; exact h⟩
    exact ⟨T, hTI, hTM, hle, ((hprimeM X hXK hXp).2.2 T hT hle)⟩
  have hKbot : K ≠ ⊥ :=
    (h₄ G hamb M K hM hsetup.kappa_nonempty hsetup.isHall_K).1
  obtain ⟨q₀, hq₀, hq₀K⟩ := Nat.exists_prime_and_dvd (n := Nat.card ↥K)
    (fun h => hKbot (Subgroup.card_eq_one.1 h))
  obtain ⟨x₀, hx₀, hx₀ord⟩ := exists_mem_orderOf_eq_of_dvd hq₀ hq₀K
  have hX₀K : zpowers x₀ ≤ K := zpowers_le.2 hx₀
  have hX₀card : Nat.card ↥(zpowers x₀) = q₀ := by rw [Nat.card_zpowers, hx₀ord]
  obtain ⟨T₀, hT₀I, hT₀M, -, -⟩ := hlast (zpowers x₀) hX₀K (hX₀card ▸ hq₀)
  have hZle : ∀ T ∈ I, Z ≤ T := by
    intro T hT
    rcases hmemI T hT with h | ⟨hTc, X, hXK, hXp, hNX⟩
    · subst h
      rw [hsetup.Z_eq]
      refine sup_le hsetup.isHall_K.1 ?_
      rw [hsetup.A_eq]
      exact le_trans inf_le_left (sigmaCore_le T)
    · exact (hrefl G M K A Z hsetup X T hXK hXp hTc hNX).2.1
  have hZlt : ∀ T ∈ I, Z < T := by
    intro T hT
    refine lt_of_le_of_ne (hZle T hT) ?_
    intro hZT
    have hTT₀ : T ≤ T₀ := by rw [← hZT]; exact hZle T₀ hT₀I
    have hTM : T ≤ M := by rw [← hZT]; exact hZle M hMI
    by_cases hc : T = M
    · exact hT₀M (((hIcoatom T hT).le_iff_eq (hIcoatom T₀ hT₀I).ne_top).1 hTT₀ ▸ hc)
    · exact hc ((((hIcoatom T hT).le_iff_eq hM.ne_top).1 hTM).symm)
  have key : ∀ KT : Subgroup G → Subgroup G, KT M = K →
      (∀ T ∈ I, T ≠ M → IsHallPiOf (kappaPrimes T) (KT T) T ∧ A ≤ KT T) →
      ∀ T ∈ I, IsKappaSetup G T (KT T) (kappaA KT T) Z ∧
        IsDirect Z (KT T) (kappaA KT T) ∧
        Z = Subgroup.normalizer ((KT T : Subgroup G) : Set G) ⊓ T := by
    intro KT hKTM hKT T hTI
    by_cases hTM : T = M
    · rw [hTM]
      have hAM : kappaA KT M = A := by simp only [kappaA, hKTM, hsetup.A_eq]
      have hZN : Z = Subgroup.normalizer (K : Set G) ⊓ M := by
        rw [hsetup.Z_eq, hdirM.2.2.1]
      refine ⟨?_, ?_, ?_⟩
      · exact
          { ambient := hamb
            isCoatom := hM
            kappa_nonempty := hsetup.kappa_nonempty
            isHall_K := by rw [hKTM]; exact hsetup.isHall_K
            A_eq := by rw [hAM, hsetup.A_eq, hKTM]
            Z_eq := by rw [hKTM, hAM]; exact hsetup.Z_eq }
      · rw [hKTM, hAM, hZN]; exact hdirM
      · rw [hKTM]; exact hZN
    · obtain ⟨hTc, X, hXK, hXp, hNX⟩ := (hmemI T hTI).resolve_left hTM
      obtain ⟨hHall, hAL⟩ := hKT T hTI hTM
      obtain ⟨-, -, hκT, -, -⟩ := hrefl G M K A Z hsetup X T hXK hXp hTc hNX
      obtain ⟨hdir, hZeq⟩ := hcomm G M K A Z hsetup X T (KT T) (kappaA KT T)
        hXK hXp hTc hNX hHall hAL rfl
      refine ⟨?_, hdir, hZeq⟩
      exact
        { ambient := hamb
          isCoatom := hTc
          kappa_nonempty := hκT
          isHall_K := hHall
          A_eq := rfl
          Z_eq := hdir.2.2.1.symm }
  refine ⟨?_, ?_, ?_, hlast⟩
  ·
    refine ⟨fun T => if T = M then K else
      if h : ∃ L : Subgroup G, IsHallPiOf (kappaPrimes T) L T ∧ A ≤ L then h.choose else K,
      by simp, ?_⟩
    intro T hTI hTM
    obtain ⟨hTc, X, hXK, hXp, hNX⟩ := (hmemI T hTI).resolve_left hTM
    obtain ⟨-, -, -, hex, -⟩ := hrefl G M K A Z hsetup X T hXK hXp hTc hNX
    simp only [ite_eq_right hTM, dite_eq_left hex]
    exact hex.choose_spec
  ·
    have h : (1 : ℕ) < I.ncard :=
      (Set.one_lt_ncard (Set.toFinite I)).2 ⟨M, hMI, T₀, hT₀I, fun h => hT₀M h.symm⟩
    omega
  · intro KT hKTM hKT
    refine ⟨fun T hT => ((key KT hKTM hKT T hT).1).kappa_nonempty, ?_, ?_⟩
    · intro T hT
      obtain ⟨hsetupT, hdir, hZeq⟩ := key KT hKTM hKT T hT
      have hAT : kappaA KT T ≤ sigmaCore T := inf_le_left
      obtain ⟨hh1, hh2, hh3, hh4⟩ := isHallPiOf_of_isDirect hdir hsetupT.isHall_K.2.1 hAT
      exact ⟨(hfixed G T (KT T) (kappaA KT T) Z hsetupT).1, hdir, hZeq, hZlt T hT,
        hh1, hh2, hh3, hh4⟩
    · intro T hT V hV hTV
      obtain ⟨hsetupT, hdirT, hZeqT⟩ := key KT hKTM hKT T hT
      obtain ⟨hsetupV, hdirV, hZeqV⟩ := key KT hKTM hKT V hV
      have hATS : kappaA KT T ≤ sigmaCore T := inf_le_left
      have hAVS : kappaA KT V ≤ sigmaCore V := inf_le_left
      obtain ⟨hhT1, hhT2, hhT3, hhT4⟩ :=
        isHallPiOf_of_isDirect hdirT hsetupT.isHall_K.2.1 hATS
      obtain ⟨hhV1, hhV2, hhV3, hhV4⟩ :=
        isHallPiOf_of_isDirect hdirV hsetupV.isHall_K.2.1 hAVS
      obtain ⟨hATbot, hcentT, -⟩ := hfixed G T (KT T) (kappaA KT T) Z hsetupT
      obtain ⟨hAVbot, hcentV, -⟩ := hfixed G V (KT V) (kappaA KT V) Z hsetupV
      have hinf : kappaA KT T ⊓ kappaA KT V = ⊥ := by
        by_contra hne
        obtain ⟨r, hr, hrdvd⟩ := Nat.exists_prime_and_dvd
          (n := Nat.card ↥(kappaA KT T ⊓ kappaA KT V)) (fun h => hne (Subgroup.card_eq_one.1 h))
        obtain ⟨y, hy, hyord⟩ := exists_mem_orderOf_eq_of_dvd hr hrdvd
        have hQ : zpowers y ≤ kappaA KT T ⊓ kappaA KT V := zpowers_le.2 hy
        have hQcard : Nat.card ↥(zpowers y) = r := by rw [Nat.card_zpowers, hyord]
        have h1 := (hcentV r (zpowers y) hr (hQ.trans inf_le_right) hQcard).1
        exact hTV ((hcentT r (zpowers y) hr (hQ.trans inf_le_left) hQcard).2 V
          (hIcoatom V hV) h1).symm
      have hout : ∀ r ∈ (Nat.card ↥(kappaA KT T)).primeFactors, r ∈ (sigmaPrimes V)ᶜ := by
        intro r hr hrσ
        obtain ⟨y, hy, hyord⟩ := exists_mem_orderOf_eq_of_dvd
          (Nat.prime_of_mem_primeFactors hr) (Nat.dvd_of_mem_primeFactors hr)
        have hQ : zpowers y ≤ kappaA KT T := zpowers_le.2 hy
        have hQcard : Nat.card ↥(zpowers y) = r := by rw [Nat.card_zpowers, hyord]
        have hQπ : ∀ s ∈ (Nat.card ↥(zpowers y)).primeFactors, s ∈ sigmaPrimes V := by
          intro s hs
          rw [hQcard, (Nat.prime_of_mem_primeFactors hr).primeFactors,
            Finset.mem_singleton] at hs
          exact hs ▸ hrσ
        have hQV : zpowers y ≤ kappaA KT V :=
          le_of_isHallPiOf_of_le_normalizer hhV3 hhV4 (hQ.trans hdirT.2.1) hQπ
        have hbot : zpowers y ≤ ⊥ := hinf ▸ le_inf hQ hQV
        have hone : Nat.card ↥(zpowers y) = 1 := Subgroup.card_eq_one.2 (le_bot_iff.1 hbot)
        rw [hQcard] at hone
        exact (Nat.prime_of_mem_primeFactors hr).ne_one hone
      refine ⟨hinf, le_of_isHallPiOf_of_le_normalizer hhV1 hhV2 hdirT.2.1 hout, ?_⟩
      rintro ⟨g, hg⟩
      obtain ⟨r, hr, hrdvd⟩ := Nat.exists_prime_and_dvd (n := Nat.card ↥(kappaA KT T))
        (fun h => hATbot (Subgroup.card_eq_one.1 h))
      have hrmem : r ∈ (Nat.card ↥(kappaA KT T)).primeFactors :=
        Nat.mem_primeFactors.2 ⟨hr, hrdvd, Nat.card_pos.ne'⟩
      have hrT : r ∈ sigmaPrimes T :=
        isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore T) r
          (Nat.mem_primeFactors.2 ⟨hr, hrdvd.trans (Subgroup.card_dvd_of_le hATS),
            Nat.card_pos.ne'⟩)
      exact hout r hrmem (by rw [← hg, sigmaPrimes_prep03_conjSub]; exact hrT)

end

end CFSG.FeitThompson.Proofs
