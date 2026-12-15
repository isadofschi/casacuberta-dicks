/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NonconjugateDerivedPrimeIntersectionCentral.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
import CFSG.FeitThompson.Definitions.PuigSubgroupIteration
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.NormalCommuteModIntersection
public import CFSG.FeitThompson.Foundations.NormalNilpotentInFitting
import CFSG.FeitThompson.Local.AlphaCoreNormalHall
import CFSG.FeitThompson.Local.AlphaSigmaPrimeSeparation
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MixedFittingCentralizerConstrained
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentDerivedQuotientSylowEnvelope
import CFSG.FeitThompson.Local.PComplementControlSylowNormalizer
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementPrimeData
import CFSG.FeitThompson.Local.SigmaTauThreePrimesDerivedContainment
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
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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

open CFSG.FeitThompson CFSG.FeitThompson _root_.Subgroup
  Pointwise

universe u

variable {G : Type u} [Group G]

theorem conjSubgroup_inv_eq_conj_smul (M : Subgroup G) (g : G) :
    conjSubgroup M g⁻¹ = MulAut.conj g • M := by
  rw [conjSubgroup_eq, inv_inv, conj_smul_eq_map_conj]

theorem le_normalizer_inf {X Y K : Subgroup G} (hX : K ≤ normalizer (X : Set G))
    (hY : K ≤ normalizer (Y : Set G)) : K ≤ normalizer ((X ⊓ Y : Subgroup G) : Set G) := by
  intro g hg
  rw [Subgroup.mem_normalizer_iff]
  intro h
  rw [Subgroup.mem_inf, Subgroup.mem_inf, (Subgroup.mem_normalizer_iff.1 (hX hg)) h,
    (Subgroup.mem_normalizer_iff.1 (hY hg)) h]

