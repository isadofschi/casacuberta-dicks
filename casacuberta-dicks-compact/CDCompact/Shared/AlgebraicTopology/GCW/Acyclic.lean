/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/

import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import TauCeti.AlgebraicTopology.Homotopy.Hurewicz.One.Basic
import TauCeti.AlgebraicTopology.Cellular.EulerCharacteristic.Subcomplex
import TauCeti.AlgebraicTopology.Singular.Reduced
import TauCeti.AlgebraicTopology.Singular.Coefficients.FlatBaseChange
import CDCompact.Shared.AlgebraicTopology.Smith.Bridge
import CDCompact.Shared.AlgebraicTopology.Smith.Euler

/-!
# Acyclic spaces and acyclic CW complexes

Consequences of `IsAcyclic Y` (`Y` nonempty with trivial reduced integral homology):

* `IsAcyclic.pathConnectedSpace`: `Y` is path connected;
* `IsAcyclic.subsingleton_abelianization`, `IsAcyclic.fundamentalGroup_hom_trivial`,
  `IsAcyclic.commutator_eq_top`: `π₁(Y)` is perfect (Hurewicz in degree `1`);
* `IsAcyclic.subsingleton_rat_homology`: the rational homology vanishes in positive degrees;
* `IsAcyclic.cwEulerChar_eq_one`, `IsAcyclic.alternating_sum_card_cell_eq_one`,
  `IsAcyclic.alternating_sum_card_subcomplex_I_eq_one`: a finite acyclic CW complex has Euler
  characteristic `1` (via singular homology, resp. via the cellular chain complex);
* `IsAcyclic.card_compl_zero_add_card_compl_two`: for an acyclic subcomplex `A` of a finite
  acyclic `2`-complex `Y`, the cells of `Y` outside `A` satisfy `|V'| + |F'| = |E'|`;
* `IsAcyclic.isZero_reducedSingularHomology`, `IsHomologyEquivInclusion.of_isAcyclic`: an
  inclusion of acyclic sets is an integral homology equivalence (on `H₀` by the natural splitting
  `H₀ ≅ H̃₀ ⊞ ℤ`, TauCeti `singularHomology₀SplitIso`; in positive degrees both sides
  vanish).
-/

open TauCeti CategoryTheory Topology Topology.RelCWComplex

namespace CDCompact

variable {X : Type} [TopologicalSpace X]

theorem IsAcyclic.pathConnectedSpace {Y : Set X} (h : IsAcyclic Y) : PathConnectedSpace Y := by
  haveI : Nonempty Y := h.1.to_subtype
  exact pathConnectedSpace_of_isZero_reducedSingularHomologyFunctor_zero
    (K := ℤ) (X := TopCat.of Y) (ModuleCat.isZero_iff_subsingleton.2 (h.2 0))

theorem IsAcyclic.subsingleton_homology_one {Y : Set X} (h : IsAcyclic Y) :
    Subsingleton (((singularChains ℤ).obj (TopCat.of Y)).homology 1) :=
  h.2 1

theorem IsAcyclic.subsingleton_abelianization {Y : Set X} (h : IsAcyclic Y) (x : Y) :
    Subsingleton (Group.Abelianization (FundamentalGroup Y x)) := by
  haveI := h.pathConnectedSpace
  have : Subsingleton (Additive (Group.Abelianization (FundamentalGroup Y x))) :=
    (HurewiczOne.hurewiczHomologyAddEquiv (X := TopCat.of Y) x (.refl ℤ)).toEquiv.subsingleton_congr.2
      h.subsingleton_homology_one
  exact ⟨fun a b => Additive.ofMul.injective (Subsingleton.elim _ _)⟩

/-- Every homomorphism from `π₁` of an acyclic space to a commutative group is trivial. -/
theorem IsAcyclic.fundamentalGroup_hom_trivial {Y : Set X} (h : IsAcyclic Y) (x : Y)
    {A : Type*} [CommGroup A] (f : FundamentalGroup Y x →* A) : f = 1 := by
  have := h.subsingleton_abelianization x
  ext g
  have := congrArg (Group.Abelianization.lift f)
    (Subsingleton.elim (Group.Abelianization.of g) 1)
  simpa using this

