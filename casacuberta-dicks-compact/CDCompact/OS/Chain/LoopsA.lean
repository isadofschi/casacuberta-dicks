/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.KillBasis

/-!
# Attaching loops at an `H`-fixed vertex, part A: cycles

`K₁ = attachLoops K H a v₀` attaches `a` orbits `G/H` of loops at the `H`-fixed vertex `v₀`. In
shifted degree `3` its cells are `K.E ⊕ (G/H × Fin a)`; in all other degrees they are those of
`K`.
* `d2_inl`, `d2_inr`: old edges keep their boundary; loops have boundary `0`.
* `d3_loops`: boundaries of `2`-cells only use old edges.
* `mem_fixCyc_loops_iff`: an `H`-fixed `1`-cycle of `K₁` is an old `H`-fixed cycle plus a
  combination of `H`-fixed loops (`NCells`).
* `zLoop s`: the loop `(H, s)` at `v₀`, an `H`-fixed `1`-cycle.
* `comb_zLoop`: combinations of the loop family are just the loop chains (`mapDomain inr`), so
  the dictionary of `DictBasis` applies to loops.
-/

open Finsupp MulAction Set CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb

namespace CDCompact.OSChain

variable {G : Type} [Group G] (K : CombComplex G) (H : Subgroup G) (a : ℕ) (v₀ : K.V)
  (hv : ∀ h ∈ H, h • v₀ = v₀)

/-- **Loops**: `a` orbits `G/H` of edges from `v₀` to `v₀`. -/
noncomputable abbrev attachLoops : CombComplex G :=
  attachEdges K H (Fin a) (fun _ => v₀) (fun _ => v₀) (fun _ => hv) (fun _ => hv)

/-- Old edges keep their boundary. -/
lemma d2_inl (x : K.E →₀ ℤ) :
    (attachLoops K H a v₀ hv).perm.d 2 (mapDomain Sum.inl x) = K.perm.d 2 x := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [mapDomain_add, map_add, map_add, hx, hy]
  | single e n =>
    rw [mapDomain_single]
    show Tree.bd _ _ (single (Sum.inl e) n) = Tree.bd K.src K.tgt (single e n)
    rw [Tree.bd_single, Tree.bd_single]
    rfl

/-- Loops have zero boundary. -/
lemma d2_inr (c : CosetCell H (Fin a) →₀ ℤ) :
    (attachLoops K H a v₀ hv).perm.d 2 (mapDomain Sum.inr c) = 0 := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [mapDomain_add, map_add, hx, hy, add_zero]
  | single p n =>
    rw [mapDomain_single]
    show Tree.bd _ _ (single (Sum.inr p) n) = 0
    rw [Tree.bd_single]
    show n • (single (p.1.out • v₀) 1 - single (p.1.out • v₀) 1) = 0
    rw [sub_self, smul_zero]

/-- Boundaries of `2`-cells only use old edges. -/
lemma d3_loops (v : K.F →₀ ℤ) :
    (attachLoops K H a v₀ hv).perm.d 3 v = mapDomain Sum.inl (K.perm.d 3 v) := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, hx, hy, map_add, mapDomain_add]
  | single σ n =>
    show (attachLoops K H a v₀ hv).d 3 (single σ n) = mapDomain Sum.inl (K.d 3 (single σ n))
    rw [CombComplex.d_three_single, CombComplex.d_three_single, mapDomain_smul]
    congr 1
    exact walkChain_map' _ _

lemma inl_fixed_iff (e : K.E) :
    (∀ h ∈ (H : Set G), h • (Sum.inl e : K.E ⊕ CosetCell H (Fin a)) = Sum.inl e) ↔
      ∀ h ∈ (H : Set G), h • e = e :=
  forall₂_congr fun h _ => by rw [Sum.smul_inl, Sum.inl.injEq]

lemma inr_fixed_iff [Finite G] (p : CosetCell H (Fin a)) :
    (∀ h ∈ (H : Set G), h • (Sum.inr p : K.E ⊕ CosetCell H (Fin a)) = Sum.inr p) ↔
      p ∈ NCells H (Fin a) := by
  have : (∀ h ∈ (H : Set G), h • (Sum.inr p : K.E ⊕ CosetCell H (Fin a)) = Sum.inr p) ↔
      ∀ h ∈ (H : Set G), h • p.1 = p.1 :=
    forall₂_congr fun h _ => by
      rw [Sum.smul_inr, Sum.inr.injEq]
      exact ⟨fun hh => congrArg Prod.fst hh, fun hh => Prod.ext hh rfl⟩
  rw [this, QuotientGroup.forall_smul_eq_self_iff_out_mem_normalizer]
  rfl

/-- The old part of a chain. -/
noncomputable def oldPart (y : K.E ⊕ CosetCell H (Fin a) →₀ ℤ) : K.E →₀ ℤ :=
  comapDomain Sum.inl y Sum.inl_injective.injOn

/-- The loop part of a chain. -/
noncomputable def loopPart (y : K.E ⊕ CosetCell H (Fin a) →₀ ℤ) : CosetCell H (Fin a) →₀ ℤ :=
  comapDomain Sum.inr y Sum.inr_injective.injOn

lemma split_loops (y : K.E ⊕ CosetCell H (Fin a) →₀ ℤ) :
    y = mapDomain Sum.inl (oldPart K H a y) + mapDomain Sum.inr (loopPart K H a y) := by
  rw [oldPart, loopPart, ← sumElim_eq_add, comapDomain_sumElim_comapDomain]

