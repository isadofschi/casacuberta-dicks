/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaPairReciprocalHallData.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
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
import CFSG.FeitThompson.Local.HallKappaSubgroupTI
import CFSG.FeitThompson.Local.KappaFixedIntersectionSigmaContainment
import CFSG.FeitThompson.Local.KappaResidualInPrescribedComplement
import CFSG.FeitThompson.Local.KappaResidualPrimeOvergroupIntersection
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MixedElementsKappaCandidateTorus
import CFSG.FeitThompson.Local.MixedFittingCentralizerConstrained
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentSigmaPrimeSeparation
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SignalizerAuxiliaryBase
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.TwoBetaFixedCoresHallPosition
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
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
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
public import Mathlib.Algebra.Group.Submonoid.Units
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
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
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
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.Nat.Prime.Basic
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
public import Mathlib.FieldTheory.Finite.Trace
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
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.RingTheory.IntegralDomain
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup CFSG.FeitThompson
open CFSG.FeitThompson
open CFSG.FeitThompson.Prep03

universe u

variable {G : Type*} [Group G]

theorem le_centralizer_singleton_of_isCyclic {Z : Subgroup G} (hZ : IsCyclic ↥Z) {x : G}
    (hx : x ∈ Z) : Z ≤ centralizer ({x} : Set G) := by
  intro z hz
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  exact congrArg Subtype.val (hZ.isMulCommutative.is_comm.comm (⟨z, hz⟩ : ↥Z) ⟨x, hx⟩)

