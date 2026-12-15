/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NonabelianAmbientUniqueNonregularLine.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.CentralPlaneConstrainedTransitivity
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
import CFSG.FeitThompson.Local.CoprimePlaneGeneratesSolvableGroup
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.MaximalPlaneDerivedNormalComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NonabelianAmbientPlaneCentralizer
import CFSG.FeitThompson.Local.NonregularPlaneLineUniqueCentralizer
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaCoreNontrivial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.ExponentComplementCyclicHallAction
import CFSG.FeitThompson.OddOrder.MaximalSubgroupsSelfNormalizing
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SigmaCentralizerTransitivity
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.CoprimePrimeAutFixedConjugacyClasses
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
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
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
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
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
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
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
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
public import Mathlib

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise

variable {G : Type*} [Group G] {p : ℕ}

theorem le_of_forall_inf_centralizer_singleton_le [Finite G] (hp : p.Prime) {A Q Z : Subgroup G}
    (hAcard : Nat.card A = p ^ 2) (hAexp : ∀ x ∈ A, x ^ p = 1)
    (hAN : A ≤ normalizer (Q : Set G)) (hQsolv : Group.IsSolvable Q)
    (hpQ : ¬ p ∣ Nat.card Q)
    (hle : ∀ a ∈ A, a ≠ 1 → Q ⊓ centralizer ({a} : Set G) ≤ Z) :
    Q ≤ Z := by
  have := hQsolv
  have hexp : ∀ a : A, a ^ p = 1 := fun a => Subtype.ext (by simpa using hAexp (a : G) a.2)
  set ρ : A →* MulAut Q := Q.normalizerMonoidHom.comp (Subgroup.inclusion hAN) with hρ
  have hkey := iSup_autFixedSubgroup_eq_top hp hAcard hexp ρ hpQ
  have hW : (⨆ (a : A) (_ : a ≠ 1), autFixedSubgroup (ρ a)) ≤ Z.subgroupOf Q := by
    refine iSup₂_le fun a ha y hy => ?_
    have h1 := congrArg Subtype.val (mem_autFixedSubgroup.1 hy)
    rw [hρ] at h1
    simp only [MonoidHom.coe_comp, Function.comp_apply,
      Subgroup.normalizerMonoidHom_apply_apply_coe, Subgroup.coe_inclusion] at h1
    have ha' : (a : G) ≠ 1 := fun h => ha (Subtype.ext h)
    exact hle (a : G) a.2 ha'
      ⟨y.2, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 (mul_inv_eq_iff_eq_mul.1 h1).symm⟩
  rw [hkey] at hW
  intro x hx
  exact hW (mem_top (⟨x, hx⟩ : Q))

theorem map_conj_inv_eq_self_of_mem_centralizer {A : Subgroup G} {g : G}
    (hg : g ∈ centralizer (A : Set G)) : A.map (MulAut.conj g⁻¹ : G →* G) = A := by
  have key : ∀ a ∈ A, g⁻¹ * a * g = a := by
    intro a ha
    have h : a * g = g * a := mem_centralizer_iff.1 hg a ha
    calc g⁻¹ * a * g = g⁻¹ * (a * g) := by group
      _ = g⁻¹ * (g * a) := by rw [h]
      _ = a := by group
  refine le_antisymm ?_ fun x hx => ?_
  · rintro x ⟨a, ha, rfl⟩
    have h2 : (MulAut.conj g⁻¹ : G →* G) a = a := by simpa using key a ha
    rw [h2]; exact ha
  · exact ⟨x, hx, by simpa using key x hx⟩

theorem mem_normalizer_inf_of_mem_of_mem {H K : Subgroup G} {g : G}
    (hH : g ∈ normalizer (H : Set G)) (hK : g ∈ normalizer (K : Set G)) :
    g ∈ normalizer ((H ⊓ K : Subgroup G) : Set G) := by
  rw [mem_normalizer_iff_conj_smul_eq] at hH hK ⊢
  rw [smul_inf, hH, hK]

theorem mem_normalizer_centralizer_of_mem_normalizer {K : Subgroup G} {g : G}
    (hg : g ∈ normalizer (K : Set G)) :
    g ∈ normalizer ((centralizer (K : Set G) : Subgroup G) : Set G) := by
  rw [mem_normalizer_iff_conj_smul_eq] at hg ⊢
  rw [← centralizer_conj_smul, hg]

