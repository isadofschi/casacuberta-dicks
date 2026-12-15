/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.OS.S1.GSets

/-!
# [OS02, Lemma 1.5] for an action with a normal kernel

`exists_root_of_ker` is `oliverSegev_lemma1_5` for the quotient `N ⧸ K`, stated for an
`N`-set on which the normal subgroup `K` acts trivially. The hypothesis concerns the preimages
in `N` of the nontrivial `p`-subgroups of `N ⧸ K`. The conclusion is in terms of `N`: one point
fixed by `N`, and every other point has stabilizer inside `K`.
-/

namespace CDCompact.Prop18

open MulAction

theorem exists_root_of_ker {N X : Type*} [Group N] [Finite N] [MulAction N X] [Finite X]
    [Nonempty X] (K : Subgroup N) [K.Normal] (hK : ∀ k ∈ K, ∀ x : X, k • x = x)
    (hX : ∀ p : ℕ, p.Prime → ∀ P : Subgroup (N ⧸ K), IsPGroup p P → P ≠ ⊥ →
      ∃! x : X, ∀ n ∈ P.comap (QuotientGroup.mk' K), n • x = x) :
    ∃ x₀ : X, (∀ n : N, n • x₀ = x₀) ∧ ∀ y : X, y ≠ x₀ → ∀ n : N, n • y = y → n ∈ K := by
  by_cases hKt : K = ⊤
  · obtain ⟨x⟩ := ‹Nonempty X›
    exact ⟨x, fun n => hK n (hKt ▸ Subgroup.mem_top n) x, fun _ _ n _ => hKt ▸ Subgroup.mem_top n⟩
  obtain ⟨n0, hn0⟩ : ∃ n, n ∉ K := by
    by_contra h
    push Not at h
    exact hKt (eq_top_iff.mpr fun n _ => h n)
  have : Nontrivial (N ⧸ K) :=
    ⟨⟨QuotientGroup.mk n0, 1, by rwa [Ne, QuotientGroup.eq_one_iff]⟩⟩
  let φ : N ⧸ K →* Equiv.Perm X := QuotientGroup.lift K (MulAction.toPermHom N X)
    (fun k hk => by ext x; simp [hK k hk x])
  let : MulAction (N ⧸ K) X := MulAction.compHom X φ
  have hmk : ∀ (n : N) (x : X), (QuotientGroup.mk n : N ⧸ K) • x = n • x := fun n x => by
    change (φ (QuotientGroup.mk n)) x = n • x
    simp only [φ]; rfl
  have hpp : PrimePowerFixedPoint (N ⧸ K) X := fun p hp P hP hPb => by
    obtain ⟨x, hx, hu⟩ := hX p hp P hP hPb
    refine ⟨x, fun w hw => ?_, fun y hy => hu y fun n hn => ?_⟩
    · obtain ⟨n, rfl⟩ := QuotientGroup.mk_surjective w
      rw [hmk]; exact hx n hw
    · rw [← hmk]; exact hy _ hn
  obtain ⟨x0, hfix, hfree⟩ := oliverSegev_lemma1_5 hpp
  refine ⟨x0, fun n => by rw [← hmk]; exact hfix _, fun y hy n hn => ?_⟩
  have := hfree y hy (QuotientGroup.mk n) (by rw [hmk]; exact hn)
  exact (QuotientGroup.eq_one_iff n).mp this

end CDCompact.Prop18
