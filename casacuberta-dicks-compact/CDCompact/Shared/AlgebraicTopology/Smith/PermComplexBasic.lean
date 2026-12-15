/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.Smith.Complex

/-!
# Basic properties of chain-level `G`-complexes

For `C : Smith.PermComplex.{0} G ℤ` with the indexing shifted by two (`S 0` empty, `S 1` the
augmentation point, `S (n + 2)` the `n`-cells):
* `IsAug`: the complex is augmented (`S 0` empty, `S 1` a point, `d` on vertices the augmentation).
* `DimLE m`: no cells of dimension `> m`.
* `IsFin`: finitely many cells.
* `GraphLike`: every edge has boundary `[w] - [v]` for two vertices (a graph `1`-skeleton).
* `mem_fixOf_iff_le`: a cell is `H`-fixed iff `H` lies in its stabilizer, hence the faces of a cell
  are fixed by its stabilizer (`stabilizer_le_of_mem_d`); `C^{K ⊔ L} = C^K ∩ C^L`
  (`mem_fixOf_sup`), `C^{K'} ⊆ C^K` for `K ≤ K'` (`fixOf_anti`), `C^1 = C` (`fixOf_bot`,
  `fixExact_bot_iff`), and on an augmented complex every cell of `S 0`, `S 1` is fixed
  (`fixOf_zero`, `fixOf_one`).
-/

open Finsupp MulAction Set

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G] (C : PermComplex.{0} G ℤ)

/-- The complex is augmented: `S 0` is empty, `S 1` is a point, and the boundary of a vertex is
that point. -/
structure IsAug : Prop where
  empty0 : IsEmpty (C.S 0)
  point : ∃ u : C.S 1, ∀ x, x = u
  aug : ∀ (v : C.S 2) (u : C.S 1), C.d 1 (single v 1) = single u 1

/-- No cells of dimension `> m` (the `m`-cells live in `S (m + 2)`). -/
def DimLE (m : ℕ) : Prop := C.Bounded (m + 3)

/-- Finitely many cells. -/
def IsFin : Prop := ∀ n, Finite (C.S n)

/-- Every edge has boundary `[w] - [v]` for vertices `v, w`. -/
def GraphLike : Prop :=
  ∀ e : C.S 3, ∃ v w : C.S 2, C.d 2 (single e 1) = single w 1 - single v 1

variable {C}

lemma mem_fixOf_iff_le {H : Subgroup G} {n : ℕ} {s : C.S n} :
    s ∈ C.FixOf (H : Set G) n ↔ H ≤ stabilizer G s :=
  ⟨fun h g hg => mem_stabilizer_iff.mpr (h g hg), fun h g hg => mem_stabilizer_iff.mp (h hg)⟩

/-- The faces of a cell are fixed by its stabilizer. -/
lemma stabilizer_le_of_mem_d {n : ℕ} (s : C.S (n + 1)) {t : C.S n}
    (ht : t ∈ (C.d n (single s 1)).support) : stabilizer G s ≤ stabilizer G t := by
  have hs : single s (1 : ℤ) ∈ supported ℤ ℤ (C.FixOf (stabilizer G s : Set G) (n + 1)) :=
    single_mem_supported ℤ 1 (mem_fixOf_iff_le.mpr le_rfl)
  exact mem_fixOf_iff_le.mp ((mem_supported ℤ _).mp (C.d_mem_fixOf _ hs) ht)

lemma mem_fixOf_sup {K L : Subgroup G} {n : ℕ} {s : C.S n} :
    s ∈ C.FixOf ((K ⊔ L : Subgroup G) : Set G) n ↔
      s ∈ C.FixOf (K : Set G) n ∧ s ∈ C.FixOf (L : Set G) n := by
  simp only [mem_fixOf_iff_le, sup_le_iff]

lemma fixOf_anti {K K' : Subgroup G} (h : K ≤ K') (m : ℕ) :
    C.FixOf (K' : Set G) m ⊆ C.FixOf (K : Set G) m :=
  fun _ hs g hg => hs g (h hg)

lemma fixOf_bot (n : ℕ) : C.FixOf ((⊥ : Subgroup G) : Set G) n = univ := by
  refine eq_univ_of_forall fun s h hh => ?_
  rw [(Subgroup.mem_bot.mp hh), one_smul]

lemma mem_fixOf_bot {n : ℕ} (s : C.S n) : s ∈ C.FixOf ((⊥ : Subgroup G) : Set G) n := by
  rw [fixOf_bot]; trivial

lemma fixExact_bot_iff : C.FixExact ((⊥ : Subgroup G) : Set G) ↔ C.Exact := by
  simp only [FixExact, Exact, fixOf_bot, supported_univ]

lemma fixOf_one (hA : C.IsAug) (K : Set G) : C.FixOf K 1 = univ := by
  obtain ⟨u, hu⟩ := hA.point
  refine eq_univ_of_forall fun s g _ => ?_
  rw [hu (g • s), hu s]

lemma fixOf_zero (hA : C.IsAug) (K : Set G) : C.FixOf K 0 = univ := by
  haveI := hA.empty0
  exact eq_univ_of_forall fun s => isEmptyElim s

end CDCompact.Smith.PermComplex
