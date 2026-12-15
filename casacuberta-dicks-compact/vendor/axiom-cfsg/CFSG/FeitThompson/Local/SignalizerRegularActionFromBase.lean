/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SignalizerRegularActionFromBase.lean`.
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
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.NormalHallIntersectionHall
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.CentralizerTransitiveOnMaximalsSigmaCoreQ
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaCoreConjugation
import CFSG.FeitThompson.Local.SigmaCoreNormalHallDerived
import CFSG.FeitThompson.Local.SigmaOvergroupConjugacy
import CFSG.FeitThompson.OddOrder.MaximalSubgroupsSelfNormalizing
import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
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
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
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
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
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
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleRing.Principal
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
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise CFSG.FeitThompson
  CFSG.FeitThompson
  CFSG.FeitThompson.Prep09

universe u

variable {G : Type*} [Group G]

theorem conjSub_eq_self_of_mem {M : Subgroup G} {g : G} (hg : g ∈ M) : conjSub g M = M := by
  rw [conjSub_def]; exact map_conj_eq_self (inv_mem hg)

theorem mem_normalizer_of_conjSub_eq {M : Subgroup G} {a b : G}
    (h : conjSub a M = conjSub b M) : b * a⁻¹ ∈ normalizer (M : Set G) := by
  rw [Subgroup.mem_normalizer_iff]
  intro y
  have h1 : (a⁻¹ * y * a) ∈ conjSub a M ↔ (a⁻¹ * y * a) ∈ conjSub b M := by rw [h]
  rw [mem_conjSub, mem_conjSub] at h1
  simpa [mul_assoc] using h1

theorem sigmaCore_conjSub [Finite G] (g : G) (M : Subgroup G) :
    sigmaCore (conjSub g M) = conjSub g (sigmaCore M) := by
  rw [conjSub_def, conjSub_def, sigmaCore_map_conj]

theorem normal_subgroupOf_inf_of_le_normalizer {S C : Subgroup G}
    (h : C ≤ normalizer (S : Set G)) : ((S ⊓ C).subgroupOf C).Normal := by
  refine ⟨fun n hn g => ?_⟩
  rw [mem_subgroupOf, Subgroup.mem_inf] at hn ⊢
  exact ⟨(Subgroup.mem_normalizer_iff.1 (h g.2) _).1 hn.1,
    mul_mem (mul_mem g.2 hn.2) (inv_mem g.2)⟩

theorem relIndex_inf_dvd_index [Finite G] {S C N : Subgroup G} [(S.subgroupOf N).Normal]
    (hSN : S ≤ N) (hCN : C ≤ N) : (S ⊓ C).relIndex C ∣ S.index := by
  have e : S.relIndex C
      = ((S.subgroupOf N ⊓ C.subgroupOf N).subgroupOf (C.subgroupOf N)).index := by
    rw [index_inf_subgroupOf, Subgroup.relIndex_subgroupOf hCN]
  rw [Subgroup.inf_relIndex_right S C, e]
  exact (index_inf_subgroupOf_dvd_index (S.subgroupOf N) (C.subgroupOf N)).trans
    (Subgroup.relIndex_dvd_index_of_le hSN)

theorem FTS_signalizer_regular_action_from_base
    (h₁ : Statements.FTS_sigma_prime_separation.{u}) :
    Statements.FTS_signalizer_regular_action_from_base.{u} := by
  intro G _ _ hG x _hxU M hM N hNco hCN hxMN hsd hQ
  have := hG.isSimpleGroup
  have hna := hG.not_isMulCommutative
  have hodd := hG.odd_natCard
  have hsolv := hG.isSolvable_of_ne_top
  obtain ⟨hMco, hxM⟩ := mem_sigmaSupportingMaximals.1 hM
  obtain ⟨Q, hQx, hQp, hQN⟩ := hQ
  have hSM : sigmaCore N ⊓ M = ⊥ := by
    refine le_bot_iff.1 ?_
    rw [← hsd.inf_eq_bot]
    exact le_inf inf_le_left (le_inf inf_le_right (inf_le_left.trans (sigmaCore_le N)))
  have hR₀S : centIn (sigmaCore N) {x} ≤ sigmaCore N := centIn_le _ _
  have hR₀C : centIn (sigmaCore N) {x} ≤ centralizer ({x} : Set G) := centIn_le_centralizer _ _
  have hcomm : ∀ r ∈ centIn (sigmaCore N) {x}, r * x * r⁻¹ = x := by
    intro r hr
    have h := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 (hR₀C hr)
    rw [h, mul_inv_cancel_right]
  have htrans : ∀ T ∈ sigmaSupportingMaximals (G := G) x,
      ∃ v ∈ centIn (sigmaCore N) {x}, conjSub v M = T := by
    intro T hT
    obtain ⟨hTco, hxT⟩ := mem_sigmaSupportingMaximals.1 hT
    obtain ⟨u, hu, huMT⟩ := FTS_sigma_prime_centralizer_transitivity h₁ G hG (Nat.card Q) hQp Q rfl
      ⟨M, hMco, hQx.trans (zpowers_le.2 hxM)⟩ M ⟨hMco, hQx.trans (zpowers_le.2 hxM)⟩
      T ⟨hTco, hQx.trans (zpowers_le.2 hxT)⟩
    have huN : u ∈ N := hQN hu
    obtain ⟨s, hs, t, ht, rfl⟩ := hsd.exists_mul huN
    have htN : t ∈ N := (inf_le_right : M ⊓ N ≤ N) ht
    have htM : t ∈ M := (inf_le_left : M ⊓ N ≤ M) ht
    have hv : t⁻¹ * s * t ∈ sigmaCore N := by
      have h := (Subgroup.mem_normalizer_iff.1 (le_normalizer_sigmaCore N (inv_mem htN)) s).1 hs
      simpa using h
    have hst : s * t = t * (t⁻¹ * s * t) := by group
    have hTv : conjSub (t⁻¹ * s * t) M = T :=
      calc conjSub (t⁻¹ * s * t) M = conjSub (t⁻¹ * s * t) (conjSub t M) := by
            rw [conjSub_eq_self_of_mem htM]
        _ = conjSub (t * (t⁻¹ * s * t)) M := conjSub_conjSub _ _ _
        _ = T := by rw [← hst, huMT]
    refine ⟨t⁻¹ * s * t, mem_centIn.2 ⟨hv, ?_⟩, hTv⟩
    set v := t⁻¹ * s * t with hvdef
    have hxT' : v * x * v⁻¹ ∈ M := mem_conjSub.1 (hTv ▸ sigmaCore_le T hxT)
    have hxN : x ∈ N := (inf_le_right : M ⊓ N ≤ N) hxMN
    have hw1 : v * x * v⁻¹ * x⁻¹ ∈ sigmaCore N := by
      have h2 : x * v⁻¹ * x⁻¹ ∈ sigmaCore N :=
        (Subgroup.mem_normalizer_iff.1 (le_normalizer_sigmaCore N hxN) v⁻¹).1 (inv_mem hv)
      have h3 : v * x * v⁻¹ * x⁻¹ = v * (x * v⁻¹ * x⁻¹) := by group
      rw [h3]
      exact mul_mem hv h2
    have hw2 : v * x * v⁻¹ * x⁻¹ ∈ M := mul_mem hxT' (inv_mem ((inf_le_left : M ⊓ N ≤ M) hxMN))
    have hw : v * x * v⁻¹ = x := by
      have hb : v * x * v⁻¹ * x⁻¹ ∈ (⊥ : Subgroup G) := hSM ▸ Subgroup.mem_inf.2 ⟨hw1, hw2⟩
      rw [Subgroup.mem_bot] at hb
      exact mul_inv_eq_one.1 hb
    intro y hy
    rw [Set.mem_singleton_iff] at hy
    subst hy
    exact (mul_inv_eq_iff_eq_mul.1 hw).symm
  have hkey : ∀ v ∈ centIn (sigmaCore N) {x}, ∀ r ∈ centIn (sigmaCore N) {x},
      ∀ r' ∈ centIn (sigmaCore N) {x},
      conjSub r (conjSub v M) = conjSub r' (conjSub v M) → r = r' := by
    intro v hv r hr r' hr' heq
    rw [conjSub_conjSub, conjSub_conjSub] at heq
    have hmem : v * r' * (v * r)⁻¹ ∈ M := by
      have h := mem_normalizer_of_conjSub_eq heq
      rwa [normalizer_coe_eq_of_isCoatom hna hMco] at h
    have hmemS : v * r' * (v * r)⁻¹ ∈ sigmaCore N := by
      have h : v * r' * (v * r)⁻¹ = v * (r' * r⁻¹) * v⁻¹ := by group
      rw [h]
      exact mul_mem (mul_mem (hR₀S hv) (mul_mem (hR₀S hr') (inv_mem (hR₀S hr)))) (inv_mem (hR₀S hv))
    have hb : v * r' * (v * r)⁻¹ ∈ (⊥ : Subgroup G) := hSM ▸ Subgroup.mem_inf.2 ⟨hmemS, hmem⟩
    rw [Subgroup.mem_bot] at hb
    exact (mul_left_cancel (mul_inv_eq_one.1 hb)).symm
  have hact : ∀ r ∈ centIn (sigmaCore N) {x}, ∀ N₁ ∈ sigmaSupportingMaximals (G := G) x,
      conjSub r N₁ ∈ sigmaSupportingMaximals (G := G) x := by
    intro r hr N₁ hN₁
    obtain ⟨hN₁co, hxN₁⟩ := mem_sigmaSupportingMaximals.1 hN₁
    refine mem_sigmaSupportingMaximals.2 ⟨isCoatom_conjSub hN₁co r, ?_⟩
    rw [sigmaCore_conjSub, mem_conjSub, hcomm r hr]
    exact hxN₁
  refine ⟨⟨hR₀C, ?_, ?_⟩, hact, ?_, ?_⟩
  ·
    rw [centIn_def]
    exact normal_subgroupOf_inf_of_le_normalizer (hCN.trans (le_normalizer_sigmaCore N))
  ·
    have hπ : IsPiNumber (sigmaPrimes N) (Nat.card (centIn (sigmaCore N) {x})) :=
      (isPiSubgroup_iff_isPiNumber.1 (isPiSubgroup_sigmaCore N)).of_dvd
        (Subgroup.card_dvd_of_le hR₀S) Nat.card_pos.ne'
    have hdvd : (centIn (sigmaCore N) {x}).relIndex (centralizer ({x} : Set G))
        ∣ (sigmaCore N).index := by
      rw [centIn_def]
      exact relIndex_inf_dvd_index (sigmaCore_le N) hCN
    have hπ' : IsPiNumber (sigmaPrimes N)ᶜ
        ((centIn (sigmaCore N) {x}).relIndex (centralizer ({x} : Set G))) :=
      (isHallSubgroup_sigmaCore hna hodd hsolv hNco).index.of_dvd hdvd
        Subgroup.index_ne_zero_of_finite
    refine hπ.coprime_of_compl hπ' Nat.card_pos.ne' ?_
    exact fun h => Subgroup.index_ne_zero_of_finite
      (Nat.eq_zero_of_zero_dvd (h ▸ Subgroup.relIndex_dvd_index_of_le hR₀C))
  ·
    intro N₁ hN₁ N₂ hN₂
    obtain ⟨v₁, hv₁, hv₁eq⟩ := htrans N₁ hN₁
    obtain ⟨v₂, hv₂, hv₂eq⟩ := htrans N₂ hN₂
    refine ⟨v₁⁻¹ * v₂, ⟨mul_mem (inv_mem hv₁) hv₂, ?_⟩, ?_⟩
    · rw [← hv₁eq, conjSub_conjSub, mul_inv_cancel_left, hv₂eq]
    · rintro r ⟨hr, hrN⟩
      refine hkey v₁ hv₁ r hr (v₁⁻¹ * v₂) (mul_mem (inv_mem hv₁) hv₂) ?_
      rw [conjSub_conjSub (v₁⁻¹ * v₂) v₁ M, mul_inv_cancel_left, hv₂eq, hv₁eq, hrN]
  ·
    rw [sigmaMultiplicity_eq_ncard, ← Nat.card_coe_set_eq]
    refine Nat.card_eq_of_bijective
      (fun r : centIn (sigmaCore N) {x} => (⟨conjSub (r : G) M, hact r r.2 M hM⟩ :
        sigmaSupportingMaximals (G := G) x)) ⟨?_, ?_⟩
    · intro r r' h
      refine Subtype.ext (hkey 1 (one_mem _) r r.2 r' r'.2 ?_)
      simpa using congrArg Subtype.val h
    · intro T
      obtain ⟨v, hv, hvT⟩ := htrans T T.2
      exact ⟨⟨v, hv⟩, Subtype.ext hvT⟩

end

end CFSG.FeitThompson.Proofs
