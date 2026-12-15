/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.OS.S4.Thm41.CombSegevCore
import CDCompact.OS.S4.Thm41.Reduction
import CDCompact.Shared.GroupTheory.Solvable

/-!
# [OS02, Theorem 4.1] (Segev) for combinatorial `G`-2-complexes (`combSegev`)

Let `G` be a finite group and `K` an acyclic combinatorial `G`-2-complex. Then `K^G` is acyclic
(on chains: `K.perm.FixExact ⊤`) or has no vertex, and it is acyclic if `G` is solvable.

The statement is Segev's [S1, Theorem 3.4]; the proof is [OS02]'s proof of Theorem 4.1: the
minimal-counterexample argument of `OS/S4/Thm41/Reduction.lean` and
`OS/S4/Thm41/Core.lean`, entirely on chains and graphs:
* `p`-groups: `fixExact_pGroup`;
* normal subgroups: `res` and `fixSub`;
* simple groups: Lemma 1.6 (`fixExact_high_of_gen`), and the core (`segevCore`), which uses
  graph components of `K^G`.

No finiteness of `K` is needed.
-/

open Finsupp CDCompact.Smith Set

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

/-- **The core of Segev's theorem, combinatorial form.** -/
theorem segevCore [Finite G] (hsimp : IsSimpleGroup G) (hns : ¬ Group.IsSolvable G)
    (hK : K.Acyclic) (hH : ∀ H : Subgroup G, H ≠ ⊤ → K.perm.FixExact (H : Set G))
    (hne : K.HasFixedVertex)
    (hZ : ∀ q, ExactAt K.d (fun n => supported ℤ ℤ (K.perm.FixOf ((⊤ : Subgroup G) : Set G) n))
      (q + 2)) :
    ExactAt K.d (fun n => supported ℤ ℤ (K.perm.FixOf ((⊤ : Subgroup G) : Set G) n)) 1 := by
  classical
  by_contra hnot
  obtain ⟨a, ha⟩ := hne
  obtain ⟨b, hb, hab⟩ : ∃ b : K.V, (∀ g : G, g • b = b) ∧ ¬ K.gconn a b := by
    by_contra hall
    push Not at hall
    apply hnot
    intro z hz hdz
    change K.d 1 z = 0 at hdz
    rw [d_one_apply, single_eq_zero] at hdz
    obtain ⟨c, hc, hbd⟩ := Graph.conn_of_paths
      (Vs := K.perm.FixOf ((⊤ : Subgroup G) : Set G) 2)
      (Es := K.perm.FixOf ((⊤ : Subgroup G) : Set G) 3) (src := K.src) (tgt := K.tgt) a
      (fun v hv => by
        obtain ⟨c, hc, hbd⟩ := Graph.exists_path_chain (hall v (fun g => hv g trivial))
        exact ⟨c, supported_mono (show {e | e ∈ K.Fe ∧ Graph.conn K.src K.tgt K.Fe a (K.src e)} ⊆
          K.perm.FixOf ((⊤ : Subgroup G) : Set G) 3 from fun e he g _ => he.1 g) hc, hbd⟩)
      z hz hdz
    exact ⟨c, hc, hbd⟩
  have hc : K.cls a ≠ K.cls b := fun h => hab (by
    have : b ∈ K.cls b := Graph.conn_refl _ _
    rw [← h] at this; exact this)
  have : Nontrivial G := IsSimpleGroup.toNontrivial
  refine Prop18.false_of_hyp (G := G) ⟨fun M hM hMn => ?_, fun N hN => ?_, fun p hp hpG => ?_,
    fun H _ _ => K.nerveExact hK hH hZ ha hb hc H⟩
  · rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal M with rfl | rfl
    · obtain ⟨g, hg⟩ := exists_ne (1 : G)
      have hcyc : IsCyclic G := isCyclic_iff_exists_zpowers_eq_top.mpr
        ⟨g, hM.2 _ (bot_lt_iff_ne_bot.mpr (fun h => hg ((Subgroup.zpowers_eq_bot).mp h)))⟩
      exact hns (Group.isSolvable_of_comm (@IsCyclic.commGroup G _ hcyc).mul_comm)
    · exact hM.1 rfl
  · exact IsSimpleGroup.eq_bot_or_eq_top_of_normal N
  · have := Fact.mk hp
    have := hpG.isNilpotent
    exact hns inferInstance

end CDCompact.Comb.CombComplex

namespace CDCompact.Comb

open CombComplex

