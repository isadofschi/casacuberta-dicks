/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.LoopsB
import CDCompact.Shared.Algebra.ChainComplex.CycleWalk
import CDCompact.Shared.Algebra.Module.StablyFree

/-!
# From stably free to free; walk representatives

* `Module.IsStablyFree.exists_free_prod_fin` (`Shared`): if `M` is stably free, then `M × R^a`
  is free for some `a`.
* `free_after_loops`: if `H_1(K^H)` is stably free, attaching enough loops makes it free.
* `exists_walk_of_cls`: if the `H`-fixed graph of `K` is connected from `v₀` (paths `P`), every
  class of `H_1(K^H)` is the class of the chain of an `H`-fixed closed walk at `v₀`.
-/

open Finsupp MulAction Set CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb

open CDCompact.ChainComplex

namespace CDCompact.OSChain

variable {G : Type} [Group G] [Finite G]

/-- **After attaching enough loops, `H_1(K^H)` is free.** -/
theorem free_after_loops (K : CombComplex G) (H : Subgroup G) (v₀ : K.V)
    (hv : ∀ h ∈ H, h • v₀ = v₀)
    [Module.IsStablyFree (MonoidAlgebra ℤ (WH H)) (HomC (K.perm.weyl H).dG 3)] :
    ∃ a : ℕ, Module.Free (MonoidAlgebra ℤ (WH H))
      (HomC ((attachLoops K H a v₀ hv).perm.weyl H).dG 3) := by
  obtain ⟨a, ha⟩ := Module.IsStablyFree.exists_free_prod_fin (R := MonoidAlgebra ℤ (WH H))
    (M := HomC (K.perm.weyl H).dG 3)
  exact ⟨a, Module.Free.of_equiv (psiEquiv K H a v₀ hv)⟩

/-- **Classes of `H_1(K^H)` are represented by `H`-fixed closed walks at `v₀`.** -/
theorem exists_walk_of_cls (K : CombComplex G) (H : Subgroup G) (v₀ : K.V)
    (P : K.V → List (K.E × Bool))
    (hP : ∀ v, (∀ h ∈ H, h • v = v) → IsWalk K.src K.tgt v₀ (P v) ∧
      walkEnd K.src K.tgt v₀ (P v) = v ∧ ∀ p ∈ P v, ∀ h ∈ H, h • p.1 = p.1)
    (q : HomC (K.perm.weyl H).dG 3) :
    ∃ γ : List (K.E × Bool), IsClosedAt K.src K.tgt v₀ γ ∧ (∀ p ∈ γ, ∀ h ∈ H, h • p.1 = p.1) ∧
      ∃ hγ : walkChain γ ∈ K.perm.FixCyc H 2, cls 2 ⟨walkChain γ, hγ⟩ = q := by
  obtain ⟨y, rfl⟩ := cls_surjective (C := K.perm) (H := H) (k := 2) q
  let Es : Set K.E := {e | ∀ h ∈ H, h • e = e}
  have hy : y.1 ∈ supported ℤ ℤ Es := y.2.1
  have hcyc : Tree.bd K.src K.tgt y.1 = 0 := y.2.2
  have hP' : ∀ e ∈ Es, ∀ v ∈ ({K.src e, K.tgt e} : Set K.V),
      IsWalk K.src K.tgt v₀ (P v) ∧ walkEnd K.src K.tgt v₀ (P v) = v ∧ ∀ p ∈ P v, p.1 ∈ Es := by
    intro e he v hv
    have hvfix : ∀ h ∈ H, h • v = v := by
      rcases hv with rfl | rfl
      · intro h hh; rw [← K.smul_src, he h hh]
      · intro h hh; rw [← K.smul_tgt, he h hh]
    obtain ⟨h1, h2, h3⟩ := hP v hvfix
    exact ⟨h1, h2, fun p hp => h3 p hp⟩
  obtain ⟨l, hl, hlEs, hlz⟩ := exists_closedWalk_of_cycle Es v₀ P hP' y.1 hy hcyc
  refine ⟨l, hl, fun p hp => hlEs p hp, by rw [hlz]; exact y.2, ?_⟩
  congr 1
  exact Subtype.ext hlz

end CDCompact.OSChain
