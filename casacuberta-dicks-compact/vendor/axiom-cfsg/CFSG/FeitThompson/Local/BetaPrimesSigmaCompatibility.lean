/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/BetaPrimesSigmaCompatibility.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import Mathlib.GroupTheory.Solvable
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
import CFSG.FeitThompson.Definitions.LocalComplementaryPrimeConstraint
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Local.AlphaPrimesInSigmaPrimes
import CFSG.FeitThompson.Local.FittingOverlapPrimeCoreNoncyclic
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.OddOrder.SigmaPrimesWellDefined
import CFSG.FeitThompson.OddOrder.SigmaSylowIsAmbientSylow
import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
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
import Mathlib.GroupTheory.Nilpotent
import Mathlib.Basic.Complex.Basic

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise

variable {p : ℕ} {X Y : Type*} [Group X] [Group Y]

theorem betaPrimes_subset_of_mulEquiv [Finite X] [Finite Y] (e : X ≃* Y) :
    betaPrimes X ⊆ betaPrimes Y := by
  intro p hp
  have hpp := prime_of_mem_betaPrimes hp
  have := Fact.mk hpp
  have hcard : Nat.card X = Nat.card Y := Nat.card_congr e.toEquiv
  set P : Sylow p X := default with hPdef
  have hQcard : Nat.card ((P : Subgroup X).map (e : X →* Y))
      = p ^ (Nat.card Y).factorization p := by
    rw [Subgroup.card_map_of_injective e.injective, P.card_eq_multiplicity, hcard]
  rw [mem_betaPrimes_iff_exists hpp]
  refine ⟨by rw [← hcard]; exact dvd_card_of_mem_betaPrimes hp, Sylow.ofCard _ hQcard, ?_⟩
  rw [Sylow.coe_ofCard]
  exact fun h => not_isPNarrow_of_mem_betaPrimes hp P ((isPNarrow_congr hpp.one_lt
    ((P : Subgroup X).equivMapOfInjective (e : X →* Y) e.injective)).2 h)

theorem betaPrimes_eq_of_mulEquiv [Finite X] [Finite Y] (e : X ≃* Y) :
    betaPrimes X = betaPrimes Y :=
  Set.Subset.antisymm (betaPrimes_subset_of_mulEquiv e) (betaPrimes_subset_of_mulEquiv e.symm)

theorem betaPrimes_subset_alphaPrimes [Finite X] : betaPrimes X ⊆ alphaPrimes X := by
  intro p hp
  have hpp := prime_of_mem_betaPrimes hp
  have := Fact.mk hpp
  refine mem_alphaPrimes.2 ⟨hpp, ?_⟩
  have h : ¬ elementaryAbelianPRank p ↥((default : Sylow p X) : Subgroup X) ≤ 2 := fun hle =>
    not_isPNarrow_of_mem_betaPrimes hp default (isPNarrow_of_elementaryAbelianPRank_le_two hle)
  have h3 := elementaryAbelianPRank_subgroup_le (X := X) (p := p) hpp.one_lt
    ((default : Sylow p X) : Subgroup X)
  omega

section

variable {G : Type*} [Group G] [Finite G] {M : Subgroup G}

def betaCore (M : Subgroup G) : Subgroup G := (piCore (betaPrimes ↥M) ↥M).map M.subtype

theorem betaCore_eq_map_piCore (M : Subgroup G) :
    betaCore M = (piCore (betaPrimes ↥M) ↥M).map M.subtype := (rfl)

theorem betaCore_le (M : Subgroup G) : betaCore M ≤ M := Subgroup.map_subtype_le _

theorem subgroupOf_betaCore (M : Subgroup G) :
    (betaCore M).subgroupOf M = piCore (betaPrimes ↥M) ↥M :=
  Subgroup.comap_map_eq_self_of_injective M.subtype_injective _

instance betaCore_normal_subgroupOf (M : Subgroup G) : ((betaCore M).subgroupOf M).Normal := by
  rw [subgroupOf_betaCore]; exact piCore_normal _ _