theorem eq_of_le_of_le_of_ne_of_natCard_eq_sq [Finite G] (hp : p.Prime) {A A₀ B : Subgroup G}
    (hAcard : Nat.card A = p ^ 2) (hA₀card : Nat.card A₀ = p) (h₀B : A₀ ≤ B) (hBA : B ≤ A)
    (hne : B ≠ A) : B = A₀ := by
  have hdvd : Nat.card B ∣ p ^ 2 := hAcard ▸ Subgroup.card_dvd_of_le hBA
  have hdvd0 : p ∣ Nat.card B := hA₀card ▸ Subgroup.card_dvd_of_le h₀B
  obtain ⟨k, hk⟩ := hdvd0
  have hk' : k ∣ p := by
    have h1 : p * k ∣ p * p := by rw [← hk, ← pow_two]; exact hdvd
    exact (mul_dvd_mul_iff_left hp.ne_zero).1 h1
  rcases (hp.eq_one_or_self_of_dvd k hk') with rfl | rfl
  · exact (Subgroup.eq_of_le_of_card_ge h₀B (by simp [hk, hA₀card])).symm
  · exact absurd (Subgroup.eq_of_le_of_card_ge hBA (by rw [hAcard, hk, ← pow_two])) hne

theorem le_conj_smul_of_conj_inv_smul_le {H K : Subgroup G} {g : G}
    (h : MulAut.conj g⁻¹ • H ≤ K) : H ≤ MulAut.conj g • K := by
  have h2 : MulAut.conj g • (MulAut.conj g⁻¹ • H) ≤ MulAut.conj g • K := smul_mono_right _ h
  rwa [smul_smul, show MulAut.conj g * MulAut.conj g⁻¹ = 1 by
    rw [← map_mul, mul_inv_cancel, map_one], one_smul] at h2

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup Pointwise CFSG.FeitThompson

universe u

theorem FNI_nonabelian_ambient_unique_nonregular_line
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FPL_low_rank_sylow_central_product.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_outside_sigma_plane_structure.{u}) :
    _root_.CFSG.FeitThompson.Statements.FNI_nonabelian_ambient_unique_nonregular_line.{u} := by
  intro G _ _ hG p M A E hOSP hSC hAE hnonab
  have hp : p.Prime := hOSP.prime
  have hfp := Fact.mk hp
  have := hG.isSimpleGroup
  have hFin : Fintype G := Fintype.ofFinite G
  have hM : IsCoatom M := hOSP.isCoatom
  have hG02 : CFSG.FeitThompson.IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG03 : CFSG.FeitThompson.Prep03.IsAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG08 : CFSG.FeitThompson.Prep08.IsMinimalSimpleOddOrder G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable_of_ne_top⟩
  have hsemi := hSC.isInternalSemidirectProduct
  have hsetup : CFSG.FeitThompson.Prep03.IsPlaneSetup G p M A E :=
    ⟨hG03, hM, hp, hOSP.notMem_sigmaPrimes, hOSP.le, hOSP.isElementaryAbelianPlane,
      ⟨hsemi.left_le, hsemi.right_le, hsemi.le_normalizer, hsemi.sup_eq,
        disjoint_iff.1 hsemi.disjoint⟩, hAE⟩
  have hplane08 : CFSG.FeitThompson.Prep08.IsPlaneAt p A :=
    ⟨isElementaryAbelian_iff_isElementaryAbelianSubgroup.2
      hOSP.isElementaryAbelianPlane.isElementaryAbelianSubgroup,
      hOSP.isElementaryAbelianPlane.natCard'⟩
  have hAcard : Nat.card A = p ^ 2 := hOSP.isElementaryAbelianPlane.natCard'
  have hAexp : ∀ x ∈ A, x ^ p = 1 :=
    hOSP.isElementaryAbelianPlane.isElementaryAbelianSubgroup.pow_eq_one
  obtain ⟨hEnormA, hlines, -, -, -⟩ := h₂ G hG p M A E hOSP hSC hAE
  obtain ⟨hSnil, hSCA, -⟩ := h₆ G hG08 M A p hM hp hOSP.notMem_sigmaPrimes hOSP.le hplane08
  have hSne : sigmaCore M ≠ ⊥ := (FBG_sigma_core_nontrivial h₁ G hG02 M hM).2
  have hSsolv : Group.IsSolvable (sigmaCore M) := by have := hSnil; infer_instance
  have hpS : ¬ p ∣ Nat.card (sigmaCore M) :=
    not_dvd_natCard_sigmaCore_of_notMem_sigmaPrimes hp hOSP.notMem_sigmaPrimes
  have hANS : A ≤ normalizer ((sigmaCore M : Subgroup G) : Set G) :=
    hOSP.le.trans hsemi.le_normalizer
  have hAp : IsPGroup p A := IsPGroup.of_card hAcard
  obtain ⟨P', hP'⟩ := (hAp.of_equiv (subgroupOfEquivOfLe hAE).symm).exists_le_sylow
  set P : Subgroup G := (P' : Subgroup ↥E).map E.subtype with hPdef
  have hAP : A ≤ P := fun x hx =>
    ⟨⟨x, hAE hx⟩, hP' (show (⟨x, hAE hx⟩ : ↥E) ∈ A.subgroupOf E from hx), rfl⟩
  have hPsyl : CFSG.FeitThompson.Prep03.IsSylowOf p P E := by
    refine ⟨Subgroup.map_subtype_le _, ?_⟩
    rw [hPdef, Subgroup.card_subtype]
    exact P'.card_eq_multiplicity
  obtain ⟨R', hPR⟩ := (P'.isPGroup.map E.subtype).exists_le_sylow
  set R : Subgroup G := (R' : Subgroup G) with hRdef
  obtain ⟨Q, hQ, hQnc⟩ := hnonab
  obtain ⟨hPcomm, hRnc, hPltR, hRM, hCRA, hZall⟩ :=
    FNI_nonabelian_ambient_plane_centralizer h₂ h₄ h₅ G hG03 p M A E P R hsetup
      ⟨Q, (_root_.CFSG.FeitThompson.isSylowSubgroup_iff_natCard hp).1 hQ, hQnc⟩ hPsyl hAP
      R'.card_eq_multiplicity hPR
  set Z₀ : Subgroup G := subgroupCenterTorsionBy R p with hZ₀def
  obtain ⟨hZ₀A, hZ₀card, htrans⟩ := hZall Z₀ (by
    ext z
    simp only [hZ₀def, SetLike.mem_coe, mem_subgroupCenterTorsionBy, Set.mem_ofPred_eq,
      CFSG.FeitThompson.Prep03.cent, Subgroup.mem_inf, mem_centralizer_iff]
    tauto)
  have hRZ₀ : R ≤ centralizer ((Z₀ : Subgroup G) : Set G) :=
    le_centralizer_iff.1 fun z hz =>
      mem_centralizer_iff.2 fun x hx => ((mem_subgroupCenterTorsionBy.1 hz).2.1 x hx)
  have hRnotle : ¬ R ≤ M := fun h => hPltR.not_ge (hRM ▸ le_inf le_rfl h)
  obtain ⟨e, heA, he1, heC⟩ :=
    exists_ne_one_inf_centralizer_singleton_ne_bot hp hAcard hAexp hANS hSsolv hpS hSne
  set A₀ : Subgroup G := zpowers e with hA₀def
  have hA₀A : A₀ ≤ A := zpowers_le.2 heA
  have hA₀card : Nat.card A₀ = p := by
    rw [hA₀def, Nat.card_zpowers, orderOf_eq_prime (hAexp e heA) he1]
  have hcentA₀ : centralizer ((A₀ : Subgroup G) : Set G) = centralizer ({e} : Set G) := by
    rw [hA₀def]; exact centralizer_coe_zpowers e
  have hA₀C : sigmaCore M ⊓ centralizer ((A₀ : Subgroup G) : Set G) ≠ ⊥ := by
    rw [hcentA₀]; exact heC
  obtain ⟨hUniq, -⟩ :=
    FNI_nonregular_plane_line_unique_centralizer h₂ h₃ G hG p M A E A₀ hOSP hSC hAE
      (hA₀A.trans hAE) hA₀card hA₀C
  have hA₀Z : A₀ ≠ Z₀ := fun h =>
    hRnotle ((h ▸ hRZ₀ : R ≤ centralizer ((A₀ : Subgroup G) : Set G)).trans hUniq.le)
  have hout : ∀ X : Subgroup G, X ≤ E → Nat.card X = p → X ≠ A₀ →
      ¬ centralizer (X : Set G) ≤ M := by
    intro X hXE hXcard hXA₀
    have hXA : X ≤ A := hlines X hXE hXcard
    by_cases hXZ : X = Z₀
    ·
      exact fun h => hRnotle ((hXZ ▸ hRZ₀ : R ≤ centralizer (X : Set G)).trans h)
    obtain ⟨g, hgmem, hgeq⟩ := htrans A₀ X hA₀A hXA hA₀card hXcard hA₀Z hXZ
    obtain ⟨hgN, hgR⟩ := mem_inf.1 hgmem
    have hgX : MulAut.conj g⁻¹ • A₀ = X := hgeq
    have hgM : g ∉ M := by
      intro hgMmem
      have hgP : g ∈ P := hRM ▸ mem_inf.2 ⟨hgR, hgMmem⟩
      have hfix : MulAut.conj g⁻¹ • A₀ = A₀ :=
        map_conj_inv_eq_self_of_mem_centralizer
          (le_centralizer_of_isMulCommutative_of_le hPcomm (hA₀A.trans hAP) hgP)
      exact hXA₀ (by rw [← hgX, hfix])
    have hCX : centralizer (X : Set G)
        = MulAut.conj g⁻¹ • centralizer ((A₀ : Subgroup G) : Set G) := by
      rw [← hgX, ← centralizer_conj_smul]
    intro hle
    have hMg : MulAut.conj g • M = M :=
      hUniq.eq_of_isCoatom (isCoatom_conj_smul hM g)
        (le_conj_smul_of_conj_inv_smul_le (by rw [← hCX]; exact hle))
    exact hgM (by
      have hmem : g ∈ normalizer (M : Set G) := mem_normalizer_iff_conj_smul_eq.2 hMg
      rwa [normalizer_coe_eq_of_isCoatom hG.not_isMulCommutative hM] at hmem)
  have hfree : ∀ X : Subgroup G, X ≤ E → Nat.card X = p → X ≠ A₀ →
      sigmaCore M ⊓ centralizer (X : Set G) = ⊥ := by
    intro X hXE hXcard hXA₀
    by_contra hne
    exact hout X hXE hXcard hXA₀
      (FNI_nonregular_plane_line_unique_centralizer h₂ h₃ G hG p M A E X hOSP hSC hAE hXE
        hXcard hne).1.le
  have hSA₀ : sigmaCore M ≤ centralizer ((A₀ : Subgroup G) : Set G) := by
    refine le_of_forall_inf_centralizer_singleton_le hp hAcard hAexp hANS hSsolv hpS ?_
    intro a ha ha1
    have hXa : (zpowers a : Subgroup G) ≤ A := zpowers_le.2 ha
    have hXacard : Nat.card (zpowers a : Subgroup G) = p := by
      rw [Nat.card_zpowers, orderOf_eq_prime (hAexp a ha) ha1]
    have hcent : centralizer ((zpowers a : Subgroup G) : Set G) = centralizer ({a} : Set G) :=
      centralizer_coe_zpowers a
    by_cases hXaA₀ : (zpowers a : Subgroup G) = A₀
    · rw [← hcent, hXaA₀]
      exact inf_le_right
    · rw [← hcent, hfree _ (hXa.trans hAE) hXacard hXaA₀]
      exact bot_le
  have hA₀eq : A₀ = A ⊓ centralizer ((sigmaCore M : Subgroup G) : Set G) := by
    refine (eq_of_le_of_le_of_ne_of_natCard_eq_sq hp hAcard hA₀card
      (le_inf hA₀A (le_centralizer_iff.2 hSA₀)) inf_le_left ?_).symm
    intro hAeq
    have hAC : A ≤ centralizer ((sigmaCore M : Subgroup G) : Set G) := hAeq ▸ inf_le_right
    exact hSne (by
      rw [← hSCA]
      exact (inf_eq_left.2 (le_centralizer_iff.1 hAC)).symm)
  refine ⟨A₀, hA₀A, hA₀card, inf_eq_left.2 hSA₀, fun X hXE hXcard hXA₀ =>
    ⟨hfree X hXE hXcard hXA₀, hout X hXE hXcard hXA₀⟩, hA₀eq, hA₀A.trans hOSP.le, ?_⟩
  rw [← hsemi.sup_eq]
  refine sup_le (hSA₀.trans (centralizer_le_normalizer _)) fun x hx => ?_
  rw [hA₀eq]
  exact mem_normalizer_inf_of_mem_of_mem (hEnormA hx)
    (mem_normalizer_centralizer_of_mem_normalizer (hsemi.le_normalizer (hSC.le hx)))

end

end CFSG.FeitThompson.Proofs