/-- **`H`-fixed `1`-cycles of `K₁`.** -/
theorem mem_fixCyc_loops_iff [Finite G] (y : K.E ⊕ CosetCell H (Fin a) →₀ ℤ) :
    y ∈ (attachLoops K H a v₀ hv).perm.FixCyc H 2 ↔
      oldPart K H a y ∈ K.perm.FixCyc H 2 ∧ loopPart K H a y ∈ supported ℤ ℤ (NCells H (Fin a)) := by
  have hd : (attachLoops K H a v₀ hv).perm.d 2 y = K.perm.d 2 (oldPart K H a y) := by
    conv_lhs => rw [split_loops K H a y]
    rw [map_add, d2_inl, d2_inr, add_zero]
  constructor
  · rintro ⟨hy, hdy⟩
    have hy' : y ∈ supported ℤ ℤ ((attachLoops K H a v₀ hv).perm.FixOf (H : Set G) 3) := hy
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · show oldPart K H a y ∈ supported ℤ ℤ _
      rw [mem_supported] at hy' ⊢
      intro e he
      have : Sum.inl e ∈ y.support := by
        rw [Finset.mem_coe, Finsupp.mem_support_iff] at he
        rw [Finsupp.mem_support_iff]
        simpa [oldPart, comapDomain_apply] using he
      exact (inl_fixed_iff K H a e).mp (hy' this)
    · show K.perm.d 2 _ = 0
      rw [← hd]; exact hdy
    · show loopPart K H a y ∈ supported ℤ ℤ _
      rw [mem_supported] at hy' ⊢
      intro p hp
      have : Sum.inr p ∈ y.support := by
        rw [Finset.mem_coe, Finsupp.mem_support_iff] at hp
        rw [Finsupp.mem_support_iff]
        simpa [loopPart, comapDomain_apply] using hp
      exact (inr_fixed_iff K H a p).mp (hy' this)
  · classical
    rintro ⟨⟨hx, hdx⟩, hc⟩
    have hx' : oldPart K H a y ∈ supported ℤ ℤ (K.perm.FixOf (H : Set G) 3) := hx
    refine ⟨?_, ?_⟩
    · show y ∈ supported ℤ ℤ _
      rw [split_loops K H a y]
      refine add_mem ?_ ?_
      · rw [mem_supported] at hx' ⊢
        intro t ht
        obtain ⟨e, he, rfl⟩ := Finset.mem_image.mp (mapDomain_support ht)
        exact (inl_fixed_iff K H a e).mpr (hx' he)
      · rw [mem_supported] at hc ⊢
        intro t ht
        obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp (mapDomain_support ht)
        exact (inr_fixed_iff K H a p).mpr (hc hp)
    · show (attachLoops K H a v₀ hv).perm.d 2 y = 0
      rw [hd]; exact hdx

/-- The representative loop `(H, s)`. -/
noncomputable def loopChain (s : Fin a) : K.E ⊕ CosetCell H (Fin a) →₀ ℤ :=
  single (Sum.inr ((QuotientGroup.mk 1 : G ⧸ H), s)) 1

lemma one_coset_mem_NCells (s : Fin a) : ((QuotientGroup.mk 1 : G ⧸ H), s) ∈ NCells H (Fin a) := by
  obtain ⟨h, hh⟩ := QuotientGroup.mk_out_eq_mul (s := H) (1 : G)
  show (QuotientGroup.mk (1 : G) : G ⧸ H).out ∈ NH H
  rw [hh, one_mul]
  exact Subgroup.le_normalizer h.2

/-- The representative loops are `H`-fixed `1`-cycles. -/
noncomputable def zLoop [Finite G] (s : Fin a) : (attachLoops K H a v₀ hv).perm.FixCyc H 2 :=
  ⟨loopChain K H a s, by
    rw [mem_fixCyc_loops_iff]
    refine ⟨?_, ?_⟩
    · have : oldPart K H a (loopChain K H a s) = 0 := by
        ext e; simp [oldPart, loopChain, comapDomain_apply]
      rw [this]; exact zero_mem _
    · have : loopPart K H a (loopChain K H a s) = single ((QuotientGroup.mk 1 : G ⧸ H), s) 1 := by
        ext p
        simp only [loopPart, loopChain, comapDomain_apply]
        exact Finsupp.single_apply_left Sum.inr_injective _ _ _
      rw [this]
      exact single_mem_supported ℤ 1 (one_coset_mem_NCells H a s)⟩

/-- **Combinations of the loop family are the loop chains.** -/
lemma comb_zLoop [Finite G] (c : CosetCell H (Fin a) →₀ ℤ) :
    comb (zLoop K H a v₀ hv) c = mapDomain Sum.inr c := by
  induction c using Finsupp.induction_linear with
  | zero => rw [map_zero, mapDomain_zero]
  | add x y hx hy => rw [map_add, hx, hy, mapDomain_add]
  | single p n =>
    rw [comb_single, mapDomain_single]
    show n • act ℤ p.1.out (loopChain K H a p.2) = _
    rw [loopChain, act_single, smul_single, smul_eq_mul, mul_one]
    congr 1
    show Sum.inr (p.1.out • (QuotientGroup.mk 1 : G ⧸ H), p.2) = Sum.inr p
    congr 1
    refine Prod.ext ?_ rfl
    show ((p.1.out * 1 : G) : G ⧸ H) = p.1
    rw [mul_one, QuotientGroup.out_eq']

end CDCompact.OSChain
