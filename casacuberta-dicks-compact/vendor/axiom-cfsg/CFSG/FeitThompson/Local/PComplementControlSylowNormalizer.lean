/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/PComplementControlSylowNormalizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.PuigSubgroupIteration
import CFSG.FeitThompson.Local.CentralSylowFixedFreeCycle
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.InvariantRankTwoFactorsFixedFreeCycle
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.MixedFittingComplementCoreEquality
import CFSG.FeitThompson.Local.PComplCoreSupPuigCenterNormal
import CFSG.FeitThompson.Local.PComplSubgroupNormalizedBySylow
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeFittingNormalSelfCentralizingAbelian
import CFSG.FeitThompson.Local.PuigCenterNontrivialCharacteristic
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

variable {G : Type*} [Group G] [Finite G] {p : ℕ}

omit [Finite G] in
theorem subgroupOf_le_normalizer_subgroupOf {M P K : Subgroup G}
    (h : P ≤ normalizer (K : Set G)) :
    P.subgroupOf M ≤ normalizer ((K.subgroupOf M : Subgroup ↥M) : Set ↥M) := by
  intro x hx
  rw [mem_normalizer_iff]
  intro y
  have hxK := mem_normalizer_iff.1 (h (mem_subgroupOf.1 hx))
  simpa [mem_subgroupOf] using hxK (y : G)

omit [Finite G] in
theorem le_normalizer_map_subtype_of_normal {M : Subgroup G} {N : Subgroup ↥M} (hN : N.Normal) :
    M ≤ normalizer ((N.map M.subtype : Subgroup G) : Set G) := by
  refine le_normalizer_of_normal_subgroupOf (Subgroup.map_subtype_le N) ?_
  rw [Subgroup.subgroupOf, Subgroup.comap_map_eq_self_of_injective M.subtype_injective]
  exact hN

theorem le_pComplCoreIn_of_control {M P B : Subgroup G} [Group.IsSolvable ↥M] (hp : p.Prime)
    (hPM : P ≤ M) (hPcard : Nat.card ↥P = p ^ (Nat.card ↥M).factorization p) (hBP : B ≤ P)
    (hcontrol : ∀ K : Subgroup G, p.Coprime (Nat.card ↥K) →
      B ≤ normalizer (K : Set G) → K ≤ M)
    {K : Subgroup G} (hK : p.Coprime (Nat.card ↥K)) (hPK : P ≤ normalizer (K : Set G)) :
    K ≤ pComplCoreIn p M := by
  have hKM : K ≤ M := hcontrol K hK (hBP.trans hPK)
  have hcardK : Nat.card ↥(K.subgroupOf M) = Nat.card ↥K :=
    Nat.card_congr (subgroupOfEquivOfLe hKM).toEquiv
  have hcardP : Nat.card ↥(P.subgroupOf M) = p ^ (Nat.card ↥M).factorization p := by
    rw [Nat.card_congr (subgroupOfEquivOfLe hPM).toEquiv, hPcard]
  have h1 := le_pComplCore_of_coprime_of_le_normalizer (X := ↥M) hp (by rwa [hcardK])
    hcardP (subgroupOf_le_normalizer_subgroupOf hPK)
  have h2 := Subgroup.map_mono (f := M.subtype) h1
  rwa [subgroupOf_map_subtype, inf_eq_left.2 hKM, ← pComplCoreIn_eq] at h2

theorem normalizer_le_normalizer_pComplCoreIn {M P B : Subgroup G} [Group.IsSolvable ↥M]
    (hp : p.Prime) (hPM : P ≤ M) (hPcard : Nat.card ↥P = p ^ (Nat.card ↥M).factorization p)
    (hBP : B ≤ P)
    (hcontrol : ∀ K : Subgroup G, p.Coprime (Nat.card ↥K) →
      B ≤ normalizer (K : Set G) → K ≤ M) :
    normalizer (P : Set G) ≤ normalizer ((pComplCoreIn p M : Subgroup G) : Set G) := by
  set D : Subgroup G := pComplCoreIn p M
  have hcop : p.Coprime (Nat.card ↥D) :=
    hp.coprime_iff_not_dvd.2 (not_dvd_natCard_pComplCoreIn hp M)
  intro g hg
  rw [mem_normalizer_iff_map_conj_eq]
  set f : G ≃* G := MulAut.conj g
  have hPf : P.map (f : G →* G) = P := mem_normalizer_iff_map_conj_eq.1 hg
  have hPD : P ≤ normalizer (D : Set G) := hPM.trans (le_normalizer_pComplCoreIn p M)
  have hnorm : (normalizer (D : Set G)).map (f : G →* G)
      = normalizer ((D.map (f : G →* G) : Subgroup G) : Set G) :=
    Subgroup.map_equiv_normalizer_eq D f
  have hPDf : P ≤ normalizer ((D.map (f : G →* G) : Subgroup G) : Set G) := by
    have h := Subgroup.map_mono (f := (f : G →* G)) hPD
    rwa [hPf, hnorm] at h
  have hcard : Nat.card ↥(D.map (f : G →* G)) = Nat.card ↥D :=
    Subgroup.card_map_of_injective f.injective
  have hle : D.map (f : G →* G) ≤ D :=
    le_pComplCoreIn_of_control hp hPM hPcard hBP hcontrol (by rw [hcard]; exact hcop) hPDf
  exact Subgroup.eq_of_le_of_card_ge hle (by rw [hcard])

