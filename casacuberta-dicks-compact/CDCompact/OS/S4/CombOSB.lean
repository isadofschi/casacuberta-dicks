/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.OS.S4.CombCollapse
import CDCompact.Shared.AlgebraicTopology.OrderComplex.QIso
import CDCompact.Shared.GroupTheory.GroupAction.Basic
import CDCompact.Shared.GroupTheory.Subgroup.Basic

/-!
# [OS02, Lemma 4.3] and Oliver–Segev Theorem B for combinatorial `G`-2-complexes

Throughout, `K` is an acyclic combinatorial `G`-2-complex and `G` is finite. "`K^H ≠ ∅`" means
`K.HasFixed H`: some vertex is fixed by `H`.
* `fixExact_of_hasFixed`: `K^H ≠ ∅ ⇒ K^H` is acyclic (Segev, `combSegev` for `K.res H`).
* `fixSubOf H L`: `K^H` as an `L`-subcomplex of `K.res L` when `L` normalizes `H`.
* `lemma43a`: `H ≤ N_G(M)` and `K^H, K^M ≠ ∅ ⇒ K^{H ⊔ M} ≠ ∅`. By Cor. 4.2 (`cor42`)
  for the `H`-action with `A = K^H`, `B = K^M`.
* `lemma43b`: `K^H = ∅ ⇒ K^{C_G(H)} ≠ ∅`.
* `oliverSegevB`: with `N = ⨆ {M ⊴ G | K^M ≠ ∅}`, `K^N` is acyclic, no normal subgroup above
  `N` has fixed vertices, and `K` is essential iff `N = ⊥`. Essentiality uses the chain-level
  homology equivalences `K^{H ⊔ N'} ↪ K^H` (`FixQIso`).
-/

open Finsupp Set

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

/-- `K^H` has a vertex. -/
def HasFixed (H : Subgroup G) : Prop := ∃ v : K.V, ∀ g ∈ H, g • v = v

variable {K}

lemma hasFixed_mono {H M : Subgroup G} (h : H ≤ M) : K.HasFixed M → K.HasFixed H :=
  fun ⟨v, hv⟩ => ⟨v, fun g hg => hv g (h hg)⟩

lemma hasFixed_bot (hK : K.Acyclic) : K.HasFixed ⊥ := by
  obtain ⟨w, -, hw⟩ := hK 0 (single PUnit.unit 1) Submodule.mem_top rfl
  by_contra h
  have hw0 : w = 0 := by
    ext v
    exact absurd ⟨v, fun g hg => by rw [Subgroup.mem_bot.mp hg, one_smul]⟩ h
  rw [hw0, map_zero] at hw
  have := congrArg (fun f => f PUnit.unit) hw
  simp at this

/-- **Segev**: a nonempty `K^H` is acyclic. -/
lemma fixExact_of_hasFixed [Finite G] (hK : K.Acyclic) (H : Subgroup G) (h : K.HasFixed H) :
    K.perm.FixExact (H : Set G) := by
  have := (combSegev H (K.res H) hK).1
  rw [hasFixedVertex_res_iff, fixExact_res_iff] at this
  exact this.resolve_left fun h' => h' h

/-- `K^H = ∅` for solvable `H` is impossible. -/
lemma hasFixed_of_solvable [Finite G] (hK : K.Acyclic) (H : Subgroup G)
    (hs : Group.IsSolvable H) : K.HasFixed H := by
  have := (combSegev H (K.res H) hK).2 hs
  rw [fixExact_res_iff] at this
  exact K.exists_fixed_vertex this

variable (K) in
/-- `K^H` as an `L`-subcomplex, for `L` normalizing `H`. -/
def fixSubOf (H L : Subgroup G) (hL : ∀ l ∈ L, ∀ h ∈ H, l⁻¹ * h * l ∈ H) : (K.res L).Sub where
  V := {v | ∀ h ∈ H, h • v = v}
  E := {e | ∀ h ∈ H, h • e = e}
  F := {σ | ∀ h ∈ H, h • σ = σ}
  src_mem e he h hh := by
    show h • K.src e = K.src e
    rw [← K.smul_src, he h hh]
  tgt_mem e he h hh := by
    show h • K.tgt e = K.tgt e
    rw [← K.smul_tgt, he h hh]
  chain_mem σ hσ := walkChain_mem_supported _ fun p hp h hh => K.fixed_of_mem_walk (hσ h hh) hp
  smul_V l v hv := MulAction.forall_smul_smul_eq_of_conj_mem (hL l l.2) hv
  smul_E l e he := MulAction.forall_smul_smul_eq_of_conj_mem (hL l l.2) he
  smul_F l σ hσ := MulAction.forall_smul_smul_eq_of_conj_mem (hL l l.2) hσ

