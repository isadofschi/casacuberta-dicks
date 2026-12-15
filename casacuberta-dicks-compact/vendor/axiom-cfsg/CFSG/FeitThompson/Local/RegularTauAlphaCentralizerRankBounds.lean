/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/RegularTauAlphaCentralizerRankBounds.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
import CFSG.FeitThompson.Local.AlphaCentralizerUniqueOvergroup
import CFSG.FeitThompson.Local.AlphaPrimesInSigmaPrimes
import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.OutsideSigmaNormalizerRankTwoPlane
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.NontrivialPSubgroupProper
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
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
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.AlgebraMap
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
import Mathlib

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent

variable {X : Type*} [Group X] {r : ℕ}

theorem elementaryAbelianPRank_eq_zero_of_lt_two [Finite X] (hr : r < 2) :
    elementaryAbelianPRank r X = 0 := by
  interval_cases r
  · refine Nat.le_antisymm (elementaryAbelianPRank_le fun d hd => ?_) (Nat.zero_le _)
    obtain ⟨H, hH⟩ := exists_subgroup_card_eq_of_mem_elementaryAbelianRanks hd
    rcases Nat.eq_zero_or_pos d with rfl | hd'
    · exact le_rfl
    · exact absurd (by rw [hH, zero_pow hd'.ne'] : Nat.card ↥H = 0) Nat.card_pos.ne'
  · rw [elementaryAbelianPRank_eq_sSup, Nat.sSup_of_not_bddAbove]
    rintro ⟨b, hb⟩
    have hmem : b + 1 ∈
        {d | ∃ H : Subgroup X, Nonempty (↥H ≃* (Fin d → Multiplicative (ZMod 1)))} := by
      refine ⟨⊥, ⟨?_⟩⟩
      have h1 : Unique ↥(⊥ : Subgroup X) := inferInstance
      have h2 : Unique (Fin (b + 1) → Multiplicative (ZMod 1)) := inferInstance
      exact MulEquiv.ofUnique
    exact absurd (hb hmem) (by omega)

theorem elementaryAbelianPRank_le_minFac [Finite X] (hr : 2 ≤ r) :
    elementaryAbelianPRank r X ≤ elementaryAbelianPRank r.minFac X := by
  have hr0 : r ≠ 0 := by omega
  have hs : r.minFac.Prime := Nat.minFac_prime (by omega)
  refine elementaryAbelianPRank_le fun d hd => ?_
  obtain ⟨H, ⟨e⟩⟩ := mem_elementaryAbelianRanks.1 hd
  obtain ⟨f, hf⟩ : ∃ f : Multiplicative (ZMod r.minFac) →* Multiplicative (ZMod r),
      Function.Injective f := by
    set a : ZMod r := ((r / r.minFac : ℕ) : ZMod r) with ha
    have hcard : addOrderOf a = r.minFac := by
      rw [ha, ZMod.addOrderOf_coe _ hr0,
        Nat.gcd_eq_right (Nat.div_dvd_of_dvd (Nat.minFac_dvd r)),
        Nat.div_div_self (Nat.minFac_dvd r) hr0]
    set x : Multiplicative (ZMod r) := Multiplicative.ofAdd a with hx
    have hord : orderOf x = r.minFac := by rw [hx, orderOf_ofAdd_eq_addOrderOf, hcard]
    have hB : Nat.card ↥(zpowers x) = r.minFac := by rw [Nat.card_zpowers, hord]
    have e2 : Multiplicative (ZMod r.minFac) ≃* ↥(zpowers x) := by
      rw [← hB]; exact zmodCyclicMulEquiv inferInstance
    exact ⟨(zpowers x).subtype.comp e2.toMonoidHom,
      (Subgroup.subtype_injective _).comp e2.injective⟩
  let g : (Fin d → Multiplicative (ZMod r.minFac)) →* (Fin d → Multiplicative (ZMod r)) :=
    MonoidHom.pi fun i => f.comp (Pi.evalMonoidHom _ i)
  have hg : Function.Injective g := fun u v huv => funext fun i => hf (congrFun huv i)
  have hcomp : Function.Injective ((H.subtype.comp e.symm.toMonoidHom).comp g) :=
    ((Subgroup.subtype_injective _).comp e.symm.injective).comp hg
  calc d = elementaryAbelianPRank r.minFac (Fin d → Multiplicative (ZMod r.minFac)) :=
        (elementaryAbelianPRank_pi hs.one_lt d).symm
    _ ≤ elementaryAbelianPRank r.minFac X :=
        elementaryAbelianPRank_le_of_injective hs.one_lt hcomp

theorem elementaryAbelianPRank_le_of_forall_prime [Finite X] {n : ℕ}
    (h : ∀ s : ℕ, s.Prime → elementaryAbelianPRank s X ≤ n) (r : ℕ) :
    elementaryAbelianPRank r X ≤ n := by
  rcases lt_or_ge r 2 with hr | hr
  · rw [elementaryAbelianPRank_eq_zero_of_lt_two hr]; exact Nat.zero_le _
  · exact (elementaryAbelianPRank_le_minFac hr).trans (h _ (Nat.minFac_prime (by omega)))

variable {G : Type*} [Group G]

