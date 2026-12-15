/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.GroupAction.Basic
import Mathlib.Algebra.Group.Subgroup.Finite
import Mathlib.Algebra.Group.Subgroup.Pointwise
import Mathlib.Order.WellFounded
import Mathlib.Logic.Relation
import CDCompact.Shared.GroupTheory.GroupAction.Basic

/-!
# The combinatorial core of [SC25, Lemma 3.7]

A finite group `G` acts on a graph with vertices `V`, edges `E`, and equivariant endpoint maps
`s t : E → V`.  `G_x` denotes a stabilizer.  Three hypotheses replace the topology:

* `FixedConnected` — for every subgroup `H`, any two `H`-fixed vertices are joined by a path of
  `H`-fixed edges.  (For `X` acyclic 2-dimensional, `X^H` is acyclic or empty by Segev's theorem
  [OS02, Thm. 4.1], hence connected, and `X^H` is a subcomplex.)
* `NormalizerFixes` — for a vertex `u` and `g ∈ N_G(G_u)`, some vertex is fixed by `G_u` and by
  `g`.  (`⟨G_u, g⟩ / G_u` is cyclic and acts on the acyclic `X^{G_u}`, so it has a fixed point by
  Lefschetz.)
* `NoForestEdges` — an edge whose endpoints lie in different orbits has stabilizer different from
  both endpoint stabilizers.  (Otherwise `G · e` is a disjoint union of stars, a forest; so this
  follows from `X⁽¹⁾` reduced, by the forest criterion `forestCriterion`.)

**Theorem** (`stab_le_stab_imp_eq`): stabilizers of distinct vertices are not comparable.

The proof is [SC25]'s:
1. every vertex stabilizer is maximal among vertex stabilizers;
2. two vertices with equal stabilizer `H` are joined in `X^H` by an edge with equal stabilizers,
   and Lefschetz rules out its endpoints being in the same orbit.

## Source

The argument of [SC25, Lemma 3.7], isolated as a statement about `G`-graphs.
-/

namespace CDCompact.IncomparableStabilizers

open MulAction

variable {G V E : Type*} [Group G] [MulAction G V] [MulAction G E]
variable (s t : E → V)

/-- `a` and `b` are joined by an `H`-fixed edge. -/
def Adj (H : Subgroup G) (a b : V) : Prop :=
  ∃ e : E, (∀ h ∈ H, h • e = e) ∧ ((s e = a ∧ t e = b) ∨ (s e = b ∧ t e = a))

/-- Fixed subgraphs are connected. -/
def FixedConnected : Prop :=
  ∀ (H : Subgroup G) (u v : V), H ≤ stabilizer G u → H ≤ stabilizer G v →
    Relation.ReflTransGen (Adj s t H) u v

/-- Elements normalizing a vertex stabilizer fix a vertex together with it. -/
def NormalizerFixes (G V : Type*) [Group G] [MulAction G V] : Prop :=
  ∀ (u : V) (g : G), g ∈ Subgroup.normalizer (stabilizer G u : Set G) →
    ∃ w : V, stabilizer G u ≤ stabilizer G w ∧ g • w = w

/-- No edge orbit is a "star forest". -/
def NoForestEdges : Prop :=
  ∀ e : E, (¬ ∃ g : G, g • s e = t e) →
    stabilizer G e ≠ stabilizer G (s e) ∧ stabilizer G e ≠ stabilizer G (t e)

/-- `G_x` is maximal among vertex stabilizers. -/
def MaxStab (G : Type*) {V : Type*} [Group G] [MulAction G V] (x : V) : Prop :=
  ∀ y : V, stabilizer G x ≤ stabilizer G y → stabilizer G y ≤ stabilizer G x

variable {s t}

theorem maxStab_smul {x : V} (hx : MaxStab G x) (g : G) : MaxStab G (g • x) := by
  intro y hy k hk
  rw [mem_stabilizer_smul_iff]
  have h1 : stabilizer G x ≤ stabilizer G (g⁻¹ • y) := by
    intro h hh
    rw [mem_stabilizer_smul_iff, inv_inv]
    apply hy
    rw [mem_stabilizer_smul_iff]
    simpa [mul_assoc] using hh
  apply hx _ h1
  rw [mem_stabilizer_smul_iff, inv_inv]
  simpa [mul_assoc] using hk

