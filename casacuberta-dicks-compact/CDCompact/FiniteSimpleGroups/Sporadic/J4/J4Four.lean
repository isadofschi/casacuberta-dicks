/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.J4.J4Mem
import CDCompact.FiniteSimpleGroups.Sporadic.J4.J4Gen
import CDCompact.FiniteSimpleGroups.Sporadic.J4.J4Inv
import CDCompact.FiniteSimpleGroups.Sporadic.J4.J4Wit1
import CDCompact.FiniteSimpleGroups.Sporadic.J4.J4Wit2
import CDCompact.FiniteSimpleGroups.Sporadic.J4.J4Wit3
import CDCompact.FiniteSimpleGroups.Sporadic.J4.J4Wit4
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup
import CDCompact.FiniteSimpleGroups.WitnessFree.Witness

/-!
# A four-subgroup family for `J₄` ([AS, (6.4)])

`J4 = ⟨J4.a, J4.b⟩ ≤ GL₁₁₂(𝔽₂)`: TauCeti's ATLAS matrix model of the fourth Janko group
(`TauCeti.Sporadic.J4`, onto which the presented carrier maps by `exists_surjective_J4`).

The family is the Ronan–Smith rank-4 `2`-local geometry of [AS, (6.4)]: the members are
`G1 = 2¹¹:M₂₄`, `G2 = C(z) = 2¹⁺¹²·3M₂₂:2`, `G3 = N(V) = 2³⁺¹²·(S₅ × L₃(2))` and
`G4 = 2¹⁰:L₅(2)`, the four maximal `2`-local overgroups of a Borel subgroup. In Lean each member
is *defined* as `K j = ⟨X_k : lab k ≠ j⟩`, where `X` = nine generators of the triple
intersections `H_i` (found and checked in GAP); no order or structure of the members is used. The four conditions:
* `generate`: `a, b` are words in the `X` (`J4Gen`), and `X_k ∈ K j` for `j ≠ lab k`;
* `ne_top`: each `K j` has an invariant violated by `a` or `b` (`J4Inv`);
* `noWitnessFreeQuotient`: each `K j` contains `S ≅ L₃(2)` (an element `c` of order `4` inverted by an
  involution, and an element of order `3`) whose normal closure `H` lies in the normal closures of
  `c²` and of `q`, so `H` dies in every witness-free simple quotient (`killsWitnessFree_of_witness`); `K j` is generated
  by `H` and one element `g` with `g² ∈ H` (for `K3`, `H` also contains the `A₅` of an `S₅`
  complement, by a second witness), so a witness-free simple quotient would have order `≤ 2`
  (`noWitnessFreeQuotient_of_killsWitnessFree`) (`J4Wit1`–`J4Wit4`).

All computations run in `U = (BitMatrix 112)ˣ` by `decide +kernel` (about `4400` packed products
in total); this module transports them to `GL (Fin 112) (ZMod 2)` along the injective `toGL` and
into the subgroup `↥J4`. The other modules are generated data.

## References

* [AS] M. Aschbacher, Y. Segev, *A fixed point theorem for groups acting on finite 2-dimensional
  acyclic simplicial complexes*, Proc. London Math. Soc. (3) 67 (1993), §6.
-/

namespace CDCompact.J4112

open TauCeti TauCeti.Sporadic

/-- `toGL` on the packed units. -/
abbrev φ : U →* GL (Fin 112) (ZMod 2) := BitMatrix.toGL (ZMod 2)

/-- The member `K j` in `GL₁₁₂(𝔽₂)`. -/
def Kp (j : Fin 4) : Subgroup (GL (Fin 112) (ZMod 2)) := (KU j).map φ

theorem Kp_le (j : Fin 4) : Kp j ≤ J4 := map_J4U ▸ Subgroup.map_mono (KU_le_J j)

/-- The four members, as subgroups of the model `J4`. -/
def K (j : Fin 4) : Subgroup J4 := (Kp j).subgroupOf J4

/-- `KU j ≅ K j`. -/
noncomputable def equivK (j : Fin 4) : KU j ≃* K j :=
  ((KU j).equivMapOfInjective φ BitMatrix.toGL_injective).trans
    (Subgroup.subgroupOfEquivOfLe (Kp_le j)).symm

theorem wit (j : Fin 4) : ∃ (H₁ H₂ : Subgroup ↥(KU j)) (g : ↥(KU j)), Witness H₁ ∧ Witness H₂ ∧
    (H₁ ⊔ H₂) ⊔ Subgroup.closure {g} = ⊤ ∧ g ^ 2 ∈ H₁ ⊔ H₂ := by
  fin_cases j
  exacts [W1.wit, W2.wit, W3.wit, W4.wit]

