/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S4.Prop44Fin
import CDCompact.OS.S7.Prop72
import CDCompact.OS.S4.Essential

/-!
# The inductive input of [OS02, Prop. 7.2] from Theorem A for smaller groups

* `ThmAOnlyIfAt G`: the "only if" half of Theorem A at `G`, with the isotropy clause (finite
  complexes).
* `osInductiveAt_of`: if `ThmAOnlyIfAt H` holds for every `H` with `|H| < |G|`, then
  `OSInductiveAt G`. For `X^H = ∅`, `H < G`, Theorem B (`Bridge.oliverSegevBFin`) for `H` gives
  `N ⊴ H` with `X^N` acyclic and `H/N` acting essentially and fixed point freely on `X^N`
  (`isEssential_quotient`, `fixedPointFree_quotient`); Theorem A for `H/N` puts `H/N` on the list
  and makes its isotropy solvable; for `S ≤ H` with `X^S ≠ ∅`, Lemma 4.3(a) gives a point of
  `X^{SN} ⊆ X^N` whose `H/N`-stabilizer contains the image of `S`.
-/

open Set Topology MulAction

namespace CDCompact.ThmA

/-- **Theorem A, "only if" half with the isotropy clause, at one group** (finite complexes). -/
def ThmAOnlyIfAt (G : Type) [Group G] : Prop :=
  ∀ (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C]
    [RelCWComplex.Finite C] [MulAction G C],
    IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C → FixedPointFree G C → IsEssential G C →
    IsOSGroup G ∧ ∀ x : C, Group.IsSolvable (MulAction.stabilizer G x)

/-- **`OSInductiveAt G` from Theorem A for all smaller groups.** -/
theorem osInductiveAt_of {G : Type} [Group G] [Finite G]
    (hA : ∀ (H : Type) [Group H] [Finite H], Nat.card H < Nat.card G → ThmAOnlyIfAt H) :
    OSInductiveAt G := by
  intro X _ _ C _ _ _ hadm hdim hacyc hfree
  refine ⟨(osLemma12 G X C hadm hdim hacyc hfree).1, fun H hHtop hHF => ?_⟩
  have hHe : fixedSet H C = ∅ := not_nonempty_iff_eq_empty.mp hHF
  have hadmH := hadm.restrict H
  obtain ⟨hacycN, -, hmax⟩ := Bridge.oliverSegevBFin H X C hadmH hdim hacyc
  let N : Subgroup G := (normalFixingSubgroup H C).map H.subtype
  have hNH : N ≤ H := Subgroup.map_subtype_le _
  have hM : N.subgroupOf H = normalFixingSubgroup H C :=
    Subgroup.comap_map_eq_self_of_injective H.subtype_injective _
  haveI hMn : (N.subgroupOf H).Normal := by rw [hM]; infer_instance
  have hacycM : IsAcyclic (fixedSet (N.subgroupOf H) C) := by rw [hM]; exact hacycN
  have hmaxM : ∀ K : Subgroup H, K.Normal → N.subgroupOf H < K → fixedSet K C = ∅ := by
    rw [hM]; exact hmax
  have hfreeH : FixedPointFree H C := by
    intro x
    by_contra h
    push Not at h
    have : (x : X) ∈ fixedSet H C := ⟨x, fun h' hh' => h ⟨h', hh'⟩, rfl⟩
    rw [hHe] at this
    exact this
  have : Finite (H ⧸ N.subgroupOf H) := Finite.of_surjective _ QuotientGroup.mk_surjective
  have hcard : Nat.card (H ⧸ N.subgroupOf H) < Nat.card G :=
    lt_of_le_of_lt (Nat.card_le_card_of_surjective _ QuotientGroup.mk_surjective)
      (by simpa using Subgroup.card_lt_of_lt (lt_top_iff_ne_top.mpr hHtop))
  have hAH := hA (H ⧸ N.subgroupOf H) hcard X (fixedSub hadmH (N.subgroupOf H))
    (isAdmissibleAction_quotient (hadm := hadmH) (N := N.subgroupOf H))
    (dimLE_subcomplex hdim _) hacycM
    (fixedPointFree_quotient (hadm := hadmH) (N := N.subgroupOf H) hfreeH)
    (isEssential_quotient (hadm := hadmH) hmaxM hacycM.1)
  refine ⟨N, hMn, hNH, ?_, hAH.1, fun S hSH hSF => ?_⟩
  · show (fixedSet N C).Nonempty
    rw [← fixedSet_subgroupOf hNH]
    exact hacycM.1
  · have hS' : (fixedSet (S.subgroupOf H) C).Nonempty := by
      rw [fixedSet_subgroupOf hSH]; exact hSF
    have hnorm : S.subgroupOf H ≤ Subgroup.normalizer ((N.subgroupOf H : Subgroup H) : Set H) :=
      fun s _ => Subgroup.mem_normalizer_iff.mpr fun n =>
        ⟨fun hn => hMn.conj_mem n hn s, fun hn => by
          have := hMn.conj_mem _ hn s⁻¹
          simpa [mul_assoc] using this⟩
    obtain ⟨z, y, hy, rfl⟩ :=
      (lemma43_fin hadmH hdim hacyc).1 _ _ hnorm hS' hacycM.1
    let w : fixedSub hadmH (N.subgroupOf H) :=
      ⟨(y : X), ⟨y, fun h hh => hy h (Subgroup.mem_sup_right hh), rfl⟩⟩
    have hle : (S.subgroupOf H).map (QuotientGroup.mk' (N.subgroupOf H)) ≤
        MulAction.stabilizer (H ⧸ N.subgroupOf H) w := by
      rintro _ ⟨s, hs, rfl⟩
      rw [MulAction.mem_stabilizer_iff, QuotientGroup.mk'_apply, mk_smul_fixedSub]
      apply Subtype.ext
      show ((s • toC w : C) : X) = (y : X)
      have hw : toC w = y := Subtype.ext rfl
      rw [hw, hy s (Subgroup.mem_sup_left hs)]
    haveI := hAH.2 w
    exact Group.isSolvable_of_isSolvable_injective (Subgroup.inclusion_injective hle)

end CDCompact.ThmA