theorem FNI_kappa_pair_hall_intersection
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FNI_kappa_local_pair.{u})
    (h₃ : Statements.FNI_kappa_normalizer_centralizer_structure.{u})
    (h₄ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₅ : Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₆ : Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₇ : Statements.FTS_plane_maximal_overgroups.{u})
    (h₈ : Statements.FTS_sigma_prime_separation.{u})
    (h₉ : Statements.FTS_tau_one_fixed_line_centralizer_unique.{u}) :
    Statements.FNI_kappa_pair_hall_intersection.{u} := by
  intro G _ _ M K A Z Ms hsetup hMs hex huniq
  obtain ⟨Mstar, ⟨hMstarco, hexs⟩, -, hnc, hAbot, hAhall, hKeq, hdir, hZcyc,
    hNKM, hNAMstar, -, -, hTI, -⟩ := h₂ G M K A Z hsetup
  have hMM : Mstar = Ms := huniq Mstar hMstarco hexs
  subst hMM
  have hamb := hsetup.ambient
  have hM := hsetup.isCoatom
  have hKH := hsetup.isHall_K
  have hAeq := hsetup.A_eq
  have hZeq := hsetup.Z_eq
  have hFT : IsFTAmbient G :=
    ⟨hamb.isSimpleGroup, hamb.not_isMulCommutative, hamb.odd_natCard, hamb.forall_isSolvable⟩
  have hmin : Prep09.IsMinimalSimpleOddOrder G :=
    ⟨hamb.odd_natCard, hamb.isSimpleGroup, hamb.not_isMulCommutative, hamb.forall_isSolvable⟩
  have hAS : A ≤ sigmaCore M := by rw [hAeq]; exact inf_le_left
  have hKM : K ≤ M := hKH.1
  have hAM : A ≤ M := hAS.trans (sigmaCore_le M)
  have hKZ : K ≤ Z := by rw [hZeq]; exact le_sup_left
  have hAZ : A ≤ Z := by rw [hZeq]; exact le_sup_right
  have hZM : Z ≤ M := by rw [hZeq]; exact sup_le hKM hAM
  have hZMstar : Z ≤ Mstar := by rw [← hNAMstar]; exact inf_le_right
  have hAMstar : A ≤ Mstar := hAZ.trans hZMstar
  have hKS : K ≤ sigmaCore Mstar := by rw [← hKeq]; exact inf_le_left
  have hMstarsolv : Group.IsSolvable ↥Mstar := hamb.forall_isSolvable Mstar hMs.1
  have hdisj : sigmaPrimes M ∩ sigmaPrimes Mstar = ∅ :=
    h₈ G hmin M Mstar hM hMs fun g hg => hnc ⟨g, hg.symm⟩
  have hSinf : sigmaCore M ⊓ sigmaCore Mstar = ⊥ :=
    inf_eq_bot_of_isPiSubgroup (isPiSubgroup_sigmaCore M) (isPiSubgroup_sigmaCore Mstar) hdisj
  have hApi : IsPiSubgroup (sigmaPrimes M) A := (isPiSubgroup_sigmaCore M).of_le hAS
  obtain ⟨Y, hYhall, hAY⟩ := exists_isHallPiSubgroupOf_ge_of_isPiSubgroup hMstarsolv hAMstar hApi
  have hYne : Y ⊓ (sigmaCore M ⊓ centralizer (K : Set G)) ≠ ⊥ := by
    rw [show (sigmaCore M ⊓ centralizer (K : Set G)) = A from hAeq.symm, inf_eq_right.2 hAY]
    exact hAbot
  have hYS : Y ≤ sigmaCore M :=
    FTS_kappa_fixed_intersection_sigma_containment h₁ h₄ h₅ h₆ h₇ h₈ h₉ G hFT M hM
      hsetup.kappa_nonempty K (isHallPiSubgroupOf_of_isHallPiOf hKH fun _ _ => Iff.rfl)
      Y hYhall.isPiSubgroup hYne
  have hYK : ⁅Y, K⁆ ≤ sigmaCore M := by
    have h := commutator_le_of_le_of_le_normalizer (K := sigmaCore M) (X := M) (Y := K) (A := Y)
      hKM (le_normalizer_sigmaCore M) hYS
    rwa [Subgroup.commutator_comm] at h
  have hYK' : ⁅Y, K⁆ ≤ sigmaCore Mstar :=
    commutator_le_of_le_of_le_normalizer (K := sigmaCore Mstar) (X := Mstar) (Y := Y) (A := K)
      hYhall.le (le_normalizer_sigmaCore Mstar) hKS
  have hcomm : (⁅Y, K⁆ : Subgroup G) = ⊥ := le_bot_iff.1 (hSinf ▸ le_inf hYK hYK')
  have hYC : Y ≤ centralizer (K : Set G) :=
    Subgroup.commutator_eq_bot_iff_le_centralizer.1 hcomm
  have hYA : Y = A := le_antisymm (by rw [hAeq]; exact le_inf hYS hYC) hAY
  have hAhallσ : IsHallPiOf (sigmaPrimes M) A Mstar := by
    rw [← hYA]; exact isHallPiOf_of_isHallPiSubgroupOf hYhall
  have hcarddvd : Nat.card ↥(sigmaCore M ⊓ Mstar) ∣ Nat.card ↥A :=
    natCard_dvd_natCard_of_isPiSubgroup (hYA ▸ hYhall) inf_le_right
      ((isPiSubgroup_sigmaCore M).of_le inf_le_left)
  have h2 : sigmaCore M ⊓ Mstar = A :=
    (eq_of_le_of_card_ge (le_inf hAS hAMstar) (Nat.le_of_dvd Nat.card_pos hcarddvd)).symm
  have h3 : M ⊓ Mstar = Z := by
    refine le_antisymm ?_ (le_inf hZM hZMstar)
    have hnorm : M ⊓ Mstar ≤ normalizer (A : Set G) := by
      rw [← h2]
      exact le_trans (inf_le_inf (le_normalizer_sigmaCore M) Subgroup.le_normalizer)
        Subgroup.inf_normalizer_le_normalizer_inf
    rw [← hNAMstar]
    exact le_inf hnorm inf_le_right
  refine ⟨hAhallσ, h2, h3, fun x hxK hx1 y hyA hy1 => ⟨?_, ?_, ?_⟩⟩
  ·
    change M ⊓ centralizer ({x} : Set G) = Z
    obtain ⟨X, hXx, hXp⟩ := exists_prime_card_subgroup_le_zpowers hx1
    have hXK : X ≤ K := hXx.trans (zpowers_le.2 hxK)
    obtain ⟨-, hNX, -⟩ := (h₃ G M K A Z hsetup).2.2 X hXK hXp
    refine le_antisymm ?_ (le_inf hZM (le_centralizer_singleton_of_isCyclic hZcyc (hKZ hxK)))
    rw [← hNKM, ← hNX]
    exact le_inf (inf_le_right.trans ((centralizer_le_centralizer_of_le_zpowers hXx).trans
      (Subgroup.centralizer_le_normalizer _))) inf_le_left
  ·
    change Mstar ⊓ centralizer ({y} : Set G) = Z
    have hkappaMstar : (kappaPrimes Mstar).Nonempty := by
      obtain ⟨p, hp, hpd⟩ := Nat.exists_prime_and_dvd (n := Nat.card ↥A)
        fun h => hAbot (Subgroup.card_eq_one.1 h)
      exact ⟨p, hAhall.2.1 p (Nat.mem_primeFactors.2 ⟨hp, hpd, Nat.card_pos.ne'⟩)⟩
    have hsetupStar : IsKappaSetup G Mstar A K (A ⊔ K) :=
      { ambient := hamb, isCoatom := hMs, kappa_nonempty := hkappaMstar,
        isHall_K := hAhall, A_eq := hKeq.symm, Z_eq := rfl }
    obtain ⟨Y', hY'y, hY'p⟩ := exists_prime_card_subgroup_le_zpowers hy1
    have hY'A : Y' ≤ A := hY'y.trans (zpowers_le.2 hyA)
    obtain ⟨-, hNY, -⟩ := (h₃ G Mstar A K (A ⊔ K) hsetupStar).2.2 Y' hY'A hY'p
    refine le_antisymm ?_ (le_inf hZMstar (le_centralizer_singleton_of_isCyclic hZcyc (hAZ hyA)))
    rw [← hNAMstar, ← hNY]
    exact le_inf (inf_le_right.trans ((centralizer_le_centralizer_of_le_zpowers hY'y).trans
      (Subgroup.centralizer_le_normalizer _))) inf_le_left
  ·
    have hKA : K ⊓ A = ⊥ := hdir.2.2.2.1
    have hxyZ : x * y ∈ Z := Z.mul_mem (hKZ hxK) (hAZ hyA)
    have hxyT : x * y ∈ (Z : Set G) \ ((K : Set G) ∪ (A : Set G)) := by
      refine ⟨hxyZ, ?_⟩
      rintro (hk | ha)
      · have hyK : y ∈ K := by
          have h := K.mul_mem (K.inv_mem hxK) hk
          simpa [mul_assoc] using h
        have hmem : y ∈ (⊥ : Subgroup G) := hKA ▸ Subgroup.mem_inf.2 ⟨hyK, hyA⟩
        exact hy1 (by simpa using hmem)
      · have hxA : x ∈ A := by
          have h := A.mul_mem ha (A.inv_mem hyA)
          simpa [mul_assoc] using h
        have hmem : x ∈ (⊥ : Subgroup G) := hKA ▸ Subgroup.mem_inf.2 ⟨hxK, hxA⟩
        exact hx1 (by simpa using hmem)
    obtain ⟨-, -, hTIdisj⟩ := hTI
    refine le_antisymm ?_ (le_centralizer_singleton_of_isCyclic hZcyc hxyZ)
    intro g hg
    by_contra hgZ
    have hfix : g⁻¹ * (x * y) * g = x * y := by
      have h : g * (x * y) = x * y * g := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 hg
      calc g⁻¹ * (x * y) * g = g⁻¹ * (x * y * g) := by group
        _ = g⁻¹ * (g * (x * y)) := by rw [h]
        _ = x * y := by group
    have hmem : x * y ∈ ((Z : Set G) \ ((K : Set G) ∪ (A : Set G))) ∩
        Prep03.conjSet ((Z : Set G) \ ((K : Set G) ∪ (A : Set G))) g :=
      ⟨hxyT, ⟨x * y, hxyT, hfix⟩⟩
    rw [hTIdisj g hgZ] at hmem
    exact hmem

end

end CFSG.FeitThompson.Proofs