theorem mul_comm_of_normal_subgroupOf_of_coprime [Finite G] {J A B : Subgroup G}
    (hAJ : A ≤ J) (hBJ : B ≤ J) (hA : (A.subgroupOf J).Normal) (hB : (B.subgroupOf J).Normal)
    (hcop : (Nat.card ↥A).Coprime (Nat.card ↥B)) {a b : G} (ha : a ∈ A) (hb : b ∈ B) :
    a * b = b * a := by
  have := hA
  have := hB
  have hcop' : (Nat.card ↥(A.subgroupOf J)).Coprime (Nat.card ↥(B.subgroupOf J)) := by
    rwa [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hAJ).toEquiv,
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe hBJ).toEquiv]
  exact congrArg Subtype.val (mul_comm_of_normal_of_coprime_natCard (A.subgroupOf J)
    (B.subgroupOf J) hcop' (a := ⟨a, hAJ ha⟩) (b := ⟨b, hBJ hb⟩) ha hb)

theorem le_centralizer_of_coprime_of_normal_subgroupOf [Finite G] {J A B : Subgroup G}
    (hAJ : A ≤ J) (hBJ : B ≤ J) (hA : (A.subgroupOf J).Normal) (hB : (B.subgroupOf J).Normal)
    (hcop : (Nat.card ↥A).Coprime (Nat.card ↥B)) : B ≤ centralizer (A : Set G) := fun _ hx =>
  Subgroup.mem_centralizer_iff.2 fun _ hy =>
    mul_comm_of_normal_subgroupOf_of_coprime hAJ hBJ hA hB hcop hy hx

theorem FBG_nonconjugate_derived_prime_intersection_centralization
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u}) :
    Statements.FBG_nonconjugate_derived_prime_intersection_centralization.{u} := by
  intro G _ _ hG M L E p hsetup hpL P hPJ hPp
  obtain ⟨hM, hL, hnonconj, hEM, hsd, hp, hpE, hpLdvd⟩ := hsetup
  have hsimple := hG.isSimpleGroup
  have := Fact.mk hp
  have hoddG := hG.odd_natCard
  have hsolv := hG.isSolvable
  have hna := hG.not_isMulCommutative
  have hpnotσM : p ∉ sigmaPrimes M := by
    let _ : Fintype G := Fintype.ofFinite G
    obtain ⟨hHallOf, -, -⟩ := h₁ G ⟨hoddG, hsimple, hna, hsolv⟩ M hM
    have hidx := hHallOf.2.notMem_of_mem_primeFactors_index
    rw [index_subgroupOf_left_eq hsd] at hidx
    exact hidx p (Nat.mem_primeFactors.2 ⟨hp, hpE, Nat.card_pos.ne'⟩)
  have hnc : ∀ g : G, MulAut.conj g • M ≠ L := fun g hg =>
    hnonconj g⁻¹ ((conjSubgroup_inv_eq_conj_smul M g).trans hg).symm
  have hdisj : Disjoint (sigmaPrimes M) (alphaPrimes ↥L) :=
    disjoint_sigmaPrimes_alphaPrimes_of_not_conj hna hoddG hsolv hM hL hnc
  have hDnorm := alphaCore_normal ↥L
  have hD_le : alphaCore ↥L ≤ _root_.commutator ↥L :=
    alphaCore_le_commutator hna hoddG hsolv hL
  have hnilQ : Group.IsNilpotent
      (↥(_root_.commutator ↥L) ⧸ (alphaCore ↥L).subgroupOf (_root_.commutator ↥L)) := by
    rw [isNilpotent_commutator_quotient_iff _ hD_le]
    exact isNilpotent_of_le_fittingRaw
      (commutator_quotient_alphaCore_le_fittingRaw_subgroup hoddG hsolv hL)
  obtain ⟨S⟩ := (Sylow.nonempty : Nonempty (Sylow p ↥L))
  have hSle : (S : Subgroup ↥L) ≤ _root_.commutator ↥L := by
    have hmap : ((S : Subgroup ↥L).map L.subtype) ≤ ⁅L, L⁆ :=
      FNI_sigma_third_primes_derived_containment h₁ G ⟨hoddG, hsimple, hna, hsolv⟩ p L hL hp hpL
        _ (Subgroup.map_subtype_le _)
        ⟨_, by rw [Subgroup.card_subtype]; exact S.card_eq_multiplicity⟩
    rw [← Subgroup.map_subtype_commutator] at hmap
    exact (Subgroup.map_le_map_iff_of_injective L.subtype_injective).1 hmap
  set Hin : Subgroup G := (alphaCore ↥L ⊔ (S : Subgroup ↥L)).map L.subtype with hHin
  have hHprime : ∀ r ∈ (Nat.card ↥Hin).primeFactors, r ∉ sigmaPrimes M := by
    intro r hr
    rw [hHin, Subgroup.card_subtype] at hr
    obtain ⟨hrp, hrdvd, -⟩ := Nat.mem_primeFactors.1 hr
    rcases prime_dvd_natCard_sup_sylow (alphaCore ↥L) S hrp hrdvd with h | h
    · intro hrσ
      exact Set.disjoint_left.1 hdisj hrσ (isPiSubgroup_iff.1 (isPiSubgroup_alphaCore ↥L) r
        (Nat.mem_primeFactors.2 ⟨hrp, h, Nat.card_pos.ne'⟩))
    · exact h ▸ hpnotσM
  have hcop0 : (Nat.card ↥(sigmaCore M)).Coprime (Nat.card ↥Hin) :=
    coprime_natCard_of_isPiSubgroup disjoint_compl_right (isPiSubgroup_sigmaCore M)
      (isPiSubgroup_iff.2 hHprime)
  have hcop : (Nat.card ↥(sigmaCore M ⊓ L : Subgroup G)).Coprime
      (Nat.card ↥(Hin ⊓ M : Subgroup G)) :=
    Nat.Coprime.coprime_dvd_left (Subgroup.card_dvd_of_le inf_le_left)
      (Nat.Coprime.coprime_dvd_right (Subgroup.card_dvd_of_le inf_le_left) hcop0)
  have hHinL : Hin ≤ L := Subgroup.map_subtype_le _
  have hAJ : (sigmaCore M ⊓ L : Subgroup G) ≤ M ⊓ L := inf_le_inf_right _ (sigmaCore_le M)
  have hBJ : (Hin ⊓ M : Subgroup G) ≤ M ⊓ L := le_inf inf_le_right (inf_le_left.trans hHinL)
  have hAnorm : ((sigmaCore M ⊓ L : Subgroup G).subgroupOf (M ⊓ L)).Normal :=
    Subgroup.normal_subgroupOf_of_le_normalizer
      (le_normalizer_inf (inf_le_left.trans (le_normalizer_sigmaCore M))
        (inf_le_right.trans L.le_normalizer))
  have hBnorm : ((Hin ⊓ M : Subgroup G).subgroupOf (M ⊓ L)).Normal :=
    Subgroup.normal_subgroupOf_of_le_normalizer
      (le_normalizer_inf (inf_le_right.trans (le_normalizer_map_subtype_of_normal
        (normal_sup_sylow (alphaCore ↥L) hD_le hnilQ S hSle)))
        (inf_le_left.trans M.le_normalizer))
  have hPHin : P ≤ Hin ⊓ M := by
    refine le_inf ?_ (hPJ.trans inf_le_left)
    have hPL : P ≤ L := hPJ.trans inf_le_right
    have hsub : IsPGroup p ↥(P.subgroupOf L) :=
      hPp.of_equiv (Subgroup.subgroupOfEquivOfLe hPL).symm
    have h2 := Subgroup.map_mono (f := L.subtype)
      (le_sup_sylow_of_isPGroup (alphaCore ↥L) hD_le hnilQ S hSle hsub)
    rwa [Subgroup.map_subgroupOf_eq_of_le hPL] at h2
  exact hPHin.trans (le_centralizer_of_coprime_of_normal_subgroupOf hAJ hBJ hAnorm hBnorm hcop)

end

end CFSG.FeitThompson.Proofs
