/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/PrimeCentralizerCommutatorPrimeLength.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.ConventionForPLengthAtMostOne
import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.NilpotentNormalizerCondition
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SolvableGroupElemAbelianMinNormal
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianPlaneCentralizerNoncentralOrbit
import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
import CFSG.FeitThompson.Local.CounterexampleReducesToThreePrimes
import CFSG.FeitThompson.Local.FittingModuleHyperplaneDecomposition
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
import CFSG.FeitThompson.Local.HyperplaneOrbitCountContradiction
import CFSG.FeitThompson.Local.InvariantComplementFittingSelfCentralizing
import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeCentralizerComplementNoncentral
import CFSG.FeitThompson.Local.PrimeCentralizerMinimalFittingAbelian
import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
import CFSG.FeitThompson.Local.PrimeCentralizerTransitiveHyperplanes
import CFSG.FeitThompson.Local.PrimeSubgroupFixesFittingLine
import CFSG.FeitThompson.Local.QuotientFittingInvariantComplement
import CFSG.FeitThompson.Local.ReducedKernelElementaryRankThree
import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.TwoQuadraticElementsPrimePowerAutomorphisms
import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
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
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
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
public import Mathlib.FieldTheory.IsAlgClosed.Basic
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
public import Mathlib.GroupTheory.GroupAction.Ring
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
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
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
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
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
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

open _root_.Subgroup Pointwise

universe u

theorem isAdmissibleCoprimeActionQuadruple_of_coe_mul_coe {X : Type*} [Group X]
    {H R R0 : Subgroup X} (hsolv : Group.IsSolvable X) (hodd : Odd (Nat.card X)) (hHn : H.Normal)
    (hprod : (H : Set X) * (R : Set X) = Set.univ) (hinf : H ⊓ R = ⊥)
    (hcop : (Nat.card H).Coprime (Nat.card R)) (hR0 : R0 ≤ R) (hR0card : (Nat.card R0).Prime)
    (hZ : ∀ t : ℕ, t.Prime →
      ∀ Q : Sylow t (centralizer (R0 : Set X) ⊓ H : Subgroup X), IsCyclic Q) :
    IsAdmissibleCoprimeActionQuadruple X H R R0 where
  isSolvable := hsolv
  odd_card := hodd
  normal := hHn
  sup_eq_top := by
    have := hHn
    have h := Subgroup.normal_mul H R
    rw [hprod] at h
    exact SetLike.coe_injective (h.trans Subgroup.coe_top.symm)
  inf_eq_bot := hinf
  coprime := hcop
  le := hR0
  prime_card := hR0card
  isZGroup_centralizer := (isZGroup_iff _).2 hZ

variable {p : ℕ} [Fact p.Prime] {G : Type u} [Group G] [Finite G] {H R R0 : Subgroup G}