theorem maxStab_smul_iff (x : V) (g : G) : MaxStab G (g • x) ↔ MaxStab G x :=
  ⟨fun h => by simpa using maxStab_smul h g⁻¹, fun h => maxStab_smul h g⟩

/-- Along a path from a point outside `P` to a point in `P` there is an edge leaving `P`. -/
theorem exists_crossing {R : V → V → Prop} {P : V → Prop} {a b : V}
    (h : Relation.ReflTransGen R a b) (ha : ¬ P a) (hb : P b) :
    ∃ x y, R x y ∧ ¬ P x ∧ P y := by
  induction h with
  | refl => exact absurd hb ha
  | tail _ hyz ih =>
    rename_i y z _
    by_cases hy : P y
    · exact ih hy
    · exact ⟨y, z, hyz, hy, hb⟩

omit [MulAction G V] in
theorem adj_fixed {H : Subgroup G} {a b : V}
    (h : Adj s t H a b) :
    ∃ e : E, H ≤ stabilizer G e ∧ ((s e = a ∧ t e = b) ∨ (s e = b ∧ t e = a)) :=
  let ⟨e, he, hab⟩ := h
  ⟨e, fun h hh => mem_stabilizer_iff.mpr (he h hh), hab⟩

variable [Finite G]

theorem exists_maxStab_above (x : V) : ∃ w : V, stabilizer G x ≤ stabilizer G w ∧ MaxStab G w := by
  induction x using (wellFounded_gt_stabilizer G V).induction with
  | _ x ih =>
    by_cases hx : MaxStab G x
    · exact ⟨x, le_rfl, hx⟩
    · simp only [MaxStab, not_forall] at hx
      obtain ⟨y, hxy, hyx⟩ := hx
      obtain ⟨w, hyw, hw⟩ := ih y (lt_of_le_not_ge hxy hyx)
      exact ⟨w, hxy.trans hyw, hw⟩

theorem exists_maximal_nonMax (x : V) (hx : ¬ MaxStab G x) :
    ∃ v : V, ¬ MaxStab G v ∧ ∀ y : V, ¬ MaxStab G y → stabilizer G v ≤ stabilizer G y →
      stabilizer G y ≤ stabilizer G v := by
  induction x using (wellFounded_gt_stabilizer G V).induction with
  | _ x ih =>
    by_cases h : ∀ y : V, ¬ MaxStab G y → stabilizer G x ≤ stabilizer G y →
        stabilizer G y ≤ stabilizer G x
    · exact ⟨x, hx, h⟩
    · simp only [not_forall] at h
      obtain ⟨y, hy, hxy, hyx⟩ := h
      exact ih y (lt_of_le_not_ge hxy hyx) hy

