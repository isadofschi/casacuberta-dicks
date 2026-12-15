/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/OutsideSigmaNormalizerRankTwoPlane.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import Mathlib.GroupTheory.Solvable
import CFSG.FeitThompson.Definitions.AlphaCore
import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
import CFSG.FeitThompson.Foundations.CentralExtensionNilpotent
import CFSG.FeitThompson.Local.AlphaPrimesInSigmaPrimes
import CFSG.FeitThompson.Local.CentralSylowFixedFreeCycle
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.HighRankCentralTorsionLine
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeCentralizerMinimalFittingAbelian
import CFSG.FeitThompson.Local.RankThreeNormalAbelianSelfCentralizing
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.SplitKernelRemovalExponentAbelianSylow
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
import Mathlib.Algebra.Order.BigOperators.Expect
import Mathlib.Analysis.Complex.Order
import Mathlib.CategoryTheory.Category.Init

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent

variable {G : Type*} [Group G] {p : ℕ} {M X : Subgroup G}

theorem characteristic_or_exists_isElementaryAbelian_natCard_eq_sq
    {P : Type*} [Group P] [Finite P] (hp : p.Prime) (hPp : IsPGroup p P)
    {Y : Subgroup P} (hY : Nat.card Y = p) :
    Y.Characteristic ∨
      ∃ A : Subgroup P, Y ≤ A ∧ IsElementaryAbelian p A ∧ Nat.card A = p ^ 2 := by
  have hYne : Nontrivial Y := by
    rw [Subgroup.nontrivial_iff_ne_bot]
    intro h
    rw [h, Subgroup.card_bot] at hY
    exact hp.one_lt.ne hY
  have hPnt : Nontrivial P := by
    obtain ⟨⟨a, ha⟩, ⟨b, hb⟩, hab⟩ := hYne
    exact ⟨a, b, fun h => hab (Subtype.ext h)⟩
  have hZ : centerTorsionBy P p ≠ ⊥ := centerTorsionBy_ne_bot_of_isPGroup hp hPp
  by_cases hle : centerTorsionBy P p ≤ Y
  ·
    left
    have hcard : Nat.card (centerTorsionBy P p) = p := by
      have hdvd := Subgroup.card_dvd_of_le hle
      rw [hY] at hdvd
      rcases hp.eq_one_or_self_of_dvd _ hdvd with h | h
      · exact absurd (Subgroup.card_eq_one.1 h) hZ
      · exact h
    have heq : centerTorsionBy P p = Y := Subgroup.eq_of_le_of_card_ge hle (by rw [hY, hcard])
    rw [← heq]
    infer_instance
  ·
    right
    obtain ⟨z, hz, hzY⟩ := Set.not_subset.1 hle
    have hz1 : z ≠ 1 := fun h => hzY (h ▸ one_mem Y)
    have hord : orderOf z = p := orderOf_eq_of_mem_centerTorsionBy hp hz hz1
    have hWc : Subgroup.zpowers z ≤ Subgroup.center P :=
      Subgroup.zpowers_le.2 (centerTorsionBy_le_center p hz)
    have hWn : (Subgroup.zpowers z).Normal := normal_of_le_center hWc
    have hWcard : Nat.card (Subgroup.zpowers z) = p := by rw [Nat.card_zpowers, hord]
    have hWea : IsElementaryAbelian p (Subgroup.zpowers z) :=
      IsElementaryAbelian.of_natCard_eq_prime hp hWcard
    have hYea : IsElementaryAbelian p Y := IsElementaryAbelian.of_natCard_eq_prime hp hY
    have hinf : Subgroup.zpowers z ⊓ Y = ⊥ := by
      have hdvd := Subgroup.card_dvd_of_le (inf_le_left : Subgroup.zpowers z ⊓ Y ≤ _)
      rw [hWcard] at hdvd
      rcases hp.eq_one_or_self_of_dvd _ hdvd with h | h
      · exact Subgroup.card_eq_one.1 h
      · exact absurd (Subgroup.eq_of_le_of_card_ge inf_le_left (by rw [hWcard, h]) ▸
          (inf_le_right : Subgroup.zpowers z ⊓ Y ≤ Y)) fun hh => hzY (hh (mem_zpowers z))
    refine ⟨Subgroup.zpowers z ⊔ Y, le_sup_right, ?_, ?_⟩
    · rw [sup_comm]
      exact hYea.sup_of_le_center hWea hWc
    · have := hWn
      rw [natCard_sup_eq_mul_of_normal_of_inf_eq_bot hinf, hWcard, hY, sq]