theorem false_of_not_hasPLengthLeOne_of_minimal
    (hadm : IsAdmissibleCoprimeActionQuadruple G H R R0)
    (hnot : ¬ HasPLengthLeOne p ↥⁅H, R⁆)
    (hmin : ∀ (Y : Type u) [Group Y] [Finite Y] (J A A0 : Subgroup Y),
      IsAdmissibleCoprimeActionQuadruple Y J A A0 → Nat.card Y < Nat.card G →
      HasPLengthLeOne p ↥⁅J, A⁆) : False := by
  obtain ⟨K, P, -, hKU, hRK, hVK, hVKbot, hcopK, hVN, hRP, hPN, hcardP, -, hKP⟩ :=
    exists_invariant_complement_sylow_of_minimal hadm hnot hmin
  set V : Subgroup G := (fittingRaw ↥H).map H.subtype with hV
  set U : Subgroup G := (fittingRawPreimage ↥H).map H.subtype with hU
  set N : Subgroup G := normalizer (K : Set G) ⊓ H with hN
  have hcompl : IsPrimeCentralizerComplementSetup p H R R0 V K U N P :=
    { admissible := hadm
      prime_p := Fact.out
      not_hasPLengthLeOne := hnot
      minimal := hmin
      V_eq := rfl
      K_le_H := hKU.trans (Subgroup.map_subtype_le _)
      R_le_normalizer_K := hRK
      U_eq := hVK.symm
      N_eq := rfl
      P_le_N := hPN
      card_P := hcardP
      R_le_normalizer_P := hRP
      U_subgroupOf_eq := Subgroup.comap_map_eq_self_of_injective H.subtype_injective _
      inf_K_V := by rw [inf_comm]; exact hVKbot
      coprime_card_K := hcopK
      sup_V_N := hVN
      commutator_K_P_ne_bot := hKP }
  have hker : IsPrimeCentralizerKernelSetup p H R R0 V K U N P :=
    { admissible := hadm
      prime_p := Fact.out
      not_hasPLengthLeOne := hnot
      minimal := hmin
      V_eq := rfl
      K_le_H := hcompl.K_le_H
      R_le_normalizer_K := hRK
      U_eq := hVK.symm
      N_eq := rfl
      P_le_N := hPN
      card_P := hcardP
      R_le_normalizer_P := hRP
      U_subgroupOf_eq := hcompl.U_subgroupOf_eq
      inf_K_V := hcompl.inf_K_V
      coprime_card_K := hcopK
      sup_V_N := hVN
      commutator_K_P_ne_bot := hKP
      inf_V_centralizer_K := hcompl.inf_centralizer_eq_bot
      inf_V_N := hcompl.inf_N_eq_bot
      K_eq_fittingRaw_N := hcompl.K_eq_map_subtype_fittingRaw_N
      inf_H_centralizer_K_le := hcompl.inf_centralizer_le }
  obtain ⟨q, hred⟩ := hker.isReducedPrimeCentralizerKernel
  obtain ⟨d, hd, -⟩ := hred.exists_natCard_eq_pow_mulEquiv_pi
  exact not_isTransitiveHyperplaneSetup (p := p) (q := q) (d := d)
    (H := H) (R := R) (R0 := R0) (V := V) (K := K) (U := U) (N := N) (P := P)
    { reduced := hred
      isElementaryAbelian_K := hred.isElementaryAbelian_K
      card_K := hd
      three_le := hred.three_le_of_natCard_eq_pow hd
      card_inf_centralizer_R := by rw [hred.R_eq]; exact hker.natCard_inf_V_centralizer_R0
      relIndex_commutator := hred.index_commutator_K_R }

private theorem hasPLengthLeOne_commutator_aux :
    ∀ (n : ℕ) (Y : Type u) [Group Y] [Finite Y] (J A A0 : Subgroup Y),
      Nat.card Y < n → IsAdmissibleCoprimeActionQuadruple Y J A A0 →
      HasPLengthLeOne p ↥⁅J, A⁆ := by
  intro n
  induction n with
  | zero => intro Y _ _ J A A0 hlt; omega
  | succ n ih =>
    intro Y _ _ J A A0 hlt hadm
    by_contra hnot
    exact false_of_not_hasPLengthLeOne_of_minimal hadm hnot
      fun Z _ _ J' A' A0' hZ hcard => ih Z J' A' A0' (by omega) hZ

theorem hasPLengthLeOne_commutator_of_admissible
    (hadm : IsAdmissibleCoprimeActionQuadruple G H R R0) : HasPLengthLeOne p ↥⁅H, R⁆ :=
  hasPLengthLeOne_commutator_aux (Nat.card G + 1) G H R R0 (Nat.lt_succ_self _) hadm

theorem primeCentralizerCommutatorPrimeLength {X : Type u} [Group X] [Finite X]
    {H R R0 : Subgroup X} (hadm : IsAdmissibleCoprimeActionQuadruple X H R R0) :
    ∀ p : ℕ, p.Prime → HasPLengthLeOne p ↥⁅H, R⁆ := fun p hp =>
  have := Fact.mk hp
  hasPLengthLeOne_commutator_of_admissible (p := p) hadm

theorem primeCentralizerCommutatorPrimeLength_of_coe_mul_coe {X : Type u} [Group X] [Finite X]
    {H R R0 : Subgroup X} (hsolv : Group.IsSolvable X) (hodd : Odd (Nat.card X)) (hHn : H.Normal)
    (hprod : (H : Set X) * (R : Set X) = Set.univ) (hinf : H ⊓ R = ⊥)
    (hcop : (Nat.card H).Coprime (Nat.card R)) (hR0 : R0 ≤ R) (hR0card : (Nat.card R0).Prime)
    (hZ : ∀ t : ℕ, t.Prime →
      ∀ Q : Sylow t (centralizer (R0 : Set X) ⊓ H : Subgroup X), IsCyclic Q) :
    ∀ p : ℕ, p.Prime → HasPLengthLeOne p ↥⁅H, R⁆ :=
  primeCentralizerCommutatorPrimeLength (isAdmissibleCoprimeActionQuadruple_of_coe_mul_coe hsolv
    hodd hHn hprod hinf hcop hR0 hR0card hZ)

end

end CFSG.FeitThompson