/-- **Combinatorial core of [SC25, Lemma 3.7]**: stabilizers of distinct vertices are not
comparable. -/
theorem stab_le_stab_imp_eq (hs : ∀ (g : G) e, s (g • e) = g • s e)
    (ht : ∀ (g : G) e, t (g • e) = g • t e) (hC : FixedConnected (G := G) s t)
    (hL : NormalizerFixes G V) (hR : NoForestEdges (G := G) s t) (u v : V)
    (huv : stabilizer G u ≤ stabilizer G v) : u = v := by
  -- Step 1: every vertex stabilizer is maximal.
  have hmax : ∀ x : V, MaxStab G x := by
    by_contra hcon
    push Not at hcon
    obtain ⟨x, hx⟩ := hcon
    obtain ⟨v, hv, hvmax⟩ := exists_maximal_nonMax x hx
    obtain ⟨w, hvw, hw⟩ := exists_maxStab_above (G := G) v
    have hpath := hC (stabilizer G v) v w le_rfl hvw
    obtain ⟨a, b, hab, ha, hb⟩ := exists_crossing (P := MaxStab G) hpath hv hw
    obtain ⟨e, he, hends⟩ := adj_fixed hab
    have hes := stabilizer_le_stabilizer_of_map_smul s hs e
    have het := stabilizer_le_stabilizer_of_map_smul t ht e
    -- `G_a = G_v = G_e`
    have hva : stabilizer G v ≤ stabilizer G a := by
      rcases hends with ⟨rfl, -⟩ | ⟨-, rfl⟩
      · exact he.trans hes
      · exact he.trans het
    have hav : stabilizer G a ≤ stabilizer G v := hvmax a ha hva
    have hea : stabilizer G e = stabilizer G a := by
      refine le_antisymm ?_ (hav.trans he)
      rcases hends with ⟨rfl, -⟩ | ⟨-, rfl⟩
      · exact hes
      · exact het
    -- the endpoints are in different orbits, since exactly one is maximal
    have horb : ¬ ∃ g : G, g • s e = t e := by
      rintro ⟨g, hg⟩
      rcases hends with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact ha ((maxStab_smul_iff (s e) g).mp (hg ▸ hb))
      · exact ha (hg ▸ maxStab_smul hb g)
    obtain ⟨h1, h2⟩ := hR e horb
    rcases hends with ⟨rfl, -⟩ | ⟨-, rfl⟩
    · exact h1 hea
    · exact h2 hea
  -- Step 2: equal stabilizers force equal vertices.
  have hvu : stabilizer G v ≤ stabilizer G u := hmax u v huv
  by_contra hne
  have hpath := hC (stabilizer G u) u v le_rfl huv
  obtain ⟨a, b, hab, ha, hb⟩ := exists_crossing (P := fun x => x ≠ u) hpath (by simp) (Ne.symm hne)
  simp only [not_not] at ha
  subst ha
  obtain ⟨e, he, hends⟩ := adj_fixed hab
  have hes := stabilizer_le_stabilizer_of_map_smul s hs e
  have het := stabilizer_le_stabilizer_of_map_smul t ht e
  have hbu : stabilizer G a ≤ stabilizer G b := by
    rcases hends with ⟨-, rfl⟩ | ⟨rfl, -⟩
    · exact he.trans het
    · exact he.trans hes
  have hba : stabilizer G b ≤ stabilizer G a := hmax a b hbu
  have hea : stabilizer G e = stabilizer G a := by
    refine le_antisymm ?_ he
    rcases hends with ⟨rfl, -⟩ | ⟨-, rfl⟩
    · exact hes
    · exact het
  by_cases horb : ∃ g : G, g • s e = t e
  · -- some `g` carries `a` to `b`
    obtain ⟨g, hg⟩ : ∃ g : G, g • a = b := by
      obtain ⟨g, hg⟩ := horb
      rcases hends with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
      · exact ⟨g, hg⟩
      · exact ⟨g⁻¹, by rw [← hg, inv_smul_smul]⟩
    have hgN : g ∈ Subgroup.normalizer (stabilizer G a : Set G) := by
      rw [Subgroup.mem_normalizer_iff]
      intro h
      have hstab : stabilizer G (g • a) = stabilizer G a := by
        rw [hg]; exact le_antisymm hba hbu
      constructor
      · intro hh
        have : g * h * g⁻¹ ∈ stabilizer G (g • a) := by
          rw [mem_stabilizer_smul_iff]; simpa [mul_assoc] using hh
        rwa [hstab] at this
      · intro hh
        rw [← hstab, mem_stabilizer_smul_iff] at hh
        simpa [mul_assoc] using hh
    obtain ⟨w, haw, hgw⟩ := hL a g hgN
    have hga : g ∈ stabilizer G a := hmax a w haw (mem_stabilizer_iff.mpr hgw)
    apply hb
    rw [← hg, mem_stabilizer_iff.mp hga]
  · obtain ⟨h1, h2⟩ := hR e horb
    rcases hends with ⟨rfl, -⟩ | ⟨-, rfl⟩
    · exact h1 hea
    · exact h2 hea

end CDCompact.IncomparableStabilizers
