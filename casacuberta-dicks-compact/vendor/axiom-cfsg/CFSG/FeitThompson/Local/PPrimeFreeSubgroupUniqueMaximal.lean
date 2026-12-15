/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/PPrimeFreeSubgroupUniqueMaximal.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

import CFSG.FeitThompson.Definitions.PuigSubgroupIteration
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.MaximalIntersectionSylowNormalizerControl
import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.PComplementControlSylowNormalizer
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeFittingNormalSelfCentralizingAbelian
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
public import Mathlib.GroupTheory.Solvable

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup

variable {G : Type*} [Group G] [Finite G] {p : ℕ} {M A : Subgroup G}

private theorem dvd_natCard_of_isPGroup {H : Subgroup G} (hp : p.Prime) (hAp : IsPGroup p ↥A)
    (hAbot : A ≠ ⊥) (hAH : A ≤ H) : p ∣ Nat.card ↥H := by
  have := Fact.mk hp
  obtain ⟨n, hn⟩ := hAp.exists_card_eq
  have hn0 : n ≠ 0 := by
    rintro rfl
    exact hAbot (Subgroup.card_eq_one.1 (by simpa using hn))
  exact dvd_trans (hn ▸ dvd_pow_self p hn0) (Subgroup.card_dvd_of_le hAH)

theorem pComplCore_eq_bot_of_control {H : Subgroup G} (hp : p.Prime) (hAH : A ≤ H)
    (hcontrol : ∀ Y : Subgroup G, p.Coprime (Nat.card ↥Y) → A ≤ normalizer (Y : Set G) → Y = ⊥) :
    pComplCore p ↥H = ⊥ :=
  (pComplCoreIn_eq_bot_iff p H).1
    (hcontrol _ (hp.coprime_iff_not_dvd.2 (not_dvd_natCard_pComplCoreIn hp H))
      (hAH.trans (le_normalizer_pComplCoreIn p H)))