/-- Witness data transported along an isomorphism give no witness-free simple quotient. -/
theorem noWitnessFreeQuotient_of_wit {G G' : Type} [Group G] [Group G'] (e : G ≃* G')
    (h : ∃ (H₁ H₂ : Subgroup G) (g : G), Witness H₁ ∧ Witness H₂ ∧
      (H₁ ⊔ H₂) ⊔ Subgroup.closure {g} = ⊤ ∧ g ^ 2 ∈ H₁ ⊔ H₂) :
    ∀ (N : Subgroup G') [N.Normal], ¬ IsWitnessFreeSimple (G' ⧸ N) := by
  obtain ⟨H₁, H₂, g, ⟨c, t, r, hc, ht, htc, hr, h1, h2⟩, ⟨c', t', r', hc', ht', htc', hr', h1', h2'⟩,
    htop, hg⟩ := h
  have hk : KillsWitnessFree (H₁ ⊔ H₂) :=
    (killsWitnessFree_of_witness H₁ c t r hc ht htc hr h1 h2).sup
      (killsWitnessFree_of_witness H₂ c' t' r' hc' ht' htc' hr' h1' h2')
  refine noWitnessFreeQuotient_of_killsWitnessFree ((H₁ ⊔ H₂).map e.toMonoidHom) (e g) ?_ ?_ ?_
  · rw [show Subgroup.closure {e g} = (Subgroup.closure {g}).map e.toMonoidHom by
      rw [MonoidHom.map_closure, Set.image_singleton]; rfl, ← Subgroup.map_sup, htop,
      Subgroup.map_top_of_surjective _ e.surjective]
  · rw [← map_pow]
    exact Subgroup.mem_map_of_mem _ hg
  · intro Q _ hQ ψ hψ
    rw [Subgroup.map_map]
    exact hk Q hQ (ψ.comp e.toMonoidHom) (hψ.comp e.surjective)

theorem noWitnessFreeQuotient_K (j : Fin 4) : ∀ (N : Subgroup (K j)) [N.Normal], ¬ IsWitnessFreeSimple (K j ⧸ N) :=
  noWitnessFreeQuotient_of_wit (equivK j) (wit j)

theorem K_ne_top (j : Fin 4) : K j ≠ ⊤ := by
  intro h
  have hmem : ∀ (x : U) (hx : φ x ∈ J4), (⟨φ x, hx⟩ : J4) ∈ K j → x ∈ KU j := by
    intro x hx hK
    rw [K, Subgroup.mem_subgroupOf] at hK
    obtain ⟨y, hy, hyx⟩ := hK
    rwa [← BitMatrix.toGL_injective hyx]
  exact KU_ne j ⟨hmem _ J4.a_mem (h ▸ Subgroup.mem_top _), hmem _ J4.b_mem (h ▸ Subgroup.mem_top _)⟩

/-- `SpU` maps into the join of the triple intersections. -/
theorem SpU_le : SpU ≤ ((⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map J4.subtype).comap φ := by
  refine iSup_le fun i x hx ↦ ?_
  have hx' : ∀ j, j ≠ i → x ∈ KU j := fun j hj ↦ Subgroup.mem_iInf.1 (Subgroup.mem_iInf.1 hx j) hj
  have hxJ : φ x ∈ J4 := by
    rw [← map_J4U]
    refine Subgroup.mem_map_of_mem _ (KU_le_J (i + 1) (hx' _ ?_))
    fin_cases i <;> decide
  refine ⟨⟨_, hxJ⟩, Subgroup.mem_iSup_of_mem i (Subgroup.mem_iInf.2 fun j ↦
    Subgroup.mem_iInf.2 fun hj ↦ ?_), rfl⟩
  rw [K, Subgroup.mem_subgroupOf]
  exact ⟨x, hx' j hj, rfl⟩

/-- **The triple intersections generate `J₄`.** -/
theorem generate : (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j) = ⊤ := by
  have hPle : J4 ≤ (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map J4.subtype := by
    refine (le_of_eq J4_def).trans ((Subgroup.closure_le _).2 ?_)
    rintro _ (rfl | rfl)
    · exact SpU_le pA_Sp
    · exact SpU_le pB_Sp
  refine eq_top_iff.2 fun x _ ↦ ?_
  obtain ⟨s, hs, hsx⟩ := hPle x.2
  rwa [show s = x from Subtype.ext hsx] at hs

/-- **`J₄` carries a four-subgroup family** ([AS, (6.4)]): the Ronan–Smith `2`-local geometry
`2¹¹:M₂₄`, `2¹⁺¹²·3M₂₂:2`, `2³⁺¹²·(S₅ × L₃(2))`, `2¹⁰:L₅(2)` in TauCeti's `112`-dimensional
model. -/
noncomputable def fourSubgroupData : FourSubgroupData J4 where
  K := K
  ne_top := K_ne_top
  noWitnessFreeQuotient := noWitnessFreeQuotient_K
  generate := generate

end CDCompact.J4112