theorem normalizer_le_of_control_of_coprime [IsSimpleGroup G]
    (_hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    {M P B : Subgroup G} (hM : IsCoatom M) (hp : p.Prime) (hPM : P ≤ M)
    (hPcard : Nat.card ↥P = p ^ (Nat.card ↥M).factorization p)
    (hB : ⊥ < B) (hBP : B ≤ P)
    (hcontrol : ∀ K : Subgroup G, p.Coprime (Nat.card ↥K) →
      B ≤ normalizer (K : Set G) → K ≤ M) :
    normalizer (P : Set G) ≤ M := by
  have := Fact.mk hp
  have hMsolv : Group.IsSolvable ↥M := hsolv M hM.1
  have hModd : Odd (Nat.card ↥M) := hodd.of_dvd_nat M.card_subgroup_dvd_card
  by_cases hD : pComplCoreIn p M = ⊥
  ·
    have hPne : P ≠ ⊥ := fun h => hB.ne' (le_bot_iff.1 (hBP.trans h.le))
    have hPnt : Nontrivial ↥P := (Subgroup.nontrivial_iff_ne_bot P).2 hPne
    have hPp : IsPGroup p ↥P := IsPGroup.of_card hPcard
    set K : Subgroup G := (puigCenter ↥P).map P.subtype with hKdef
    have hKne : K ≠ ⊥ := by
      rw [hKdef, Ne, Subgroup.map_eq_bot_iff, P.ker_subtype, le_bot_iff]
      exact puigCenter_ne_bot hp hPp
    have hKM : K ≤ M := (Subgroup.map_subtype_le _).trans hPM
    have hcardP : Nat.card ↥(P.subgroupOf M) = p ^ (Nat.card ↥M).factorization p := by
      rw [Nat.card_congr (subgroupOfEquivOfLe hPM).toEquiv, hPcard]
    have hnormal := normal_pComplCore_sup_map_puigCenter_sylow hp hModd
      (Sylow.ofCard (P.subgroupOf M) hcardP)
    rw [Sylow.coe_ofCard, (pComplCoreIn_eq_bot_iff p M).1 hD, bot_sup_eq] at hnormal
    have hMK : M ≤ normalizer (K : Set G) := by
      have h := le_normalizer_map_subtype_of_normal hnormal
      rwa [map_map_puigCenter_subgroupOf hPM] at h
    rw [← normalizer_eq_of_isCoatom hM hKne hKM hMK, hKdef]
    exact normalizer_le_normalizer_map_subtype P (puigCenter ↥P)
  ·
    rw [← normalizer_eq_of_isCoatom hM hD (pComplCoreIn_le p M) (le_normalizer_pComplCoreIn p M)]
    exact normalizer_le_normalizer_pComplCoreIn hp hPM hPcard hBP hcontrol

theorem normalizer_le_of_control_of_coprime_sylow [IsSimpleGroup G] [Fact p.Prime]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable ↥K)
    {M B : Subgroup G} (hM : IsCoatom M) (S : Sylow p ↥M) (hB : ⊥ < B)
    (hBS : B ≤ (S : Subgroup ↥M).map M.subtype)
    (hcontrol : ∀ K : Subgroup G, p.Coprime (Nat.card ↥K) →
      B ≤ normalizer (K : Set G) → K ≤ M) :
    normalizer (((S : Subgroup ↥M).map M.subtype : Subgroup G) : Set G) ≤ M :=
  normalizer_le_of_control_of_coprime hna hodd hsolv hM Fact.out
    (Subgroup.map_subtype_le _)
    (by rw [Subgroup.card_map_of_injective M.subtype_injective]; exact S.card_eq_multiplicity)
    hB hBS hcontrol

end

end CFSG.FeitThompson