theorem le_normalizer_betaCore (M : Subgroup G) :
    M ≤ normalizer ((betaCore M : Subgroup G) : Set G) :=
  (Subgroup.normal_subgroupOf_iff_le_normalizer (betaCore_le M)).1 (betaCore_normal_subgroupOf M)

theorem isPiSubgroup_betaCore (M : Subgroup G) : IsPiSubgroup (betaPrimes ↥M) (betaCore M) :=
  isPiSubgroup_map_subtype_iff.2 (isPiSubgroup_piCore _ _)

theorem le_betaCore {N : Subgroup G} (hNM : N ≤ M) (hN : (N.subgroupOf M).Normal)
    (hπ : IsPiSubgroup (betaPrimes ↥M) N) : N ≤ betaCore M := by
  rw [betaCore_eq_map_piCore, le_map_piCore_iff _ hNM]
  exact le_piCore hN
    (isPiSubgroup_map_subtype_iff.1 (by rwa [Subgroup.map_subgroupOf_eq_of_le hNM]))

theorem isGreatest_betaCore (M : Subgroup G) :
    IsGreatest {N : Subgroup G | N ≤ M ∧ (N.subgroupOf M).Normal ∧
      IsPiSubgroup (betaPrimes ↥M) N} (betaCore M) :=
  ⟨⟨betaCore_le M, betaCore_normal_subgroupOf M, isPiSubgroup_betaCore M⟩,
    fun _ h => le_betaCore h.1 h.2.1 h.2.2⟩

@[simp]
theorem betaCore_bot : betaCore (⊥ : Subgroup G) = ⊥ := le_bot_iff.1 (betaCore_le _)

theorem isPNarrow_map_subtype_iff (hp : p.Prime) (S : Sylow p ↥M) :
    IsPNarrow p ↥((S : Subgroup ↥M).map M.subtype) ↔ IsPNarrow p ↥(S : Subgroup ↥M) :=
  (isPNarrow_congr hp.one_lt
    ((S : Subgroup ↥M).equivMapOfInjective M.subtype M.subtype_injective)).symm

theorem mem_betaPrimes_subgroup_iff_of_mem_sigmaPrimes (hpM : p ∈ sigmaPrimes M) :
    p ∈ betaPrimes ↥M ↔ p ∈ betaPrimes G := by
  have hpp := prime_of_mem_sigmaPrimes hpM
  have := Fact.mk hpp
  obtain ⟨T, hT⟩ := exists_sylow_coe_eq_map_subtype hpM (default : Sylow p ↥M)
  have hdvdG : p ∣ Nat.card G :=
    (dvd_natCard_of_mem_sigmaPrimes hpM).trans (Subgroup.card_subgroup_dvd_card M)
  rw [mem_betaPrimes_iff_exists hpp, mem_betaPrimes_iff_exists hpp]
  constructor
  · rintro ⟨-, S, hS⟩
    refine ⟨hdvdG, T, ?_⟩
    rw [hT, isPNarrow_map_subtype_iff hpp]
    exact fun h => hS ((isPNarrow_congr hpp.one_lt (Sylow.equiv default S)).1 h)
  · rintro ⟨-, T', hT'⟩
    refine ⟨dvd_natCard_of_mem_sigmaPrimes hpM, default, ?_⟩
    rw [← isPNarrow_map_subtype_iff hpp, ← hT]
    exact fun h => hT' ((isPNarrow_congr hpp.one_lt (Sylow.equiv T T')).1 h)

theorem betaPrimes_map_conj (M : Subgroup G) (g : G) :
    betaPrimes ↥(M.map (MulAut.conj g : G →* G)) = betaPrimes ↥M :=
  (betaPrimes_eq_of_mulEquiv ((MulAut.conj g).subgroupMap M)).symm

theorem betaPrimes_conj_smul (M : Subgroup G) (g : G) :
    betaPrimes ↥(MulAut.conj g • M) = betaPrimes ↥M := by
  rw [conj_smul_eq_map_conj (X := G), betaPrimes_map_conj]

