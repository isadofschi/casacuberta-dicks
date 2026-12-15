/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Transport
import CDCompact.Shared.GroupTheory.Subgroup.MulEquiv

/-!
# Restriction of `InUPerm` to a subgroup ([OS02, proof of Prop. 6.4])

For `G' ≤ G` and a family `F` of subgroups of `G`, `famRes G' F = F ∩ 𝒮(G')` (as subgroups of
`G'`).

* `inUPerm_famRes`: restricting the action of a chain-level H-universal `(G, F)`-complex to `G'`
  gives an H-universal `(G', F ∩ 𝒮(G'))`-complex (isotropy `G_x ∩ G' ≤ G_x ∈ F`, and the
  `K`-fixed subcomplex for `K ≤ G'` is the same as for `K ≤ G`).
* `sep_famRes`: `F ∩ 𝒮(G')` is separating when `F` is and `G' ∉ F`.
* `famRes_SLV`: `SLV G ∩ 𝒮(G') = SLV G'`.
* `eq_SLV_of_famRes`: if `G/L` is solvable and `F ∩ 𝒮(L) ⊆ SLV L`, then `F ⊆ SLV G`.
-/

open Finsupp MulAction CDCompact.Smith

namespace CDCompact.RankOne

variable {G : Type} [Group G]

