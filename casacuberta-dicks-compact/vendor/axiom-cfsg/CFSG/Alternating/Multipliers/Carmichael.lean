/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Alternating/Multipliers/Carmichael.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
public import CFSG.Foundations.FullStandardCore
public import CFSG.GroupTheory.LocalCores.Layer
public import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LieType.Multipliers.PresentedCover
public import CFSG.LocalAnalysis.ComponentInitial.GroupAlternatingCoverPerm
public import CFSG.LocalAnalysis.ComponentInitial.GroupAlternatingCoverPresentation
public import CFSG.RankThree.PerfectCover.HopfFormula
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar


public section

namespace CFSG.LieType.Multipliers

-- VENDOR: `wordSet` copied from `CFSG.LieType.Multipliers.CoverWords` (not vendored: it imports
-- the sporadic `TwoGen` bridge and its `include_str` data).
abbrev wordSet {m : ℕ} (ws : List (List (Fin m × Bool))) : Set (FreeGroup (Fin m)) :=
  {r | r ∈ ws.map FreeGroup.mk}

end CFSG.LieType.Multipliers

namespace CFSG.Alternating.Multipliers

open Subgroup CFSG.LieType.Multipliers CFSG.LocalAnalysis.ComponentInitial

theorem finite_closure_of_carmichael {G : Type*} [Group G] :
    ∀ (m : ℕ) (a : Fin m → G), (∀ i, a i ^ 3 = 1) → (∀ i j, i ≠ j → (a i * a j) ^ 2 = 1) →
      Finite (closure (Set.range a)) := by
  intro m
  induction m with
  | zero =>
    intro a _ _
    rw [Set.range_eq_empty, Subgroup.closure_empty]
    exact Finite.of_subsingleton
  | succ m ih =>
    intro a ha haa
    set b := a (Fin.last m)
    set a' : Fin m → G := fun i => a i.castSucc
    set H := closure (Set.range a')
    have hH : Finite H := ih a' (fun i => ha _) fun i j hij =>
      haa _ _ (fun h => hij (Fin.castSucc_injective _ h))
    have hHle : H ≤ closure (Set.range a) :=
      closure_mono (Set.range_subset_iff.mpr fun i => ⟨i.castSucc, rfl⟩)
    have hrep : ∀ k, carmichaelRep a' b k ∈ closure (Set.range a) := by
      have hb : b ∈ closure (Set.range a) := subset_closure ⟨_, rfl⟩
      rintro (k | i)
      · fin_cases k
        · exact one_mem _
        · exact hb
        · exact pow_mem hb _
      · exact mul_mem (subset_closure ⟨_, rfl⟩) (pow_mem hb _)
    have hcov : ∀ g ∈ closure (Set.range a), ∃ k, ∃ h ∈ H, g = carmichaelRep a' b k * h := by
      have hstep : ∀ x ∈ Set.range a, ∀ g, (∃ k, ∃ h ∈ H, g = carmichaelRep a' b k * h) →
          ∃ k, ∃ h ∈ H, x * g = carmichaelRep a' b k * h := by
        rintro x ⟨j, rfl⟩ g ⟨k, h, hh, rfl⟩
        have hx : a j = b ∨ ∃ i, a j = a' i := by
          cases j using Fin.lastCases with
          | last => exact Or.inl rfl
          | cast i => exact Or.inr ⟨i, rfl⟩
        obtain ⟨k', h', hh', he⟩ := exists_mul_carmichaelRep_eq a' b (fun i => ha _) (ha _)
          (fun i => haa _ _ (Fin.castSucc_ne_last i)) (fun i j hij => haa _ _
            (fun h => hij (Fin.castSucc_injective _ h))) (a j) hx k
        exact ⟨k', h' * h, H.mul_mem hh' hh, by rw [← mul_assoc, he, mul_assoc]⟩
      intro g hg
      induction hg using closure_induction_left with
      | one => exact ⟨.inl 0, 1, H.one_mem, by simp [carmichaelRep]⟩
      | mul_left x hx g _ ih => exact hstep x hx g ih
      | inv_mul_cancel x hx g _ ih =>
        obtain ⟨j, rfl⟩ := hx
        rw [inv_eq_sq_of_pow_three (ha j), sq, mul_assoc]
        exact hstep _ ⟨j, rfl⟩ _ (hstep _ ⟨j, rfl⟩ g ih)
    let f : (Fin 3 ⊕ Fin m) × H → closure (Set.range a) := fun p =>
      ⟨carmichaelRep a' b p.1 * p.2, mul_mem (hrep _) (hHle p.2.2)⟩
    refine Finite.of_surjective f ?_
    rintro ⟨g, hg⟩
    obtain ⟨k, h, hh, rfl⟩ := hcov g hg
    exact ⟨(k, ⟨h, hh⟩), rfl⟩

@[expose] def carmichaelWords (m : ℕ) : List (List (Fin m × Bool)) :=
  (List.finRange m).map (fun i => [(i, true), (i, true), (i, true)]) ++
    (List.finRange m).flatMap fun i => ((List.finRange m).filter fun j => i < j).map fun j =>
      [(i, true), (j, true), (i, true), (j, true)]

theorem mk_cube {G : Type*} [Group G] {m : ℕ} (f : Fin m → G) (i : Fin m) :
    FreeGroup.lift f (FreeGroup.mk [(i, true), (i, true), (i, true)]) = f i ^ 3 := by
  simp [FreeGroup.lift_mk, pow_succ, mul_assoc]

theorem mk_sq {G : Type*} [Group G] {m : ℕ} (f : Fin m → G) (i j : Fin m) :
    FreeGroup.lift f (FreeGroup.mk [(i, true), (j, true), (i, true), (j, true)]) =
      (f i * f j) ^ 2 := by
  simp [FreeGroup.lift_mk, sq, mul_assoc]

theorem lift_carmichaelWords_eq_one {G : Type*} [Group G] {m : ℕ} {f : Fin m → G}
    (h3 : ∀ i, f i ^ 3 = 1) (h2 : ∀ i j, i ≠ j → (f i * f j) ^ 2 = 1) :
    ∀ r ∈ wordSet (carmichaelWords m), FreeGroup.lift f r = 1 := by
  intro r hr
  simp only [wordSet, carmichaelWords, Set.mem_ofPred_eq, List.map_append, List.map_map,
    List.mem_append, List.mem_map, List.mem_finRange, true_and, List.mem_flatMap,
    List.mem_filter, decide_eq_true_eq, Function.comp_apply] at hr
  rcases hr with ⟨i, rfl⟩ | ⟨w, ⟨i, j, hij, rfl⟩, rfl⟩
  · exact (mk_cube f i).trans (h3 i)
  · exact (mk_sq f i j).trans (h2 i j (ne_of_lt hij))

theorem of_carmichael (m : ℕ) :
    (∀ i, (PresentedGroup.of i : PresentedGroup (wordSet (carmichaelWords m))) ^ 3 = 1) ∧
      ∀ i j, i ≠ j → ((PresentedGroup.of i : PresentedGroup (wordSet (carmichaelWords m))) *
        PresentedGroup.of j) ^ 2 = 1 := by
  have hl : ∀ w ∈ carmichaelWords m,
      FreeGroup.lift (PresentedGroup.of : Fin m → PresentedGroup (wordSet (carmichaelWords m)))
        (FreeGroup.mk w) = 1 := fun w hw => by
    have h := (IsPresentation.presentedGroup (wordSet (carmichaelWords m))).lift_eq_one
      (r := FreeGroup.mk w) (List.mem_map_of_mem hw)
    exact h
  refine ⟨fun i => ?_, fun i j hij => ?_⟩
  · rw [← mk_cube (PresentedGroup.of : Fin m → PresentedGroup (wordSet (carmichaelWords m)))]
    exact hl _ (List.mem_append_left _ (List.mem_map_of_mem (List.mem_finRange i)))
  · rcases lt_or_gt_of_ne hij with h | h
    · rw [← mk_sq (PresentedGroup.of : Fin m → PresentedGroup (wordSet (carmichaelWords m)))]
      refine hl _ (List.mem_append_right _ (List.mem_flatMap.mpr ⟨i, List.mem_finRange i, ?_⟩))
      exact List.mem_map_of_mem (List.mem_filter.mpr ⟨List.mem_finRange j, by simpa using h⟩)
    · refine sq_mul_comm_eq_one ?_
      rw [← mk_sq (PresentedGroup.of : Fin m → PresentedGroup (wordSet (carmichaelWords m)))]
      refine hl _ (List.mem_append_right _ (List.mem_flatMap.mpr ⟨j, List.mem_finRange j, ?_⟩))
      exact List.mem_map_of_mem (List.mem_filter.mpr ⟨List.mem_finRange i, by simpa using h⟩)

theorem isPresentation_carmichael (m : ℕ) :
    IsPresentation (altThreeCycle (n := m)) (wordSet (carmichaelWords m)) := by
  obtain ⟨h3, h2⟩ := of_carmichael m
  have hfin : Finite (PresentedGroup (wordSet (carmichaelWords m))) := by
    have h := finite_closure_of_carmichael m PresentedGroup.of h3 h2
    rw [PresentedGroup.closure_range_of] at h
    exact Finite.of_equiv _ Subgroup.topEquiv.toEquiv
  refine IsPresentation.of_card_le (lift_carmichaelWords_eq_one altThreeCycle_pow_three
    fun i j hij => altThreeCycle_mul_sq hij) closure_altThreeCycle ?_
  have h := card_closure_le_of_carmichael m PresentedGroup.of h3 h2
  rw [PresentedGroup.closure_range_of, card_top] at h
  rw [nat_card_alternatingGroup, Nat.card_eq_fintype_card (α := Fin (m + 2)), Fintype.card_fin]
  exact h




end CFSG.Alternating.Multipliers