/-- `π₁` of an acyclic space is perfect. -/
theorem IsAcyclic.commutator_eq_top {Y : Set X} (h : IsAcyclic Y) (x : Y) :
    commutator (FundamentalGroup Y x) = ⊤ := by
  have := h.subsingleton_abelianization x
  refine top_unique fun g _ => ?_
  have h1 : (Group.Abelianization.of g) = 1 := Subsingleton.elim _ _
  exact (QuotientGroup.eq_one_iff g).1 h1

/-- Rational homology of an acyclic space vanishes in positive degrees. -/
theorem IsAcyclic.subsingleton_rat_homology {Y : Set X} (h : IsAcyclic Y) (n : ℕ) (hn : n ≠ 0) :
    Subsingleton (((singularChains ℚ).obj (TopCat.of Y)).homology n) := by
  refine (isAddTorsion_singularChains_homology_iff (TopCat.of Y) n).1 ?_
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn
  have : Subsingleton (((singularChains ℤ).obj (TopCat.of Y)).homology (m + 1)) := h.2 (m + 1)
  intro a
  rw [Subsingleton.elim a 0]
  exact (isOfFinAddOrder_iff_nsmul_eq_zero).2 ⟨1, one_pos, by simp⟩

/-- An acyclic finite CW complex has cell Euler characteristic `1`. -/
theorem IsAcyclic.cwEulerChar_eq_one {Y : Set X} [T2Space X] [Topology.CWComplex Y]
    [RelCWComplex.Finite Y] (h : IsAcyclic Y) : cwEulerChar Y = 1 := by
  haveI := h.pathConnectedSpace
  haveI : Nonempty Y := h.1.to_subtype
  rw [cwEulerChar_eq_finsum_finrank_singularHomology Y (ContinuousMap.HomotopyEquiv.refl Y) ℚ,
    finsum_eq_single _ 0]
  · have hz : Subsingleton ((reducedSingularHomologyFunctor (ModuleCat.of ℚ ℚ) 0).obj (TopCat.of Y)) :=
      ModuleCat.isZero_iff_subsingleton.1 (isZero_reducedSingularHomologyFunctor_zero _ _)
    have := ModuleCat.finrank_singularHomology_eq_finrank_reducedSingularHomology_add
      (k := ℚ) (M := ModuleCat.of ℚ ℚ) (X := TopCat.of Y) 0
    simp only [pow_zero, one_mul, Module.finrank_zero_of_subsingleton, zero_add, if_true] at this ⊢
    rw [this]
    simp
  · intro i hi
    have : Subsingleton (((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℚ) i).obj
        (ModuleCat.of ℚ ℚ)).obj (TopCat.of Y)) := h.subsingleton_rat_homology i hi
    have h2 : Module.finrank ℚ
        (((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℚ) i).obj (ModuleCat.of ℚ ℚ)).obj
          (TopCat.of Y)) = 0 := Module.finrank_zero_of_subsingleton
    rw [h2]; simp

