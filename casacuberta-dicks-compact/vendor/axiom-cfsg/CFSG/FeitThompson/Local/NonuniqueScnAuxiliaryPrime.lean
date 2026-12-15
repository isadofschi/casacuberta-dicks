/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NonuniqueScnAuxiliaryPrime.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
import CFSG.FeitThompson.Foundations.NilpotentNormalizerCondition
import CFSG.FeitThompson.Foundations.NormalNilpotentInFitting
import CFSG.FeitThompson.Foundations.OrderDescentProperSubgroup
import CFSG.FeitThompson.Foundations.PrimeCoreLargestNormalPSubgroup
import CFSG.FeitThompson.Foundations.SylowContainmentConjugacy
import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.FittingOverlapPrimeCoreNoncyclic
import CFSG.FeitThompson.Local.HighRankFittingUniqueOvergroup
import CFSG.FeitThompson.Local.InvariantControlUniqueMaximalOvergroup
import CFSG.FeitThompson.Local.LargestPrimeCharacteristicSylow
import CFSG.FeitThompson.Local.MaximalIntersectionSylowNormalizerControl
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.MixedFittingComplementCoreEquality
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.NontrivialPSubgroupProper
import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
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
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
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
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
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
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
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
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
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
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open Pointwise _root_.Subgroup

variable {G : Type*} [Group G] [Finite G] {p q : ℕ} {A M P : Subgroup G}

theorem elementaryAbelianPRank_fittingRaw_le_pCore (hq : q.Prime) (X : Type*) [Group X]
    [Finite X] :
    elementaryAbelianPRank q ↥(fittingRaw X) ≤ elementaryAbelianPRank q ↥(pCore q X) := by
  obtain ⟨B, hBF, hcomm, hexp, hcard⟩ :=
    (mem_elementaryAbelianRanks_subgroup_iff (H := fittingRaw X) hq).1
      (elementaryAbelianPRank_mem_elementaryAbelianRanks hq.one_lt)
  exact le_elementaryAbelianPRank hq.one_lt
    ((mem_elementaryAbelianRanks_subgroup_iff (H := pCore q X) hq).2
      ⟨B, le_pCore_of_isPGroup_of_le_fittingRaw hq (IsPGroup.of_card hcard) hBF, hcomm, hexp,
        hcard⟩)

theorem elementaryAbelianPRank_pCoreIn (hq : q.Prime) (X : Subgroup G) :
    elementaryAbelianPRank q ↥(pCoreIn q X) = elementaryAbelianPRank q ↥(pCore q ↥X) := by
  rw [pCoreIn_eq]
  exact elementaryAbelianPRank_eq_of_mulEquiv hq.one_lt
    ((pCore q ↥X).equivMapOfInjective X.subtype X.subtype_injective).symm

theorem elementaryAbelianPRank_conj_smul (hp : 1 < p) (g : G) (H : Subgroup G) :
    elementaryAbelianPRank p ↥(MulAut.conj g • H) = elementaryAbelianPRank p ↥H :=
  elementaryAbelianPRank_eq_of_mulEquiv hp (Subgroup.equivSMul (MulAut.conj g) H).symm

theorem elementaryAbelianPRank_mixedFitting_le_two_of_exists_coatom_ne
    [IsSimpleGroup G] (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ X : Subgroup G, X ≠ ⊤ → Group.IsSolvable ↥X) (hp : p.Prime)
    (hAcomm : IsMulCommutative ↥A) (hApg : IsPGroup p ↥A)
    (hArank : 3 ≤ elementaryAbelianPRank p ↥A)
    (hAtwo : ∃ M₁ M₂ : Subgroup G, IsCoatom M₁ ∧ IsCoatom M₂ ∧ A ≤ M₁ ∧ A ≤ M₂ ∧ M₁ ≠ M₂)
    (hM : IsCoatom M) :
    elementaryAbelianPRank p ↥(mixedFitting M) ≤ 2 := by
  by_contra hcon
  obtain ⟨M₁, M₂, hM₁, hM₂, hAM₁, hAM₂, hne⟩ := hAtwo
  obtain ⟨N, hN⟩ := exists_isUniqueMaximalOvergroup_of_three_le_elementaryAbelianPRank_mixedFitting
    hna hodd hsolv hM hp (by omega) hAcomm hApg hArank
  exact hne ((hN.eq_of_isCoatom hM₁ hAM₁).trans (hN.eq_of_isCoatom hM₂ hAM₂).symm)

