/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/HighRankFittingControlsSylow.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
import CFSG.FeitThompson.Definitions.PuigSubgroupIteration
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
import CFSG.FeitThompson.Foundations.OrderDescentProperSubgroup
import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.FittingSupportExcludesNormalCore
import CFSG.FeitThompson.Local.LargeAbelianNormalNoComplementaryPrime
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
import CFSG.FeitThompson.Local.PPrimeFreeSubgroupUniqueMaximal
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeFittingNormalSelfCentralizingAbelian
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.TrivialComplementaryCoreMaximalSylow
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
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
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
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

open _root_.Subgroup

variable {G : Type*} [Group G] [Finite G] {p : ℕ} {M P A : Subgroup G}

omit [Finite G] in
theorem ne_bot_of_le_elementaryAbelianPRank {d : ℕ} (hp : 1 < p) (hd : d ≠ 0)
    (h : d ≤ elementaryAbelianPRank p ↥A) : A ≠ ⊥ := by
  rintro rfl
  rw [elementaryAbelianPRank_eq_zero_of_subsingleton hp] at h
  omega

theorem isPGroup_fittingRaw_of_isPGroup_mixedFitting (hFp : IsPGroup p ↥(mixedFitting M)) :
    IsPGroup p ↥(fittingRaw ↥M) := by
  rw [mixedFitting_eq] at hFp
  exact hFp.of_injective
    (Subgroup.equivMapOfInjective (fittingRaw ↥M) M.subtype M.subtype_injective).toMonoidHom
    (MulEquiv.injective _)

theorem pComplCore_eq_bot_of_isPGroup_mixedFitting [Group.IsSolvable ↥M] (hp : p.Prime)
    (hFp : IsPGroup p ↥(mixedFitting M)) : pComplCore p ↥M = ⊥ :=
  pComplCore_eq_bot_of_isPGroup_fittingRaw hp ↥M (isPGroup_fittingRaw_of_isPGroup_mixedFitting hFp)

theorem prime_dvd_natCard_of_isPGroup_mixedFitting (hp : p.Prime)
    (hFp : IsPGroup p ↥(mixedFitting M)) (hFbot : mixedFitting M ≠ ⊥) : p ∣ Nat.card ↥M :=
  (prime_dvd_natCard_of_isPGroup_of_ne_bot hp hFp hFbot).trans
    (Subgroup.card_dvd_of_le (mixedFitting_le M))

