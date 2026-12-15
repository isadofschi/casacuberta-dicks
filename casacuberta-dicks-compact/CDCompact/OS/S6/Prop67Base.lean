/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Prop64Restrict
import CDCompact.OS.S6.Lemma63Main
import CDCompact.FiniteSimpleGroups.RankOne.Prop67Arith

/-!
# Subfield subgroups of `²G₂(q)` lie in every separating family in `𝒰` ([OS02, proof of 6.7])

The "minimal counterexample" step of [OS02, Prop. 6.7], as an induction on `m`.

* `base_M5_zero`: `²G₂(3) ≅ PΓL₂(8)` (`ReeRep.pgaml_aut`) has no separating family in `𝒰`:
  every separating family of it is `SLV` (a nonsolvable member would contain `L₂(8)`, and then
  `G ∈ F` as `G/L₂(8) ≅ C₃`), and `(PΓL₂(8), SLV) ∉ 𝒰` is [OS02, Lemma 6.3] (`osLemma63Perm`).
* `mem_of_M5`: if `(G, F) ∈ 𝒰` and the statement holds for `²G₂(3^(2j+1))`, `j < m`, then every
  subgroup `M` of subfield type (`IsReeSubfieldType`) lies in `F`: otherwise `F ∩ 𝒮(M)` is a
  separating family of `M ≅ ²G₂(q₀)` in `𝒰` (restriction `inUPerm_famRes`, transport
  `inUPerm_famEquiv`).
-/

open TauCeti CDCompact.OS5

namespace CDCompact.RankOne.Ree67

variable {G : Type} [Group G] [Finite G] {m : ℕ}

/-- `G/L` is solvable for the data of [OS02, Lemma 6.3]. -/
lemma L2FieldAutData.quot_solvable {H : Type} [Group H] {p k : ℕ} [Fact p.Prime]
    (A : L2FieldAutData H p k) :
    haveI := A.L_normal
    Group.IsSolvable (H ⧸ A.L) := by
  haveI := A.L_normal
  have hAs : Group.IsSolvable A.A := by
    haveI : Finite A.A := Nat.finite_of_card_ne_zero (by rw [A.card_A]; exact A.r_prime.ne_zero)
    exact Group.isSolvable_of_prime_card (by rw [A.card_A]; exact A.r_prime)
  let f : A.A →* H ⧸ A.L := (QuotientGroup.mk' A.L).comp A.A.subtype
  have hf : Function.Surjective f := by
    intro y
    induction y using QuotientGroup.induction_on with
    | H g =>
      have hg : g ∈ ((A.L ⊔ A.A : Subgroup H) : Set H) := by rw [A.L_sup_A]; trivial
      rw [Subgroup.normal_mul] at hg
      obtain ⟨l, hl, a, ha, rfl⟩ := hg
      refine ⟨⟨a, ha⟩, ?_⟩
      simp only [f, MonoidHom.comp_apply, Subgroup.coe_subtype, QuotientGroup.mk'_apply]
      rw [QuotientGroup.mk_mul, (QuotientGroup.eq_one_iff l).mpr hl, one_mul]
  exact solvable_of_surjective hf

/-- **`²G₂(3) ≅ PΓL₂(8)`**: no separating family is in `𝒰` ([OS02, proof of Prop. 6.7], via
[OS02, Lemma 6.3]). -/
theorem base_M5_zero (D : ReeData G m) {M : Subgroup G} (h0 : ReePGaml28 M)
    (F : Set (Subgroup M)) (hF : IsSeparatingFamily F) :
    ¬ OSChain.InUPerm M F := by
  obtain ⟨A, hA⟩ := D.rep.pgaml_aut M h0
  haveI := A.L_normal
  have hq := Ree67.L2FieldAutData.quot_solvable A
  have hFS : F = SLV M := by
    ext H
    constructor
    · intro hH
      by_contra hns
      exact hF.top_notMem (top_mem_of_quot hF hq (hF.le_mem H hH _ (hA H hns)))
    · intro hs
      exact mem_of_solvable hF H hs
  rw [hFS]
  exact osLemma63Perm.1 _ 2 3 A

/-- The index of `²G₂(3^(2j+1))` is valid for `j ≥ 1`. -/
lemma reeG2_valid {j : ℕ} (hj : 1 ≤ j) : (LieTypeIndex.reeG2 j).Valid := by
  simp only [LieTypeIndex.valid_iff, LieTypeIndex.inStandardRange_iff,
    LieTypeIndex.isDuplicateRepresentative_iff]
  exact ⟨hj, not_false⟩

/-- Induction hypothesis of [OS02, Prop. 6.7]. -/
def ReeIH (m : ℕ) : Prop :=
  ∀ j < m, ∀ (hv : (LieTypeIndex.reeG2 j).Valid) (F : Set (Subgroup (ReeGroup j hv))),
    IsSeparatingFamily F → ¬ OSChain.InUPerm _ F

/-- **Subfield subgroups are in `F`** ([OS02, proof of Prop. 6.7]: "all `²G₂(q₀)` lie in `F`"). -/
theorem mem_of_M5 (D : ReeData G m) (ih : ReeIH m)
    {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hU : OSChain.InUPerm G F)
    {K : Subgroup G} (hK5 : IsReeSubfieldType m K) : K ∈ F := by
  by_contra hK
  have hU' := inUPerm_famRes K hF hU
  have hS' := sep_famRes K hF hK
  obtain ⟨j, hj, -, ⟨hv, ⟨e'⟩⟩ | ⟨-, hP⟩⟩ := hK5
  · exact ih j hj.2 hv _ (sep_famEquiv e' hS') (inUPerm_famEquiv e' hU')
  · exact base_M5_zero D hP _ hS' hU'

end CDCompact.RankOne.Ree67