lemma supp_fixSubOf (H L : Subgroup G) (hL : ∀ l ∈ L, ∀ h ∈ H, l⁻¹ * h * l ∈ H) :
    ∀ n, (K.fixSubOf H L hL).supp n = K.perm.FixOf (H : Set G) n
  | 0 => by ext s; exact isEmptyElim (α := PEmpty) s
  | 1 => by ext s; exact ⟨fun _ _ _ => rfl, fun _ => trivial⟩
  | 2 => rfl
  | 3 => rfl
  | 4 => rfl
  | _ + 5 => by ext s; exact isEmptyElim (α := PEmpty) s

lemma acyclic_fixSubOf (H L : Subgroup G) (hL : ∀ l ∈ L, ∀ h ∈ H, l⁻¹ * h * l ∈ H)
    (h : K.perm.FixExact (H : Set G)) : (K.fixSubOf H L hL).Acyclic := by
  have e : (fun n => supported ℤ ℤ ((K.fixSubOf H L hL).supp n)) =
      fun n => supported ℤ ℤ (K.perm.FixOf (H : Set G) n) :=
    funext fun n => by rw [supp_fixSubOf]
  unfold Sub.Acyclic
  rw [e]
  exact h

/-- **[OS02, Lemma 4.3(a)]**: if `H` normalizes `M` and `K^H, K^M ≠ ∅`, then `K^{H ⊔ M} ≠ ∅`. -/
theorem lemma43a [Finite G] (hK : K.Acyclic) {H M : Subgroup G}
    (hHM : H ≤ Subgroup.normalizer (M : Set G)) (hH : K.HasFixed H) (hM : K.HasFixed M) :
    K.HasFixed (H ⊔ M) := by
  have hHH : ∀ l ∈ H, ∀ h ∈ H, l⁻¹ * h * l ∈ H := fun l hl h hh =>
    H.mul_mem (H.mul_mem (H.inv_mem hl) hh) hl
  obtain ⟨v, hvA, hvB⟩ := cor42 (K := K.res H) hK (K.fixSubOf H H hHH)
    (K.fixSubOf M H fun l hl m hm => (Subgroup.mem_normalizer_iff''.mp (hHM hl) m).mp hm)
    (acyclic_fixSubOf H H hHH (fixExact_of_hasFixed hK H hH))
    (acyclic_fixSubOf M H _ (fixExact_of_hasFixed hK M hM))
    (fun e he => Or.inl fun h hh => he ⟨h, hh⟩)
  refine ⟨v, fun g hg => ?_⟩
  have hle : H ⊔ M ≤ MulAction.stabilizer G v := sup_le (fun h hh => hvA h hh) (fun h hh => hvB h hh)
  exact hle hg

/-- **[OS02, Lemma 4.3(b)]**: if `K^H = ∅` then `K^{C_G(H)} ≠ ∅`. -/
theorem lemma43b [Finite G] (hK : K.Acyclic) (H : Subgroup G) (hH : ¬ K.HasFixed H) :
    K.HasFixed (Subgroup.centralizer (H : Set G)) := by
  induction hn : Nat.card H using Nat.strong_induction_on generalizing H with
  | _ n ih =>
  by_cases hmin : ∃ H' : Subgroup G, H' < H ∧ ¬ K.HasFixed H'
  · obtain ⟨H', hlt, hH'⟩ := hmin
    have hc : Nat.card H' < n := hn ▸ Subgroup.card_lt_of_lt hlt
    exact hasFixed_mono (Subgroup.centralizer_le hlt.le) (ih _ hc H' hH' rfl)
  push Not at hmin
  -- `H` is minimal without fixed vertices, hence not solvable, hence not cyclic
  have hns : ¬ Group.IsSolvable H := fun hs => hH (hasFixed_of_solvable hK H hs)
  have hcyc : ∀ g ∈ H, Subgroup.zpowers g ≠ H := by
    intro g _ he
    apply hns
    refine Group.isSolvable_of_comm fun a b => ?_
    have ha : (a : G) ∈ Subgroup.zpowers g := he ▸ a.2
    have hb : (b : G) ∈ Subgroup.zpowers g := he ▸ b.2
    obtain ⟨i, hi⟩ := Subgroup.mem_zpowers_iff.mp ha
    obtain ⟨j, hj⟩ := Subgroup.mem_zpowers_iff.mp hb
    exact Subtype.ext (by simp only [Subgroup.coe_mul, ← hi, ← hj, zpow_mul_comm])
  have hne : H ≠ ⊥ := fun h => hH (h ▸ hasFixed_bot hK)
  obtain ⟨M, M', hM, hM', hsup⟩ := Subgroup.exists_lt_lt_sup_eq_of_forall_zpowers_ne hcyc hne
  -- `K^M`, `K^M'` are disjoint `C_G(H)`-invariant acyclic subcomplexes
  by_contra hC
  set C := Subgroup.centralizer (H : Set G)
  have hnorm : ∀ {P : Subgroup G}, P ≤ H → ∀ l ∈ C, ∀ h ∈ P, l⁻¹ * h * l ∈ P := by
    intro P hP l hl h hh
    have hcomm := Subgroup.mem_centralizer_iff.mp hl h (hP hh)
    rw [mul_assoc, hcomm, ← mul_assoc, inv_mul_cancel, one_mul]
    exact hh
  obtain ⟨v, hvA, hvB⟩ := cor42 (K := K.res C) hK (K.fixSubOf M C (hnorm hM.le))
    (K.fixSubOf M' C (hnorm hM'.le))
    (acyclic_fixSubOf M C _ (fixExact_of_hasFixed hK M (hmin M hM)))
    (acyclic_fixSubOf M' C _ (fixExact_of_hasFixed hK M' (hmin M' hM')))
    (fun e he => absurd ⟨K.src e, fun g hg => by
      rw [← K.smul_src]; exact congrArg K.src (he ⟨g, hg⟩)⟩ hC)
  apply hH
  refine ⟨v, fun g hg => ?_⟩
  have hle : M ⊔ M' ≤ MulAction.stabilizer G v := sup_le (fun h hh => hvA h hh) (fun h hh => hvB h hh)
  exact hle (hsup ▸ hg)