theorem isUniqueMaximalOvergroup_normalizer_of_two_le_elementaryAbelianPRank
    [Finite G] [IsSimpleGroup G] (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) {M Y : Subgroup G}
    (hM : IsCoatom M) (hYM : Y ≤ M) {t : ℕ} (ht : t.Prime) (htα : t ∉ alphaPrimes ↥M)
    (hYne : Y ≠ ⊥) (hYt : IsPGroup t ↥Y) {r : ℕ} (hr : r.Prime)
    (hrank : 2 ≤ elementaryAbelianPRank r
      ↥(CFSG.FeitThompson.Prep08.alphaCoreOf M ⊓ centralizer (Y : Set G))) :
    IsUniqueMaximalOvergroup (normalizer (Y : Set G)) M := by
  have := Fact.mk ht
  have hYα : ∀ s ∈ (Nat.card Y).primeFactors, s ∉ alphaPrimes ↥M := by
    intro s hs
    obtain ⟨n, hn⟩ := IsPGroup.iff_card.1 hYt
    obtain ⟨hsp, hsd, -⟩ := Nat.mem_primeFactors.1 hs
    rw [hn] at hsd
    rw [(Nat.prime_dvd_prime_iff_eq hsp ht).1 (hsp.dvd_of_dvd_pow hsd)]
    exact htα
  have huniq :=
    isUniqueMaximalOvergroup_inf_centralizer_of_two_le_elementaryAbelianPRank_inf_alphaCore
      hna hodd hsolv hM hYM hYα hr hrank
  exact huniq.mono (inf_le_right.trans (centralizer_le_normalizer _))
    (normalizer_lt_top_of_isPGroup hna ht hYne hYt).ne

theorem elementaryAbelianPRank_inf_alphaCoreOf_centralizer_le_one [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) {M P Q : Subgroup G} {p q : ℕ}
    (hset : CFSG.FeitThompson.Prep08.IsRegularTauOneAlphaSetup M P Q p q) (r : ℕ) :
    elementaryAbelianPRank r
        ↥(CFSG.FeitThompson.Prep08.alphaCoreOf M ⊓ centralizer ((P : Subgroup G) : Set G)) ≤ 1 ∧
      elementaryAbelianPRank r
        ↥(CFSG.FeitThompson.Prep08.alphaCoreOf M ⊓ centralizer ((Q : Subgroup G) : Set G)) ≤ 1 := by
  have hM := hset.isCoatom_M
  have hp : p.Prime := prime_of_mem_tau1Primes hset.mem_tau1
  have hpσ : p ∉ sigmaPrimes M := notMem_sigmaPrimes_of_mem_tau1Primes hset.mem_tau1
  have hpα : p ∉ alphaPrimes ↥M := fun h =>
    hpσ (alphaPrimes_subset_sigmaPrimes hna hodd hsolv hM h)
  have hPcard := hset.natCard_P
  have hPne : P ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hPcard
    exact hp.one_lt.ne hPcard
  have hPp : IsPGroup p ↥P := IsPGroup.of_card (by rw [pow_one, hPcard])
  refine ⟨elementaryAbelianPRank_le_of_forall_prime (fun s hs => ?_) r,
    elementaryAbelianPRank_le_of_forall_prime (fun s hs => ?_) r⟩
  ·
    by_contra hcon
    have h2 : 2 ≤ elementaryAbelianPRank s
        ↥(CFSG.FeitThompson.Prep08.alphaCoreOf M ⊓ centralizer ((P : Subgroup G) : Set G)) := by omega
    have huniq := isUniqueMaximalOvergroup_normalizer_of_two_le_elementaryAbelianPRank
      hna hodd hsolv hM hset.le_P hp hpα hPne hPp hs h2
    have hrank2 := elementaryAbelianPRank_eq_two_of_notMem_sigmaPrimes hna hodd hsolv hM hp hpσ
      hPcard huniq.le
    rw [elementaryAbelianPRank_eq_one_of_mem_tau1Primes hset.mem_tau1] at hrank2
    exact absurd hrank2 (by norm_num)
  ·
    by_contra hcon
    have h2 : 2 ≤ elementaryAbelianPRank s
        ↥(CFSG.FeitThompson.Prep08.alphaCoreOf M ⊓ centralizer ((Q : Subgroup G) : Set G)) := by omega
    have huniq := isUniqueMaximalOvergroup_normalizer_of_two_le_elementaryAbelianPRank
      hna hodd hsolv hM hset.le_Q hset.prime_q hset.q_notMem_alpha hset.Q_ne_bot hset.isPGroup_Q
      hs h2
    exact hset.not_unique huniq.setOf_eq_singleton

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open CFSG.FeitThompson

universe u

theorem FTS_regular_tau_one_alpha_centralizer_rank_bounds :
    Statements.FTS_regular_tau_one_alpha_centralizer_rank_bounds.{u} := by
  intro G _ _ hG _M _P _Q _p _q hset r
  have := hG.isSimpleGroup
  exact elementaryAbelianPRank_inf_alphaCoreOf_centralizer_le_one hG.not_isMulCommutative
    hG.odd_natCard hG.isSolvable_of_ne_top hset r

end

end CFSG.FeitThompson.Proofs