/-- `F ∩ 𝒮(G')`, as a family of subgroups of `G'`. -/
def famRes (G' : Subgroup G) (F : Set (Subgroup G)) : Set (Subgroup G') :=
  {K | K.map G'.subtype ∈ F}

lemma mem_famRes {G' : Subgroup G} {F : Set (Subgroup G)} {K : Subgroup G'} :
    K ∈ famRes G' F ↔ K.map G'.subtype ∈ F := Iff.rfl

/-- **Restriction to a subgroup**, chain level. -/
theorem inUPerm_famRes (G' : Subgroup G) {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hU : OSChain.InUPerm G F) : OSChain.InUPerm G' (famRes G' F) := by
  obtain ⟨C, hA, hFin, hGL, hD, hIF, hFx⟩ := hU
  refine ⟨pcComap C G'.subtype, ⟨hA.empty0, hA.point, hA.aug⟩, hFin, hGL, hD, ?_, ?_⟩
  · intro n s
    rw [mem_famRes]
    refine hF.le_mem _ (hIF n s) _ ?_
    rintro _ ⟨h, hh, rfl⟩
    exact hh
  · intro K hK m
    have heq : (fun n => supported ℤ ℤ ((pcComap C G'.subtype).FixOf (K : Set G') n)) =
        fun n => supported ℤ ℤ (C.FixOf ((K.map G'.subtype : Subgroup G) : Set G) n) := by
      funext n
      congr 1
      ext s
      constructor
      · rintro hs _ ⟨h, hh, rfl⟩
        exact hs h hh
      · intro hs h hh
        exact hs (h : G) ⟨h, hh, rfl⟩
    rw [heq]
    exact hFx _ hK m

/-- `F ∩ 𝒮(G')` is separating. -/
theorem sep_famRes (G' : Subgroup G) {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hG' : G' ∉ F) : IsSeparatingFamily (famRes G' F) where
  nonempty := by
    obtain ⟨H, hH⟩ := hF.nonempty
    exact ⟨⊥, by rw [mem_famRes, Subgroup.map_bot]; exact hF.le_mem H hH ⊥ bot_le⟩
  conj_mem K hK g := by
    rw [mem_famRes, Subgroup.map_conjugateBy]
    exact hF.conj_mem _ hK _
  top_notMem := by
    rw [mem_famRes, ← MonoidHom.range_eq_map, Subgroup.range_subtype]
    exact hG'
  le_mem K hK K' hle := hF.le_mem _ hK _ (Subgroup.map_mono hle)
  ext_mem H hH K hHK hN hs := by
    rw [mem_famRes] at hH ⊢
    have hinj : Function.Injective G'.subtype := Subtype.val_injective
    set e := K.equivMapOfInjective G'.subtype hinj
    have heq := Subgroup.subgroupOf_map_equivMapOfInjective G'.subtype hinj H K
    have hN' : ((H.map G'.subtype).subgroupOf (K.map G'.subtype)).Normal := by
      rw [← heq]
      exact hN.map _ e.surjective
    refine hF.ext_mem _ hH _ (Subgroup.map_mono hHK) hN' ?_
    haveI := hs
    exact Group.isSolvable_of_mulEquiv (QuotientGroup.congr _ _ e heq).symm hs

/-- `SLV G ∩ 𝒮(G') = SLV G'`. -/
lemma famRes_SLV (G' : Subgroup G) : famRes G' (SLV G) = SLV G' := by
  ext K
  exact Subgroup.isSolvable_map_iff_of_injective G'.subtype_injective K

/-- If `L ∈ F` and `G/L` is solvable then `⊤ ∈ F`. -/
lemma top_mem_of_quot {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {L : Subgroup G}
    [L.Normal] (hGL : Group.IsSolvable (G ⧸ L)) (hL : L ∈ F) : (⊤ : Subgroup G) ∈ F := by
  have heq : (L.subgroupOf ⊤).map ((Subgroup.topEquiv (G := G)) : (⊤ : Subgroup G) →* G) = L := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      exact hy
    · intro hx
      exact ⟨⟨x, trivial⟩, hx, rfl⟩
  refine hF.ext_mem L hL ⊤ le_top inferInstance ?_
  exact Group.isSolvable_of_mulEquiv (QuotientGroup.congr _ _ Subgroup.topEquiv heq) hGL

/-- `G' ∉ F` for `L ≤ G'` when `G/L` is solvable. -/
lemma not_mem_of_quot {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {L : Subgroup G}
    [L.Normal] (hGL : Group.IsSolvable (G ⧸ L)) {G' : Subgroup G} (hLG' : L ≤ G') :
    G' ∉ F := fun h => hF.top_notMem (top_mem_of_quot hF hGL (hF.le_mem _ h _ hLG'))

/-- If `G/L` is solvable and every member of `F ∩ 𝒮(L)` is solvable, every member of `F` is. -/
theorem solvable_of_famRes [Finite G] {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    {L : Subgroup G} [L.Normal] (hGL : Group.IsSolvable (G ⧸ L))
    (hres : ∀ X ∈ famRes L F, Group.IsSolvable X) {K : Subgroup G} (hK : K ∈ F) :
    Group.IsSolvable K := by
  set X : Subgroup L := K.comap L.subtype
  have hX : X ∈ famRes L F := by
    refine hF.le_mem _ hK _ ?_
    rintro _ ⟨y, hy, rfl⟩
    exact hy
  haveI := hres X hX
  let ι : ↥(L.subgroupOf K) →* X :=
    { toFun := fun y => ⟨⟨y.1.1, Subgroup.mem_subgroupOf.mp y.2⟩, y.1.2⟩
      map_one' := rfl
      map_mul' := fun _ _ => rfl }
  have hι : Function.Injective ι := by
    intro a b h
    have := congrArg (fun z : X => ((z : L) : G)) h
    exact Subtype.ext (Subtype.ext this)
  haveI : Group.IsSolvable ↥(L.subgroupOf K) := Group.isSolvable_of_isSolvable_injective hι
  exact Group.isSolvable_of_ker_le_range (L.subgroupOf K).subtype
    ((QuotientGroup.mk' L).comp K.subtype) (by
      intro y hy
      rw [MonoidHom.mem_ker, MonoidHom.comp_apply, QuotientGroup.mk'_apply,
        QuotientGroup.eq_one_iff] at hy
      exact ⟨⟨y, Subgroup.mem_subgroupOf.mpr hy⟩, rfl⟩)

end CDCompact.RankOne
