/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.WitnessFree.Witness
import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple

/-!
# Groups with no witness-free simple quotient

Tools concluding that no quotient of a group `K` is witness-free simple
(`∀ N ⊴ K, ¬ IsWitnessFreeSimple (K ⧸ N)`):

* `noWitnessFreeQuotient_of_surjective`, `noWitnessFreeQuotient_of_mulEquiv`: transport along
  surjections and isomorphisms;
* `noWitnessFreeQuotient_of_killsWitnessFree_top`: all of `K` is killed;
* `killsWitnessFree_top_of_solvable`: a homomorphism with killed kernel and solvable target
  kills all of `K` (a witness-free simple group is simple and noncommutative);
* `killsWitnessFree_range_of_simple`, `killsWitnessFree_range_alternating`: the image of a simple
  group containing a witness (`c⁴ = 1 ≠ c²`, `t² = 1`, `t c t⁻¹ = c⁻¹`, `r³ = 1 ≠ r`) is killed;
* `noWitnessFreeQuotient_of_isSimpleGroup`, `noWitnessFreeQuotient_of_isSimpleGroup_of_mem`: a
  simple group containing a witness has no witness-free simple quotient;
* `noWitnessFreeQuotient_of_card_lt_60`: a group of order `< 60` has none.
-/

namespace CDCompact

