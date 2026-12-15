/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.PermComplex.WeylFacts
import CDCompact.OS.AppC.PropC2SF
import CDCompact.OS.Chain.SylowStep
import CDCompact.OS.S1.Families

/-!
# The hypotheses of [OS02, Prop. 1.7] for Weyl complexes

For a `(G, F)`-complex `C` (`F` separating) whose fixed parts `C^L` are exact for all `L ∈ F` with
`L > H`, the `W`-complex `C.weyl H` (`W = N(H)/H`) satisfies the fixed-point hypotheses of
`OSChain.osProp17Chain`:
* `weyl_fix_exact_or_empty`: every nontrivial `P ≤ W` has an exact or empty fixed part;
* `weyl_fix_pGroup`: every nontrivial `p`-subgroup has an exact fixed part.

Auxiliary lemmas:
* `preimageL P`, the preimage of `P ≤ W` in `G`; `H < preimageL P` for `P ≠ 1`;
* `image_weyl_fixOf`: the `P`-fixed cells of `C.weyl H` are the `preimageL P`-fixed cells of `C`;
* `preimageL_mem_of_pGroup`: a `p`-extension of `H ∈ F` lies in `F` (separation);
* `finite_weyl_homC`: the `ℤ[W]`-homology of a finite complex is finitely generated.
-/

open Finsupp MulAction Set CDCompact.Comb

open CDCompact.ChainComplex

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G] {C : PermComplex.{0} G ℤ} {H : Subgroup G}