/-- **Segev's theorem for combinatorial `G`-2-complexes.** -/
theorem combSegev : ∀ (G : Type) [Group G] [Finite G] (K : CombComplex G), K.Acyclic →
    (¬ K.HasFixedVertex ∨ K.perm.FixExact ((⊤ : Subgroup G) : Set G)) ∧
      (Group.IsSolvable G → K.perm.FixExact ((⊤ : Subgroup G) : Set G)) := by
  suffices h : ∀ n (G : Type) [Group G] [Finite G], Nat.card G = n → ∀ K : CombComplex G,
      K.Acyclic → (¬ K.HasFixedVertex ∨ K.perm.FixExact ((⊤ : Subgroup G) : Set G)) ∧
        (Group.IsSolvable G → K.perm.FixExact ((⊤ : Subgroup G) : Set G)) from
    fun G _ _ K hK => h _ G rfl K hK
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro G _ _ hn K hK
  have hpgrp : ∀ p m, p.Prime → Nat.card G = p ^ m →
      (¬ K.HasFixedVertex ∨ K.perm.FixExact ((⊤ : Subgroup G) : Set G)) ∧
        (Group.IsSolvable G → K.perm.FixExact ((⊤ : Subgroup G) : Set G)) := by
    intro p m hp hcard
    have : Fact p.Prime := ⟨hp⟩
    have h := K.fixExact_pGroup hcard hK
    exact ⟨Or.inr h, fun _ => h⟩
  by_cases hN : ∃ N : Subgroup G, N.Normal ∧ N ≠ ⊥ ∧ N ≠ ⊤
  · obtain ⟨N, hNn, hNb, hNt⟩ := hN
    have hcardN : Nat.card N < n := by
      rw [← hn, ← Subgroup.card_top (G := G)]
      exact Subgroup.card_lt_of_lt (lt_top_iff_ne_top.mpr hNt)
    have hIHN := ih _ hcardN N rfl (K.res N) hK
    rw [hasFixedVertex_res_iff, fixExact_res_iff] at hIHN
    have hcardQ : Nat.card (G ⧸ N) < n := by
      have h1 := Subgroup.card_mul_index N
      have h2 := (Subgroup.one_lt_card_iff_ne_bot N).mpr hNb
      rw [Subgroup.index_eq_card] at h1
      have hpos : 0 < Nat.card (G ⧸ N) := Nat.card_pos
      rw [← hn, ← h1]
      nlinarith
    rcases hIHN.1 with hempty | hacN
    · refine ⟨Or.inl fun ⟨v, hv⟩ => hempty ⟨v, fun h _ => hv h⟩, fun hsol => ?_⟩
      exact absurd (K.exists_fixed_vertex (hIHN.2 inferInstance)) hempty
    · have hQ := ih _ hcardQ (G ⧸ N) rfl (K.fixSub N) ((K.acyclic_fixSub_iff N).mpr hacN)
      rw [hasFixedVertex_fixSub_iff, fixExact_top_fixSub_iff] at hQ
      exact ⟨hQ.1, fun hsol => hQ.2 inferInstance⟩
  push Not at hN
  by_cases htriv : Nat.card G = 1
  · exact hpgrp 2 0 Nat.prime_two (by rw [htriv, pow_zero])
  have : Nontrivial G := by
    rw [← Finite.one_lt_card_iff_nontrivial]
    have := Nat.card_pos (α := G)
    omega
  have : IsSimpleGroup G := ⟨fun N hN' => by
    by_cases hb : N = ⊥
    · exact Or.inl hb
    · exact Or.inr (hN N hN' hb)⟩
  by_cases hsol : Group.IsSolvable G
  · obtain ⟨p, hp, hcard⟩ := IsSimpleGroup.exists_prime_card_of_isSolvable hsol
    exact hpgrp p 1 hp (by rw [hcard, pow_one])
  refine ⟨?_, fun h => absurd h hsol⟩
  by_cases hemp : K.HasFixedVertex
  swap
  · exact Or.inl hemp
  right
  obtain ⟨v₀, hv₀⟩ := hemp
  have hall : ∀ H : Subgroup G, H ≠ ⊤ → K.perm.FixExact (H : Set G) := by
    intro H hH
    have hcardH : Nat.card H < n := by
      rw [← hn, ← Subgroup.card_top (G := G)]
      exact Subgroup.card_lt_of_lt (lt_top_iff_ne_top.mpr hH)
    have h := (ih _ hcardH H rfl (K.res H) hK).1
    rw [hasFixedVertex_res_iff, fixExact_res_iff] at h
    exact h.resolve_left fun he => he ⟨v₀, fun h _ => hv₀ h⟩
  have hgen : ⨆ H : {H : Subgroup G // H ≠ ⊤}, (H : Subgroup G) = ⊤ := by
    rw [eq_top_iff]
    intro g _
    have hz : Subgroup.zpowers g ≠ ⊤ := by
      intro h
      apply hsol
      refine Group.isSolvable_of_comm fun a b => ?_
      obtain ⟨i, rfl⟩ := Subgroup.mem_zpowers_iff.mp (h ▸ Subgroup.mem_top a)
      obtain ⟨j, rfl⟩ := Subgroup.mem_zpowers_iff.mp (h ▸ Subgroup.mem_top b)
      exact zpow_mul_comm g i j
    exact (le_iSup (fun H : {H : Subgroup G // H ≠ ⊤} => (H : Subgroup G)) ⟨_, hz⟩)
      (Subgroup.mem_zpowers g)
  have : Nonempty {H : Subgroup G // H ≠ ⊤} := ⟨⟨⊥, bot_ne_top⟩⟩
  have hhigh := fun q => K.perm.fixExact_high_of_gen hK K.perm_bounded
    (fun H : {H : Subgroup G // H ≠ ⊤} => (H : Subgroup G)) hgen (fun H => hall H.1 H.2) q
  intro m
  match m with
  | 0 => exact K.exactAt_zero_of_fixed hv₀
  | 1 => exact K.segevCore inferInstance hsol hK hall ⟨v₀, hv₀⟩ hhigh
  | q + 2 => exact hhigh q

end CDCompact.Comb