theorem exists_prime_ne_normal_isPGroup_forall_normalizer_le
    [IsSimpleGroup G] (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ X : Subgroup G, X ≠ ⊤ → Group.IsSolvable ↥X)
    (hM : IsCoatom M) (hMbot : M ≠ ⊥) (hp : p.Prime)
    (hApg : IsPGroup p ↥A) (hArank : 3 ≤ elementaryAbelianPRank p ↥A)
    (hFrank : elementaryAbelianPRank p ↥(mixedFitting M) ≤ 2) :
    ∃ q : ℕ, q.Prime ∧ q ≠ p ∧ ∃ J : Subgroup G, J ≤ M ∧ (J.subgroupOf M).Normal ∧
      IsPGroup q ↥J ∧ J ≠ ⊥ ∧
      ∀ Q : Subgroup G, IsPGroup q ↥Q → J ≤ Q → normalizer (Q : Set G) ≤ M := by
  by_cases hall : ∀ r : ℕ, r.Prime → elementaryAbelianPRank r ↥(fittingRaw ↥M) ≤ 2
  ·
    have hMsolv : Group.IsSolvable ↥M := hsolv M hM.1
    have hMnt : Nontrivial ↥M := (Subgroup.nontrivial_iff_ne_bot M).2 hMbot
    have hoddM : Odd (Nat.card ↥M) := odd_natCard_subgroup hodd M
    obtain ⟨hq, hqM, hqmax⟩ := max'_primeFactors_natCard_spec ↥M
    set q := (Nat.card ↥M).primeFactors.max' (primeFactors_natCard_nonempty ↥M) with hqdef
    have := Fact.mk hq
    obtain ⟨Q, hQchar, hQcard⟩ :=
      exists_characteristic_natCard_eq_pow_factorization hoddM hall hq hqM hqmax
    set J : Subgroup G := Q.map M.subtype with hJdef
    have hJM : J ≤ M := Subgroup.map_subtype_le _
    have hJsub : J.subgroupOf M = Q :=
      Subgroup.comap_map_eq_self_of_injective M.subtype_injective Q
    have hQnormal : Q.Normal := Subgroup.normal_of_characteristic Q
    have hJnormal : (J.subgroupOf M).Normal := hJsub ▸ hQnormal
    have hJcard : Nat.card ↥J = q ^ (Nat.card ↥M).factorization q := by
      rw [hJdef, Subgroup.card_map_of_injective M.subtype_injective, hQcard]
    have hJpg : IsPGroup q ↥J := IsPGroup.of_card hJcard
    have hJne : J ≠ ⊥ := by
      intro h
      rw [h, Subgroup.card_bot] at hJcard
      have hpos : 0 < (Nat.card ↥M).factorization q :=
        hq.factorization_pos_of_dvd Nat.card_pos.ne' hqM
      have := Nat.one_lt_pow (n := (Nat.card ↥M).factorization q) hpos.ne' hq.one_lt
      omega
    have hMnorm : M ≤ normalizer (J : Set G) :=
      le_normalizer_of_normal_subgroupOf (hK := hJnormal) hJM
    have hNJ : normalizer (J : Set G) = M := normalizer_eq_of_isCoatom hM hJne hJM hMnorm
    have hJfull : Nat.card ↥J = q ^ (Nat.card G).factorization q :=
      natCard_eq_pow_factorization_of_normalizer_le hq hJcard hNJ.le
    have hSJ : ((Sylow.ofCard J hJfull : Sylow q G) : Subgroup G) = J := Sylow.coe_ofCard _ _
    have hJF : J ≤ mixedFitting M := by
      rw [mixedFitting_eq, hJdef]
      exact Subgroup.map_mono
        (le_fittingRaw_of_normal_of_isNilpotent hQnormal (IsPGroup.of_card hQcard).isNilpotent)
    refine ⟨q, hq, ?_, J, hJM, hJnormal, hJpg, hJne, ?_⟩
    ·
      rintro rfl
      obtain ⟨g, hg⟩ := exists_le_conj_smul_sylow (Sylow.ofCard J hJfull) hApg
      rw [hSJ] at hg
      have h1 : 3 ≤ elementaryAbelianPRank q ↥J := by
        calc 3 ≤ elementaryAbelianPRank q ↥A := hArank
        _ ≤ elementaryAbelianPRank q ↥(MulAut.conj g • J) :=
            elementaryAbelianPRank_le_of_le hq.one_lt hg
        _ = elementaryAbelianPRank q ↥J := elementaryAbelianPRank_conj_smul hq.one_lt g J
      have h2 := (elementaryAbelianPRank_le_of_le hq.one_lt hJF).trans hFrank
      omega
    ·
      intro R hRpg hJR
      have hRJ : R = J := by
        have h := (Sylow.ofCard J hJfull).maximal_isPGroup.eq_of_ge hRpg (by rw [hSJ]; exact hJR)
        rwa [hSJ] at h
      rw [hRJ, hNJ]
  ·
    obtain ⟨r, hr, hrrank⟩ := by
      simpa only [not_forall, not_le, Nat.lt_iff_add_one_le, exists_prop] using hall
    have hrF : 3 ≤ elementaryAbelianPRank r ↥(mixedFitting M) := by
      rw [← elementaryAbelianPRank_fittingRaw_eq hr]; omega
    set J : Subgroup G := pCoreIn r M with hJdef
    have hJM : J ≤ M := pCoreIn_le r M
    have hJsub : J.subgroupOf M = pCore r ↥M := by
      rw [hJdef, pCoreIn_eq]
      exact Subgroup.comap_map_eq_self_of_injective M.subtype_injective _
    have hJnormal : (J.subgroupOf M).Normal := hJsub ▸ pCore_normal r ↥M
    have hJpg : IsPGroup r ↥J := isPGroup_pCoreIn hr M
    have hJrank : 3 ≤ elementaryAbelianPRank r ↥J := by
      rw [hJdef, elementaryAbelianPRank_pCoreIn hr]
      refine le_trans ?_ (elementaryAbelianPRank_fittingRaw_le_pCore hr ↥M)
      omega
    have hJne : J ≠ ⊥ := by
      intro h
      rw [h] at hJrank
      have hle : elementaryAbelianPRank r ↥(⊥ : Subgroup G) ≤ Nat.card ↥(⊥ : Subgroup G) :=
        elementaryAbelianPRank_le_card hr.one_lt
      rw [Subgroup.card_bot] at hle
      omega
    have hrp : r ≠ p := by
      intro h
      rw [h] at hrrank
      rw [← elementaryAbelianPRank_fittingRaw_eq hp] at hFrank
      omega
    obtain ⟨E, hEJ, hEcomm, hEexp, hEcard⟩ :=
      (mem_elementaryAbelianRanks_subgroup_iff (H := J) (d := 3) hr).1
        ((le_elementaryAbelianPRank_iff hr.one_lt).1 hJrank)
    have hEea : IsElementaryAbelian r E := isElementaryAbelian_iff.2
      ⟨IsMulCommutative.of_comm fun a b => Subtype.ext (hEcomm a a.2 b b.2), hEexp⟩
    have hErank : 3 ≤ elementaryAbelianPRank r ↥E :=
      hEea.le_elementaryAbelianPRank hr hEcard le_rfl
    obtain ⟨N, hN⟩ :=
      exists_isUniqueMaximalOvergroup_of_three_le_elementaryAbelianPRank_mixedFitting
        hna hodd hsolv hM hr hrF hEea.isMulCommutative hEea.isPGroup hErank
    have hEM : IsUniqueMaximalOvergroup E M := by
      have h : M = N := hN.eq_of_isCoatom hM (hEJ.trans hJM)
      rw [h]; exact hN
    refine ⟨r, hr, hrp, J, hJM, hJnormal, hJpg, hJne, ?_⟩
    intro R hRpg hJR
    have hRne : R ≠ ⊥ := fun h => hJne (le_bot_iff.1 (h ▸ hJR))
    have hRtop : normalizer (R : Set G) ≠ ⊤ :=
      (normalizer_lt_top_of_isPGroup hna hr hRne hRpg).ne
    exact hEM.le_of_ne_top ((hEJ.trans hJR).trans Subgroup.le_normalizer) hRtop