/-- The preimage in `G` of a subgroup of `W = N(H)/H`. -/
def preimageL (P : Subgroup (WH H)) : Subgroup G :=
  (P.comap (QuotientGroup.mk' (H.subgroupOf (NH H)))).map (NH H).subtype

lemma preimageL_le_normalizer (P : Subgroup (WH H)) : preimageL P ≤ NH H := by
  rintro _ ⟨n, -, rfl⟩
  exact n.2

lemma le_preimageL (P : Subgroup (WH H)) : H ≤ preimageL P := by
  intro h hh
  refine ⟨⟨h, Subgroup.le_normalizer hh⟩, ?_, rfl⟩
  show QuotientGroup.mk' _ _ ∈ P
  rw [QuotientGroup.mk'_apply, (QuotientGroup.eq_one_iff _).mpr (Subgroup.mem_subgroupOf.mpr hh)]
  exact P.one_mem

lemma lt_preimageL {P : Subgroup (WH H)} (hP : P ≠ ⊥) : H < preimageL P := by
  refine lt_of_le_of_ne (le_preimageL P) fun he => hP ?_
  rw [eq_bot_iff]
  intro w hw
  obtain ⟨n, rfl⟩ := QuotientGroup.mk'_surjective _ w
  have hn : (n : G) ∈ preimageL P := ⟨n, hw, rfl⟩
  have : (n : G) ∈ H := (SetLike.ext_iff.mp he (n : G)).mpr hn
  exact (Subgroup.mem_bot).mpr ((QuotientGroup.eq_one_iff n).mpr (Subgroup.mem_subgroupOf.mpr this))

/-- The `P`-fixed cells of the Weyl complex are the `preimageL P`-fixed cells of `C`. -/
lemma image_weyl_fixOf (P : Subgroup (WH H)) (n : ℕ) :
    Subtype.val '' (C.weyl H).FixOf (P : Set (WH H)) n = C.FixOf (preimageL P : Set G) n := by
  unfold weyl
  rw [image_val_fixOf_fixQ, res_fixOf, preimageL, Subgroup.coe_map]
  rfl

lemma weyl_fixExact_iff' (P : Subgroup (WH H)) :
    (C.weyl H).FixExact (P : Set (WH H)) ↔ C.FixExact (preimageL P : Set G) := by
  rw [weyl_fixExact_iff]
  rfl

/-- The `p`-extension `preimageL P` of `H` is in `F`. -/
lemma preimageL_mem_of_solvable {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hH : H ∈ F)
    (P : Subgroup (WH H)) [Group.IsSolvable P] : preimageL P ∈ F := by
  set L := preimageL P
  have hHL : H ≤ L := le_preimageL P
  have hnorm : (H.subgroupOf L).Normal :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hHL).mpr (preimageL_le_normalizer P)
  -- `ψ : L → W`, `l ↦ [l]`, with kernel `H` and image inside `P`
  let ψ : L →* WH H :=
    (QuotientGroup.mk' (H.subgroupOf (NH H))).comp
      (Subgroup.inclusion (preimageL_le_normalizer P))
  have hker : ψ.ker = H.subgroupOf L := by
    ext l
    rw [MonoidHom.mem_ker, Subgroup.mem_subgroupOf]
    show QuotientGroup.mk' _ (Subgroup.inclusion _ l) = 1 ↔ _
    rw [QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff, Subgroup.mem_subgroupOf]
    rfl
  have hrange : ψ.range ≤ P := by
    rintro _ ⟨l, rfl⟩
    obtain ⟨n, hn, hnl⟩ := l.2
    have : Subgroup.inclusion (preimageL_le_normalizer P) l = n := Subtype.ext hnl.symm
    show QuotientGroup.mk' _ (Subgroup.inclusion _ l) ∈ P
    rw [this]
    exact hn
  haveI : Group.IsSolvable ψ.range :=
    Group.isSolvable_of_isSolvable_injective (f := Subgroup.inclusion hrange)
      (Subgroup.inclusion_injective hrange)
  have hsurj : Function.Surjective
      ((QuotientGroup.quotientMulEquivOfEq hker).toMonoidHom.comp
        (QuotientGroup.quotientKerEquivRange ψ).symm.toMonoidHom) :=
    (QuotientGroup.quotientMulEquivOfEq hker).surjective.comp
      (QuotientGroup.quotientKerEquivRange ψ).symm.surjective
  haveI : Group.IsSolvable (L ⧸ H.subgroupOf L) := Group.isSolvable_of_surjective hsurj
  exact hF.ext_mem H hH L hHL hnorm inferInstance

variable {F : Set (Subgroup G)}

/-- Cells fixed by a subgroup outside `F` do not exist. -/
lemma weyl_fixOf_empty (hF : IsSeparatingFamily F) (hC : C.IsFCx F) {P : Subgroup (WH H)}
    (hP : preimageL P ∉ F) (n : ℕ) : (C.weyl H).FixOf (P : Set (WH H)) (n + 2) = ∅ := by
  refine eq_empty_of_forall_notMem fun s hs => hP ?_
  have hs' : s.1 ∈ C.FixOf (preimageL P : Set G) (n + 2) := by
    rw [← image_weyl_fixOf]; exact ⟨s, hs, rfl⟩
  exact hF.le_mem _ (hC n s.1) _ (mem_fixOf_iff_le.mp hs')

/-- **Fixed parts of nontrivial subgroups of `W` are exact or empty.** -/
theorem weyl_fix_exact_or_empty (hF : IsSeparatingFamily F) (hC : C.IsFCx F)
    (hex : ∀ L ∈ F, H < L → C.FixExact (L : Set G)) (P : Subgroup (WH H)) (hP : P ≠ ⊥) :
    (C.weyl H).FixExact (P : Set (WH H)) ∨ ∀ n, (C.weyl H).FixOf (P : Set (WH H)) (n + 2) = ∅ := by
  by_cases hL : preimageL P ∈ F
  · exact Or.inl ((weyl_fixExact_iff' P).mpr (hex _ hL (lt_preimageL hP)))
  · exact Or.inr (weyl_fixOf_empty hF hC hL)

/-- **Fixed parts of nontrivial `p`-subgroups of `W` are exact.** -/
theorem weyl_fix_pGroup [Finite G] (hF : IsSeparatingFamily F) (hH : H ∈ F)
    (hex : ∀ L ∈ F, H < L → C.FixExact (L : Set G)) (p : ℕ) [Fact p.Prime]
    (P : Subgroup (WH H)) (hp : IsPGroup p P) (hP : P ≠ ⊥) :
    (C.weyl H).FixExact (P : Set (WH H)) := by
  haveI : Group.IsSolvable P := by
    haveI := hp.isNilpotent
    infer_instance
  exact (weyl_fixExact_iff' P).mpr (hex _ (preimageL_mem_of_solvable hF hH P) (lt_preimageL hP))

/-- **The `ℤ[W]`-homology of a finite complex is finitely generated.** -/
theorem finite_weyl_homC [Finite G] (hf : C.IsFin) (H : Subgroup G) (k : ℕ) :
    Module.Finite (MonoidAlgebra ℤ (WH H)) (ChainComplex.HomC (C.weyl H).dG k) := by
  haveI : ∀ n, Finite ((C.weyl H).S n) := weyl_isFin hf H
  haveI : ∀ n, Module.Finite ℤ ((C.weyl H).chG n) := fun n => finite_int_chG (C.weyl H) n
  exact finite_homC (d := (C.weyl H).dG) k

end CDCompact.Smith.PermComplex