theorem natCard_sylow_eq_of_isPGroup_mixedFitting_of_rank_three [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    (hM : IsCoatom M) (hp : p.Prime) (hFp : IsPGroup p ↥(mixedFitting M))
    (hFrank : 3 ≤ elementaryAbelianPRank p ↥(mixedFitting M)) (hPM : P ≤ M)
    (hPcard : Nat.card ↥P = p ^ (Nat.card ↥M).factorization p) :
    Nat.card ↥P = p ^ (Nat.card G).factorization p := by
  have := hsolv M hM.1
  have hFbot : mixedFitting M ≠ ⊥ :=
    ne_bot_of_le_elementaryAbelianPRank hp.one_lt three_ne_zero hFrank
  exact (normalizer_le_and_natCard_eq_of_trivial_pComplCore hp hna hodd hsolv hM
    (prime_dvd_natCard_of_isPGroup_mixedFitting hp hFp hFbot) hPM hPcard
    (pComplCore_eq_bot_of_isPGroup_mixedFitting hp hFp)).2

theorem exists_sylow_coe_eq_of_isPGroup_mixedFitting_of_rank_three [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    (hM : IsCoatom M) (hp : p.Prime) (hFp : IsPGroup p ↥(mixedFitting M))
    (hFrank : 3 ≤ elementaryAbelianPRank p ↥(mixedFitting M)) (hPM : P ≤ M)
    (hPcard : Nat.card ↥P = p ^ (Nat.card ↥M).factorization p) :
    ∃ T : Sylow p G, (T : Subgroup G) = P :=
  exists_sylow_coe_eq_of_natCard_eq_pow_factorization hp
    (natCard_sylow_eq_of_isPGroup_mixedFitting_of_rank_three hna hodd hsolv hM hp hFp hFrank hPM
      hPcard)

private theorem isPrimeFittingSylowSetup_of_rank_three (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    (hM : IsCoatom M) (hp : p.Prime) (hFp : IsPGroup p ↥(mixedFitting M))
    (hFrank : 3 ≤ elementaryAbelianPRank p ↥(mixedFitting M)) (hPM : P ≤ M)
    (hPcard : Nat.card ↥P = p ^ (Nat.card ↥M).factorization p) (hAP : A ≤ P)
    (hAnormal : (A.subgroupOf P).Normal) (hAcomm : IsMulCommutative ↥A)
    (hCP : P ⊓ centralizer (A : Set G) = A) : IsPrimeFittingSylowSetup p M P A where
  isCoatom := hM
  isSolvable := hsolv M hM.1
  odd := odd_natCard_subgroup hodd M
  prime := hp
  mixedFitting_ne_bot := ne_bot_of_le_elementaryAbelianPRank hp.one_lt three_ne_zero hFrank
  isPGroup_mixedFitting := hFp
  sylow_le := hPM
  card_sylow := hPcard
  le_sylow := hAP
  normal := hAnormal
  isMulCommutative := hAcomm
  centralizer_inf_eq := hCP

theorem le_mixedFitting_of_isPGroup_mixedFitting_of_rank_three (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    (hM : IsCoatom M) (hp : p.Prime) (hFp : IsPGroup p ↥(mixedFitting M))
    (hFrank : 3 ≤ elementaryAbelianPRank p ↥(mixedFitting M)) (hPM : P ≤ M)
    (hPcard : Nat.card ↥P = p ^ (Nat.card ↥M).factorization p) (hAP : A ≤ P)
    (hAnormal : (A.subgroupOf P).Normal) (hAcomm : IsMulCommutative ↥A)
    (hCP : P ⊓ centralizer (A : Set G) = A) (_hArank : 3 ≤ elementaryAbelianPRank p ↥A) :
    A ≤ mixedFitting M :=
  (isPrimeFittingSylowSetup_of_rank_three hodd hsolv hM hp hFp hFrank hPM hPcard hAP hAnormal
    hAcomm hCP).le_mixedFitting

theorem isUniqueMaximalOvergroup_of_isPGroup_mixedFitting_of_rank_three [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    (hM : IsCoatom M) (hp : p.Prime) (hFp : IsPGroup p ↥(mixedFitting M))
    (hFrank : 3 ≤ elementaryAbelianPRank p ↥(mixedFitting M)) (hPM : P ≤ M)
    (hPcard : Nat.card ↥P = p ^ (Nat.card ↥M).factorization p) (hAP : A ≤ P)
    (hAnormal : (A.subgroupOf P).Normal) (hAcomm : IsMulCommutative ↥A)
    (hCP : P ⊓ centralizer (A : Set G) = A) (hArank : 3 ≤ elementaryAbelianPRank p ↥A) :
    IsUniqueMaximalOvergroup A M := by
  have h := isPrimeFittingSylowSetup_of_rank_three hodd hsolv hM hp hFp hFrank hPM hPcard hAP
    hAnormal hAcomm hCP
  have hA3 : 3 ∈ elementaryAbelianRanks p ↥A := (le_elementaryAbelianPRank_iff hp.one_lt).1 hArank
  refine isUniqueMaximalOvergroup_of_control hp hna hodd hsolv hM
    (bot_lt_iff_ne_bot.2 (ne_bot_of_le_elementaryAbelianPRank hp.one_lt three_ne_zero hArank))
    ((IsPGroup.of_card hPcard).to_le hAP) (hAP.trans hPM) fun Y hY hYA => ?_
  exact h.eq_bot_of_not_dvd_natCard_of_le_normalizer hna hodd hsolv hA3
    (hp.coprime_iff_not_dvd.1 hY) hYA

theorem natCard_sylow_eq_and_le_mixedFitting_and_isUniqueMaximalOvergroup [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    {F : Subgroup G} (hM : IsCoatom M) (hp : p.Prime) (hF : F = mixedFitting M)
    (hFp : IsPGroup p ↥F) (hFrank : 3 ≤ elementaryAbelianPRank p ↥F) (hPM : P ≤ M)
    (hPcard : Nat.card ↥P = p ^ (Nat.card ↥M).factorization p) :
    Nat.card ↥P = p ^ (Nat.card G).factorization p ∧
      ∀ A : Subgroup G, A ≤ P → (A.subgroupOf P).Normal → IsMulCommutative ↥A →
        P ⊓ centralizer (A : Set G) = A → 3 ≤ elementaryAbelianPRank p ↥A →
        A ≤ F ∧ IsUniqueMaximalOvergroup A M := by
  subst hF
  refine ⟨natCard_sylow_eq_of_isPGroup_mixedFitting_of_rank_three hna hodd hsolv hM hp hFp hFrank
    hPM hPcard, fun A hAP hAnormal hAcomm hCP hArank => ⟨?_, ?_⟩⟩
  · exact le_mixedFitting_of_isPGroup_mixedFitting_of_rank_three hodd hsolv hM hp hFp hFrank hPM
      hPcard hAP hAnormal hAcomm hCP hArank
  · exact isUniqueMaximalOvergroup_of_isPGroup_mixedFitting_of_rank_three hna hodd hsolv hM hp hFp
      hFrank hPM hPcard hAP hAnormal hAcomm hCP hArank

end

end CFSG.FeitThompson