theorem elementaryAbelianPRank_mixedFitting_le_two_of_scn
    [IsSimpleGroup G] (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ X : Subgroup G, X ≠ ⊤ → Group.IsSolvable ↥X) (hp : p.Prime)
    (hPcard : Nat.card ↥P = p ^ (Nat.card G).factorization p)
    (hAP : A ≤ P) (_hAnormal : (A.subgroupOf P).Normal) (hAcomm : IsMulCommutative ↥A)
    (_hACP : P ⊓ centralizer (A : Set G) = A)
    (hArank : 3 ≤ elementaryAbelianPRank p ↥A)
    (hAtwo : ∃ M₁ M₂ : Subgroup G, IsCoatom M₁ ∧ IsCoatom M₂ ∧ A ≤ M₁ ∧ A ≤ M₂ ∧ M₁ ≠ M₂)
    (hM : IsCoatom M) (_hCM : centralizer (A : Set G) ≤ M) :
    elementaryAbelianPRank p ↥(mixedFitting M) ≤ 2 :=
  elementaryAbelianPRank_mixedFitting_le_two_of_exists_coatom_ne hna hodd hsolv hp hAcomm
    ((IsPGroup.of_card hPcard).to_le hAP) hArank hAtwo hM

theorem exists_prime_ne_normal_isPGroup_forall_normalizer_le_of_scn
    [IsSimpleGroup G] (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ X : Subgroup G, X ≠ ⊤ → Group.IsSolvable ↥X) (hp : p.Prime)
    (hPcard : Nat.card ↥P = p ^ (Nat.card G).factorization p)
    (hAP : A ≤ P) (hAnormal : (A.subgroupOf P).Normal) (hAcomm : IsMulCommutative ↥A)
    (hACP : P ⊓ centralizer (A : Set G) = A)
    (hArank : 3 ≤ elementaryAbelianPRank p ↥A)
    (hAtwo : ∃ M₁ M₂ : Subgroup G, IsCoatom M₁ ∧ IsCoatom M₂ ∧ A ≤ M₁ ∧ A ≤ M₂ ∧ M₁ ≠ M₂)
    (hM : IsCoatom M) (hCM : centralizer (A : Set G) ≤ M) :
    ∃ q : ℕ, q.Prime ∧ q ≠ p ∧ ∃ J : Subgroup G, J ≤ M ∧ (J.subgroupOf M).Normal ∧
      IsPGroup q ↥J ∧ J ≠ ⊥ ∧
      ∀ Q : Subgroup G, IsPGroup q ↥Q → J ≤ Q → normalizer (Q : Set G) ≤ M := by
  have hAne : A ≠ ⊥ := by
    intro h
    rw [h] at hArank
    have hle : elementaryAbelianPRank p ↥(⊥ : Subgroup G) ≤ Nat.card ↥(⊥ : Subgroup G) :=
      elementaryAbelianPRank_le_card hp.one_lt
    rw [Subgroup.card_bot] at hle
    omega
  have hMbot : M ≠ ⊥ := fun h =>
    hAne (le_bot_iff.1 (h ▸ (Subgroup.le_centralizer A).trans hCM))
  exact exists_prime_ne_normal_isPGroup_forall_normalizer_le hna hodd hsolv hM hMbot hp
    ((IsPGroup.of_card hPcard).to_le hAP) hArank
    (elementaryAbelianPRank_mixedFitting_le_two_of_scn hna hodd hsolv hp hPcard hAP hAnormal
      hAcomm hACP hArank hAtwo hM hCM)

end

end CFSG.FeitThompson
