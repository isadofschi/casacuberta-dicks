/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.PermComplex.WeylHomology
import CDCompact.Shared.AlgebraicTopology.CombComplex.Basic

/-!
# Basic facts on Weyl complexes and on combinatorial complexes

Exactness, augmentation, boundedness and finiteness of the `W`-complex `C.weyl H`:
* `fixQ_exactAt_iff`, `weyl_exactAt_iff`: exactness degree by degree;
* `weyl_isAug`, `weyl_bounded`, `weyl_isFin`: augmentation, boundedness and finiteness;
* `Comb.CombComplex.perm_isAug`, `perm_isFin`: the same for combinatorial
  complexes.
-/

open Finsupp MulAction Set CDCompact.Comb

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G] (C : PermComplex.{0} G ℤ)

section FixQ

variable (N : Subgroup G) [hN : N.Normal]

/-- **Exactness of the quotient complex, degree by degree.** -/
theorem fixQ_exactAt_iff (m : ℕ) :
    ExactAt (C := fun n => (C.fixQ N).S n →₀ ℤ) (C.fixQ N).d (fun _ => ⊤) m ↔
      ExactAt C.d (fun n => supported ℤ ℤ (C.FixOf (N : Set G) n)) m := by
  have h := exactAt_iff_of_injective (dA := (C.fixQ N).d) (dB := C.d)
    (fun n => (Subtype.val : FixT N (C.S n) → C.S n)) (fun _ => Subtype.val_injective)
    (fun n x => C.fixQ_d_comm N n x) (fun _ => univ) m
  simp only [supported_univ] at h
  exact h.trans (Iff.of_eq (congrArg (fun Q => ExactAt C.d Q m)
    (funext fun n => congrArg (supported ℤ ℤ) (C.image_val_univ N n))))

end FixQ

lemma res_fixOf_subgroupOf (H : Subgroup G) (n : ℕ) :
    (C.res (Subgroup.normalizer (H : Set G))).FixOf
      ((H.subgroupOf (Subgroup.normalizer (H : Set G)) : Subgroup _) : Set _) n =
      C.FixOf (H : Set G) n := by
  rw [res_fixOf]
  congr 1
  ext g
  constructor
  · rintro ⟨h, hh, rfl⟩; exact hh
  · intro hg; exact ⟨⟨g, Subgroup.le_normalizer hg⟩, hg, rfl⟩

/-- **Exactness of the Weyl complex, degree by degree.** -/
theorem weyl_exactAt_iff (H : Subgroup G) (m : ℕ) :
    ExactAt (C := fun n => (C.weyl H).S n →₀ ℤ) (C.weyl H).d (fun _ => ⊤) m ↔
      ExactAt C.d (fun n => supported ℤ ℤ (C.FixOf (H : Set G) n)) m := by
  rw [weyl, fixQ_exactAt_iff]
  simp only [res_fixOf_subgroupOf]
  rfl

/-- The Weyl complex is augmented. -/
theorem weyl_isAug {C : PermComplex.{0} G ℤ} (hA : C.IsAug) (H : Subgroup G) :
    (C.weyl H).IsAug where
  empty0 := ⟨fun s => hA.empty0.elim s.1⟩
  point := by
    obtain ⟨u, hu⟩ := hA.point
    refine ⟨⟨u, fun _ _ => hu _⟩, fun x => Subtype.ext (hu x.1)⟩
  aug v u := by
    apply fromW_injective (C := C) (H := H) (n := 1)
    rw [← d_fromW, fromW, fromW, lmapDomain_apply, lmapDomain_apply, mapDomain_single,
      mapDomain_single]
    exact hA.aug _ _

/-- The Weyl complex is bounded. -/
theorem weyl_bounded {C : PermComplex.{0} G ℤ} {N : ℕ} (hb : C.Bounded N) (H : Subgroup G) :
    (C.weyl H).Bounded N := fun n hn => ⟨fun s => (hb n hn).elim s.1⟩

/-- The Weyl complex is finite. -/
theorem weyl_isFin {C : PermComplex.{0} G ℤ} (hf : C.IsFin) (H : Subgroup G) :
    (C.weyl H).IsFin := fun n => by
  have hfn : Finite (C.S n) := hf n
  exact @Subtype.finite _ hfn _

end CDCompact.Smith.PermComplex

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

/-- Combinatorial complexes are augmented. -/
theorem perm_isAug : K.perm.IsAug where
  empty0 := inferInstanceAs (IsEmpty PEmpty)
  point := ⟨PUnit.unit, fun _ => rfl⟩
  aug v u := by
    show K.d 1 (single v 1) = single u 1
    rw [K.d_one_apply, Tree.aug_single]

/-- Finite combinatorial complexes are finite. -/
theorem perm_isFin [Finite K.V] [Finite K.E] [Finite K.F] : K.perm.IsFin := fun n => by
  match n with
  | 0 => exact inferInstanceAs (Finite PEmpty)
  | 1 => exact inferInstanceAs (Finite PUnit)
  | 2 => exact inferInstanceAs (Finite K.V)
  | 3 => exact inferInstanceAs (Finite K.E)
  | 4 => exact inferInstanceAs (Finite K.F)
  | _ + 5 => exact inferInstanceAs (Finite PEmpty)

end CDCompact.Comb.CombComplex
