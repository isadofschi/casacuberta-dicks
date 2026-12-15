/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/HighRankFittingUniqueOvergroup.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.HighFittingRankUniqueOvergroupWitness
import CFSG.FeitThompson.Local.HighRankAbelianUniquenessCentralizers
import CFSG.FeitThompson.Local.HighRankFittingControlsSylow
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.MixedFittingLargeAbelianUniqueness
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeFittingNormalSelfCentralizingAbelian
import CFSG.FeitThompson.Local.RankThreeNormalAbelianSelfCentralizing
import CFSG.FeitThompson.Local.SecondCenterPlaneCharacteristicCentralizer
import CFSG.FeitThompson.Local.SecondCenterTorsionNoncyclic
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.UniquenessTransferCentralizerRankTwo
import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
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

variable {G : Type*} [Group G] [Finite G] {p : ℕ} {M A : Subgroup G}

theorem exists_abelian_isUniqueMaximalOvergroup_of_three_le_elementaryAbelianPRank_mixedFitting
    [IsSimpleGroup G] (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ X : Subgroup G, X ≠ ⊤ → Group.IsSolvable ↥X)
    (hM : IsCoatom M) (hp : p.Prime)
    (hFrank : 3 ≤ elementaryAbelianPRank p ↥(mixedFitting M)) :
    ∃ E : Subgroup G, IsMulCommutative ↥E ∧ IsPGroup p ↥E ∧
      3 ≤ elementaryAbelianPRank p ↥E ∧ IsUniqueMaximalOvergroup E M := by
  have hMsolv : Group.IsSolvable ↥M := hsolv M hM.1
  have hfp := Fact.mk hp
  have hpodd : Odd p := hodd.of_dvd_nat
    (((one_le_elementaryAbelianPRank_iff hp).1 (le_trans (by norm_num) hFrank)).trans
      (Subgroup.card_subgroup_dvd_card _))
  by_cases hFp : IsPGroup p ↥(mixedFitting M)
  ·
    obtain ⟨S⟩ := (inferInstance : Nonempty (Sylow p ↥M))
    set P : Subgroup G := (S : Subgroup ↥M).map M.subtype with hPdef
    have hPM : P ≤ M := Subgroup.map_subtype_le _
    have hPcard : Nat.card ↥P = p ^ (Nat.card ↥M).factorization p := by
      rw [hPdef, ← Nat.card_congr
        ((S : Subgroup ↥M).equivMapOfInjective M.subtype M.subtype_injective).toEquiv]
      exact S.card_eq_multiplicity
    have hFP : mixedFitting M ≤ P := mixedFitting_le_map_sylow hp hFp S
    have hPrank : 3 ≤ elementaryAbelianPRank p ↥P :=
      hFrank.trans (elementaryAbelianPRank_le_of_le hp.one_lt hFP)
    have hPpg : IsPGroup p ↥P := IsPGroup.of_card hPcard
    obtain ⟨A₀, hA₀n, hA₀c, hA₀rank, hA₀cent⟩ :=
      exists_abelian_normal_centralizer_eq_of_three_le_elementaryAbelianPRank_of_isPGroup
        hp hpodd hPpg hPrank
    set E : Subgroup G := A₀.map P.subtype with hEdef
    have hEP : E ≤ P := Subgroup.map_subtype_le _
    have hEsub : E.subgroupOf P = A₀ :=
      Subgroup.comap_map_eq_self_of_injective P.subtype_injective A₀
    have hEcomm : IsMulCommutative ↥E := by
      have := hA₀c
      rw [hEdef]
      infer_instance
    have hErank : 3 ≤ elementaryAbelianPRank p ↥E := by
      rw [hEdef, ← elementaryAbelianPRank_eq_of_mulEquiv hp.one_lt
        (A₀.equivMapOfInjective P.subtype P.subtype_injective)]
      exact hA₀rank
    have hECP : P ⊓ centralizer (E : Set G) = E :=
      (centralizer_subgroupOf_eq_iff hEP).1 (by rw [hEsub]; exact hA₀cent)
    exact ⟨E, hEcomm, hPpg.to_le hEP, hErank,
      isUniqueMaximalOvergroup_of_isPGroup_mixedFitting_of_rank_three hna hodd hsolv hM hp hFp
        hFrank hPM hPcard hEP (hEsub ▸ hA₀n) hEcomm hECP hErank⟩
  ·
    obtain ⟨E, hEF, hcomm, hexp, hEcard⟩ :=
      (mem_elementaryAbelianRanks_subgroup_iff (H := mixedFitting M) (d := 3) hp).1
        ((le_elementaryAbelianPRank_iff hp.one_lt).1 hFrank)
    have hEea : IsElementaryAbelian p E := isElementaryAbelian_iff.2
      ⟨IsMulCommutative.of_comm fun a b => Subtype.ext (hcomm a a.2 b b.2), hexp⟩
    have hEcomm : IsMulCommutative ↥E := hEea.isMulCommutative
    have hErank : 3 ≤ elementaryAbelianPRank p ↥E :=
      hEea.le_elementaryAbelianPRank hp hEcard le_rfl
    have hTM : IsUniqueMaximalOvergroup (mixedFittingCentralizer M E) M :=
      isUniqueMaximalOvergroup_mixedFittingCentralizer hna hodd hsolv hM hp hEea hEF hErank hFp
    have hET : E ≤ mixedFittingCentralizer M E := by
      rw [mixedFittingCentralizer_eq]
      exact le_inf hEF (Subgroup.le_centralizer E)
    have hEne : E ≠ ⊥ := by
      intro h
      rw [h, Subgroup.card_bot] at hEcard
      exact absurd hEcard.symm (Nat.one_lt_pow three_ne_zero hp.one_lt).ne'
    exact ⟨E, hEcomm, hEea.isPGroup, hErank,
      isUniqueMaximalOvergroup_of_le_centralizer hp hna hodd hsolv
        (lt_of_lt_of_le (bot_lt_iff_ne_bot.2 hEne) hET) hTM
        (Subgroup.le_centralizer_iff.1 (mixedFittingCentralizer_le_centralizer M E))
        (le_trans (by norm_num) hErank)⟩

