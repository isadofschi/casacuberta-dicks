/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.ConnectStep
import CDCompact.OS.S1.Prop17Iface

/-!
# `ℤ`-freeness of `H_1` of fixed parts

`TorsionFreeFix C H`: an `H`-fixed `1`-cycle `x` such that `n • x` is an `H`-fixed boundary
(`n ≠ 0`) is itself an `H`-fixed boundary. That is, `H_1(C^H)` is torsion-free.
* `torsionFreeFix_of_free`: if the project's homology module `Nerve.Hom` of `C^H` in degree `1` is
  `ℤ`-free, then `TorsionFreeFix` holds.
* `torsionFreeFix_edges`: attaching edges of type `G/H` preserves `TorsionFreeFix`, since the
  `2`-cells are unchanged.
* `free_homC_of_torsionFreeFix`: for a finite complex, `TorsionFreeFix` makes `H_1` of the Weyl
  complex `ℤ`-free (finitely generated and torsion-free over a PID).
-/

open Finsupp MulAction Set CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb

open CDCompact.ChainComplex

namespace CDCompact.OSChain

variable {G : Type} [Group G]

/-- `H_1(C^H)` is torsion-free, stated on chains. -/
def TorsionFreeFix (C : PermComplex.{0} G ℤ) (H : Subgroup G) : Prop :=
  ∀ n : ℤ, n ≠ 0 → ∀ x ∈ C.FixCyc H 2,
    (∃ v ∈ supported ℤ ℤ (C.FixOf (H : Set G) 4), C.d 3 v = n • x) →
      ∃ v ∈ supported ℤ ℤ (C.FixOf (H : Set G) 4), C.d 3 v = x

/-- Freeness of the homology module gives torsion-freeness. -/
theorem torsionFreeFix_of_free {C : PermComplex.{0} G ℤ} {H : Subgroup G}
    (hfree : Module.Free ℤ
      (Nerve.Hom C.d (fun n => supported ℤ ℤ (C.FixOf (H : Set G) n)) 2)) :
    TorsionFreeFix C H := by
  intro n hn x hx ⟨v, hv, hvx⟩
  set P := fun k => supported ℤ ℤ (C.FixOf (H : Set G) k)
  let q : Nerve.Hom C.d P 2 := Submodule.Quotient.mk ⟨x, hx⟩
  have hnq : n • q = 0 := by
    rw [← Submodule.Quotient.mk_smul, Submodule.Quotient.mk_eq_zero]
    exact ⟨v, hv, hvx⟩
  have hq : q = 0 := (smul_eq_zero.mp hnq).resolve_left hn
  rw [Submodule.Quotient.mk_eq_zero] at hq
  obtain ⟨w, hw, hwx⟩ := hq
  exact ⟨w, hw, hwx⟩

section Edges

variable (K : CombComplex G) (H : Subgroup G) (ι : Type) (a b : ι → K.V)
  (ha : ∀ i, ∀ h ∈ H, h • a i = a i) (hb : ∀ i, ∀ h ∈ H, h • b i = b i)

/-- Old edges keep their boundary. -/
lemma d2_edges_inl (x : K.E →₀ ℤ) :
    (attachEdges K H ι a b ha hb).perm.d 2 (mapDomain Sum.inl x) = K.perm.d 2 x := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [mapDomain_add, map_add, map_add, hx, hy]
  | single e n =>
    rw [mapDomain_single]
    show Tree.bd _ _ (single (Sum.inl e) n) = Tree.bd K.src K.tgt (single e n)
    rw [Tree.bd_single, Tree.bd_single]
    rfl

