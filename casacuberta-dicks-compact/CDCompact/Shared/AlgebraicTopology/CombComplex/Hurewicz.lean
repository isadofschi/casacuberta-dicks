/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.WalkOps
import CDCompact.Shared.AlgebraicTopology.CombComplex.Quot
import CDCompact.Shared.AlgebraicTopology.Smith.Euler

/-!
# Hurewicz in degree 1 and acyclicity from `π₁` and `χ`

For a combinatorial complex `K`:
* the **chain functor** `chainF : FreeGroupoid K.V ⥤ SingleObj (Multiplicative (E →₀ ℤ))` sends an
  edge to its chain. `cch f` is the chain of a morphism, and walks go to their chains
  (`cch_wh`).
* **every 1-cycle is a combination of loop chains**: with paths `P v : v₀ ⟶ v`, a cycle `z` equals
  `Σ z_e · cch(P(src e) ≫ e ≫ P(tgt e)⁻¹)` (`cycle_eq_sum`). No spanning tree is needed.
* if `π₁(K)` is perfect, loop chains are boundaries, so `H₁(K) = 0`.
* `acyclic_of_perfect_of_injective` (any cardinality): a connected complex with perfect `π₁` and
  injective `∂₂` is acyclic.
* `acyclic_of_perfect`: a finite connected complex with perfect `π₁` and `#V - #E + #F = 1` is
  acyclic. `H₂ = 0` comes from rank–nullity.
-/

open CategoryTheory Finsupp Set IsGGraph

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

/-! ### The chain functor -/

/-- Edges to their chains. -/
noncomputable def chainPre : K.V ⥤q SingleObj (Multiplicative (K.E →₀ ℤ)) where
  obj _ := SingleObj.star _
  map f := Multiplicative.ofAdd (single f.1 1)

/-- **The chain functor.** -/
noncomputable def chainF : Quiver.FreeGroupoid K.V ⥤ SingleObj (Multiplicative (K.E →₀ ℤ)) :=
  Quiver.FreeGroupoid.lift K.chainPre

variable {K}

/-- The chain of a morphism of the free groupoid. -/
noncomputable def cch {a b : Quiver.FreeGroupoid K.V} (f : a ⟶ b) : K.E →₀ ℤ :=
  Multiplicative.toAdd (K.chainF.map f : Multiplicative (K.E →₀ ℤ))

lemma cch_comp {a b c : Quiver.FreeGroupoid K.V} (f : a ⟶ b) (g : b ⟶ c) :
    cch (f ≫ g) = cch f + cch g := by
  unfold cch
  rw [Functor.map_comp, SingleObj.comp_as_mul, toAdd_mul, add_comm]

lemma cch_id (a : Quiver.FreeGroupoid K.V) : cch (𝟙 a) = 0 := by
  unfold cch; rw [CategoryTheory.Functor.map_id, SingleObj.id_as_one]; rfl

lemma cch_inv {a b : Quiver.FreeGroupoid K.V} (f : a ⟶ b) : cch (Groupoid.inv f) = -cch f := by
  have h := cch_comp f (Groupoid.inv f)
  rw [Groupoid.comp_inv, cch_id] at h
  exact (neg_eq_of_add_eq_zero_right h.symm).symm

lemma cch_eqToHom {a b : K.V} (h : a = b) : cch (eqToHom (congrArg (vtx K) h)) = 0 := by
  subst h; rw [eqToHom_refl, cch_id]

