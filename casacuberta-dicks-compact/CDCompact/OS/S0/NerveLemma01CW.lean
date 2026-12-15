/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.OS.S0.NerveLemma01Generic
import CDCompact.Shared.AlgebraicTopology.Smith.SubcomplexChains

/-!
# [OS02, Lemma 0.1], homology part, for CW complexes

Let `C` be a CW complex, `ι` a nonempty poset, and `E : ι → Subcomplex C` a covering of
`Y = ⋃ E α` (`covCells`) such that (`NerveCover`):
* `α ≤ β → E β ⊆ E α` ([OS02, 0.1(a)]);
* every cell of `Y` has a largest `α` with the cell in `E α` ([OS02, 0.1(b)]);
* every `E α` is acyclic.

Then exactness of the chains of `Y` in degree `m` implies exactness of the order complex
`Δ(ι)` in degree `m` (`exactAt_nerve`). This is the half of [OS02, Lemma 0.1] used in [OS02, Thm
4.1] and in [OS02, Prop. 1.8]. It is the case `S = cS C` of `exactAt_gnerve`
(`OS/S0/NerveLemma01Generic.lean`), which is proved by acyclic carriers; no geometric
realization of the nerve is needed.
-/

open Finsupp CDCompact.Smith Set Topology

namespace CDCompact.Nerve

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]
variable {ι : Type} [PartialOrder ι]

/-- The cells of the union of the covering. -/
def covCells (E : ι → CWComplex.Subcomplex C) (m : ℕ) : Set (cS C m) := ⋃ α, subCells (E α) m

/-- The hypotheses of the nerve lemma. -/
structure NerveCover (E : ι → CWComplex.Subcomplex C) : Prop where
  anti : ∀ {α β : ι}, α ≤ β → ∀ m, subCells (E β) m ⊆ subCells (E α) m
  max : ∀ n (s : cS C (n + 2)), s ∈ covCells E (n + 2) →
    ∃ α, s ∈ subCells (E α) (n + 2) ∧ ∀ β, s ∈ subCells (E β) (n + 2) → β ≤ α
  acyc : ∀ α m, ExactAt (cd C ℤ) (fun n => supported ℤ ℤ (subCells (E α) n)) m

/-- A CW covering satisfying `NerveCover` is a `GNerveCover` of the cellular chains. -/
lemma NerveCover.toG {E : ι → CWComplex.Subcomplex C} (hE : NerveCover E) :
    GNerveCover (cd C ℤ) (fun α m => subCells (E α) m) where
  anti := hE.anti
  one := fun α => subCells_one (E α)
  closed := fun α m _ hσ => cd_mem_subCells (E α) m (single_mem_supported ℤ 1 hσ)
  max := hE.max
  acyc := hE.acyc

/-- **The nerve lemma (exactness transfer).** If the chains of `Y = ⋃ E α` are exact in degree
`m`, so are the chains of the order complex `Δ(ι)`. -/
theorem exactAt_nerve [Nonempty ι] {E : ι → CWComplex.Subcomplex C} (hE : NerveCover E) (m : ℕ)
    (hY : ExactAt (cd C ℤ) (fun n => supported ℤ ℤ (covCells E n)) m) :
    ExactAt (C := fun n => oS ι n →₀ ℤ) (od ι) (fun _ => ⊤) m :=
  haveI : Unique (cS C 1) := inferInstanceAs (Unique PUnit)
  exactAt_gnerve (inferInstanceAs (IsEmpty PEmpty)) (fun n x => cd_cd ℤ n x) hE.toG m hY

end CDCompact.Nerve
