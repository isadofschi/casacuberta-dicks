/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Topology.CWComplex.Classical.Finite
import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
import Mathlib.Analysis.CStarAlgebra.Matrix
import TauCeti.AlgebraicTopology.Singular.Reduced
import TauCeti.Topology.CWComplex.Classical.CellAction
import Mathlib.AlgebraicTopology.SingularHomology.Basic

/-!
# Basic definitions for the Casacuberta–Dicks theorem

A finite `G`-complex is modelled as a finite CW complex
`C ⊆ X` (Mathlib's classical `Topology.CWComplex`, a set in an ambient Hausdorff space) together
with an action of `G` on the subtype `↥C` that is *admissible*: continuous, permuting the open
cells of each dimension, and fixing pointwise every open cell that it maps to itself.

## Main definitions

* `CDCompact.IsAdmissibleAction` — an action that makes `C` a `G`-CW complex ([OS02, Def. A.1]).
* `CDCompact.DimLE` — the CW complex has no cells above a given dimension.
* `CDCompact.IsAcyclic` — nonempty with vanishing reduced integral singular homology, via
  `TauCeti.reducedSingularHomologyFunctor`.
* `CDCompact.FixedPointFree` — no point of `C` is fixed by all of `G`.
* `CDCompact.IsInvariantSet` — a subset of `X` invariant under the action on `C`.
* `CDCompact.U` — `U(m)` as Mathlib's `Matrix.unitaryGroup (Fin m) ℂ`.

Basic facts on fixed sets: `C^1 = C`, `C^H ∩ C^K ⊆ C^{H ⊔ K}`, `C^{gHg⁻¹} = g C^H`,
`C^P` is invariant under subgroups normalizing `P`, and `C^G = ∅` means fixed-point-free.
-/

open Set Topology Topology.RelCWComplex CategoryTheory

namespace CDCompact

variable {X : Type} [TopologicalSpace X]

/-- An action of `G` on (the subspace) `C` that makes the CW complex `C` a `G`-CW complex: each `g`
acts continuously, carries every open `n`-cell onto an open `n`-cell, and an element mapping an
open cell to itself fixes it pointwise (admissibility). The action is on the subtype `↥C`, so that
fixed sets and quotient actions stay inside the same framework. -/
structure IsAdmissibleAction (G : Type*) [Group G] (C : Set X) [MulAction G C] [CWComplex C] :
    Prop where
  continuous_smul : ∀ g : G, Continuous fun x : C => g • x
  smul_openCell : ∀ (g : G) (n : ℕ) (i : cell C n), ∃ j : cell C n,
    ∀ x : C, (x : X) ∈ openCell n i → ((g • x : C) : X) ∈ openCell n j
  fix_of_smul_openCell : ∀ (g : G) (n : ℕ) (i : cell C n) (x : C),
    (x : X) ∈ openCell n i → ((g • x : C) : X) ∈ openCell n i → g • x = x

/-- The CW complex `C` has dimension at most `d`: there are no cells of dimension `> d`. -/
def DimLE (C : Set X) [CWComplex C] (d : ℕ) : Prop :=
  ∀ n, d < n → IsEmpty (cell C n)

/-- `C` is (`ℤ`-)acyclic: nonempty, with vanishing reduced integral singular homology. -/
def IsAcyclic (C : Set X) : Prop :=
  C.Nonempty ∧ ∀ q : ℕ,
    Subsingleton ((TauCeti.reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) q).obj (TopCat.of C))

/-- No point of `C` is fixed by the whole group. -/
def FixedPointFree (G : Type*) [Group G] (C : Set X) [MulAction G C] : Prop :=
  ∀ x : C, ∃ g : G, g • x ≠ x

/-- The unitary group `U(m)`. -/
abbrev U (m : ℕ) : Type := Matrix.unitaryGroup (Fin m) ℂ

/-- The trace of a unitary matrix. -/
noncomputable abbrev utr {m : ℕ} (A : U m) : ℂ := Matrix.trace (A : Matrix (Fin m) (Fin m) ℂ)

/-- The fixed set `C^H` of a subgroup, as a subset of the ambient space. -/
def fixedSet {G : Type*} [Group G] (H : Subgroup G) (C : Set X) [MulAction G C] : Set X :=
  Subtype.val '' {y : C | ∀ h ∈ H, h • y = y}

omit [TopologicalSpace X] in
lemma fixedSet_subset {G : Type*} [Group G] (H : Subgroup G) (C : Set X) [MulAction G C] :
    fixedSet H C ⊆ C := by
  rintro _ ⟨y, -, rfl⟩; exact y.2