/-- **Euler count** for an acyclic subcomplex `A` of an acyclic finite `2`-complex `Y`:
`|V'| + |F'| = |E'|` for the cells outside `A`. -/
theorem IsAcyclic.card_compl_zero_add_card_compl_two {Y : Set X} [T2Space X] [CWComplex Y]
    [RelCWComplex.Finite Y]
    (A : CWComplex.Subcomplex Y) (hdim : DimLE Y 2) (hY : IsAcyclic Y)
    (hA : IsAcyclic (A : Set X)) :
    Nat.card {i : cell Y 0 // i ∉ A.I 0} + Nat.card {i : cell Y 2 // i ∉ A.I 2} =
      Nat.card {i : cell Y 1 // i ∉ A.I 1} := by
  have h := cwEulerChar_eq_add_finsum_card_compl Y A
  rw [hY.cwEulerChar_eq_one, hA.cwEulerChar_eq_one] at h
  have hs : ∑ᶠ n : ℕ, (-1 : ℤ) ^ n * Nat.card ↥(A.I n)ᶜ =
      ∑ n ∈ Finset.range 3, (-1 : ℤ) ^ n * Nat.card ↥(A.I n)ᶜ :=
    finsum_eq_sum_of_support_subset _ fun n hn => by
      by_contra hn'
      have h3 : 2 < n := by simp at hn'; omega
      have : IsEmpty ↥(A.I n)ᶜ := ⟨fun i => (hdim n h3).false (i : cell Y n)⟩
      exact (Function.mem_support.1 hn) (by rw [Nat.card_of_isEmpty, Nat.cast_zero, mul_zero])
  rw [hs] at h
  simp [Finset.sum_range_succ] at h
  change Nat.card ↥(A.I 0)ᶜ + Nat.card ↥(A.I 2)ᶜ = Nat.card ↥(A.I 1)ᶜ
  simp only [Nat.card_coe_set_eq]
  omega

/-! ### Inclusions of acyclic sets -/

open CategoryTheory Limits

theorem IsAcyclic.isZero_reducedSingularHomology {A : Set X} (hA : IsAcyclic A) (q : ℕ) :
    IsZero ((TauCeti.reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) q).obj (TopCat.of A)) := by
  have := hA.2 q
  exact ModuleCat.isZero_of_subsingleton _

/-- The inclusion of a set into itself is a homology equivalence. -/
theorem IsHomologyEquivInclusion.of_eq {A B : Set X} (hAB : A ⊆ B) (h : A = B) :
    IsHomologyEquivInclusion hAB := by
  subst h
  intro n
  have : TopCat.ofHom ⟨Set.inclusion hAB, continuous_inclusion hAB⟩ = 𝟙 (TopCat.of A) := by
    ext x; rfl
  rw [this, CategoryTheory.Functor.map_id]
  infer_instance

/-- **An inclusion of acyclic sets is an integral homology equivalence.** -/
theorem IsHomologyEquivInclusion.of_isAcyclic {A B : Set X} (hAB : A ⊆ B) (hA : IsAcyclic A)
    (hB : IsAcyclic B) : IsHomologyEquivInclusion hAB := by
  intro n
  set f : TopCat.of A ⟶ TopCat.of B := TopCat.ofHom ⟨Set.inclusion hAB, continuous_inclusion hAB⟩
  cases n with
  | zero =>
    obtain ⟨a, ha⟩ := hA.1
    let x : TopCat.of A := ⟨a, ha⟩
    have hnat := TauCeti.singularHomology₀SplitIso_inv_naturality (ModuleCat.of ℤ ℤ) f x
    have hred : IsIso ((TauCeti.reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) 0).map f) := by
      have h0A := hA.isZero_reducedSingularHomology 0
      rw [h0A.eq_of_src ((TauCeti.reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) 0).map f)
        (h0A.iso (hB.isZero_reducedSingularHomology 0)).hom]
      infer_instance
    have hc : IsIso ((TauCeti.singularHomology₀SplitIso (ModuleCat.of ℤ ℤ) x).inv ≫
        ((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℤ) 0).obj (ModuleCat.of ℤ ℤ)).map f) := by
      rw [← hnat]
      have : IsIso (biprod.map ((TauCeti.reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) 0).map f)
          (𝟙 (ModuleCat.of ℤ ℤ))) :=
        (biprod.mapIso (asIso ((TauCeti.reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) 0).map f))
          (Iso.refl _)).isIso_hom
      infer_instance
    exact IsIso.of_isIso_comp_left (TauCeti.singularHomology₀SplitIso (ModuleCat.of ℤ ℤ) x).inv _
  | succ k =>
    have e := TauCeti.reducedSingularHomologySuccIso (C := ModuleCat.{0} ℤ) (ModuleCat.of ℤ ℤ) k
    have hA' := (hA.isZero_reducedSingularHomology (k + 1)).of_iso (e.app (TopCat.of A)).symm
    have hB' := (hB.isZero_reducedSingularHomology (k + 1)).of_iso (e.app (TopCat.of B)).symm
    rw [hA'.eq_of_src (((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℤ) (k + 1)).obj
      (ModuleCat.of ℤ ℤ)).map f) (hA'.iso hB').hom]
    infer_instance

