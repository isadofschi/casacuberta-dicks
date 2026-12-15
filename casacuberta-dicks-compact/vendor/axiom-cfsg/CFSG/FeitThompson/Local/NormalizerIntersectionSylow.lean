/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NormalizerIntersectionSylow.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
import CFSG.FeitThompson.Local.CentralSylowFixedFreeCycle
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NoncyclicSigmaNormalizer
import CFSG.FeitThompson.Local.OddFrobeniusComplementPrimeSubgroupsNormal
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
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
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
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
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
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
public import Mathlib.GroupTheory.Solvable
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
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup CFSG.FeitThompson CFSG.FeitThompson.Prep08

universe u

theorem eq_of_isPGroup_of_natCard_eq_pow_factorization {G : Type*} [Group G] [Finite G] {p : ℕ}
    (hp : p.Prime) {K T W : Subgroup G}
    (hT : Nat.card ↥T = p ^ (Nat.card ↥K).factorization p)
    (hTW : T ≤ W) (hWK : W ≤ K) (hWp : IsPGroup p ↥W) : W = T := by
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨k, hk⟩ := IsPGroup.iff_card.1 hWp
  have hdvd : p ^ k ∣ Nat.card ↥K := hk ▸ Subgroup.card_dvd_of_le hWK
  have hKne : Nat.card ↥K ≠ 0 := Nat.card_pos.ne'
  have hle : k ≤ (Nat.card ↥K).factorization p := (hp.pow_dvd_iff_le_factorization hKne).1 hdvd
  refine (Subgroup.eq_of_le_of_card_ge hTW ?_).symm
  rw [hk, hT]
  exact Nat.pow_le_pow_right hp.pos hle

theorem FTS_normalizer_intersection_sylow
    (h₁ : Statements.FTS_plane_maximal_overgroups.{u}) :
    Statements.FTS_normalizer_intersection_sylow.{u} := by
  intro G _ _ hG M N Q T p hM hN hMN hpσ hQM hQcard hQN hT hQT
  have := hG.isSimpleGroup
  have hp : p.Prime := prime_of_mem_sigmaPrimes hpσ
  have : Fact p.Prime := ⟨hp⟩
  have hTMN : T ≤ M ⊓ N := hT.le
  have hTM : T ≤ M := hTMN.trans inf_le_left
  have hTN : T ≤ N := hTMN.trans inf_le_right
  have hTp : IsPGroup p ↥T := hT.isPGroup
  have hTcard : Nat.card ↥T = p ^ (Nat.card ↥(M ⊓ N)).factorization p :=
    (isSylowOf_iff_natCard hp hTMN).1 hT
  have hNTM : normalizer ((T : Subgroup G) : Set G) ≤ M := by
    by_cases hcyc : IsCyclic ↥T
    ·
      have : IsCyclic ↥T := hcyc
      have : (Q.subgroupOf T).Characteristic := characteristic_of_isCyclic _
      have hNTN : normalizer ((T : Subgroup G) : Set G) ≤ N := by
        have h := normalizer_le_normalizer_map_subtype T (Q.subgroupOf T)
        rw [Subgroup.map_subgroupOf_eq_of_le hQT] at h
        exact h.trans hQN
      obtain ⟨S, hS⟩ := IsPGroup.exists_le_sylow (P := T.subgroupOf M)
        (hTp.comap_of_injective M.subtype M.subtype_injective)
      set P : Subgroup G := map M.subtype (S : Subgroup ↥M) with hPdef
      have hTP : T ≤ P := by
        rw [← Subgroup.map_subgroupOf_eq_of_le hTM]; exact Subgroup.map_mono hS
      have hPp : IsPGroup p ↥P := S.isPGroup.map M.subtype
      have hW : P ⊓ normalizer ((T : Subgroup G) : Set G) = T :=
        eq_of_isPGroup_of_natCard_eq_pow_factorization hp hTcard
          (le_inf hTP Subgroup.le_normalizer)
          (le_inf (inf_le_left.trans (Subgroup.map_subtype_le _)) (inf_le_right.trans hNTN))
          (hPp.to_le inf_le_left)
      have hTeq : T = P := by
        rcases eq_or_lt_of_le hTP with h | h
        · exact h
        · have hlt := lt_inf_normalizer_of_isPGroup hp hPp h
          rw [hW] at hlt
          exact absurd hlt (lt_irrefl T)
      rw [hTeq, hPdef]
      exact ((mem_sigmaPrimes_iff_forall hp).1 hpσ).2 S
    ·
      exact FTS_noncyclic_sigma_normalizer h₁ G hG M T p hM hpσ hTM hTp hcyc
  refine ⟨hNTM, ?_⟩
  obtain ⟨U, hU⟩ := IsPGroup.exists_le_sylow (P := T.subgroupOf N)
    (hTp.comap_of_injective N.subtype N.subtype_injective)
  refine ⟨U, ?_⟩
  have hTU : T ≤ map N.subtype (U : Subgroup ↥N) := by
    rw [← Subgroup.map_subgroupOf_eq_of_le hTN]; exact Subgroup.map_mono hU
  have hUp : IsPGroup p ↥(map N.subtype (U : Subgroup ↥N)) := U.isPGroup.map N.subtype
  rcases eq_or_lt_of_le hTU with h | h
  · exact h.symm
  · exfalso
    have hW : map N.subtype (U : Subgroup ↥N) ⊓ normalizer ((T : Subgroup G) : Set G) = T :=
      eq_of_isPGroup_of_natCard_eq_pow_factorization hp hTcard
        (le_inf hTU Subgroup.le_normalizer)
        (le_inf (inf_le_right.trans hNTM) (inf_le_left.trans (Subgroup.map_subtype_le _)))
        (hUp.to_le inf_le_left)
    have hlt := lt_inf_normalizer_of_isPGroup hp hUp h
    rw [hW] at hlt
    exact absurd hlt (lt_irrefl T)

end

end CFSG.FeitThompson.Proofs