theorem isUniqueMaximalOvergroup_conj_smul_of_three_le_elementaryAbelianPRank_mixedFitting
    [IsSimpleGroup G] (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ X : Subgroup G, X ≠ ⊤ → Group.IsSolvable ↥X)
    (hM : IsCoatom M) (hp : p.Prime)
    (hFrank : 3 ≤ elementaryAbelianPRank p ↥(mixedFitting M))
    (hAcomm : IsMulCommutative ↥A) (hApg : IsPGroup p ↥A)
    (hArank : 3 ≤ elementaryAbelianPRank p ↥A) :
    ∃ g : G, IsUniqueMaximalOvergroup A (MulAut.conj g • M) := by
  obtain ⟨E, hEcomm, hEpg, hErank, hEM⟩ :=
    exists_abelian_isUniqueMaximalOvergroup_of_three_le_elementaryAbelianPRank_mixedFitting
      hna hodd hsolv hM hp hFrank
  have hAnc : ¬ IsCyclic ↥A := not_isCyclic_of_three_le_elementaryAbelianPRank hp hArank
  have hAcent : 3 ≤ elementaryAbelianPRank p ↥(centralizer (A : Set G)) :=
    hArank.trans (elementaryAbelianPRank_le_of_le hp.one_lt (Subgroup.le_centralizer A))
  exact isUniqueMaximalOvergroup_conj_smul_of_three_le_elementaryAbelianPRank_centralizer hp hna
    hodd hsolv hEpg hErank hEM hApg hAnc hAcent

theorem exists_isUniqueMaximalOvergroup_of_three_le_elementaryAbelianPRank_mixedFitting
    [IsSimpleGroup G] (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ X : Subgroup G, X ≠ ⊤ → Group.IsSolvable ↥X)
    (hM : IsCoatom M) (hp : p.Prime)
    (hFrank : 3 ≤ elementaryAbelianPRank p ↥(mixedFitting M))
    (hAcomm : IsMulCommutative ↥A) (hApg : IsPGroup p ↥A)
    (hArank : 3 ≤ elementaryAbelianPRank p ↥A) :
    ∃ N : Subgroup G, IsUniqueMaximalOvergroup A N :=
  let ⟨_, hg⟩ := isUniqueMaximalOvergroup_conj_smul_of_three_le_elementaryAbelianPRank_mixedFitting
    hna hodd hsolv hM hp hFrank hAcomm hApg hArank
  ⟨_, hg⟩

end

end CFSG.FeitThompson
