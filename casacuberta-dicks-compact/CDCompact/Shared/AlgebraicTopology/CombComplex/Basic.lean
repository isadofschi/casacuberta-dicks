/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Complex
import CDCompact.Shared.CategoryTheory.EndHom
import CDCompact.Shared.AlgebraicTopology.GCW.Tree.FixedPoint

/-!
# Combinatorial `G`-2-complexes

A **combinatorial `G`-2-complex** `K` (`CombComplex G`) consists of:
* vertices `V`, oriented edges `E` and 2-cells `F`, each a `G`-set;
* equivariant endpoints `src tgt : E → V`;
* for each 2-cell `σ`, an attaching **closed edge walk** `walk σ`, a list of signed edges, based
  at `base σ`. Both are equivariant: `walk (g • σ) = g • walk σ`.

Orientations of edges and 2-cells are `G`-invariant by construction. So no group element
reverses a cell, and a group element fixing a cell fixes its boundary: this is admissibility.

From `K` we build:
* `K.perm : PermComplex G ℤ`: its augmented cellular chain complex, in the shifted indexing of
  `CDCompact.Smith` (`∅, pt, V, E, F, ∅, …`). Acyclicity, fixed subcomplexes, orbit complexes,
  Smith theory, Lefschetz numbers etc. then apply verbatim.
* `K.Acyclic` (`K.perm` is exact) and `K.HasFixedVertex` (`K^G` has a vertex).
* `K.pi1 v₀`: its combinatorial fundamental group, the vertex group of the free groupoid of the
  graph modulo the normal closure of all attaching loops tethered to `v₀`.

The topological bridge (a finite admissible 2-dimensional `G`-CW complex has a model with the same
cellular chains and `π₁`) is a separate step.
-/

open Finsupp CategoryTheory

namespace CDCompact.Comb

/-! ### Walks -/

section Walk

variable {V E : Type} (src tgt : E → V)

/-- The start of a signed edge (`true` = traversed forwards). -/
def stStart (p : E × Bool) : V := if p.2 then src p.1 else tgt p.1
/-- The end of a signed edge. -/
def stEnd (p : E × Bool) : V := if p.2 then tgt p.1 else src p.1

/-- `l` is an edge walk starting at `x`. -/
def IsWalk : V → List (E × Bool) → Prop
  | _, [] => True
  | x, p :: l => stStart src tgt p = x ∧ IsWalk (stEnd src tgt p) l

/-- The end of a walk starting at `x`. -/
def walkEnd : V → List (E × Bool) → V
  | x, [] => x
  | _, p :: l => walkEnd (stEnd src tgt p) l

/-- The `1`-chain of a walk. -/
noncomputable def walkChain : List (E × Bool) → (E →₀ ℤ)
  | [] => 0
  | p :: l => (if p.2 then single p.1 1 else -single p.1 1) + walkChain l

end Walk

/-! ### The structure -/

/-- A combinatorial `G`-2-complex. -/
structure CombComplex (G : Type) [Group G] where
  /-- Vertices. -/
  V : Type
  /-- Oriented edges. -/
  E : Type
  /-- 2-cells. -/
  F : Type
  [actV : MulAction G V]
  [actE : MulAction G E]
  [actF : MulAction G F]
  /-- Sources of edges. -/
  src : E → V
  /-- Targets of edges. -/
  tgt : E → V
  smul_src : ∀ (g : G) (e : E), src (g • e) = g • src e
  smul_tgt : ∀ (g : G) (e : E), tgt (g • e) = g • tgt e
  /-- The base vertex of the attaching walk of a 2-cell. -/
  base : F → V
  /-- The attaching walk of a 2-cell. -/
  walk : F → List (E × Bool)
  isWalk : ∀ σ, IsWalk src tgt (base σ) (walk σ)
  closed : ∀ σ, walkEnd src tgt (base σ) (walk σ) = base σ
  smul_base : ∀ (g : G) (σ : F), base (g • σ) = g • base σ
  smul_walk : ∀ (g : G) (σ : F), walk (g • σ) = (walk σ).map fun p => (g • p.1, p.2)

attribute [instance] CombComplex.actV CombComplex.actE CombComplex.actF

namespace CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

/-! ### Chains -/

lemma bd_walkChain : ∀ (x : K.V) (l : List (K.E × Bool)), IsWalk K.src K.tgt x l →
    CDCompact.Tree.bd K.src K.tgt (walkChain l) = single (walkEnd K.src K.tgt x l) 1 - single x 1
  | x, [], _ => by simp [walkEnd]; rfl
  | x, p :: l, h => by
    simp only [walkChain, map_add, bd_walkChain _ l h.2, walkEnd]
    rcases p with ⟨e, b⟩
    have hx := h.1
    cases b <;> simp_all [stStart, stEnd]

