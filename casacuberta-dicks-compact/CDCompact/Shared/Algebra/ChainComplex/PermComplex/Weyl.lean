/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.Smith.PermComplexBasic
import CDCompact.Shared.AlgebraicTopology.CombComplex.Ops

/-!
# Fixed subcomplexes as complexes for quotient groups

* `res K`: the complex with the action restricted to a subgroup `K`.
* `fixQ N` for `N ⊴ G`: the `N`-fixed cells as a `G ⧸ N`-complex. Its `P`-fixed part is the
  `C`-fixed part of the preimage of `P` (`image_val_fixOf_fixQ`), so exactness transfers
  (`fixQ_fixExact_iff`).
* `weyl H := (res (N(H))).fixQ H`: the `H`-fixed subcomplex `C^H` as a complex for
  `W = N(H)/H`, the group acting on `C^H` in [OS02, Prop. 0.2, Prop. 1.7, Prop. 1.8].
-/

open Finsupp MulAction Set CDCompact.Comb

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G] (C : PermComplex.{0} G ℤ)

/-- The complex with the action restricted to `K`. -/
def res (K : Subgroup G) : PermComplex.{0} K ℤ where
  S := C.S
  mulAction _ := inferInstance
  d := C.d
  dd := C.dd
  equivariant n h x := C.equivariant n h x
  stab n h s hs := C.stab n h s hs

lemma res_fixOf (K : Subgroup G) (P : Set K) (n : ℕ) :
    (C.res K).FixOf P n = C.FixOf (Subtype.val '' P) n := by
  ext s
  constructor
  · rintro hs _ ⟨h, hh, rfl⟩
    exact hs h hh
  · intro hs h hh
    exact hs h ⟨h, hh, rfl⟩

section FixQ

variable (N : Subgroup G) [hN : N.Normal]

/-- The `N`-fixed cells are a subcomplex: the boundary of an `N`-fixed chain is `N`-fixed. -/
lemma d_mapDomain_val_mem (n : ℕ) (x : FixT N (C.S (n + 1)) →₀ ℤ) :
    ↑(C.d n (mapDomain Subtype.val x)).support ⊆ range (Subtype.val : FixT N (C.S n) → C.S n) := by
  have hx : mapDomain Subtype.val x ∈ supported ℤ ℤ (C.FixOf (N : Set G) (n + 1)) := by
    refine supported_mono ?_ (mapDomain_mem_image Subtype.val
      (show x ∈ supported ℤ ℤ (univ : Set (FixT N (C.S (n + 1)))) by
        rw [supported_univ]; exact Submodule.mem_top))
    rintro _ ⟨t, -, rfl⟩
    exact t.2
  intro s hs
  exact ⟨⟨s, (mem_supported ℤ _).mp (C.d_mem_fixOf _ hx) hs⟩, rfl⟩

/-- The differential of the fixed part. -/
noncomputable def fixD (n : ℕ) : (FixT N (C.S (n + 1)) →₀ ℤ) →ₗ[ℤ] (FixT N (C.S n) →₀ ℤ) where
  toFun x := comapDomain Subtype.val (C.d n (mapDomain Subtype.val x))
    Subtype.val_injective.injOn
  map_add' x y := by
    ext t; simp [comapDomain_apply, mapDomain_add]
  map_smul' c x := by
    ext t; simp [comapDomain_apply, mapDomain_smul]

lemma mapDomain_fixD (n : ℕ) (x : FixT N (C.S (n + 1)) →₀ ℤ) :
    mapDomain Subtype.val (C.fixD N n x) = C.d n (mapDomain Subtype.val x) :=
  mapDomain_comapDomain Subtype.val Subtype.val_injective _ (C.d_mapDomain_val_mem N n x)

lemma val_injective_mapDomain {T : Type} [MulAction G T] :
    Function.Injective (mapDomain (Subtype.val : FixT N T → T) : (FixT N T →₀ ℤ) → (T →₀ ℤ)) :=
  mapDomain_injective Subtype.val_injective

