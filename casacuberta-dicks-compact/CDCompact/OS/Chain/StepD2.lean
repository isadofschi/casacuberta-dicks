/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.LoopsC

/-!
# The `d = 2` step of [OS02, Prop. 1.8]

Let `K` be a finite combinatorial `G`-2-complex and `H ≤ G` such that:
* the `H`-fixed graph is connected from an `H`-fixed vertex `v₀` (paths `P`);
* `K^H` has no `2`-cycles;
* `H_1(K^H)` is a stably free `ℤ[W]`-module.

Attaching `a` orbits `G/H` of loops at `v₀`, and then `2`-cells of type `G/H` along `H`-fixed closed
walks representing a basis of the (now free) `H_1`, makes `K^H` exact (`step2_fixExact`).

Auxiliary lemmas:
* `exactAt0_of_fixedVertex`, `exactAt1_of_paths`, `exactAt_of_ge_four`: exactness of a fixed part in
  degrees `0`, `1`, `≥ 4`;
* `paths_loops`: paths transport to `K₁`;
* `exactAt3_loops`: no `2`-cycles survives loops.
-/

open Finsupp MulAction Set CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb

namespace CDCompact.OSChain

variable {G : Type} [Group G]

section Lemmas

variable (K : CombComplex G) (H : Subgroup G)

/-- An `H`-fixed vertex makes the fixed part exact in degree `0` (nonempty). -/
lemma exactAt0_of_fixedVertex {v₀ : K.V} (hv₀ : ∀ h ∈ H, h • v₀ = v₀) :
    ExactAt K.perm.d (fun n => supported ℤ ℤ (K.perm.FixOf (H : Set G) n)) 0 := by
  intro z _ _
  refine ⟨single v₀ (z PUnit.unit), single_mem_supported ℤ _ fun h hh => hv₀ h hh, ?_⟩
  show K.d 1 _ = z
  rw [K.d_one_apply, Tree.aug_single]
  ext
  simp [show (default : PUnit) = PUnit.unit from rfl]

/-- Without cells from degree `5` on, every family is exact in degrees `≥ 4`. -/
lemma exactAt_of_ge_four (S : ∀ n, Set (K.perm.S n)) {m : ℕ} (hm : 4 ≤ m) :
    ExactAt K.perm.d (fun n => supported ℤ ℤ (S n)) m := by
  intro z _ _
  have hz : z = 0 := by
    obtain ⟨k, rfl⟩ : ∃ k, m = k + 4 := ⟨m - 4, by omega⟩
    ext s; exact PEmpty.elim s
  exact ⟨0, zero_mem _, by rw [map_zero, hz]⟩

variable {K H}

/-- `bd ∘ Φ = id - aug • δ_{v₀}` on fixed vertex chains, for paths `P` from `v₀`. -/
lemma bd_paths {v₀ : K.V} {P : K.V → List (K.E × Bool)}
    (hP : ∀ v, (∀ h ∈ H, h • v = v) → IsWalk K.src K.tgt v₀ (P v) ∧
      walkEnd K.src K.tgt v₀ (P v) = v ∧ ∀ p ∈ P v, ∀ h ∈ H, h • p.1 = p.1)
    {z : K.V →₀ ℤ} (hz : z ∈ supported ℤ ℤ {v : K.V | ∀ h ∈ H, h • v = v}) :
    Tree.bd K.src K.tgt (linearCombination ℤ (fun v => walkChain (P v)) z) =
      z - Tree.aug z • single v₀ 1 := by
  rw [supported_eq_span_single] at hz
  induction hz using Submodule.span_induction with
  | mem x hx =>
    obtain ⟨v, hv, rfl⟩ := hx
    obtain ⟨h1, h2, -⟩ := hP v hv
    rw [linearCombination_single, one_smul, K.bd_walkChain v₀ _ h1, h2, Tree.aug_single, one_smul]
  | zero => simp
  | add x y _ _ hx hy =>
    rw [map_add, map_add, hx, hy, map_add, add_smul]
    abel
  | smul a x _ hx => rw [map_zsmul, map_zsmul, hx, map_zsmul, smul_sub, smul_assoc]