lemma cch_edge (e : K.E) : cch (edgeHom K e) = single e 1 := by
  have h := Prefunctor.congr_hom (Quiver.FreeGroupoid.lift_spec K.chainPre)
    (⟨e, rfl, rfl⟩ : K.src e ⟶ K.tgt e)
  unfold cch
  have h' : (K.chainF.map (edgeHom K e) : Multiplicative (K.E →₀ ℤ)) =
      Multiplicative.ofAdd (single e 1) := h
  rw [h']; rfl

lemma cch_step (p : K.E × Bool) : cch (stepHom K p) = walkChain [p] := by
  rcases p with ⟨e, b⟩
  cases b
  · show cch (Groupoid.inv (edgeHom K e)) = _
    rw [cch_inv, cch_edge]; simp [walkChain]
  · show cch (edgeHom K e) = _
    rw [cch_edge]; simp [walkChain]

/-- **Walks go to their chains.** -/
lemma cch_wh (l : List (K.E × Bool)) : ∀ (x : K.V) (h : IsWalk K.src K.tgt x l) (y : K.V)
    (hy : walkEnd K.src K.tgt x l = y), cch (K.wh x l h y hy) = walkChain l := by
  induction l with
  | nil =>
    intro x h y hy
    subst hy
    unfold wh
    rw [eqToHom_refl, Category.comp_id]
    exact cch_id _
  | cons p l ih =>
    intro x h y hy
    have h1 : stStart K.src K.tgt p = x := h.1
    subst h1
    rw [wh_cons, cch_comp, cch_step, ih (stEnd K.src K.tgt p) h.2 y hy]
    simp [walkChain]

lemma cch_loop (σ : K.F) : cch (loop K σ) = K.d 3 (single σ 1) := by
  rw [d_three_single, one_smul]
  exact cch_wh _ _ (K.isWalk σ) _ (K.closed σ)

/-- The boundary of the chain of a morphism is the difference of its endpoints. -/
lemma bd_cch {a b : K.V} (f : vtx K a ⟶ vtx K b) :
    CDCompact.Tree.bd K.src K.tgt (cch f) = single b 1 - single a 1 := by
  induction f using Quiver.FreeGroupoid.induction_on with
  | nil x => rw [cch_id, map_zero, sub_self]
  | pos p f ih =>
    obtain ⟨e, rfl, rfl⟩ := f
    rw [cch_comp, map_add, ih]
    change _ + CDCompact.Tree.bd K.src K.tgt (cch (edgeHom K e)) = _
    rw [cch_edge, CDCompact.Tree.bd_single, one_smul]; abel
  | neg p f ih =>
    obtain ⟨e, rfl, rfl⟩ := f
    rw [cch_comp, map_add, ih]
    change _ + CDCompact.Tree.bd K.src K.tgt (cch (Groupoid.inv (edgeHom K e))) = _
    rw [cch_inv, cch_edge, map_neg, CDCompact.Tree.bd_single, one_smul]; abel

/-! ### Loop chains are boundaries when `π₁` is perfect -/

variable (K) in
/-- The boundaries of 2-cells. -/
noncomputable abbrev bdry : Submodule ℤ (K.E →₀ ℤ) := LinearMap.range (K.d 3)

/-- An element of the vertex group as a morphism. -/
abbrev toHom {x : Quiver.FreeGroupoid K.V} (ℓ : EndHom x) : x ⟶ x := ℓ

/-- Loops to their chains modulo boundaries. -/
noncomputable def loopHom (v₀ : K.V) : graphPi1 K v₀ →* Multiplicative ((K.E →₀ ℤ) ⧸ K.bdry) where
  toFun ℓ := Multiplicative.ofAdd (Submodule.Quotient.mk (cch (toHom ℓ)))
  map_one' := by
    have : toHom (1 : graphPi1 K v₀) = 𝟙 (vtx K v₀) := rfl
    show Multiplicative.ofAdd (Submodule.Quotient.mk (cch (toHom (1 : graphPi1 K v₀)))) = 1
    rw [this, cch_id]; rfl
  map_mul' ℓ₁ ℓ₂ := by
    have : toHom (ℓ₁ * ℓ₂) = toHom ℓ₂ ≫ toHom ℓ₁ := rfl
    show Multiplicative.ofAdd (Submodule.Quotient.mk (cch (toHom (ℓ₁ * ℓ₂)))) =
      Multiplicative.ofAdd (Submodule.Quotient.mk (cch (toHom ℓ₁))) *
        Multiplicative.ofAdd (Submodule.Quotient.mk (cch (toHom ℓ₂)))
    rw [this, cch_comp, Submodule.Quotient.mk_add, ofAdd_add, mul_comm]

lemma rels_le_ker (v₀ : K.V) : rels K v₀ ≤ (loopHom v₀).ker := by
  refine Subgroup.normalClosure_le_normal ?_
  rintro r ⟨σ, p, rfl⟩
  refine MonoidHom.mem_ker.mpr ?_
  show Multiplicative.ofAdd (Submodule.Quotient.mk (cch (p ≫ loop K σ ≫ Groupoid.inv p))) = 1
  rw [cch_comp, cch_comp, cch_inv, cch_loop, add_neg_cancel_comm_assoc,
    (Submodule.Quotient.mk_eq_zero _).mpr (LinearMap.mem_range_self _ _)]
  rfl

/-- **Perfect `π₁` ⇒ loop chains are boundaries.** -/
lemma cch_loop_mem (v₀ : K.V) (hperf : commutator (pi1 K v₀) = ⊤)
    (ℓ : vtx K v₀ ⟶ vtx K v₀) : cch ℓ ∈ K.bdry := by
  let ψ := QuotientGroup.lift (rels K v₀) (loopHom v₀) (rels_le_ker v₀)
  have hker : commutator (pi1 K v₀) ≤ ψ.ker := Group.Abelianization.commutator_le_ker ψ
  rw [hperf] at hker
  have h1 : ψ (QuotientGroup.mk (toEnd ℓ)) = 1 := hker (Subgroup.mem_top _)
  rw [QuotientGroup.lift_mk] at h1
  have h2 : (Submodule.Quotient.mk (cch ℓ) : (K.E →₀ ℤ) ⧸ K.bdry) = 0 :=
    congrArg Multiplicative.toAdd h1
  exact (Submodule.Quotient.mk_eq_zero _).mp h2

/-! ### Every cycle is a combination of loop chains -/

variable {v₀ : K.V} (P : ∀ v : K.V, vtx K v₀ ⟶ vtx K v)

/-- **Cycles from loops**: `x = Σ x_e · cch(P(src e) ≫ e ≫ P(tgt e)⁻¹) + Ψ(∂x)`. -/
lemma cycle_eq_sum (x : K.E →₀ ℤ) :
    linearCombination ℤ (fun e => cch (P (K.src e) ≫ edgeHom K e ≫ Groupoid.inv (P (K.tgt e)))) x =
      x + linearCombination ℤ (fun v => -cch (P v)) (CDCompact.Tree.bd K.src K.tgt x) := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb => rw [map_add, map_add, map_add, ha, hb]; abel
  | single e n =>
    rw [linearCombination_single, CDCompact.Tree.bd_single, map_zsmul, map_sub,
      linearCombination_single, linearCombination_single, cch_comp, cch_comp, cch_inv, cch_edge,
      one_smul, one_smul]
    rw [show (single e n : K.E →₀ ℤ) = n • single e (1 : ℤ) by rw [smul_single, smul_eq_mul, mul_one]]
    module


/-! ### Acyclicity -/

/-- **Degree 1.** With paths `P v : v₀ ⟶ v`, a `0`-chain of augmentation `0` is the boundary of
`Σ z_v · cch (P v)`. No finiteness. -/
lemma bd_linearCombination_cch (z : K.V →₀ ℤ) (hz : CDCompact.Tree.aug z = 0) :
    CDCompact.Tree.bd K.src K.tgt (linearCombination ℤ (fun v => cch (P v)) z) = z := by
  have key : ∀ z : K.V →₀ ℤ, CDCompact.Tree.bd K.src K.tgt
      (linearCombination ℤ (fun v => cch (P v)) z) = z - single v₀ (CDCompact.Tree.aug z) := by
    intro z
    induction z using Finsupp.induction_linear with
    | zero => simp
    | add a b ha hb => rw [map_add, map_add, ha, hb, map_add, single_add]; abel
    | single v n =>
      rw [linearCombination_single, map_zsmul, bd_cch, CDCompact.Tree.aug_single]
      simp [smul_sub]
  rw [key, hz, single_zero, sub_zero]

/-- **Degree 2.** In a connected complex with perfect `π₁`, every edge `1`-cycle is a boundary.
No finiteness. -/
lemma mem_bdry_of_bd_eq_zero (v₀ : K.V) (hconn : ∀ v : K.V, Nonempty (vtx K v₀ ⟶ vtx K v))
    (hperf : commutator (pi1 K v₀) = ⊤) (z : K.E →₀ ℤ)
    (hz : CDCompact.Tree.bd K.src K.tgt z = 0) : z ∈ K.bdry := by
  classical
  have := cycle_eq_sum (fun v => (hconn v).some) z
  rw [hz, map_zero, add_zero] at this
  rw [← this, linearCombination_apply]
  exact Submodule.sum_mem _ fun e _ => Submodule.smul_mem _ _ (cch_loop_mem v₀ hperf _)

/-- **A connected complex with perfect `π₁` and injective `∂₂` (`H₂ = 0`) is acyclic**, for any
cardinality of the cell sets. -/
theorem acyclic_of_perfect_of_injective (v₀ : K.V)
    (hconn : ∀ v : K.V, Nonempty (vtx K v₀ ⟶ vtx K v))
    (hperf : commutator (pi1 K v₀) = ⊤) (h3 : Function.Injective (K.d 3)) : K.Acyclic := by
  classical
  intro m z _ hz
  match m with
  | 0 =>
    refine ⟨single v₀ (z PUnit.unit), Submodule.mem_top, ?_⟩
    change K.d 1 _ = z
    rw [d_one_apply]
    ext; simp [CDCompact.Tree.aug]
  | 1 =>
    have hz' : CDCompact.Tree.aug z = 0 := by
      change K.d 1 z = 0 at hz
      rw [d_one_apply, single_eq_zero] at hz
      exact hz
    exact ⟨_, Submodule.mem_top, bd_linearCombination_cch (fun v => (hconn v).some) z hz'⟩
  | 2 =>
    obtain ⟨w, hw⟩ := mem_bdry_of_bd_eq_zero v₀ hconn hperf z hz
    exact ⟨w, Submodule.mem_top, hw⟩
  | 3 =>
    have : z = 0 := h3 (by rw [map_zero]; exact hz)
    exact ⟨0, Submodule.mem_top, by rw [this, map_zero]⟩
  | k + 4 =>
    refine ⟨0, Submodule.mem_top, ?_⟩
    ext x
    exact isEmptyElim (α := PEmpty) x

/-- **A finite connected complex with perfect `π₁` and Euler characteristic `1` is acyclic.**
`H₂ = 0` comes from rank–nullity; then `acyclic_of_perfect_of_injective`. -/
theorem acyclic_of_perfect [Finite K.V] [Finite K.E] [Finite K.F] (v₀ : K.V)
    (hconn : ∀ v : K.V, Nonempty (vtx K v₀ ⟶ vtx K v))
    (hperf : commutator (pi1 K v₀) = ⊤)
    (hχ : (Nat.card K.V : ℤ) - Nat.card K.E + Nat.card K.F = 1) : K.Acyclic := by
  classical
  have : Fintype K.V := Fintype.ofFinite _
  have : Fintype K.E := Fintype.ofFinite _
  have : Fintype K.F := Fintype.ofFinite _
  let d1 : (K.V →₀ ℤ) →ₗ[ℤ] ℤ := CDCompact.Tree.aug
  let d2 : (K.E →₀ ℤ) →ₗ[ℤ] (K.V →₀ ℤ) := CDCompact.Tree.bd K.src K.tgt
  let d3 : (K.F →₀ ℤ) →ₗ[ℤ] (K.E →₀ ℤ) := K.d 3
  have hr1 : LinearMap.range d1 = ⊤ := by
    rw [eq_top_iff]; intro n _
    exact ⟨single v₀ n, by simp [d1]⟩
  have hk1 : LinearMap.ker d1 = LinearMap.range d2 := by
    apply le_antisymm
    · intro z hz
      exact ⟨_, bd_linearCombination_cch (fun v => (hconn v).some) z hz⟩
    · rintro _ ⟨c, rfl⟩
      exact CDCompact.Tree.aug_bd c
  have hk2 : LinearMap.ker d2 = LinearMap.range d3 := by
    apply le_antisymm
    · intro z hz; exact mem_bdry_of_bd_eq_zero v₀ hconn hperf z hz
    · rintro _ ⟨c, rfl⟩; exact K.dd 2 c
  have rn1 := LinearMap.finrank_range_add_finrank_ker d1
  have rn2 := LinearMap.finrank_range_add_finrank_ker d2
  have rn3 := LinearMap.finrank_range_add_finrank_ker d3
  rw [hr1, finrank_top, Module.finrank_self, hk1] at rn1
  rw [hk2] at rn2
  simp only [Module.finrank_finsupp_self, ← Nat.card_eq_fintype_card] at rn1 rn2 rn3
  have hk3 : Module.finrank ℤ (LinearMap.ker d3) = 0 := by omega
  have hk3' : LinearMap.ker d3 = ⊥ := Submodule.finrank_eq_zero.mp hk3
  exact acyclic_of_perfect_of_injective v₀ hconn hperf (LinearMap.ker_eq_bot.mp hk3')

end CDCompact.Comb.CombComplex
