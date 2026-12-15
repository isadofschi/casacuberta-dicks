/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.Prop513Comb
import CDCompact.Shared.AlgebraicTopology.OrderComplex.PosetRealization
import CDCompact.Shared.GroupTheory.SubgroupConj

/-!
# [OS02, Prop. 5.13]

`CDCompact.osProp513`.

Proof sketch. Apply `OS513.main` to the poset `F` with `G` acting by conjugation.
* Connectivity of `|N(F)|` gives a nonempty zigzag-connected `F`
  (`PosetRealization.reflTransGen_of_connectedSpace`), and with `H₁ = 0` every integral
  `1`-cocycle on `F` is a coboundary (`PosetRealization.cobHyp_of_hOneZero`).
* (a) translates as: no maximal `M` is normal (else `M = N_G(M) = G ∈ F`), and for maximal
  `M ≠ M'` some `k ∈ M'` (which normalizes `M'`) does not normalize `M` (else
  `M' ≤ N_G(M) = M`).
* `OS513.main` (the tree argument: `Γ` is a tree with a `G`-fixed vertex, see
  `CDCompact.OS5.Prop513Comb`) gives that `F_{<M}` is nonempty and zigzag connected, and
  `PosetRealization.connectedSpace_of_reflTransGen` turns this back into connectivity of
  `|N(F_{<M})|`.
-/

open Relation

namespace CDCompact

namespace OS513

variable {G : Type} [Group G]

/-- Conjugation on a conjugation-invariant family. -/
def conjAction (F : Set (Subgroup G))
    (hconj : ∀ H ∈ F, ∀ g : G, H.map (MulAut.conj g).toMonoidHom ∈ F) : MulAction G F where
  smul g H := ⟨H.1.map (MulAut.conj g).toMonoidHom, hconj H.1 H.2 g⟩
  one_smul H := Subtype.ext (by
    change H.1.map (MulAut.conj (1 : G)).toMonoidHom = H.1
    ext x
    simp [Subgroup.mem_map, MulAut.conj_apply])
  mul_smul g h H := Subtype.ext (by
    change H.1.map (MulAut.conj (g * h)).toMonoidHom =
      (H.1.map (MulAut.conj h).toMonoidHom).map (MulAut.conj g).toMonoidHom
    rw [Subgroup.map_map]
    congr 1
    ext x
    simp [MulAut.conj_apply, mul_assoc])

lemma isMax_iff {F : Set (Subgroup G)} (H : F) : IsMax H ↔ Maximal (· ∈ F) H.1 :=
  ⟨fun h => ⟨H.2, fun y hy hle => h (b := ⟨y, hy⟩) hle⟩, fun h b hb => h.2 b.2 hb⟩

end OS513

open OS513 in
/-- **[OS02, Prop. 5.13]**. Let `F` be a nonempty conjugation-invariant
set of subgroups of a finite group `G` with `G ∉ F`, such that
(a) the maximal members of `F` are self-normalizing;
(b) each nonmaximal member lies in at least two maximal members;
(c) `|N(F)|` is connected with `H₁ = 0`.
Then `|N(F_{<M})|` is connected for each maximal `M ∈ F`.