/-- "No witness-free simple quotient" passes to surjective images. -/
theorem noWitnessFreeQuotient_of_surjective {G H : Type} [Group G] [Group H] (f : G →* H)
    (hf : Function.Surjective f)
    (hG : ∀ (N : Subgroup G) [N.Normal], ¬ IsWitnessFreeSimple (G ⧸ N)) :
    ∀ (N : Subgroup H) [N.Normal], ¬ IsWitnessFreeSimple (H ⧸ N) := by
  intro N _ hQ
  let φ : G →* H ⧸ N := (QuotientGroup.mk' N).comp f
  have hφ : Function.Surjective φ := (QuotientGroup.mk'_surjective N).comp hf
  exact hG φ.ker
    (IsWitnessFreeSimple.of_mulEquiv (QuotientGroup.quotientKerEquivOfSurjective φ hφ) hQ)

/-- "No witness-free simple quotient" is invariant under isomorphism. -/
theorem noWitnessFreeQuotient_of_mulEquiv {K K' : Type} [Group K] [Group K'] (e : K ≃* K')
    (hK : ∀ (N : Subgroup K) [N.Normal], ¬ IsWitnessFreeSimple (K ⧸ N)) :
    ∀ (N' : Subgroup K') [N'.Normal], ¬ IsWitnessFreeSimple (K' ⧸ N') :=
  noWitnessFreeQuotient_of_surjective e.toMonoidHom e.surjective hK

/-- A group all of which is killed has no witness-free simple quotient. -/
theorem noWitnessFreeQuotient_of_killsWitnessFree_top {K : Type} [Group K]
    (h : KillsWitnessFree (⊤ : Subgroup K)) :
    ∀ (N : Subgroup K) [N.Normal], ¬ IsWitnessFreeSimple (K ⧸ N) :=
  noWitnessFreeQuotient_of_killsWitnessFree ⊤ 1 (top_sup_eq _) (Subgroup.mem_top _) h

/-- **Solvable top.** If `f : K →* S` has solvable target and killed kernel, all of `K` is
killed. -/
theorem killsWitnessFree_top_of_solvable {K S : Type} [Group K] [Group S] [Group.IsSolvable S]
    (f : K →* S) (hker : KillsWitnessFree f.ker) : KillsWitnessFree (⊤ : Subgroup K) := by
  intro Q _ hQ φ hφ
  exfalso
  have hb := hker Q hQ φ hφ
  have hle : f.ker ≤ φ.ker := fun x hx => by
    rw [MonoidHom.mem_ker, ← Subgroup.mem_bot, ← hb]
    exact Subgroup.mem_map_of_mem φ hx
  have : Group.IsSolvable (K ⧸ f.ker) :=
    Group.isSolvable_of_isSolvable_injective (QuotientGroup.kerLift_injective f)
  have hQs : Group.IsSolvable Q := by
    refine Group.isSolvable_of_surjective (f := QuotientGroup.lift f.ker φ hle) ?_
    intro q
    obtain ⟨x, rfl⟩ := hφ q
    exact ⟨QuotientGroup.mk x, rfl⟩
  have := hQ.isSimpleGroup
  exact hQ.not_commutative (IsSimpleGroup.comm_iff_isSolvable.2 hQs)

/-- **Simple source with a witness.** The image of a simple group containing `c, t, r` with
`c⁴ = 1 ≠ c²`, `t² = 1`, `t c t⁻¹ = c⁻¹`, `r³ = 1 ≠ r` is killed. -/
theorem killsWitnessFree_range_of_simple {A K : Type} [Group A] [Group K] [IsSimpleGroup A]
    (ι : A →* K) (c t r : A) (hc : c ^ 4 = 1) (ht : t ^ 2 = 1) (htc : t * c * t⁻¹ = c⁻¹)
    (hr : r ^ 3 = 1) (hc2 : c ^ 2 ≠ 1) (hr1 : r ≠ 1) : KillsWitnessFree ι.range := by
  have key : ∀ x : A, x ≠ 1 → ι.range ≤ Subgroup.normalClosure {ι x} := by
    intro x hx
    have htop : Subgroup.normalClosure ({x} : Set A) = ⊤ := by
      rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal (Subgroup.normalClosure ({x} : Set A))
        with h | h
      · exact absurd (by rw [← Subgroup.mem_bot, ← h]; exact Subgroup.subset_normalClosure rfl)
          hx
      · exact h
    rw [MonoidHom.range_eq_map, ← htop]
    refine (Subgroup.map_normalClosure_le _ ι).trans ?_
    rw [Set.image_singleton]
  refine killsWitnessFree_of_witness _ (ι c) (ι t) (ι r) (by rw [← map_pow, hc, map_one])
    (by rw [← map_pow, ht, map_one]) (by rw [← map_inv, ← map_mul, ← map_mul, htc, map_inv])
    (by rw [← map_pow, hr, map_one]) ?_ (key _ hr1)
  rw [← map_pow]
  exact key _ hc2

/-- The witness in `A_n` (`n ≥ 5`), from permutation data. -/
theorem killsWitnessFree_range_alternating {n : ℕ} (hn : 5 ≤ n) {K : Type} [Group K]
    (ι : alternatingGroup (Fin n) →* K) (c t r : Equiv.Perm (Fin n))
    (hcA : c ∈ alternatingGroup (Fin n)) (htA : t ∈ alternatingGroup (Fin n))
    (hrA : r ∈ alternatingGroup (Fin n)) (hc : c ^ 4 = 1) (ht : t ^ 2 = 1)
    (htc : t * c * t⁻¹ = c⁻¹) (hr : r ^ 3 = 1) (hc2 : c ^ 2 ≠ 1) (hr1 : r ≠ 1) :
    KillsWitnessFree ι.range := by
  have := alternatingGroup.isSimpleGroup (α := Fin n) (by simpa using hn)
  refine killsWitnessFree_range_of_simple ι ⟨c, hcA⟩ ⟨t, htA⟩ ⟨r, hrA⟩
    (Subtype.ext (by simpa using hc)) (Subtype.ext (by simpa using ht))
    (Subtype.ext (by simpa using htc)) (Subtype.ext (by simpa using hr))
    (fun h => hc2 (by simpa using congrArg Subtype.val h))
    (fun h => hr1 (by simpa using congrArg Subtype.val h))

/-- **A simple group containing a witness** (`c⁴ = 1 ≠ c²`, `t² = 1`, `t c t⁻¹ = c⁻¹`,
`r³ = 1 ≠ r`) has no witness-free simple quotient. -/
theorem noWitnessFreeQuotient_of_isSimpleGroup {K : Type} [Group K] [IsSimpleGroup K]
    (c t r : K) (hc : c ^ 4 = 1) (ht : t ^ 2 = 1) (htc : t * c * t⁻¹ = c⁻¹) (hr : r ^ 3 = 1)
    (hc2 : c ^ 2 ≠ 1) (hr1 : r ≠ 1) :
    ∀ (N : Subgroup K) [N.Normal], ¬ IsWitnessFreeSimple (K ⧸ N) := by
  have h := killsWitnessFree_range_of_simple (MonoidHom.id K) c t r hc ht htc hr hc2 hr1
  rw [MonoidHom.range_eq_top.2 Function.surjective_id] at h
  exact noWitnessFreeQuotient_of_killsWitnessFree_top h

/-- `noWitnessFreeQuotient_of_isSimpleGroup` for a simple subgroup `H`, with the witness given
by elements of the ambient group. -/
theorem noWitnessFreeQuotient_of_isSimpleGroup_of_mem {G : Type} [Group G] {H : Subgroup G}
    [IsSimpleGroup H] {c t r : G} (hcH : c ∈ H) (htH : t ∈ H) (hrH : r ∈ H) (hc : c ^ 4 = 1)
    (ht : t ^ 2 = 1) (htc : t * c * t⁻¹ = c⁻¹) (hr : r ^ 3 = 1) (hc2 : c ^ 2 ≠ 1)
    (hr1 : r ≠ 1) : ∀ (N : Subgroup H) [N.Normal], ¬ IsWitnessFreeSimple (H ⧸ N) :=
  noWitnessFreeQuotient_of_isSimpleGroup ⟨c, hcH⟩ ⟨t, htH⟩ ⟨r, hrH⟩
    (Subtype.ext (by simpa using hc)) (Subtype.ext (by simpa using ht))
    (Subtype.ext (by simpa using htc)) (Subtype.ext (by simpa using hr))
    (fun h => hc2 (by simpa using congrArg Subtype.val h))
    (fun h => hr1 (by simpa using congrArg Subtype.val h))

/-- **A group of order less than `60` has no witness-free simple quotient.** -/
theorem noWitnessFreeQuotient_of_card_lt_60 {K : Type} [Group K] [Finite K]
    (hK : Nat.card K < 60) : ∀ (N : Subgroup K) [N.Normal], ¬ IsWitnessFreeSimple (K ⧸ N) := by
  intro N _ hQ
  have h60 := hQ.sixty_le_card
  have := Nat.le_of_dvd Nat.card_pos (Subgroup.card_quotient_dvd_card N)
  omega

end CDCompact