/-- Paths from `v₀` make the fixed part connected (exact in degree `1`). -/
lemma exactAt1_of_paths {v₀ : K.V} {P : K.V → List (K.E × Bool)}
    (hP : ∀ v, (∀ h ∈ H, h • v = v) → IsWalk K.src K.tgt v₀ (P v) ∧
      walkEnd K.src K.tgt v₀ (P v) = v ∧ ∀ p ∈ P v, ∀ h ∈ H, h • p.1 = p.1) :
    ExactAt K.perm.d (fun n => supported ℤ ℤ (K.perm.FixOf (H : Set G) n)) 1 := by
  intro z hz hdz
  have hz' : z ∈ supported ℤ ℤ {v : K.V | ∀ h ∈ H, h • v = v} := hz
  have haug : Tree.aug z = 0 := by
    have h1 : K.d 1 z = 0 := hdz
    rw [K.d_one_apply] at h1
    simpa using congrArg (fun f => f PUnit.unit) h1
  refine ⟨linearCombination ℤ (fun v => walkChain (P v)) z, ?_, ?_⟩
  · have : supported ℤ ℤ {v : K.V | ∀ h ∈ H, h • v = v} ≤
        (supported ℤ ℤ {e : K.E | ∀ h ∈ H, h • e = e}).comap
          (linearCombination ℤ (fun v => walkChain (P v))) := by
      rw [supported_eq_span_single, Submodule.span_le]
      rintro _ ⟨v, hv, rfl⟩
      rw [SetLike.mem_coe, Submodule.mem_comap, linearCombination_single, one_smul]
      exact supported_mono (by rintro e ⟨b, hb⟩ h hh; exact (hP v hv).2.2 _ hb h hh)
        (K.mem_supported_walkChain (P v))
    exact this hz'
  · show Tree.bd K.src K.tgt _ = z
    rw [bd_paths hP hz', haug, zero_smul, sub_zero]

end Lemmas

section Loops

variable [Finite G] (K : CombComplex G) (H : Subgroup G) (a : ℕ) (v₀ : K.V)
  (hv : ∀ h ∈ H, h • v₀ = v₀)

/-- Paths transport to `K₁`. -/
lemma paths_loops {P : K.V → List (K.E × Bool)}
    (hP : ∀ v, (∀ h ∈ H, h • v = v) → IsWalk K.src K.tgt v₀ (P v) ∧
      walkEnd K.src K.tgt v₀ (P v) = v ∧ ∀ p ∈ P v, ∀ h ∈ H, h • p.1 = p.1) :
    ∀ v, (∀ h ∈ H, h • v = v) →
      IsWalk (attachLoops K H a v₀ hv).src (attachLoops K H a v₀ hv).tgt v₀
          ((P v).map (mapStep (Sum.inl : K.E → K.E ⊕ CosetCell H (Fin a)))) ∧
        walkEnd (attachLoops K H a v₀ hv).src (attachLoops K H a v₀ hv).tgt v₀
          ((P v).map (mapStep (Sum.inl : K.E → K.E ⊕ CosetCell H (Fin a)))) = v ∧
        ∀ p ∈ (P v).map (mapStep (Sum.inl : K.E → K.E ⊕ CosetCell H (Fin a))), ∀ h ∈ H, h • p.1 = p.1 := by
  intro v hvv
  obtain ⟨h1, h2, h3⟩ := hP v hvv
  refine ⟨(isWalk_map (src := K.src) (tgt := K.tgt) (src' := (attachLoops K H a v₀ hv).src)
      (tgt' := (attachLoops K H a v₀ hv).tgt) id Sum.inl (fun _ => rfl) (fun _ => rfl)
      Function.injective_id _ _).mpr h1,
    (walkEnd_map (src := K.src) (tgt := K.tgt) (src' := (attachLoops K H a v₀ hv).src)
      (tgt' := (attachLoops K H a v₀ hv).tgt) id Sum.inl (fun _ => rfl) (fun _ => rfl) _ _).trans h2, ?_⟩
  intro p hp h hh
  obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hp
  show h • (Sum.inl q.1 : K.E ⊕ CosetCell H (Fin a)) = Sum.inl q.1
  rw [Sum.smul_inl, h3 q hq h hh]

/-- No `2`-cycles survives attaching loops. -/
lemma exactAt3_loops
    (h3 : ExactAt K.perm.d (fun n => supported ℤ ℤ (K.perm.FixOf (H : Set G) n)) 3) :
    ExactAt (attachLoops K H a v₀ hv).perm.d
      (fun n => supported ℤ ℤ ((attachLoops K H a v₀ hv).perm.FixOf (H : Set G) n)) 3 := by
  intro z hz hdz
  have hdz' : K.perm.d 3 z = 0 := by
    have := hdz
    rw [show (attachLoops K H a v₀ hv).perm.d 3 z = mapDomain Sum.inl (K.perm.d 3 z) from
      d3_loops K H a v₀ hv z] at this
    exact mapDomain_injective Sum.inl_injective (by rw [this, mapDomain_zero])
  obtain ⟨w, _, hw⟩ := h3 z hz hdz'
  have hw0 : w = 0 := by ext s; exact PEmpty.elim s
  exact ⟨0, zero_mem _, by rw [map_zero, ← hw, hw0, map_zero]⟩

end Loops

end CDCompact.OSChain
