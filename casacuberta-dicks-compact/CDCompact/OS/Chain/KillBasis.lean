/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.Kill
import CDCompact.Shared.Algebra.ChainComplex.PermComplex.WeylBasis

/-!
# Killing a free `H_1` with `2`-cells along a basis ([OS02, Prop. 0.2(c)], free case)

Let `K` be a combinatorial `G`-2-complex and `H ≤ G`. Suppose `M = H_1(K^H)`, a `ℤ[W]`-module, has
a basis `b`, represented by the chains of `H`-fixed closed walks `γ t`. Attaching one orbit `G/H` of
`2`-cells along each `γ t` makes `K^H` exact, given that the old `K^H` is exact in the other
degrees (`attachCells_fixExact_of_basis`).

* `walkChain_mem_fixCyc`: the chain of an `H`-fixed closed walk is an `H`-fixed `1`-cycle.
* `bL_eq_comb`: the boundary of attached cells is `comb`.
* `mem_newFix_iff_NCells`: the new `H`-fixed cells are `NCells`.
-/

open Finsupp MulAction Set CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb

open CDCompact.ChainComplex

namespace CDCompact.OSChain

variable {G : Type} [Group G] (K : CombComplex G) (H : Subgroup G) (κ : Type) (bs : κ → K.V)
  (γ : κ → List (K.E × Bool)) (hbs : ∀ j, ∀ h ∈ H, h • bs j = bs j)
  (hγ : ∀ j, ∀ p ∈ γ j, ∀ h ∈ H, h • p.1 = p.1)
  (hw : ∀ j, IsWalk K.src K.tgt (bs j) (γ j))
  (hcl : ∀ j, walkEnd K.src K.tgt (bs j) (γ j) = bs j)

include hγ hw hcl in
/-- The chain of an `H`-fixed closed walk is an `H`-fixed `1`-cycle. -/
lemma walkChain_mem_fixCyc (t : κ) : walkChain (γ t) ∈ K.perm.FixCyc H 2 :=
  ⟨zF_mem K H κ γ hγ 3 t, zF_cyc K κ bs γ hw hcl 2 t⟩

/-- The `H`-fixed cycles along the walks. -/
noncomputable def zWalk (t : κ) : K.perm.FixCyc H 2 :=
  ⟨walkChain (γ t), walkChain_mem_fixCyc K H κ bs γ hγ hw hcl t⟩

lemma bL_eq_comb (c : (cellLayer K H κ bs γ hγ hw hcl).N 4 →₀ ℤ) :
    (cellLayer K H κ bs γ hγ hw hcl).bL 3 c = comb (zWalk K H κ bs γ hγ hw hcl) c := rfl

lemma mem_newFix_iff_NCells [Finite G] (y : (cellLayer K H κ bs γ hγ hw hcl).N 4) :
    y ∈ newFix K H κ bs γ hγ hw hcl 4 ↔ (show OrbCell H (fun _ : ℕ => κ) 0 from y) ∈ NCells H κ :=
  mem_newFix_iff K H κ bs γ hγ hw hcl y

lemma newFix_eq_NCells [Finite G] :
    newFix K H κ bs γ hγ hw hcl 4 = (NCells H κ : Set (OrbCell H (fun _ : ℕ => κ) 0)) :=
  Set.ext fun y => mem_newFix_iff_NCells K H κ bs γ hγ hw hcl y

/-- **[OS02, Prop. 0.2(c)], free case.** -/
theorem attachCells_fixExact_of_basis [Finite G]
    (b : Module.Basis κ (MonoidAlgebra ℤ (WH H)) (HomC (K.perm.weyl H).dG 3))
    (hb : ∀ t, cls 2 (zWalk K H κ bs γ hγ hw hcl t) = b t)
    (hother : ∀ m, m ≠ 2 → m ≠ 3 →
      ExactAt K.perm.d (fun n => supported ℤ ℤ (K.perm.FixOf (H : Set G) n)) m)
    (hH2 : ExactAt K.perm.d (fun n => supported ℤ ℤ (K.perm.FixOf (H : Set G) n)) 3) :
    (attachCells K H κ bs γ hbs hγ hw hcl).perm.FixExact (H : Set G) := by
  have hN := newFix_eq_NCells K H κ bs γ hγ hw hcl
  refine attachCells_fixExact_H K H κ bs γ hbs hγ hw hcl hother hH2 (fun x hx hdx => ?_)
    (fun c hc v hv hcv => ?_)
  · obtain ⟨c, hc, v, hv, hvc⟩ :=
      span_of_basis (zWalk K H κ bs γ hγ hw hcl) b hb ⟨x, hx, hdx⟩
    exact ⟨v, hv, c, by rw [hN]; exact hc, hvc⟩
  · rw [hN] at hc
    exact ind_of_basis (zWalk K H κ bs γ hγ hw hcl) b hb hc hv hcv

end CDCompact.OSChain