lemma mapDomain_val_act {T : Type} [MulAction G T] (g : G) (x : FixT N T →₀ ℤ) :
    mapDomain Subtype.val (act ℤ (QuotientGroup.mk g : G ⧸ N) x) =
      act ℤ g (mapDomain Subtype.val x) := by
  simp only [act, lmapDomain_apply, ← mapDomain_comp]
  rfl

/-- **The `N`-fixed part as a `G ⧸ N`-complex.** -/
noncomputable def fixQ : PermComplex.{0} (G ⧸ N) ℤ where
  S n := FixT N (C.S n)
  mulAction n := fixAct (hN := hN) (C.S n)
  d := C.fixD N
  dd n x := by
    apply val_injective_mapDomain N
    rw [mapDomain_fixD, mapDomain_fixD, C.dd, mapDomain_zero]
  equivariant n q x := by
    induction q using QuotientGroup.induction_on with
    | H g =>
      apply val_injective_mapDomain N
      rw [mapDomain_fixD, mapDomain_val_act, C.equivariant, mapDomain_val_act, mapDomain_fixD]
  stab n q s hs := by
    induction q using QuotientGroup.induction_on with
    | H g =>
      have hg : g • s.1 = s.1 := congrArg Subtype.val hs
      have h1 := C.stab n g s.1 hg
      rw [mem_supported] at h1 ⊢
      intro t ht
      have ht' : t.1 ∈ (C.d n (single s.1 1)).support := by
        rw [Finset.mem_coe, Finsupp.mem_support_iff] at ht
        rw [Finsupp.mem_support_iff]
        have := congrArg (fun y => y t.1) (mapDomain_fixD C N n (single s 1))
        simp only [mapDomain_single] at this
        rw [← this]
        rwa [mapDomain_apply_of_injective Subtype.val_injective]
      exact Subtype.ext (h1 ht')

lemma fixQ_d_comm (n : ℕ) (x : FixT N (C.S (n + 1)) →₀ ℤ) :
    C.d n (mapDomain Subtype.val x) = mapDomain Subtype.val ((C.fixQ N).d n x) :=
  (mapDomain_fixD C N n x).symm

/-- The `P`-fixed cells of `fixQ N` are the cells of `C` fixed by the preimage of `P`. -/
lemma image_val_fixOf_fixQ (P : Subgroup (G ⧸ N)) (n : ℕ) :
    Subtype.val '' (C.fixQ N).FixOf (P : Set (G ⧸ N)) n =
      C.FixOf ((P.comap (QuotientGroup.mk' N) : Subgroup G) : Set G) n := by
  ext s
  constructor
  · rintro ⟨t, ht, rfl⟩ g hg
    exact congrArg Subtype.val (ht (QuotientGroup.mk g) hg)
  · intro hs
    have hN' : ∀ n ∈ N, n • s = s := fun n hn => hs n (by
      change (QuotientGroup.mk' N n) ∈ P
      rw [QuotientGroup.mk'_apply]
      rw [(QuotientGroup.eq_one_iff n).mpr hn]
      exact P.one_mem)
    refine ⟨⟨s, hN'⟩, fun q hq => ?_, rfl⟩
    induction q using QuotientGroup.induction_on with
    | H g => exact Subtype.ext (hs g hq)

lemma image_val_univ (n : ℕ) :
    Subtype.val '' (univ : Set (FixT N (C.S n))) = C.FixOf (N : Set G) n := by
  ext s
  exact ⟨fun ⟨t, _, he⟩ => he ▸ t.2, fun hs => ⟨⟨s, hs⟩, trivial, rfl⟩⟩

/-- **Exactness of fixed parts transfers to the quotient complex.** -/
theorem fixQ_fixExact_iff (P : Subgroup (G ⧸ N)) :
    (C.fixQ N).FixExact (P : Set (G ⧸ N)) ↔
      C.FixExact ((P.comap (QuotientGroup.mk' N) : Subgroup G) : Set G) := by
  unfold FixExact
  refine forall_congr' fun m => ?_
  have h := exactAt_iff_of_injective (dA := (C.fixQ N).d) (dB := C.d)
    (fun n => (Subtype.val : FixT N (C.S n) → C.S n)) (fun _ => Subtype.val_injective)
    (fun n x => C.fixQ_d_comm N n x) (fun n => (C.fixQ N).FixOf (P : Set (G ⧸ N)) n) m
  exact h.trans (Iff.of_eq (congrArg (fun Q => ExactAt C.d Q m)
    (funext fun n => congrArg (supported ℤ ℤ) (C.image_val_fixOf_fixQ N P n))))

/-- **The quotient complex is exact iff `C^N` is.** -/
theorem fixQ_exact_iff : (C.fixQ N).Exact ↔ C.FixExact (N : Set G) := by
  unfold Exact FixExact
  refine forall_congr' fun m => ?_
  have h := exactAt_iff_of_injective (dA := (C.fixQ N).d) (dB := C.d)
    (fun n => (Subtype.val : FixT N (C.S n) → C.S n)) (fun _ => Subtype.val_injective)
    (fun n x => C.fixQ_d_comm N n x) (fun _ => univ) m
  simp only [supported_univ] at h
  exact h.trans (Iff.of_eq (congrArg (fun Q => ExactAt C.d Q m)
    (funext fun n => congrArg (supported ℤ ℤ) (C.image_val_univ N n))))

end FixQ

/-! ### The Weyl group complex -/

/-- **`C^H` as a complex for `W = N(H) / H`.** -/
noncomputable def weyl (H : Subgroup G) :
    PermComplex.{0} (Subgroup.normalizer (H : Set G) ⧸ H.subgroupOf (Subgroup.normalizer (H : Set G))) ℤ :=
  (C.res (Subgroup.normalizer (H : Set G))).fixQ (H.subgroupOf (Subgroup.normalizer (H : Set G)))

/-- The `W`-complex is exact iff `C^H` is. -/
theorem weyl_exact_iff (H : Subgroup G) : (C.weyl H).Exact ↔ C.FixExact (H : Set G) := by
  rw [weyl, fixQ_exact_iff]
  unfold FixExact
  have : ((H.subgroupOf (Subgroup.normalizer (H : Set G)) : Subgroup _) : Set _) =
      ({x | (x : G) ∈ H} : Set (Subgroup.normalizer (H : Set G))) := rfl
  refine forall_congr' fun m => ?_
  have hf : ∀ n, (C.res (Subgroup.normalizer (H : Set G))).FixOf
      ((H.subgroupOf (Subgroup.normalizer (H : Set G)) : Subgroup _) : Set _) n =
      C.FixOf (H : Set G) n := by
    intro n
    rw [res_fixOf]
    congr 1
    ext g
    constructor
    · rintro ⟨h, hh, rfl⟩; exact hh
    · intro hg; exact ⟨⟨g, Subgroup.le_normalizer hg⟩, hg, rfl⟩
  simp only [hf]
  rfl

/-- The fixed part of a subgroup `P ≤ W` is the fixed part of its preimage in `N(H)`. -/
theorem weyl_fixExact_iff (H : Subgroup G)
    (P : Subgroup (Subgroup.normalizer (H : Set G) ⧸ H.subgroupOf (Subgroup.normalizer (H : Set G)))) :
    (C.weyl H).FixExact (P : Set _) ↔
      C.FixExact ((P.comap (QuotientGroup.mk' _)).map (Subgroup.normalizer (H : Set G)).subtype :
        Set G) := by
  rw [weyl, fixQ_fixExact_iff]
  unfold FixExact
  refine forall_congr' fun m => ?_
  simp only [res_fixOf, Subgroup.coe_map, Subgroup.coe_subtype]
  exact Iff.rfl

end CDCompact.Smith.PermComplex
