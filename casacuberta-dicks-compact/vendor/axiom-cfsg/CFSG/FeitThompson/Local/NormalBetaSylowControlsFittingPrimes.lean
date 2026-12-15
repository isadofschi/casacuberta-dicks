/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NormalBetaSylowControlsFittingPrimes.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.NilpotentNormalizerCondition
import CFSG.FeitThompson.Foundations.SylowNormalizerSelfNormalizing
import CFSG.FeitThompson.Local.AbelianSylowNormalPrimeCentralizerFitting
import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.BetaSylowNormalizerUniqueMaximal
import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.FittingEqualsChiefActionKernel
import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.MixedFittingComplementCoreEquality
import CFSG.FeitThompson.Local.NilpotentDerivedNormalizerFactorization
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.SimpleGroupNormalizerProper
import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.SigmaSylowIsAmbientSylow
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
public import Mathlib.Algebra.Order.Field.Basic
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
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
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
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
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
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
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
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.GroupTheory.Solvable

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {G : Type*} [Group G] {p q : ℕ} {M P Q : Subgroup G}

theorem le_centralizer_of_isPGroup_of_le_normalizer_of_natCard_eq_prime (hp : p.Prime)
    (hPcard : Nat.card P = p) {N : Subgroup G} (hN : IsPGroup p N)
    (hNP : N ≤ normalizer (P : Set G)) : N ≤ centralizer (P : Set G) := by
  have := Fact.mk hp
  have hfin : Finite P := Nat.finite_of_card_ne_zero (by simp [hPcard, hp.pos.ne'])
  have hcyc : IsCyclic P := isCyclic_of_prime_card hPcard
  intro x hx
  have hx1 : P.normalizerMonoidHom ⟨x, hNP hx⟩ = 1 := by
    obtain ⟨n, hn⟩ := hN ⟨x, hx⟩
    set σ := P.normalizerMonoidHom ⟨x, hNP hx⟩ with hσ
    have hdvd1 : orderOf σ ∣ p ^ n := by
      refine orderOf_dvd_of_pow_eq_one ?_
      rw [hσ, ← map_pow]
      have hxp : (⟨x, hNP hx⟩ : ↥(normalizer (P : Set G))) ^ p ^ n = 1 :=
        Subtype.ext (by simpa using congrArg Subtype.val hn)
      rw [hxp, map_one]
    have hdvd2 : orderOf σ ∣ p - 1 := by
      have h := orderOf_dvd_natCard σ
      rwa [IsCyclic.card_mulAut, hPcard, Nat.totient_prime hp] at h
    have hcop : Nat.Coprime (p ^ n) (p - 1) := by
      refine Nat.Coprime.pow_left _ ?_
      have h : p - 1 + 1 = p := by have := hp.pos; omega
      rw [← h]
      simp [Nat.Coprime]
    exact orderOf_eq_one_iff.1 (Nat.eq_one_of_dvd_coprimes hcop hdvd1 hdvd2)
  have hker : (⟨x, hNP hx⟩ : ↥(normalizer (P : Set G))) ∈ P.normalizerMonoidHom.ker :=
    MonoidHom.mem_ker.2 hx1
  rw [Subgroup.normalizerMonoidHom_ker, Subgroup.mem_subgroupOf] at hker
  exact hker

section Ambient

variable [Finite G] [IsSimpleGroup G]

theorem exists_isUniqueMaximalOvergroup_le_centralizer_of_natCard_eq_prime_of_le_fitting
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) (hM : IsCoatom M)
    (hq : q ∈ betaPrimes ↥M) (hQM : Q ≤ M) (hQnormal : (Q.subgroupOf M).Normal)
    (hQcard : Nat.card Q = q ^ (Nat.card ↥M).factorization q)
    (hp : p.Prime) (hPF : P ≤ (fittingRaw ↥M).map M.subtype) (hPcard : Nat.card P = p) :
    ∃ Y : Subgroup G, Y ≤ centralizer (P : Set G) ∧ Y ≤ M ∧ IsUniqueMaximalOvergroup Y M := by
  have hqp : q.Prime := prime_of_mem_betaPrimes hq
  have := Fact.mk hqp
  have hPpg : IsPGroup p ↥P := IsPGroup.of_card (n := 1) (by simpa using hPcard)
  have hqσ : q ∈ sigmaPrimes M := betaPrimes_subset_sigmaPrimes hna hodd hsolv hM hq
  have hqβG : q ∈ betaPrimes G := (mem_betaPrimes_subgroup_iff_of_mem_sigmaPrimes hqσ).1 hq
  have hQG : Nat.card Q = q ^ (Nat.card G).factorization q :=
    natCard_eq_pow_factorization_of_mem_sigmaPrimes hqσ hQM hQcard
  set T : Sylow q G := Sylow.ofCard Q hQG with hT
  have hTQ : (T : Subgroup G) = Q := Sylow.coe_ofCard _ _
  have hQpg : IsPGroup q Q := IsPGroup.of_card hQcard
  have hQF : Q ≤ (fittingRaw ↥M).map M.subtype :=
    le_map_fittingRaw_of_le_normalizer hQM
      ((normal_subgroupOf_iff_le_normalizer hQM).1 hQnormal) hQpg.isNilpotent
  have hQuniq : IsUniqueMaximalOvergroup Q M := by
    have hbot : normalizer ((⊥ : Subgroup G) : Set G) = ⊤ := normalizer_eq_top_iff.2 inferInstance
    obtain ⟨M', hM'⟩ := exists_isUniqueMaximalOvergroup_inf_normalizer_of_mem_betaPrimes
      hna hodd hsolv hqβG T (X := ⊥) bot_le
    rw [hTQ, hbot, inf_top_eq] at hM'
    exact hM'.eq_of_isCoatom hM hQM ▸ hM'
  by_cases hpq : p = q
  ·
    subst hpq
    have hPM : P ≤ M := hPF.trans (Subgroup.map_subtype_le _)
    have hPQ : P ≤ Q := by
      have := hQnormal
      have h := le_of_isPGroup_of_normal_of_natCard_eq (L := ↥M) hp (Q := Q.subgroupOf M)
        (natCard_subgroupOf_eq_pow_factorization (p := p) (N := M) hQG hQM)
        (T := P.subgroupOf M) (IsPGroup.of_equiv hPpg (subgroupOfEquivOfLe hPM).symm)
      have h2 := Subgroup.map_mono (f := M.subtype) h
      rwa [map_subgroupOf_eq_of_le hPM, map_subgroupOf_eq_of_le hQM] at h2
    obtain ⟨M', hM'⟩ := exists_isUniqueMaximalOvergroup_inf_normalizer_of_mem_betaPrimes
      hna hodd hsolv hqβG T (hTQ ▸ hPQ)
    rw [hTQ] at hM'
    have hYM : Q ⊓ normalizer (P : Set G) ≤ M := inf_le_left.trans hQM
    exact ⟨Q ⊓ normalizer (P : Set G),
      le_centralizer_of_isPGroup_of_le_normalizer_of_natCard_eq_prime hp hPcard
        (hQpg.to_le inf_le_left) inf_le_right, hYM, hM'.eq_of_isCoatom hM hYM ▸ hM'⟩
  ·
    have hcop : (Nat.card Q).Coprime (Nat.card P) := by
      rw [hQcard, hPcard]
      exact Nat.Coprime.pow_left _ ((Nat.coprime_primes hqp hp).2 (Ne.symm hpq))
    exact ⟨Q, le_centralizer_of_coprime_natCard_of_isNilpotent _
      (isNilpotent_map_fittingRaw M) hQF hPF hcop, hQM, hQuniq⟩

omit [Finite G] in
theorem normalizer_ne_top_of_natCard_eq_prime (hna : ¬ IsMulCommutative G) (hp : p.Prime)
    (hPcard : Nat.card P = p) : normalizer (P : Set G) ≠ ⊤ := by
  have := Fact.mk hp
  have hPbot : (⊥ : Subgroup G) < P := by
    refine bot_lt_iff_ne_bot.2 fun h => ?_
    rw [h, Subgroup.card_bot] at hPcard
    exact hp.one_lt.ne hPcard
  have hPtop : P < ⊤ := by
    refine lt_top_iff_ne_top.2 fun h => ?_
    rw [h, Subgroup.card_top] at hPcard
    exact hna (isCyclic_of_prime_card hPcard).isMulCommutative
  exact (normalizer_lt_top_of_isSimpleGroup hPbot hPtop).ne

theorem centralizer_le_of_natCard_eq_prime_of_le_fitting (hna : ¬ IsMulCommutative G)
    (hodd : Odd (Nat.card G)) (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y)
    (hM : IsCoatom M) (hq : q ∈ betaPrimes ↥M) (hQM : Q ≤ M)
    (hQnormal : (Q.subgroupOf M).Normal)
    (hQcard : Nat.card Q = q ^ (Nat.card ↥M).factorization q)
    (hp : p.Prime) (hPF : P ≤ (fittingRaw ↥M).map M.subtype) (hPcard : Nat.card P = p) :
    centralizer (P : Set G) ≤ M := by
  obtain ⟨Y, hYC, -, hY⟩ :=
    exists_isUniqueMaximalOvergroup_le_centralizer_of_natCard_eq_prime_of_le_fitting
      hna hodd hsolv hM hq hQM hQnormal hQcard hp hPF hPcard
  exact hY.le_of_ne_top hYC fun h =>
    normalizer_ne_top_of_natCard_eq_prime hna hp hPcard
      (top_le_iff.1 (h ▸ centralizer_le_normalizer (P : Set G)))

theorem centralizer_le_of_natCard_eq_prime_of_le_fitting_of_sylow (hna : ¬ IsMulCommutative G)
    (hodd : Odd (Nat.card G)) (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y)
    (hM : IsCoatom M) (hq : q ∈ betaPrimes ↥M) (S : Sylow q ↥M)
    (hSnormal : (S : Subgroup ↥M).Normal)
    (hp : p.Prime) (hPF : P ≤ (fittingRaw ↥M).map M.subtype) (hPcard : Nat.card P = p) :
    centralizer (P : Set G) ≤ M := by
  have := Fact.mk (prime_of_mem_betaPrimes hq)
  refine centralizer_le_of_natCard_eq_prime_of_le_fitting hna hodd hsolv hM hq
    (Q := (S : Subgroup ↥M).map M.subtype) (Subgroup.map_subtype_le _) ?_ ?_ hp hPF hPcard
  · rw [Subgroup.subgroupOf, Subgroup.comap_map_eq_self_of_injective M.subtype_injective]
    exact hSnormal
  · rw [Subgroup.card_map_of_injective M.subtype_injective]
    exact S.card_eq_multiplicity

theorem normalizer_le_of_natCard_eq_prime_of_le_fitting (hna : ¬ IsMulCommutative G)
    (hodd : Odd (Nat.card G)) (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y)
    (hM : IsCoatom M) (hq : q ∈ betaPrimes ↥M) (hQM : Q ≤ M)
    (hQnormal : (Q.subgroupOf M).Normal)
    (hQcard : Nat.card Q = q ^ (Nat.card ↥M).factorization q)
    (hp : p.Prime) (hPF : P ≤ (fittingRaw ↥M).map M.subtype) (hPcard : Nat.card P = p) :
    normalizer (P : Set G) ≤ M := by
  obtain ⟨Y, hYC, -, hY⟩ :=
    exists_isUniqueMaximalOvergroup_le_centralizer_of_natCard_eq_prime_of_le_fitting
      hna hodd hsolv hM hq hQM hQnormal hQcard hp hPF hPcard
  exact hY.le_of_ne_top (hYC.trans (centralizer_le_normalizer _))
    (normalizer_ne_top_of_natCard_eq_prime hna hp hPcard)

end Ambient

end

end CFSG.FeitThompson