/-- **Attaching edges preserves `TorsionFreeFix`.** -/
theorem torsionFreeFix_edges (htf : TorsionFreeFix K.perm H) :
    TorsionFreeFix (attachEdges K H ι a b ha hb).perm H := by
  intro n hn y hy ⟨v, hv, hvy⟩
  -- `d v` only involves old edges
  have hdv : (attachEdges K H ι a b ha hb).perm.d 3 v = mapDomain Sum.inl (K.perm.d 3 v) :=
    d3_edges K H ι a b ha hb v
  set x := comapDomain Sum.inl y Sum.inl_injective.injOn
  set c := comapDomain Sum.inr y Sum.inr_injective.injOn
  have hsplit : y = mapDomain Sum.inl x + mapDomain Sum.inr c := by
    rw [← sumElim_eq_add, comapDomain_sumElim_comapDomain]
  -- the new part of `n • y` vanishes, hence so does the new part of `y`
  have hc : c = 0 := by
    ext p
    have h1 := congrArg (fun f => f (Sum.inr p)) hvy
    simp only [hdv, Finsupp.smul_apply, smul_eq_mul] at h1
    rw [mapDomain_of_notMem_range _ _ (by simp)] at h1
    have : n * y (Sum.inr p) = 0 := h1.symm
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h hn
    · simpa [c, comapDomain_apply] using h
  rw [hc, mapDomain_zero, add_zero] at hsplit
  have hxfix : x ∈ supported ℤ ℤ (K.perm.FixOf (H : Set G) 3) := by
    rw [mem_supported]
    intro e he
    have hy' : y ∈ supported ℤ ℤ ((attachEdges K H ι a b ha hb).perm.FixOf (H : Set G) 3) := hy.1
    rw [mem_supported] at hy'
    have : Sum.inl e ∈ y.support := by
      rw [Finset.mem_coe, Finsupp.mem_support_iff] at he
      rw [Finsupp.mem_support_iff]
      simpa [x, comapDomain_apply] using he
    intro h hh
    have := hy' this h hh
    exact Sum.inl_injective (by rwa [Sum.smul_inl] at this)
  have hxcyc : K.perm.d 2 x = 0 := by
    have := hy.2
    change (attachEdges K H ι a b ha hb).perm.d 2 y = 0 at this
    rwa [hsplit, d2_edges_inl] at this
  have hnx : K.perm.d 3 v = n • x := by
    apply mapDomain_injective Sum.inl_injective
    rw [← hdv, hvy, hsplit, mapDomain_smul]
  obtain ⟨w, hw, hwx⟩ := htf n hn x ⟨hxfix, hxcyc⟩ ⟨v, hv, hnx⟩
  exact ⟨w, hw, by rw [hsplit, d3_edges, hwx]⟩

end Edges

/-- **`TorsionFreeFix` makes `H_1` of the Weyl complex `ℤ`-free** (finite complexes). -/
theorem free_homC_of_torsionFreeFix [Finite G] {C : PermComplex.{0} G ℤ} (hf : C.IsFin)
    {H : Subgroup G} (htf : TorsionFreeFix C H) :
    Module.Free ℤ (HomC (C.weyl H).dG 3) := by
  haveI := finite_weyl_homC hf H 3
  haveI : Module.Finite ℤ (MonoidAlgebra ℤ (WH H)) := inferInstance
  haveI : Module.Finite ℤ (HomC (C.weyl H).dG 3) :=
    Module.Finite.trans (MonoidAlgebra ℤ (WH H)) _
  haveI : Module.IsTorsionFree ℤ (HomC (C.weyl H).dG 3) := by
    refine ⟨fun n hn q₁ q₂ hq => ?_⟩
    have hn0 : n ≠ 0 := hn.ne_zero
    have h0 : n • (q₁ - q₂) = 0 := by rw [smul_sub]; exact sub_eq_zero.mpr hq
    obtain ⟨x, hx⟩ := cls_surjective (C := C) (H := H) (k := 2) (q₁ - q₂)
    have hnx : cls 2 (n • x) = 0 := by rw [map_zsmul, hx]; exact h0
    obtain ⟨v, hv, hvx⟩ := (cls_eq_zero_iff _).mp hnx
    obtain ⟨w, hw, hwx⟩ := htf n hn0 x.1 x.2 ⟨v, hv, hvx⟩
    have h1 : cls 2 x = 0 := (cls_eq_zero_iff x).mpr ⟨w, hw, hwx⟩
    rw [hx] at h1
    exact sub_eq_zero.mp h1
  exact Module.free_of_finite_type_torsion_free'

end CDCompact.OSChain