lemma walkChain_map (g : G) : ∀ l : List (K.E × Bool),
    walkChain (l.map fun p => (g • p.1, p.2)) = Smith.act ℤ g (walkChain l)
  | [] => by simp only [List.map_nil, walkChain, map_zero]
  | p :: l => by
    simp only [List.map_cons, walkChain, walkChain_map g l, map_add]
    rcases p with ⟨e, b⟩
    cases b <;> simp [Smith.act_single]

lemma mem_supported_walkChain : ∀ l : List (K.E × Bool),
    walkChain l ∈ supported ℤ ℤ {e | ∃ b, (e, b) ∈ l}
  | [] => zero_mem _
  | p :: l => by
    simp only [walkChain]
    refine add_mem ?_ (supported_mono (show {e | ∃ b, (e, b) ∈ l} ⊆ {e | ∃ b, (e, b) ∈ p :: l}
      from fun e ⟨b, hb⟩ => ⟨b, List.mem_cons_of_mem _ hb⟩) (mem_supported_walkChain l))
    rcases p with ⟨e, b⟩
    have : e ∈ {e' | ∃ b', (e', b') ∈ (e, b) :: l} := ⟨b, List.mem_cons_self⟩
    cases b
    · simpa using neg_mem (single_mem_supported ℤ (1 : ℤ) this)
    · simpa using single_mem_supported ℤ (1 : ℤ) this

/-- The trivial action. -/
@[reducible] def trivAct (T : Type) : MulAction G T where
  smul _ x := x
  one_smul _ := rfl
  mul_smul _ _ _ := rfl

/-- Shifted cells: `∅, pt, V, E, F, ∅, …`. -/
abbrev S : ℕ → Type
  | 0 => PEmpty
  | 1 => PUnit
  | 2 => K.V
  | 3 => K.E
  | 4 => K.F
  | _ + 5 => PEmpty

/-- The actions on shifted cells. -/
@[reducible] def sAct : ∀ n, MulAction G (K.S n)
  | 0 => trivAct PEmpty
  | 1 => trivAct PUnit
  | 2 => K.actV
  | 3 => K.actE
  | 4 => K.actF
  | _ + 5 => trivAct PEmpty

/-- The augmented cellular differential. -/
noncomputable abbrev d : ∀ n, (K.S (n + 1) →₀ ℤ) →ₗ[ℤ] (K.S n →₀ ℤ)
  | 0 => 0
  | 1 => linearCombination ℤ (fun _ => single PUnit.unit 1)
  | 2 => CDCompact.Tree.bd K.src K.tgt
  | 3 => linearCombination ℤ (fun σ => walkChain (K.walk σ))
  | _ + 4 => 0

lemma d_one_apply (z : K.V →₀ ℤ) : K.d 1 z = single PUnit.unit (CDCompact.Tree.aug z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, hx, hy, map_add, single_add]
  | single v n => simp [CDCompact.Tree.aug]

lemma d_three_single (σ : K.F) (c : ℤ) : K.d 3 (single σ c) = c • walkChain (K.walk σ) := by
  change linearCombination ℤ _ (single σ c) = _
  rw [linearCombination_single]

lemma dd : ∀ n (x : K.S (n + 2) →₀ ℤ), K.d n (K.d (n + 1) x) = 0
  | 0, _ => rfl
  | 1, x => by
    change K.d 1 (CDCompact.Tree.bd K.src K.tgt x) = 0
    rw [d_one_apply, CDCompact.Tree.aug_bd, single_zero]
  | 2, x => by
    change CDCompact.Tree.bd K.src K.tgt (K.d 3 x) = 0
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | single σ c =>
      rw [d_three_single, map_zsmul, bd_walkChain K _ _ (K.isWalk σ), K.closed, sub_self,
        smul_zero]
  | 3, x => by
    show K.d 3 (K.d 4 x) = 0
    rw [show K.d 4 x = 0 from rfl, map_zero]
  | _ + 4, _ => by simp