theorem exists_isElementaryAbelian_natCard_eq_sq_of_notMem_sigmaPrimes [Finite G] (hp : p.Prime)
    (hpM : p ∉ sigmaPrimes M) (hX : Nat.card X = p) (hNX : normalizer (X : Set G) ≤ M) :
    ∃ A : Subgroup G, X ≤ A ∧ A ≤ M ∧ IsElementaryAbelian p A ∧ Nat.card A = p ^ 2 := by
  have := Fact.mk hp
  have hXM : X ≤ M := le_trans Subgroup.le_normalizer hNX
  have hXsub : Nat.card (X.subgroupOf M) = p ^ 1 := by
    rw [pow_one, Nat.card_congr (subgroupOfEquivOfLe hXM).toEquiv, hX]
  obtain ⟨S, hS⟩ := (IsPGroup.of_card hXsub).exists_le_sylow
  set P : Subgroup G := (S : Subgroup M).map M.subtype with hPdef
  have hPM : P ≤ M := Subgroup.map_subtype_le _
  have hXP : X ≤ P := by
    rw [hPdef, ← Subgroup.map_subgroupOf_eq_of_le hXM]
    exact Subgroup.map_mono hS
  have hPp : IsPGroup p P := S.isPGroup.map M.subtype
  have hYcard : Nat.card (X.subgroupOf P) = p := by
    rw [Nat.card_congr (subgroupOfEquivOfLe hXP).toEquiv, hX]
  rcases characteristic_or_exists_isElementaryAbelian_natCard_eq_sq hp hPp hYcard with hchar | hA
  ·
    exfalso
    refine hpM (mem_sigmaPrimes_iff.2 ⟨hp, hX ▸ Subgroup.card_dvd_of_le hXM, S, ?_⟩)
    have h := normalizer_le_normalizer_map_subtype P (X.subgroupOf P)
    rw [Subgroup.map_subgroupOf_eq_of_le hXP] at h
    exact h.trans hNX
  · obtain ⟨A, hXA, hAea, hAcard⟩ := hA
    refine ⟨A.map P.subtype, ?_, (Subgroup.map_subtype_le _).trans hPM, hAea.map_subtype, ?_⟩
    · rw [← Subgroup.map_subgroupOf_eq_of_le hXP]
      exact Subgroup.map_mono hXA
    · rw [Subgroup.card_subtype, hAcard]

theorem exists_mulEquiv_pi_of_notMem_sigmaPrimes [Finite G] (hp : p.Prime)
    (hpM : p ∉ sigmaPrimes M) (hX : Nat.card X = p) (hNX : normalizer (X : Set G) ≤ M) :
    ∃ A : Subgroup G, X ≤ A ∧ A ≤ M ∧ Nonempty (A ≃* (Fin 2 → Multiplicative (ZMod p))) := by
  obtain ⟨A, hXA, hAM, hAea, hAcard⟩ :=
    exists_isElementaryAbelian_natCard_eq_sq_of_notMem_sigmaPrimes hp hpM hX hNX
  exact ⟨A, hXA, hAM, nonempty_mulEquiv_pi_of_isElementaryAbelian hp hAea hAcard⟩

theorem two_le_elementaryAbelianPRank_of_notMem_sigmaPrimes [Finite G] (hp : p.Prime)
    (hpM : p ∉ sigmaPrimes M) (hX : Nat.card X = p) (hNX : normalizer (X : Set G) ≤ M) :
    2 ≤ elementaryAbelianPRank p M := by
  obtain ⟨A, -, hAM, hAea, hAcard⟩ :=
    exists_isElementaryAbelian_natCard_eq_sq_of_notMem_sigmaPrimes hp hpM hX hNX
  exact hAea.le_elementaryAbelianPRank hp hAcard hAM

theorem elementaryAbelianPRank_eq_two_of_notMem_sigmaPrimes [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable Y) (hM : IsCoatom M) (hp : p.Prime)
    (hpM : p ∉ sigmaPrimes M) (hX : Nat.card X = p) (hNX : normalizer (X : Set G) ≤ M) :
    elementaryAbelianPRank p M = 2 := by
  refine le_antisymm ?_ (two_le_elementaryAbelianPRank_of_notMem_sigmaPrimes hp hpM hX hNX)
  by_contra h
  exact hpM (mem_sigmaPrimes_of_mem_alphaPrimes hna hodd hsolv hM
    (mem_alphaPrimes.2 ⟨hp, by omega⟩))

theorem elementaryAbelianPRank_eq_two_and_exists_plane_of_notMem_sigmaPrimes [Finite G]
    [IsSimpleGroup G] (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable Y) (hM : IsCoatom M) (hp : p.Prime)
    (hpM : p ∉ sigmaPrimes M) (hX : Nat.card X = p) (hNX : normalizer (X : Set G) ≤ M) :
    elementaryAbelianPRank p M = 2 ∧
      ∃ A : Subgroup G, X ≤ A ∧ A ≤ M ∧ IsElementaryAbelian p A ∧ Nat.card A = p ^ 2 :=
  ⟨elementaryAbelianPRank_eq_two_of_notMem_sigmaPrimes hna hodd hsolv hM hp hpM hX hNX,
    exists_isElementaryAbelian_natCard_eq_sq_of_notMem_sigmaPrimes hp hpM hX hNX⟩

end

end CFSG.FeitThompson