/-! ### Theorem B -/

variable (K) in
/-- The inclusion `K^P ↪ K^Q` is a homology equivalence (chain level, all degrees). -/
def FixQIso (P Q : Set G) : Prop :=
  ∀ m, Nerve.QIsoAt K.d K.d (fun n => supported ℤ ℤ (K.perm.FixOf P n))
    (fun n => supported ℤ ℤ (K.perm.FixOf Q n)) (fun _ => LinearMap.id) m

variable (K) in
/-- `K` is **essential**: no normal `N ≠ 1` has `K^{H ⊔ N} ↪ K^H` a homology equivalence for
every `H` ([OS02, §4]; `CDCompact.IsEssential`). -/
def Essential : Prop :=
  ¬ ∃ N : Subgroup G, N.Normal ∧ N ≠ ⊥ ∧
    ∀ H : Subgroup G, K.FixQIso ((H ⊔ N : Subgroup G) : Set G) (H : Set G)

variable (K) in
/-- The subgroup generated by the normal subgroups `M` with `K^M ≠ ∅`. -/
def normalFixing : Subgroup G := ⨆ (M : Subgroup G) (_ : M.Normal) (_ : K.HasFixed M), M

lemma fixQIso_of_exact {P Q : Set G} (hP : K.perm.FixExact P) (hQ : K.perm.FixExact Q) :
    K.FixQIso P Q := by
  intro m
  refine ⟨fun z hz hdz => ?_, fun x hx hdx _ _ _ => hP m x hx hdx⟩
  obtain ⟨w, hw, hdw⟩ := hQ m z hz hdz
  exact ⟨0, zero_mem _, map_zero _, w, hw, by rw [map_zero, sub_zero, hdw]⟩

lemma fixQIso_of_eq {P Q : Set G} (h : ∀ n, K.perm.FixOf P n = K.perm.FixOf Q n) :
    K.FixQIso P Q := by
  intro m
  refine ⟨fun z hz hdz => ⟨z, by simp only [h]; exact hz, hdz, 0, zero_mem _, by simp⟩,
    fun x _ _ w hw hxw => ⟨w, by simp only [h]; exact hw, hxw.symm⟩⟩

