/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.WitnessFree.AbelianLayer

/-!
# Tools for killing subgroups in witness-free simple quotients

Definitions shared by the matrix-model certificates of the sporadic four-subgroup
families (`Sporadic/Th`, `Sporadic/ONan`). The members are subgroups `K` of an ambient group `G`
(a group of packed invertible matrices), and the certificates are statements about elements of
`G` that are transported into `↥K`.

## Main declarations

* `Witness`, `KillTop`: the data of `killsWitnessFree_of_witness` and of
  `noWitnessFreeQuotient_of_killsWitnessFree₂`.
* `noWitnessFreeQuotient_of_killTop`: a `KillTop` group has no witness-free simple quotient, also
  after an isomorphism.
-/

namespace CDCompact

/-- The data of `killsWitnessFree_of_witness`: `H` lies in the normal closures of `c²` and of `r`,
where `c⁴ = 1`, the involution `t` inverts `c`, and `r³ = 1`. -/
def Witness {K : Type} [Group K] (H : Subgroup K) : Prop :=
  ∃ c t r : K, c ^ 4 = 1 ∧ t ^ 2 = 1 ∧ t * c * t⁻¹ = c⁻¹ ∧ r ^ 3 = 1 ∧
    H ≤ Subgroup.normalClosure {c ^ 2} ∧ H ≤ Subgroup.normalClosure {r}

/-- The data of `noWitnessFreeQuotient_of_killsWitnessFree₂`: a killed `H` and a metacyclic top
`⟨x, y⟩` (`x^m, y^n, y x y⁻¹ x^{-k} ∈ H`, `m n < 60`). -/
def KillTop (K : Type) [Group K] : Prop :=
  ∃ (H : Subgroup K) (x y : K) (m n k : ℕ), KillsWitnessFree H ∧ H ⊔ Subgroup.closure {x, y} = ⊤ ∧
    x ^ m ∈ H ∧ y ^ n ∈ H ∧ y * x * y⁻¹ * (x ^ k)⁻¹ ∈ H ∧ m * n < 60 ∧ 0 < m ∧ 0 < n

theorem Witness.killsWitnessFree {K : Type} [Group K] {H : Subgroup K} (h : Witness H) :
    KillsWitnessFree H := by
  obtain ⟨c, t, r, hc, ht, htc, hr, h1, h2⟩ := h
  exact killsWitnessFree_of_witness H c t r hc ht htc hr h1 h2

/-- A group all of which is killed has no witness-free simple quotient (top `x = y = 1`). -/
theorem killTop_of_killsWitnessFree_top {K : Type} [Group K]
    (h : KillsWitnessFree (⊤ : Subgroup K)) :
    KillTop K :=
  ⟨⊤, 1, 1, 1, 1, 0, h, top_sup_eq _, Subgroup.mem_top _, Subgroup.mem_top _, Subgroup.mem_top _,
    by decide, by decide, by decide⟩

theorem killsWitnessFree_bot {K : Type} [Group K] : KillsWitnessFree (⊥ : Subgroup K) :=
  fun _ _ _ φ _ ↦ Subgroup.map_bot φ

/-- A killed subgroup with a metacyclic top, transported along an isomorphism, gives no witness-free
simple quotient. -/
theorem noWitnessFreeQuotient_of_killTop {G G' : Type} [Group G] [Group G'] (e : G ≃* G')
    (h : KillTop G) : ∀ (N : Subgroup G') [N.Normal], ¬ IsWitnessFreeSimple (G' ⧸ N) := by
  obtain ⟨H, x, y, m, n, k, hk, htop, hx, hy, hyx, hmn, hm, hn⟩ := h
  refine noWitnessFreeQuotient_of_killsWitnessFree₂ (k := k) (H.map e.toMonoidHom) (e x) (e y)
    ?_ ?_ ?_ ?_ hmn hm hn ?_
  · rw [show Subgroup.closure {e x, e y} = (Subgroup.closure {x, y}).map e.toMonoidHom by
      rw [MonoidHom.map_closure, Set.image_pair]; rfl, ← Subgroup.map_sup, htop,
      Subgroup.map_top_of_surjective _ e.surjective]
  · rw [← map_pow]
    exact Subgroup.mem_map_of_mem _ hx
  · rw [← map_pow]
    exact Subgroup.mem_map_of_mem _ hy
  · rw [show e y * e x * (e y)⁻¹ * (e x ^ k)⁻¹ = e.toMonoidHom (y * x * y⁻¹ * (x ^ k)⁻¹) by simp]
    exact Subgroup.mem_map_of_mem _ hyx
  · intro Q _ hQ ψ hψ
    rw [Subgroup.map_map]
    exact hk Q hQ (ψ.comp e.toMonoidHom) (hψ.comp e.surjective)

end CDCompact