theorem isUniqueMaximalOvergroup_of_control [IsSimpleGroup G]
    (hp : p.Prime) (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    (hM : IsCoatom M) (hA : ⊥ < A) (hAp : IsPGroup p ↥A) (hAM : A ≤ M)
    (hcontrol : ∀ Y : Subgroup G, p.Coprime (Nat.card ↥Y) → A ≤ normalizer (Y : Set G) → Y = ⊥) :
    IsUniqueMaximalOvergroup A M := by
  refine ⟨hM, hAM, ?_⟩
  by_contra hcon
  push Not at hcon
  obtain ⟨N₀, hN₀, hAN₀, hN₀M⟩ := hcon
  have : Nonempty {H : Subgroup G // IsCoatom H ∧ A ≤ H ∧ H ≠ M} := ⟨⟨N₀, hN₀, hAN₀, hN₀M⟩⟩
  obtain ⟨⟨H, hH, hAH, hHM⟩, hmax⟩ := Finite.exists_max
    (fun x : {H : Subgroup G // IsCoatom H ∧ A ≤ H ∧ H ≠ M} =>
      (Nat.card ((x : Subgroup G) ⊓ M : Subgroup G)).factorization p)
  obtain ⟨R, hAR, hRHM, hRcard⟩ :=
    exists_le_natCard_eq_pow_factorization hp (le_inf hAH hAM) hAp
  obtain ⟨S, hRS, hSM, hScard⟩ := exists_le_natCard_eq_pow_factorization hp
    (hRHM.trans inf_le_right) (IsPGroup.of_card hRcard)
  have hNS : normalizer (S : Set G) ≤ M :=
    normalizer_le_of_control_of_coprime hna hodd hsolv hM hp hSM hScard hA (hAR.trans hRS)
      (fun K hK hAK => by rw [hcontrol K hK hAK]; exact bot_le)
  have hmax' : ∀ D : Subgroup G, IsCoatom D → D ≠ M → A ≤ D →
      p ^ (Nat.card (D ⊓ M : Subgroup G)).factorization p ≤
        p ^ (Nat.card (H ⊓ M : Subgroup G)).factorization p :=
    fun D hD hDM hAD => Nat.pow_le_pow_right hp.one_lt.le (hmax ⟨D, hD, hAD, hDM⟩)
  have hNR : normalizer (R : Set G) ≤ M :=
    normalizer_le_of_maximal_inf hp hM hA hmax' hAR hRcard hRS hSM hScard hNS
  have hRH : Nat.card ↥R = p ^ (Nat.card ↥H).factorization p :=
    natCard_eq_pow_factorization_of_inf_of_normalizer_le (M := M) hp (hRHM.trans inf_le_left)
      hRcard hNR
  have hpH : p ∣ Nat.card ↥H := dvd_natCard_of_isPGroup hp hAp hA.ne' hAH
  have hpM : p ∣ Nat.card ↥M := dvd_natCard_of_isPGroup hp hAp hA.ne' hAM
  have hH' : pComplCore p ↥H = ⊥ := pComplCore_eq_bot_of_control hp hAH hcontrol
  have hM' : pComplCore p ↥M = ⊥ := pComplCore_eq_bot_of_control hp hAM hcontrol
  obtain ⟨-, hRG⟩ := normalizer_le_and_natCard_eq_of_trivial_pComplCore hp hna hodd hsolv
    hH hpH (hRHM.trans inf_le_left) hRH hH'
  have hRM : Nat.card ↥R = p ^ (Nat.card ↥M).factorization p := by
    have h1 : (Nat.card G).factorization p ≤ (Nat.card ↥M).factorization p :=
      (hp.pow_dvd_iff_le_factorization Nat.card_pos.ne').1
        (hRG ▸ Subgroup.card_dvd_of_le (hRHM.trans inf_le_right))
    have h2 : (Nat.card ↥M).factorization p ≤ (Nat.card G).factorization p :=
      (hp.pow_dvd_iff_le_factorization Nat.card_pos.ne').1
        ((Nat.ordProj_dvd _ p).trans M.card_subgroup_dvd_card)
    rw [hRG, le_antisymm h1 h2]
  have h1 : normalizer (((puigCenter ↥R).map R.subtype : Subgroup G) : Set G) = H :=
    normalizer_eq_of_trivial_pComplCore hp hodd hsolv hH hpH (hRHM.trans inf_le_left) hRH hH'
  have h2 : normalizer (((puigCenter ↥R).map R.subtype : Subgroup G) : Set G) = M :=
    normalizer_eq_of_trivial_pComplCore hp hodd hsolv hM hpM (hRHM.trans inf_le_right) hRM hM'
  exact hHM (h1.symm.trans h2)

theorem isUniqueMaximalOvergroup_of_control_natCard [IsSimpleGroup G]
    (hp : p.Prime) (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    (hM : IsCoatom M) {n : ℕ} (hn : n ≠ 0) (hAcard : Nat.card ↥A = p ^ n) (hAM : A ≤ M)
    (hcontrol : ∀ Y : Subgroup G, p.Coprime (Nat.card ↥Y) → A ≤ normalizer (Y : Set G) → Y = ⊥) :
    IsUniqueMaximalOvergroup A M := by
  refine isUniqueMaximalOvergroup_of_control hp hna hodd hsolv hM ?_ (IsPGroup.of_card hAcard)
    hAM hcontrol
  refine bot_lt_iff_ne_bot.2 fun h => ?_
  rw [h, Nat.card_eq_one_iff_unique.2 ⟨inferInstance, inferInstance⟩] at hAcard
  exact absurd hAcard.symm (Nat.one_lt_pow hn hp.one_lt).ne'

theorem eq_of_isCoatom_of_control [IsSimpleGroup G]
    (hp : p.Prime) (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    (hM : IsCoatom M) (hA : ⊥ < A) (hAp : IsPGroup p ↥A) (hAM : A ≤ M)
    (hcontrol : ∀ Y : Subgroup G, p.Coprime (Nat.card ↥Y) → A ≤ normalizer (Y : Set G) → Y = ⊥)
    {N : Subgroup G} (hN : IsCoatom N) (hAN : A ≤ N) : N = M :=
  (isUniqueMaximalOvergroup_of_control hp hna hodd hsolv hM hA hAp hAM hcontrol).eq_of_isCoatom
    hN hAN

end CFSG.FeitThompson

end
