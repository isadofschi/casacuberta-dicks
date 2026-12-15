/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/AlphaCentralizerUniqueOvergroup.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.MaximumElementaryAbelianPrimeRank
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
import CFSG.FeitThompson.Definitions.PuigSubgroupIteration
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Foundations.SylowContainmentConjugacy
import CFSG.FeitThompson.Foundations.SylowNormalizerSelfNormalizing
import CFSG.FeitThompson.Local.AlphaCoreNormalHall
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.ElementaryAbelianCubeInvariantPlane
import CFSG.FeitThompson.Local.FixedMaximalElementaryAbelianTrivialAction
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.MaximalInvariantSubgroupTransport
import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.PComplementControlSylowNormalizer
import CFSG.FeitThompson.Local.PComplementQuotientSylowRank
import CFSG.FeitThompson.Local.PlaneRankThreeCentralizerUniqueness
import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.RankThreeUniquenessMaximalOvergroup
import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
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
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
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
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {G : Type*} [Group G]

theorem isUniqueMaximalOvergroup_inf_centralizer_of_two_le_elementaryAbelianPRank_inf_alphaCore
    [Finite G] [IsSimpleGroup G] (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) {M X : Subgroup G}
    (hM : IsCoatom M) (hXM : X ≤ M)
    (hXα : ∀ q ∈ (Nat.card X).primeFactors, q ∉ alphaPrimes ↥M)
    {p : ℕ} (hp : p.Prime)
    (hrank : 2 ≤ elementaryAbelianPRank p
      ↥((alphaCore ↥M).map M.subtype ⊓ centralizer (X : Set G))) :
    IsUniqueMaximalOvergroup (M ⊓ centralizer (X : Set G)) M := by
  have := Fact.mk hp
  set B : Subgroup G := (alphaCore ↥M).map M.subtype with hBdef
  have hBM : B ≤ M := Subgroup.map_subtype_le _
  have hBHall : IsHallSubgroup (alphaPrimes ↥M) B :=
    isHallSubgroup_map_subtype_alphaCore hna hodd hsolv hM
  have hinf_ne_top : (M ⊓ centralizer (X : Set G)) ≠ ⊤ := fun h =>
    hM.1 (top_le_iff.1 (h ▸ inf_le_left))
  obtain ⟨E, hEle, hcomm, hexp, hEcard⟩ :=
    (mem_elementaryAbelianRanks_subgroup_iff hp).1
      ((le_elementaryAbelianPRank_iff hp.one_lt).1 hrank)
  have hEea : IsElementaryAbelian p E :=
    isElementaryAbelian_iff.2
      ⟨IsMulCommutative.of_comm fun a b => Subtype.ext (hcomm a a.2 b b.2), hexp⟩
  have hEB : E ≤ B := hEle.trans inf_le_left
  have hECX : E ≤ centralizer (X : Set G) := hEle.trans inf_le_right
  have hEM : E ≤ M := hEB.trans hBM
  have hpdvdE : p ∣ Nat.card E := hEcard ▸ dvd_pow_self p two_ne_zero
  have hpα : p ∈ alphaPrimes ↥M :=
    isPiNumber_iff.1 hBHall.natCard p (Nat.mem_primeFactors.2
      ⟨hp, hpdvdE.trans (Subgroup.card_dvd_of_le hEB), Nat.card_pos.ne'⟩)
  have hMrank : 3 ≤ elementaryAbelianPRank p ↥M := (mem_alphaPrimes.1 hpα).2
  have hpodd : Odd p := hodd.of_dvd_nat (hpdvdE.trans E.card_subgroup_dvd_card)
  have hXpi : IsPiNumber (alphaPrimes ↥M)ᶜ (Nat.card X) := isPiNumber_compl_iff.2 hXα
  have hcopB : Nat.Coprime (Nat.card B) (Nat.card X) :=
    hBHall.natCard.coprime_of_compl hXpi Nat.card_pos.ne' Nat.card_pos.ne'
  have hXB : X ≤ normalizer (B : Set G) :=
    hXM.trans (le_normalizer_map_subtype_of_normal (alphaCore_normal ↥M))
  have hXCE : X ≤ centralizer (E : Set G) := fun x hx =>
    mem_centralizer_iff.2 fun e he => (mem_centralizer_iff.1 (hECX he) x hx).symm
  have hXNE : X ≤ normalizer (E : Set G) := hXCE.trans (centralizer_le_normalizer _)
  have hBXtop : (B ⊔ X : Subgroup G) ≠ ⊤ := fun h => hM.1 (top_le_iff.1 (h ▸ sup_le hBM hXM))
  obtain ⟨P, hPB, hPp, hEP, hXP, hidx⟩ :=
    exists_isPGroup_ge_le_normalizer_not_dvd_index (hsolv _ hBXtop) hXB hcopB hp hEB hXNE
      hEea.isPGroup
  have hPM : P ≤ M := hPB.trans hBM
  have hpBidx : ¬ p ∣ B.index := fun h =>
    isPiNumber_iff.1 hBHall.index p
      (Nat.mem_primeFactors.2 ⟨hp, h, Subgroup.index_ne_zero_of_finite⟩) hpα
  have hPindex : ¬ p ∣ P.index := by
    rw [← Subgroup.relIndex_mul_index hPB]
    intro h
    rcases (Nat.Prime.dvd_mul hp).1 h with h | h
    · exact hidx h
    · exact hpBidx h
  have hPcardG : Nat.card ↥P = p ^ (Nat.card G).factorization p :=
    natCard_eq_pow_factorization_iff.2 ⟨hPp, hPindex⟩
  have hPsub : Nat.card ↥(P.subgroupOf M) = p ^ (Nat.card ↥M).factorization p :=
    natCard_subgroupOf_eq_pow_factorization hPcardG hPM
  have hrankP : 3 ≤ elementaryAbelianPRank p ↥P := by
    have h1 : elementaryAbelianPRank p ↥(P.subgroupOf M) = elementaryAbelianPRank p ↥P :=
      elementaryAbelianPRank_eq_of_mulEquiv hp.one_lt (subgroupOfEquivOfLe hPM)
    have h2 := elementaryAbelianPRank_eq_of_natCard_eq_pow_factorization hp hPsub
    omega
  by_cases hD : 3 ≤ elementaryAbelianPRank p ↥(P ⊓ centralizer (E : Set G))
  ·
    obtain ⟨N, hN⟩ :=
      exists_isUniqueMaximalOvergroup_of_plane_of_three_le_elementaryAbelianPRank_centralizer
        hp hp hna hodd hsolv hEea hEcard
        (hD.trans (elementaryAbelianPRank_le_of_le hp.one_lt inf_le_right))
    have hNM : M = N := hN.eq_of_isCoatom hM hEM
    subst hNM
    exact hN.mono (le_inf hEM hECX) hinf_ne_top
  ·
    have hEPsub : Maximal (IsElementaryAbelianSubgroup p) (E.subgroupOf P) := by
      refine ⟨(isElementaryAbelianSubgroup_iff.2 ⟨hEea.isMulCommutative, hexp⟩).comap
        P.subtype_injective, fun A hA hle => ?_⟩
      have hA' : IsElementaryAbelian p (A.map P.subtype) :=
        isElementaryAbelian_iff.2 ⟨(hA.map P.subtype).isMulCommutative,
          (hA.map P.subtype).pow_eq_one⟩
      have hAP : A.map P.subtype ≤ P := Subgroup.map_subtype_le _
      have hEA' : E ≤ A.map P.subtype := fun e he =>
        ⟨⟨e, hEP he⟩, hle (mem_subgroupOf.2 he), rfl⟩
      obtain ⟨d, hd⟩ := hA'.exists_natCard_eq_pow hp
      have hdle : d ≤ elementaryAbelianPRank p ↥(P ⊓ centralizer (E : Set G)) :=
        hA'.le_elementaryAbelianPRank hp hd (le_inf hAP (hA'.le_centralizer hEA'))
      have h2d : 2 ≤ d := by
        have hdvd := Subgroup.card_dvd_of_le hEA'
        rw [hEcard, hd] at hdvd
        exact (Nat.pow_dvd_pow_iff_le_right hp.one_lt).1 hdvd
      have hd2 : d = 2 := by omega
      have hEeq : E = A.map P.subtype :=
        Subgroup.eq_of_le_of_card_ge hEA' (by rw [hd, hd2, hEcard])
      intro a ha
      rw [mem_subgroupOf, hEeq]
      exact ⟨a, ha, rfl⟩
    have hcopXP : (Nat.card ↥X).Coprime (Nat.card ↥P) :=
      Nat.Coprime.symm ((hBHall.natCard.of_dvd (Subgroup.card_dvd_of_le hPB)
        Nat.card_pos.ne').coprime_of_compl hXpi Nat.card_pos.ne' Nat.card_pos.ne')
    have hfix : ∀ a : ↥X, ∀ e ∈ E.subgroupOf P, conjOnNormalized P hXP a e = e := by
      intro a e he
      refine Subtype.ext ?_
      rw [conjOnNormalized_apply_coe]
      have hc : (a : G) * (e : G) = (e : G) * (a : G) :=
        mem_centralizer_iff.1 (hECX (mem_subgroupOf.1 he)) (a : G) a.2
      rw [hc]
      group
    have htriv := apply_eq_self_of_maximal_isElementaryAbelianSubgroup_fixed hp hpodd hPp
      (conjOnNormalized P hXP) hcopXP hEPsub hfix
    have hPCX : P ≤ centralizer (X : Set G) := by
      intro y hy
      refine mem_centralizer_iff.2 fun x hx => ?_
      have h2 : (x : G) * y * x⁻¹ = y := by
        have h3 := congrArg Subtype.val (htriv ⟨x, hx⟩ ⟨y, hy⟩)
        rwa [conjOnNormalized_apply_coe] at h3
      calc x * y = x * y * x⁻¹ * x := by group
        _ = y * x := by rw [h2]
    have hrank3 : 3 ≤ maxElementaryAbelianPRank ↥(M ⊓ centralizer (X : Set G)) :=
      le_trans (hrankP.trans (elementaryAbelianPRank_le_of_le hp.one_lt (le_inf hPM hPCX)))
        (elementaryAbelianPRank_le_maxElementaryAbelianPRank hp)
    obtain ⟨N, hN⟩ := exists_isUniqueMaximalOvergroup_of_three_le_maxElementaryAbelianPRank
      hna hodd hsolv hinf_ne_top hrank3
    exact hN.eq_of_isCoatom hM inf_le_left ▸ hN

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup CFSG.FeitThompson

universe u

theorem FTS_alpha_centralizer_uniqueness :
    Statements.FTS_alpha_centralizer_uniqueness.{u} := by
  intro G _ _ hG M X hM hXM hprimes hrank
  obtain ⟨p, hp, hrank⟩ := hrank
  have := hG.simple
  rw [CFSG.FeitThompson.Prep06.alphaCoreIn_eq] at hrank
  exact isUniqueMaximalOvergroup_inf_centralizer_of_two_le_elementaryAbelianPRank_inf_alphaCore
    hG.nonabelian hG.odd hG.solvable hM hXM hprimes hp hrank

end

end CFSG.FeitThompson.Proofs