omit [TopologicalSpace X] in
lemma fixedSet_anti {G : Type*} [Group G] {H K : Subgroup G} (hHK : H ≤ K) (C : Set X)
    [MulAction G C] : fixedSet K C ⊆ fixedSet H C := by
  rintro _ ⟨y, hy, rfl⟩; exact ⟨y, fun h hh => hy h (hHK hh), rfl⟩

/-- The inclusion `A ⊆ B` induces isomorphisms on integral singular homology in all degrees. -/
def IsHomologyEquivInclusion {A B : Set X} (hAB : A ⊆ B) : Prop :=
  ∀ n : ℕ, IsIso (((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℤ) n).obj
    (ModuleCat.of ℤ ℤ)).map (TopCat.ofHom ⟨Set.inclusion hAB, continuous_inclusion hAB⟩))

/-- A set `A ⊆ X` is invariant under the action of `G` on `C`. -/
def IsInvariantSet (G : Type*) [Group G] (C : Set X) [MulAction G C] (A : Set X) : Prop :=
  ∀ (g : G) (x : C), (x : X) ∈ A → ((g • x : C) : X) ∈ A

/-! ### Fixed sets -/

omit [TopologicalSpace X] in
lemma fixedSet_bot_eq {G : Type} [Group G] (C : Set X) [MulAction G C] :
    fixedSet (⊥ : Subgroup G) C = C := by
  ext z
  constructor
  · rintro ⟨y, -, rfl⟩
    exact y.2
  · intro hz
    exact ⟨⟨z, hz⟩, fun h hh => by rw [Subgroup.mem_bot.mp hh, one_smul], rfl⟩

omit [TopologicalSpace X] in
lemma fixedSet_inter_subset_sup {G : Type*} [Group G] {C : Set X} [MulAction G C]
    (H K : Subgroup G) : fixedSet H C ∩ fixedSet K C ⊆ fixedSet (H ⊔ K) C := by
  rintro _ ⟨⟨y, hy, rfl⟩, ⟨y', hy', hyy'⟩⟩
  have : y' = y := Subtype.ext hyy'
  subst this
  refine ⟨y', fun g hg => ?_, rfl⟩
  have hle : H ⊔ K ≤ MulAction.stabilizer G y' :=
    sup_le (fun h hh => hy h hh) (fun h hh => hy' h hh)
  exact hle hg

omit [TopologicalSpace X] in
/-- `X^{gHg⁻¹} = g X^H` is nonempty when `X^H` is. -/
lemma fixedSet_map_conj_nonempty {G : Type*} [Group G] {C : Set X} [MulAction G C]
    (g : G) {H : Subgroup G} (h : (fixedSet H C).Nonempty) :
    (fixedSet (H.map (MulAut.conj g).toMonoidHom) C).Nonempty := by
  obtain ⟨_, y, hy, rfl⟩ := h
  refine ⟨_, g • y, fun h' hh' => ?_, rfl⟩
  obtain ⟨h, hh, rfl⟩ := Subgroup.mem_map.mp hh'
  have e : (MulAut.conj g).toMonoidHom h = g * h * g⁻¹ := rfl
  rw [e, mul_smul, mul_smul, inv_smul_smul, hy h hh]

omit [TopologicalSpace X] in
/-- `X^P` is invariant under any `L` normalizing `P`. -/
lemma isInvariantSet_fixedSet {G : Type*} [Group G] {C : Set X} [MulAction G C]
    {P L : Subgroup G} (hL : ∀ l ∈ L, ∀ p ∈ P, l⁻¹ * p * l ∈ P) :
    IsInvariantSet L C (fixedSet P C) := by
  rintro ⟨l, hl⟩ x ⟨y, hy, hyx⟩
  have : y = x := Subtype.ext hyx
  subst this
  refine ⟨_, fun p hp => ?_, rfl⟩
  show p • (l • y) = l • y
  rw [show p • l • y = l • (l⁻¹ * p * l) • y by simp [mul_smul], hy _ (hL l hl p hp)]

omit [TopologicalSpace X] in
lemma fixedPointFree_of_not_nonempty {G : Type*} [Group G] {C : Set X} [MulAction G C]
    (h : ¬ (fixedSet (⊤ : Subgroup G) C).Nonempty) : FixedPointFree G C := by
  intro x
  by_contra hx
  exact h ⟨x, x, fun g _ => not_not.mp (not_exists.mp hx g), rfl⟩

end CDCompact