/-- **The augmented cellular chain complex of `K`**, a cellular `G`-chain complex. -/
noncomputable abbrev perm : Smith.PermComplex.{0} G ℤ where
  S := K.S
  mulAction := K.sAct
  d := K.d
  dd := K.dd
  equivariant n h x := by
    let := K.sAct
    match n with
    | 0 => rfl
    | 1 =>
      induction x using Finsupp.induction_linear with
      | zero => simp
      | add x y hx hy => simp only [map_add, hx, hy]
      | single v c =>
        rw [Smith.act_single, d_one_apply, d_one_apply, CDCompact.Tree.aug_single, CDCompact.Tree.aug_single,
          Smith.act_single]
    | 2 =>
      induction x using Finsupp.induction_linear with
      | zero => simp
      | add x y hx hy => simp only [map_add, hx, hy]
      | single e c =>
        change CDCompact.Tree.bd K.src K.tgt (Smith.act ℤ h (single e c)) =
          Smith.act ℤ h (CDCompact.Tree.bd K.src K.tgt (single e c))
        rw [Smith.act_single, CDCompact.Tree.bd_single, CDCompact.Tree.bd_single, map_zsmul, map_sub,
          Smith.act_single, Smith.act_single, K.smul_src, K.smul_tgt]
    | 3 =>
      induction x using Finsupp.induction_linear with
      | zero => simp
      | add x y hx hy => simp only [map_add, hx, hy]
      | single σ c =>
        change K.d 3 (Smith.act ℤ h (single σ c)) = Smith.act ℤ h (K.d 3 (single σ c))
        rw [Smith.act_single, d_three_single, d_three_single, map_zsmul, K.smul_walk,
          walkChain_map]
    | _ + 4 => simp
  stab n h s hs := by
    letI := K.sAct
    match n, s, hs with
    | 0, _, _ => rw [show K.d 0 _ = 0 from rfl]; exact zero_mem _
    | 1, v, _ =>
      rw [d_one_apply, CDCompact.Tree.aug_single]
      exact single_mem_supported ℤ _ (show h • PUnit.unit = PUnit.unit from rfl)
    | 2, e, hs =>
      change CDCompact.Tree.bd K.src K.tgt (single e 1) ∈ _
      have hs' : h • e = e := hs
      rw [CDCompact.Tree.bd_single, one_smul]
      refine sub_mem (single_mem_supported ℤ 1 ?_) (single_mem_supported ℤ 1 ?_)
      · show h • K.tgt e = K.tgt e
        rw [← K.smul_tgt, hs']
      · show h • K.src e = K.src e
        rw [← K.smul_src, hs']
    | 3, σ, hs =>
      have hs' : h • σ = σ := hs
      rw [d_three_single, one_smul]
      have hw : (K.walk σ).map (fun p => (h • p.1, p.2)) = K.walk σ := by
        rw [← K.smul_walk, hs']
      refine supported_mono ?_ (K.mem_supported_walkChain (K.walk σ))
      rintro e ⟨b, hb⟩
      show h • e = e
      have : (h • e, b) ∈ K.walk σ := by
        rw [← hw]; exact List.mem_map_of_mem hb
      obtain ⟨i, hi⟩ := List.mem_iff_getElem.mp hb
      have hlen : i < ((K.walk σ).map fun p => (h • p.1, p.2)).length := by simpa using hi.1
      have := congrArg (fun l => l[i]?) hw
      simp only [List.getElem?_map, List.getElem?_eq_getElem hi.1, Option.map_some] at this
      have h2 := Option.some.inj this
      rw [hi.2] at h2
      exact congrArg Prod.fst h2
    | _ + 4, _, _ => simp

/-- `K` is acyclic: its augmented cellular chain complex is exact. -/
def Acyclic : Prop := K.perm.Exact

/-- `K^G` has a vertex. -/
def HasFixedVertex : Prop := ∃ v : K.V, ∀ g : G, g • v = v

lemma perm_bounded : K.perm.Bounded 5 := fun n hn => by
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 5 := ⟨n - 5, by omega⟩
  exact inferInstanceAs (IsEmpty PEmpty)

lemma perm_h0 : IsEmpty (K.perm.S 0) := inferInstanceAs (IsEmpty PEmpty)

lemma perm_haug (v : K.perm.S 2) : K.perm.d 1 (single v 1) = single PUnit.unit 1 := by
  change K.d 1 (single v 1) = _
  rw [d_one_apply, CDCompact.Tree.aug_single]

lemma perm_hedge (e : K.perm.S 3) : ∃ a b, K.perm.d 2 (single e 1) = single a 1 - single b 1 :=
  ⟨K.tgt e, K.src e, by
    change CDCompact.Tree.bd K.src K.tgt (single e 1) = _
    rw [CDCompact.Tree.bd_single, one_smul]⟩

/-- A fixed vertex from an exact fixed part. -/
lemma exists_fixed_vertex {P : Set G} (h : K.perm.FixExact P) : ∃ v : K.V, ∀ g ∈ P, g • v = v :=
  Smith.PermComplex.exists_fixed_of_fixExact K.perm K.perm_h0 PUnit.unit (fun _ => rfl) h

lemma fixOf_one (P : Set G) : K.perm.FixOf P 1 = Set.univ := by
  ext x; exact ⟨fun _ => trivial, fun _ _ _ => rfl⟩

/-- A `G`-fixed vertex makes the `G`-fixed part exact at the augmentation. -/
lemma exactAt_zero_of_fixed {v : K.V} (hv : ∀ g : G, g • v = v) :
    Smith.ExactAt K.d (fun n => supported ℤ ℤ (K.perm.FixOf ((⊤ : Subgroup G) : Set G) n)) 0 := by
  intro z _ _
  refine ⟨single v (z PUnit.unit), single_mem_supported ℤ _ (fun g _ => hv g), ?_⟩
  change K.d 1 _ = z
  rw [d_one_apply]
  ext; simp [CDCompact.Tree.aug]

lemma stStart_smul (g : G) (p : K.E × Bool) :
    stStart K.src K.tgt (g • p.1, p.2) = g • stStart K.src K.tgt p := by
  rcases p with ⟨y, b⟩
  cases b <;> simp [stStart, K.smul_src, K.smul_tgt]

lemma stEnd_smul (g : G) (p : K.E × Bool) :
    stEnd K.src K.tgt (g • p.1, p.2) = g • stEnd K.src K.tgt p := by
  rcases p with ⟨y, b⟩
  cases b <;> simp [stEnd, K.smul_src, K.smul_tgt]

/-! ### The combinatorial fundamental group -/

/-- The graph of `K` as a quiver. -/
instance quiver : Quiver K.V where
  Hom x y := {e : K.E // K.src e = x ∧ K.tgt e = y}

/-- A vertex as an object of the free groupoid. -/
abbrev vtx (v : K.V) : Quiver.FreeGroupoid K.V := (Quiver.FreeGroupoid.of K.V).obj v

/-- The morphism of the free groupoid traversing an edge. -/
noncomputable abbrev edgeHom (e : K.E) : vtx K (K.src e) ⟶ vtx K (K.tgt e) :=
  (Quiver.FreeGroupoid.of K.V).map (⟨e, rfl, rfl⟩ : K.src e ⟶ K.tgt e)

/-- The morphism of the free groupoid traversing a signed edge. -/
noncomputable def stepHom (p : K.E × Bool) :
    vtx K (stStart K.src K.tgt p) ⟶ vtx K (stEnd K.src K.tgt p) :=
  match p with
  | (e, true) => (Quiver.FreeGroupoid.of K.V).map (⟨e, rfl, rfl⟩ : K.src e ⟶ K.tgt e)
  | (e, false) => Groupoid.inv ((Quiver.FreeGroupoid.of K.V).map
      (⟨e, rfl, rfl⟩ : K.src e ⟶ K.tgt e))

/-- The morphism of a walk. -/
noncomputable def walkHom : ∀ (x : K.V) (l : List (K.E × Bool)), IsWalk K.src K.tgt x l →
    (vtx K x ⟶ vtx K (walkEnd K.src K.tgt x l))
  | x, [], _ => 𝟙 _
  | x, p :: l, h => eqToHom (congrArg (vtx K) h.1.symm) ≫ stepHom K p ≫ walkHom _ l h.2

/-- The attaching loop of a 2-cell. -/
noncomputable def loop (σ : K.F) : vtx K (K.base σ) ⟶ vtx K (K.base σ) :=
  walkHom K (K.base σ) (K.walk σ) (K.isWalk σ) ≫ eqToHom (congrArg (vtx K) (K.closed σ))

/-- The vertex group of the graph at `v₀`. -/
abbrev graphPi1 (v₀ : K.V) := IsGGraph.EndHom (vtx K v₀)

/-- The attaching loops, tethered to `v₀` along all paths. -/
def relSet (v₀ : K.V) : Set (graphPi1 K v₀) :=
  {r | ∃ (σ : K.F) (p : vtx K v₀ ⟶ vtx K (K.base σ)), r = (p ≫ loop K σ ≫ Groupoid.inv p : _)}

/-- **The combinatorial fundamental group of `K` at `v₀`.** -/
abbrev pi1 (v₀ : K.V) := graphPi1 K v₀ ⧸ Subgroup.normalClosure (relSet K v₀)

end CombComplex

end CDCompact.Comb
