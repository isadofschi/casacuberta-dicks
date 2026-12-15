/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.GCW.Tree.FixedPoint
import CDCompact.Shared.AlgebraicTopology.Smith.Theorem
import CDCompact.Shared.AlgebraicTopology.Smith.IntegralFixed
import CDCompact.Shared.AlgebraicTopology.Smith.EdgeBoundary

/-!
# Fixed points of actions on finite `1`-dimensional acyclic CW complexes

**Theorem** (`CDCompact.Smith.fixedSet_nonempty_of_dimOne`). Let a group act admissibly on an
acyclic CW complex of dimension `≤ 1` with finitely many cells. Then it has a fixed point.

The cells form a finite tree in the sense of `CDCompact.Tree.IsTree`:
* vertices are the `0`-cells and edges the `1`-cells;
* the endpoints are read off the boundary columns `δa - δb` (`cellularBoundaryColumn_zero_eq`);
* exactness comes from `exact_cd_iff`.

For the re-chosen characteristic maps the action is orientation preserving, so it commutes with
the endpoint maps. `Tree.IsTree.exists_fixed` gives a fixed `0`-cell, and its point is fixed.
-/

open Set Topology Topology.RelCWComplex TauCeti Finsupp

namespace CDCompact.Smith

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} {G : Type} [Group G]
  [MulAction G C]

lemma single_sub_single_eq {α : Type*} {a b a' b' : α} (hab : a ≠ b)
    (h : single a' (1 : ℤ) - single b' 1 = single a 1 - single b 1) : a' = a ∧ b' = b := by
  classical
  have h1 := congrArg (fun f => f a) h
  have h2 := congrArg (fun f => f b) h
  simp only [Finsupp.sub_apply, single_apply, hab, hab.symm, ite_true, ite_false] at h1 h2
  constructor
  · by_contra h'
    simp only [h', ite_false] at h1
    split_ifs at h1 <;> omega
  · by_contra h'
    simp only [h', ite_false] at h2
    split_ifs at h2 <;> omega

section Generic

variable [CWComplex C]

/-- A fixed `0`-cell for a characteristic-map-equivariant admissible action. -/
theorem exists_fixed_vertex_of_dimOne (hadm : IsAdmissibleAction G C) (hc : CharEquivariant hadm)
    [Finite (cell C 0)] [Finite (cell C 1)] (hdim : DimLE C 1) (hC : IsAcyclic C) :
    ∃ v : cell C 0, ∀ g : G, cellSmul hadm g v = v := by
  classical
  have hex : (cellPermComplex hadm ℤ hc).Exact := (exact_cd_iff ℤ).mpr hC
  have hinj : Function.Injective (cd C ℤ 2) :=
    PermComplex.d_injective_of_isEmpty (D := cellPermComplex hadm ℤ hc) hex (t := 1)
      (hdim 2 (by norm_num))
  choose tgt src hcol using fun e : cell C 1 => cellularBoundaryColumn_zero_eq (Y := C) e
  have hbd : ∀ c, Tree.bd src tgt c = cd C ℤ 2 c := by
    intro c
    induction c using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy]
    | single e n =>
      rw [Tree.bd_single]
      change _ = cd C ℤ 2 (single (e : cS C 3) n)
      rw [cd_succ_succ_single, hcol]
  have hne : ∀ e, tgt e ≠ src e := by
    intro e h
    have h0 : cd C ℤ 2 (single (e : cS C 3) 1) = cd C ℤ 2 0 := by
      rw [cd_succ_succ_single, hcol, h, sub_self, smul_zero, map_zero]
    simpa using congrArg (fun f => f e) (hinj h0)
  have ht : Tree.IsTree src tgt := by
    refine ⟨nonempty_iff_cell_zero.mp hC.1, fun a b h => hinj (by rwa [hbd, hbd] at h), ?_⟩
    intro z hz
    have hd1 : cd C ℤ 1 z = 0 := by
      have : ∀ y : cell C 0 →₀ ℤ, cd C ℤ 1 y = Tree.aug y • single PUnit.unit 1 := by
        intro y
        induction y using Finsupp.induction_linear with
        | zero => simp
        | add x y hx hy => rw [map_add, hx, hy, map_add, add_smul]
        | single v n => rw [cd_one_single, Tree.aug_single, smul_single_one]
      rw [this, hz, zero_smul]
    obtain ⟨w, -, hw⟩ := hex 1 z Submodule.mem_top hd1
    exact ⟨w, by rw [hbd]; exact hw⟩
  let _ := cellAction hadm 0
  let _ := cellAction hadm 1
  have hmap : ∀ (g : G) (e : cell C 1),
      tgt (cellSmul hadm g e) = cellSmul hadm g (tgt e) ∧
        src (cellSmul hadm g e) = cellSmul hadm g (src e) := by
    intro g e
    have h := cellularBoundaryColumn_smul ℤ hc g 0 e
    rw [hcol, hcol, show ∀ a b : cell C 0 →₀ ℤ, mapDomain (cellSmul hadm g) (a - b) =
        mapDomain (cellSmul hadm g) a - mapDomain (cellSmul hadm g) b from
        fun a b => map_sub (mapDomain.addMonoidHom (cellSmul hadm g)) a b,
      mapDomain_single, mapDomain_single] at h
    refine single_sub_single_eq ?_ h
    intro h'
    exact hne e (smul_left_cancel g (show g • tgt e = g • src e from h'))
  obtain ⟨v, hv⟩ := Tree.IsTree.exists_fixed _ ht rfl G (fun g e => (hmap g e).2)
    (fun g e => (hmap g e).1)
  exact ⟨v, hv⟩

/-- The fixed set of the whole group is nonempty. -/
theorem fixedSet_nonempty_of_charEquivariant (hadm : IsAdmissibleAction G C)
    (hc : CharEquivariant hadm) [Finite (cell C 0)] [Finite (cell C 1)] (hdim : DimLE C 1)
    (hC : IsAcyclic C) : (CDCompact.fixedSet (⊤ : Subgroup G) C).Nonempty := by
  obtain ⟨v, hv⟩ := exists_fixed_vertex_of_dimOne hadm hc hdim hC
  obtain ⟨y, hy⟩ := openCell_nonempty (C := C) 0 v
  let x : C := ⟨y, openCell_subset_complex 0 v hy⟩
  refine ⟨y, x, fun g _ => ?_, rfl⟩
  have h := cellSmul_spec hadm g v x hy
  rw [hv g] at h
  have h' : ((g • x : C) : X) ∈ openCell 0 v := h
  rw [openCell_zero_eq_singleton] at h' hy
  exact Subtype.ext (h'.trans hy.symm)

end Generic

section Reoriented

variable [I : CWComplex C] (hadm : IsAdmissibleAction G C)

include hadm in
/-- **Fixed points on finite trees**. An admissible action of
any group on an acyclic CW complex of dimension `≤ 1` with finitely many cells has a fixed
point. -/
theorem fixedSet_nonempty_of_dimOne [Finite (cell C 0)] [Finite (cell C 1)] (hdim : DimLE C 1)
    (hC : IsAcyclic C) : (CDCompact.fixedSet (⊤ : Subgroup G) C).Nonempty :=
  @fixedSet_nonempty_of_charEquivariant X _ _ C G _ _ (reoriented hadm)
    (isAdmissible_reoriented hadm) (charEquivariant_reoriented hadm) ‹_› ‹_› hdim hC

end Reoriented

end CDCompact.Smith