/-! ### Euler characteristics of finite acyclic complexes -/

section Euler

open Finset

variable [T2Space X]

/-- **`χ = 1` for a finite acyclic CW complex**, counted up to any dimension bound. -/
theorem IsAcyclic.alternating_sum_card_cell_eq_one (Y : Set X) [CWComplex Y]
    (hfin : ∀ n, Finite (cell Y n))
    (hac : IsAcyclic Y) (N : ℕ) (hN : ∀ n, N ≤ n → IsEmpty (cell Y n)) :
    ∑ n ∈ range N, (-1 : ℤ) ^ n * (Nat.card (cell Y n) : ℤ) = 1 := by
  have hex := (Smith.exact_cd_iff (Y := Y) ℤ).mpr hac
  have hfS : ∀ n, Finite (Smith.cS Y n) := fun n => by
    match n with
    | 0 => exact inferInstanceAs (Finite PEmpty)
    | 1 => exact inferInstanceAs (Finite PUnit)
    | n + 2 => exact hfin n
  have hE : IsEmpty (Smith.cS Y (N + 2)) := hN N le_rfl
  have h := Smith.euler_eq_zero (A := Smith.cS Y) (Smith.cd Y ℤ) (Smith.cd_cd ℤ) hex
    (inferInstanceAs (IsEmpty PEmpty)) hE
  rw [Finset.sum_range_succ', Finset.sum_range_succ'] at h
  have hshift : ∀ k, (-1 : ℤ) ^ (k + 1 + 1) * (Nat.card (Smith.cS Y (k + 1 + 1)) : ℤ) =
      (-1 : ℤ) ^ k * (Nat.card (cell Y k) : ℤ) := fun k => by
    rw [show Nat.card (Smith.cS Y (k + 1 + 1)) = Nat.card (cell Y k) from rfl]
    ring
  simp only [hshift] at h
  rw [Finset.sum_range_succ] at h
  have hN0 : Nat.card (cell Y N) = 0 := @Nat.card_of_isEmpty _ (hN N le_rfl)
  have h0 : Nat.card (Smith.cS Y 0) = 0 := Nat.card_of_isEmpty (α := PEmpty)
  have h1 : Nat.card (Smith.cS Y 1) = 1 := Nat.card_unique (α := PUnit)
  rw [hN0, h0, h1] at h
  push_cast at h
  linarith

/-- **`χ = 1` for an acyclic subcomplex**, counted on its index sets. -/
theorem IsAcyclic.alternating_sum_card_subcomplex_I_eq_one {C : Set X} [CWComplex C]
    (E : CWComplex.Subcomplex C)
    (hfin : ∀ n, Finite (cell C n)) (hac : IsAcyclic (E : Set X)) (N : ℕ)
    (hN : ∀ n, N ≤ n → IsEmpty (cell C n)) :
    ∑ n ∈ range N, (-1 : ℤ) ^ n * (Nat.card (E.I n) : ℤ) = 1 := by
  have hc : ∀ n, Nat.card (cell (E : Set X) n) = Nat.card (E.I n) := fun n => rfl
  have := IsAcyclic.alternating_sum_card_cell_eq_one (E : Set X)
    (fun n => inferInstanceAs (Finite (E.I n))) hac N
    (fun n hn => ⟨fun i => (hN n hn).false i.1⟩)
  simpa only [hc] using this

end Euler

end CDCompact