theorem betaCore_map_conj (M : Subgroup G) (g : G) :
    betaCore (M.map (MulAut.conj g : G →* G)) = (betaCore M).map (MulAut.conj g : G →* G) := by
  rw [betaCore_eq_map_piCore, betaCore_eq_map_piCore, betaPrimes_map_conj,
    map_map_subtype_comm (MulAut.conj g) M, map_piCore_of_mulEquiv]

theorem betaCore_conj_smul (M : Subgroup G) (g : G) :
    betaCore (MulAut.conj g • M) = MulAut.conj g • betaCore M := by
  rw [conj_smul_eq_map_conj (X := G), conj_smul_eq_map_conj (X := G), betaCore_map_conj]

theorem betaPrimes_eq_of_coe_eq_conj_image {N : Subgroup G} {g : G}
    (h : (N : Set G) = (fun a => g⁻¹ * a * g) '' (M : Set G)) :
    betaPrimes ↥N = betaPrimes ↥M := by
  have hN : N = MulAut.conj g⁻¹ • M := SetLike.coe_injective (by rw [h, coe_conj_inv_smul])
  rw [hN, betaPrimes_conj_smul]

theorem coe_betaCore_eq_conj_image_of_coe_eq_conj_image {N : Subgroup G} {g : G}
    (h : (N : Set G) = (fun a => g⁻¹ * a * g) '' (M : Set G)) :
    (betaCore N : Set G) = (fun a => g⁻¹ * a * g) '' (betaCore M : Set G) := by
  have hN : N = MulAut.conj g⁻¹ • M := SetLike.coe_injective (by rw [h, coe_conj_inv_smul])
  rw [hN, betaCore_conj_smul, coe_conj_inv_smul]

section Ambient

variable [IsSimpleGroup G]

theorem betaPrimes_subset_sigmaPrimes (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) (hM : IsCoatom M) :
    betaPrimes ↥M ⊆ sigmaPrimes M :=
  betaPrimes_subset_alphaPrimes.trans (alphaPrimes_subset_sigmaPrimes hna hodd hsolv hM)

theorem betaPrimes_subgroup_eq_sigmaPrimes_inter (hna : ¬ IsMulCommutative G)
    (hodd : Odd (Nat.card G)) (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y)
    (hM : IsCoatom M) : betaPrimes ↥M = sigmaPrimes M ∩ betaPrimes G := by
  refine Set.Subset.antisymm (fun p hp => ?_) (fun p hp => ?_)
  · have hσ := betaPrimes_subset_sigmaPrimes hna hodd hsolv hM hp
    exact ⟨hσ, (mem_betaPrimes_subgroup_iff_of_mem_sigmaPrimes hσ).1 hp⟩
  · exact (mem_betaPrimes_subgroup_iff_of_mem_sigmaPrimes hp.1).2 hp.2

theorem betaPrimes_and_betaCore_of_isCoatom (hna : ¬ IsMulCommutative G)
    (hodd : Odd (Nat.card G)) (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y)
    (hM : IsCoatom M) {g : G} {N : Subgroup G}
    (hN : (N : Set G) = (fun a => g⁻¹ * a * g) '' (M : Set G)) :
    betaPrimes ↥M ⊆ sigmaPrimes M ∧ betaPrimes ↥M = sigmaPrimes M ∩ betaPrimes G ∧
      betaPrimes ↥N = betaPrimes ↥M ∧
      (betaCore N : Set G) = (fun a => g⁻¹ * a * g) '' (betaCore M : Set G) :=
  ⟨betaPrimes_subset_sigmaPrimes hna hodd hsolv hM,
    betaPrimes_subgroup_eq_sigmaPrimes_inter hna hodd hsolv hM,
    betaPrimes_eq_of_coe_eq_conj_image hN,
    coe_betaCore_eq_conj_image_of_coe_eq_conj_image hN⟩

end Ambient

end

end

end CFSG.FeitThompson
