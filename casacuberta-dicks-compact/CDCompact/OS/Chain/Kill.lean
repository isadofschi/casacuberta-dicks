/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.CombAttach

/-!
# Killing `H_1` of a fixed part by attached `2`-cells

* `newFix_iff`: a new cell `(q, j)` of type `G/H` is `H`-fixed iff `q.out ∈ N(H)`.
* `attachCells_fixExact_H`: after attaching `2`-cells of type `G/H`, the `H`-fixed part is exact,
  provided that:
  - the old `H`-fixed part is exact in the degrees where no cells are added and has no
    `2`-cycles;
  - (*span*) every `H`-fixed `1`-cycle is a boundary plus the boundary of new `H`-fixed cells;
  - (*independence*) a combination of new `H`-fixed cells whose boundary is an old `H`-fixed
    boundary vanishes.

  This is `Layer.exactAt_ext` degree by degree. Producing span and independence from a
  `ℤ[N(H)/H]`-basis of `H_1` is a separate lemma.
-/

open Finsupp MulAction Set CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb

namespace CDCompact.OSChain

variable {G : Type} [Group G]

section Cells

variable (K : CombComplex G) (H : Subgroup G) (κ : Type) (bs : κ → K.V)
  (γ : κ → List (K.E × Bool)) (hbs : ∀ j, ∀ h ∈ H, h • bs j = bs j)
  (hγ : ∀ j, ∀ p ∈ γ j, ∀ h ∈ H, h • p.1 = p.1)
  (hw : ∀ j, IsWalk K.src K.tgt (bs j) (γ j))
  (hcl : ∀ j, walkEnd K.src K.tgt (bs j) (γ j) = bs j)

/-- The new `H`-fixed cells. -/
def newFix (n : ℕ) : Set ((cellLayer K H κ bs γ hγ hw hcl).N n) :=
  {y | ∀ h ∈ (H : Set G), h • y = y}

/-- A new cell is `H`-fixed iff its coset representative normalizes `H`. -/
lemma mem_newFix_iff [Finite G] {n : ℕ} (y : (cellLayer K H κ bs γ hγ hw hcl).N n) :
    y ∈ newFix K H κ bs γ hγ hw hcl n ↔ y.1.out ∈ Subgroup.normalizer (H : Set G) := by
  rw [← QuotientGroup.forall_smul_eq_self_iff_out_mem_normalizer]
  exact ⟨fun h k hk => congrArg Prod.fst (h k hk), fun h k hk => Prod.ext (h k hk) rfl⟩

lemma newFix_eq_empty {n : ℕ} (hn : n ≠ 4) : newFix K H κ bs γ hγ hw hcl n = ∅ := by
  refine eq_empty_of_forall_notMem fun y _ => ?_
  have h2 := y.2
  match n, hn, h2 with
  | 0, _, h2 => exact PEmpty.elim h2
  | 1, _, h2 => exact PEmpty.elim h2
  | 2, _, h2 => exact PEmpty.elim h2
  | 3, _, h2 => exact PEmpty.elim h2
  | _ + 5, _, h2 => exact PEmpty.elim h2

/-- **The `H`-fixed part after attaching `2`-cells is exact.** -/
theorem attachCells_fixExact_H
    (hother : ∀ m, m ≠ 2 → m ≠ 3 →
      ExactAt K.perm.d (fun n => supported ℤ ℤ (K.perm.FixOf (H : Set G) n)) m)
    (hH2 : ExactAt K.perm.d (fun n => supported ℤ ℤ (K.perm.FixOf (H : Set G) n)) 3)
    (hspan : ∀ x ∈ supported ℤ ℤ (K.perm.FixOf (H : Set G) 3), K.perm.d 2 x = 0 →
      ∃ v ∈ supported ℤ ℤ (K.perm.FixOf (H : Set G) 4),
        ∃ c ∈ supported ℤ ℤ (newFix K H κ bs γ hγ hw hcl 4),
          K.perm.d 3 v + (cellLayer K H κ bs γ hγ hw hcl).bL 3 c = x)
    (hind : ∀ c ∈ supported ℤ ℤ (newFix K H κ bs γ hγ hw hcl 4),
      ∀ v ∈ supported ℤ ℤ (K.perm.FixOf (H : Set G) 4),
        (cellLayer K H κ bs γ hγ hw hcl).bL 3 c = K.perm.d 3 v → c = 0) :
    (attachCells K H κ bs γ hbs hγ hw hcl).perm.FixExact (H : Set G) := by
  rw [attachCells_fixExact_iff]
  intro m
  have hfix := Layer.fixOf_ext (L := cellLayer K H κ bs γ hγ hw hcl) (H : Set G)
  have hfam : (fun n => supported ℤ ℤ ((cellLayer K H κ bs γ hγ hw hcl).ext.FixOf (H : Set G) n)) =
      fun n => supported ℤ ℤ ((cellLayer K H κ bs γ hγ hw hcl).extFam
        (K.perm.FixOf (H : Set G)) (newFix K H κ bs γ hγ hw hcl) n) := by
    funext n; rw [hfix n]; rfl
  show ExactAt _ (fun n => supported ℤ ℤ _) m
  rw [hfam]
  have hc0 : ∀ n, n ≠ 4 → ∀ c ∈ supported ℤ ℤ (newFix K H κ bs γ hγ hw hcl n), c = 0 := by
    intro n hn c hc
    rw [newFix_eq_empty K H κ bs γ hγ hw hcl hn, supported_empty] at hc
    exact (Submodule.mem_bot ℤ).mp hc
  refine Layer.exactAt_ext m (fun z hz hdz => ?_) (fun c hc v hv hcv => ?_)
  · by_cases h2 : m = 2
    · subst h2; exact hspan z hz hdz
    by_cases h3 : m = 3
    · subst h3
      obtain ⟨v, hv, hvz⟩ := hH2 z hz hdz
      exact ⟨v, hv, 0, zero_mem _, by rw [map_zero, add_zero, hvz]⟩
    · obtain ⟨v, hv, hvz⟩ := hother m h2 h3 z hz hdz
      exact ⟨v, hv, 0, zero_mem _, by rw [map_zero, add_zero, hvz]⟩
  · by_cases h3 : m = 3
    · subst h3; exact hind c hc v hv hcv
    · exact hc0 (m + 1) (by omega) c hc

end Cells

end CDCompact.OSChain