lemma fixOf_eq_of_not_hasFixed {H H' : Subgroup G} (hle : H ≤ H') (hH : ¬ K.HasFixed H) :
    ∀ n, K.perm.FixOf (H' : Set G) n = K.perm.FixOf (H : Set G) n := by
  intro n
  ext s
  refine ⟨fun hs h hh => hs h (hle hh), fun hs => ?_⟩
  match n, s, hs with
  | 0, s, _ => exact isEmptyElim (α := PEmpty) s
  | 1, _, _ => exact fun _ _ => rfl
  | 2, v, hs => exact absurd ⟨v, hs⟩ hH
  | 3, e, hs =>
    exact absurd ⟨K.src e, fun g hg => by rw [← K.smul_src]; exact congrArg K.src (hs g hg)⟩ hH
  | 4, σ, hs =>
    exact absurd ⟨K.base σ, fun g hg => by rw [← K.smul_base]; exact congrArg K.base (hs g hg)⟩ hH
  | _ + 5, s, _ => exact isEmptyElim (α := PEmpty) s

private lemma le_normalizer_of_normal {M : Subgroup G} (hM : M.Normal) (H : Subgroup G) :
    H ≤ Subgroup.normalizer (M : Set G) := by
  rw [Subgroup.normalizer_eq_top_iff.mpr hM]; exact le_top

/-- **Oliver–Segev, Theorem B, combinatorial form.** For `N` generated by the normal subgroups
with fixed vertices: `K^N` is acyclic (in particular nonempty), no normal subgroup strictly above
`N` has fixed vertices, and `K` is essential iff `N = 1`. -/
theorem oliverSegevB [Finite G] (hK : K.Acyclic) :
    K.perm.FixExact (K.normalFixing : Set G) ∧
      (∀ M : Subgroup G, M.Normal → K.normalFixing < M → ¬ K.HasFixed M) ∧
      (K.Essential ↔ K.normalFixing = ⊥) := by
  have : Finite (Subgroup G) :=
    Finite.of_injective (fun H : Subgroup G => (H : Set G)) SetLike.coe_injective
  obtain ⟨M₀, hM₀⟩ := Set.Finite.exists_maximal (Set.toFinite {M : Subgroup G | M.Normal ∧
    K.HasFixed M}) ⟨⊥, inferInstance, hasFixed_bot hK⟩
  obtain ⟨hM₀n, hM₀f⟩ := hM₀.prop
  have hle : ∀ M : Subgroup G, M.Normal → K.HasFixed M → M ≤ M₀ := by
    intro M hMn hMf
    have hsup : (M₀ ⊔ M).Normal := @Subgroup.sup_normal _ _ _ _ hM₀n hMn
    have hf : K.HasFixed (M₀ ⊔ M) := lemma43a hK (le_normalizer_of_normal hMn M₀) hM₀f hMf
    exact (hM₀.2 ⟨hsup, hf⟩ le_sup_left).trans' le_sup_right
  have hN : K.normalFixing = M₀ := le_antisymm
    (iSup_le fun M => iSup_le fun hn => iSup_le fun hf => hle M hn hf)
    (le_iSup_of_le M₀ <| le_iSup_of_le hM₀n <| le_iSup_of_le hM₀f le_rfl)
  rw [hN]
  refine ⟨fixExact_of_hasFixed hK M₀ hM₀f, fun M hMn hlt hMf => (hlt.trans_le (hle M hMn hMf)).false,
    ⟨fun hess => ?_, fun hbot => ?_⟩⟩
  · by_contra hb
    refine hess ⟨M₀, hM₀n, hb, fun H => ?_⟩
    by_cases hHf : K.HasFixed H
    · exact fixQIso_of_exact
        (fixExact_of_hasFixed hK _ (lemma43a hK (le_normalizer_of_normal hM₀n H) hHf hM₀f))
        (fixExact_of_hasFixed hK H hHf)
    · exact fixQIso_of_eq (fixOf_eq_of_not_hasFixed le_sup_left hHf)
  · rintro ⟨N', hN'n, hN'b, hq⟩
    -- `K^{N'} ≠ ∅`, from the homology equivalence `K^{N'} ↪ K` in degree `0`
    obtain ⟨w, -, hw⟩ := hK 0 (single PUnit.unit 1) Submodule.mem_top rfl
    have hw' : w ∈ supported ℤ ℤ (K.perm.FixOf ((⊥ : Subgroup G) : Set G) 2) := by
      rw [mem_supported]
      intro v _ g hg
      rw [SetLike.mem_coe, Subgroup.mem_bot] at hg
      rw [hg, one_smul]
    obtain ⟨v, hv, hdv⟩ := (hq ⊥ 0).2 (single PUnit.unit 1)
      (single_mem_supported ℤ 1 (fun _ _ => rfl)) rfl w hw' hw.symm
    have hf : K.HasFixed N' := by
      by_contra hnf
      have hv0 : v = 0 := by
        ext u
        by_contra hu
        have hus : u ∈ K.perm.FixOf (((⊥ : Subgroup G) ⊔ N' : Subgroup G) : Set G) 2 :=
          (mem_supported ℤ v).mp hv (Finsupp.mem_support_iff.mpr hu)
        exact hnf ⟨u, fun g hg => hus g (le_sup_right (a := (⊥ : Subgroup G)) hg)⟩
      rw [hv0, map_zero] at hdv
      have := congrArg (fun f => f PUnit.unit) hdv
      simp at this
    exact hN'b (le_bot_iff.mp (hbot ▸ hle N' hN'n hf))

end CDCompact.Comb.CombComplex