**[OS02, Prop. 5.13]**. -/
theorem osProp513 :
    ∀ (G : Type) [Group G] [Finite G] (F : Set (Subgroup G)),
      F.Nonempty → (∀ H ∈ F, ∀ g : G, H.map (MulAut.conj g).toMonoidHom ∈ F) →
      (⊤ : Subgroup G) ∉ F →
      (∀ M, Maximal (· ∈ F) M → Subgroup.normalizer (M : Set G) = M) →
      (∀ H ∈ F, ¬ Maximal (· ∈ F) H →
        ∃ M₁ M₂, Maximal (· ∈ F) M₁ ∧ Maximal (· ∈ F) M₂ ∧ M₁ ≠ M₂ ∧ H ≤ M₁ ∧ H ≤ M₂) →
      ConnectedSpace (posetRealization F) → HOneZero (posetRealization F) →
      ∀ M, Maximal (· ∈ F) M →
        ConnectedSpace (posetRealization {K : Subgroup G | K ∈ F ∧ K < M}) := by
  intro G _ _ F hFne hconj htop ha hb hconn hH M hM
  letI : MulAction G F := conjAction F hconj
  have hsmul : ∀ (g : G) (H : F), (g • H).1 = H.1.map (MulAut.conj g).toMonoidHom :=
    fun _ _ => rfl
  haveI : Finite F := Finite.of_injective (fun H : F => ((H.1 : Set G))) (fun a b h =>
    Subtype.ext (SetLike.coe_injective h))
  obtain ⟨hne, hzz⟩ := PosetRealization.reflTransGen_of_connectedSpace hconn
  have hcob := PosetRealization.cobHyp_of_hOneZero hzz hH
  have hmono : ∀ (k : G) (a b : F), a ≤ b → k • a ≤ k • b := by
    intro k a b hab
    change (k • a).1 ≤ (k • b).1
    rw [hsmul, hsmul]
    exact Subgroup.map_mono hab
  have hb' : ∀ x : F, ¬ IsMax x → ∃ m₁ m₂ : F, IsMax m₁ ∧ IsMax m₂ ∧ m₁ ≠ m₂ ∧ x ≤ m₁ ∧ x ≤ m₂ := by
    intro x hx
    rw [isMax_iff] at hx
    obtain ⟨M₁, M₂, h₁, h₂, hne, hx₁, hx₂⟩ := hb x.1 x.2 hx
    refine ⟨⟨M₁, h₁.1⟩, ⟨M₂, h₂.1⟩, (isMax_iff _).2 h₁, (isMax_iff _).2 h₂,
      fun h => hne (congrArg Subtype.val h), hx₁, hx₂⟩
  have ha1 : ∀ m m' : F, IsMax m → IsMax m' → m ≠ m' → ∃ k : G, k • m' = m' ∧ k • m ≠ m := by
    intro m m' hm hm' hne
    by_contra hcon
    push_neg at hcon
    have hle : m'.1 ≤ m.1 := by
      intro g hg
      have h1 : g • m' = m' := Subtype.ext (by
        rw [hsmul, ← Subgroup.mem_normalizer_iff_conjugateBy_eq]
        exact Subgroup.le_normalizer hg)
      have h2 := hcon g h1
      have h3 : g ∈ Subgroup.normalizer (m.1 : Set G) := by
        rw [Subgroup.mem_normalizer_iff_conjugateBy_eq, Subgroup.conjugateBy, ← hsmul, h2]
      rwa [ha m.1 ((isMax_iff m).1 hm)] at h3
    exact hne (le_antisymm (hm' hle) hle)
  have ha2 : ∀ m : F, IsMax m → ∃ k : G, k • m ≠ m := by
    intro m hm
    by_contra hcon
    push_neg at hcon
    have htop' : Subgroup.normalizer (m.1 : Set G) = ⊤ := by
      rw [eq_top_iff]
      intro g _
      rw [Subgroup.mem_normalizer_iff_conjugateBy_eq, Subgroup.conjugateBy, ← hsmul, hcon g]
    rw [ha m.1 ((isMax_iff m).1 hm)] at htop'
    exact htop (htop' ▸ m.2)
  obtain ⟨⟨x, hx⟩, hZ⟩ := main G hmono hne hzz hcob hb' ha1 ha2 ⟨M, hM.1⟩ ((isMax_iff _).2 hM)
  let P := {K : Subgroup G | K ∈ F ∧ K < M}
  apply PosetRealization.connectedSpace_of_reflTransGen
  · exact ⟨⟨x.1, x.2, hx⟩⟩
  · rintro ⟨y₁, hy₁F, hy₁⟩ ⟨y₂, hy₂F, hy₂⟩
    have := Z_lift (m := (⟨M, hM.1⟩ : F)) (β := P) (SymmGen (· ≤ ·))
      (fun a ha => ⟨a.1, a.2, ha⟩) (fun _ _ _ _ h => h)
      (hZ ⟨y₁, hy₁F⟩ ⟨y₂, hy₂F⟩ hy₁ hy₂) hy₁ hy₂
    exact this

end CDCompact
