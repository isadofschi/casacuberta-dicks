/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.OS.S4.Core
import CDCompact.Shared.GroupTheory.SubgroupConj
import CDCompact.Shared.GroupTheory.Solvable

/-!
# Group theory for [OS02, Prop. 5.12]

Everything is phrased through the derived series of a subgroup `X ≤ G` computed inside `G`
(`Subgroup.derivedSeriesIn X n`), so that "`K/H` solvable" becomes
`derivedSeriesIn K n ≤ H` and solvable extensions become additivity of the index.

* `stab_*`: the relation `Stab A Q` (`A` normalizes `Q`) and the derived series;
* `exists_normalized`: a solvable `N ⊴ C_G(L)` lies in a solvable `N' ≤ C_G(L)` normalized by
  `N_G(L)` (the join of the `N_G(L)`-conjugates of `N`);
* `key`, `claim3`, `claim4`: the facts about a maximal perfect `L ∈ F ∖ F'` used in [OS02, proof of
  Prop. 5.12]: every `J ∈ F` containing `L` has perfect core `L`; `J ⊔ N' ∈ F`; and `H ⊔ N'`
  contains `L` only if `H` does (for `H ⊔ L ∈ F`).
-/

open Subgroup (conjugateBy_conjugateBy)

namespace CDCompact.OS5.P512

open Subgroup OSCore
open scoped Pointwise commutatorElement

variable {G : Type} [Group G]

/-! ### Normalizing -/

lemma stab_mono_left {A A' Q : Subgroup G} (h : A' ≤ A) (hA : Stab A Q) : Stab A' Q :=
  fun l hl => hA l (h hl)

lemma stab_of_le_normalizer {A Q : Subgroup G} (h : A ≤ normalizer (Q : Set G)) : Stab A Q :=
  fun a ha q hq => (mem_normalizer_iff.mp (h ha) q).mp hq

lemma stab_sup_left {A B Q : Subgroup G} (hA : Stab A Q) (hB : Stab B Q) : Stab (A ⊔ B) Q :=
  stab_of_le_normalizer (sup_le (le_normalizer_of_stab hA) (le_normalizer_of_stab hB))

lemma stab_of_le_centralizer {A Q : Subgroup G} (h : A ≤ centralizer (Q : Set G)) : Stab A Q := by
  intro a ha q hq
  have := mem_centralizer_iff.mp (h ha) q hq
  rw [← this]; simpa [mul_assoc] using hq

lemma stab_commutator {K X Y : Subgroup G} (hX : Stab K X) (hY : Stab K Y) : Stab K ⁅X, Y⁆ := by
  rw [stab_iff] at *
  intro k hk
  rw [Subgroup.map_commutator]
  exact Subgroup.commutator_mono (hX k hk) (hY k hk)

lemma stab_ds {K X : Subgroup G} (h : Stab K X) : ∀ n, Stab K (derivedSeriesIn X n)
  | 0 => h
  | n + 1 => stab_commutator (stab_ds h n) (stab_ds h n)

lemma stab_centralizer {A Q : Subgroup G} (h : Stab A Q) : Stab A (centralizer (Q : Set G)) := by
  intro a ha x hx
  rw [mem_centralizer_iff] at hx ⊢
  intro q hq
  have hq' : a⁻¹ * q * a⁻¹⁻¹ ∈ Q := h a⁻¹ (A.inv_mem ha) q hq
  have hc := hx _ hq'
  calc q * (a * x * a⁻¹) = a * ((a⁻¹ * q * a⁻¹⁻¹) * x) * a⁻¹ := by group
    _ = a * (x * (a⁻¹ * q * a⁻¹⁻¹)) * a⁻¹ := by rw [hc]
    _ = a * x * a⁻¹ * q := by group

lemma normal_subgroupOf_of_stab {Q K : Subgroup G} (h : Stab K Q) : (Q.subgroupOf K).Normal :=
  ⟨fun n hn g => by
    rw [mem_subgroupOf] at hn ⊢
    simpa using h g g.2 n hn⟩

/-! ### Families closed under subgroups and solvable extensions -/

/-- Closure under subgroups and solvable extensions (the part of `IsSeparatingFamily` used). -/
structure Closed (F : Set (Subgroup G)) : Prop where
  le_mem : ∀ H ∈ F, ∀ K : Subgroup G, K ≤ H → K ∈ F
  ext_mem : ∀ H ∈ F, ∀ K : Subgroup G, H ≤ K → ∀ (_ : (H.subgroupOf K).Normal),
    Group.IsSolvable (K ⧸ H.subgroupOf K) → K ∈ F

lemma Closed.ext {F : Set (Subgroup G)} (hF : Closed F) {H K : Subgroup G} (hH : H ∈ F)
    (hHK : H ≤ K) (hst : Stab K H) {n : ℕ} (hn : derivedSeriesIn K n ≤ H) : K ∈ F := by
  haveI := normal_subgroupOf_of_stab hst
  exact hF.ext_mem H hH K hHK this (isSolvable_quotient_subgroupOf_iff.mpr ⟨n, hn⟩)

/-! ### Normalized solvable subgroups of the centralizer -/
variable [Finite G]

/-- **Making `N` normal in `N_G(L)`** ([OS02, proof of Prop. 5.12]): the join of the
`N_G(L)`-conjugates of a solvable `N ⊴ C_G(L)` is solvable, lies in `C_G(L)` and is normalized
by `N_G(L)`. -/
theorem exists_normalized (L N : Subgroup G) (hNC : N ≤ centralizer (L : Set G))
    (hNn : (N.subgroupOf (centralizer (L : Set G))).Normal) (hNs : Group.IsSolvable N) :
    ∃ N' : Subgroup G, N ≤ N' ∧ N' ≤ centralizer (L : Set G) ∧
      Stab (normalizer (L : Set G)) N' ∧ ∃ r, derivedSeriesIn N' r = ⊥ := by
  classical
  set C := centralizer (L : Set G)
  set Nm := normalizer (L : Set G)
  obtain ⟨r0, hr0⟩ := (isSolvable_iff_exists_derivedSeriesIn_eq_bot N).mp hNs
  let f : Nm → Subgroup G := fun g => N.map (MulAut.conj (g : G)).toMonoidHom
  -- conjugating by `g ∈ N_G(L)` preserves `L` and `C_G(L)`
  have hgL : ∀ g ∈ Nm, ∀ l ∈ L, g⁻¹ * l * g ∈ L := by
    intro g hg l hl
    refine (mem_normalizer_iff.mp hg (g⁻¹ * l * g)).mpr ?_
    simpa [mul_assoc] using hl
  have hgL' : ∀ g ∈ Nm, ∀ l ∈ L, g * l * g⁻¹ ∈ L := fun g hg l hl =>
    (mem_normalizer_iff.mp hg l).mp hl
  have hgC : ∀ g ∈ Nm, ∀ c ∈ C, g⁻¹ * c * g ∈ C := by
    intro g hg c hc
    rw [mem_centralizer_iff] at hc ⊢
    intro l hl
    have := hc _ (hgL' g hg l hl)
    calc l * (g⁻¹ * c * g) = g⁻¹ * ((g * l * g⁻¹) * c) * g := by group
      _ = g⁻¹ * (c * (g * l * g⁻¹)) * g := by rw [this]
      _ = g⁻¹ * c * g * l := by group
  have hfC : ∀ g, f g ≤ C := by
    rintro ⟨g, hg⟩ _ ⟨x, hx, rfl⟩
    rw [mem_centralizer_iff]
    intro l hl
    have hc := mem_centralizer_iff.mp (hNC hx) _ (hgL g hg l hl)
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    calc l * (g * x * g⁻¹) = g * ((g⁻¹ * l * g) * x) * g⁻¹ := by group
      _ = g * (x * (g⁻¹ * l * g)) * g⁻¹ := by rw [hc]
      _ = g * x * g⁻¹ * l := by group
  have hfst : ∀ g, Stab C (f g) := by
    rintro ⟨g, hg⟩ c hc _ ⟨x, hx, rfl⟩
    have hc' : g⁻¹ * c * g ∈ C := hgC g hg c hc
    have hmem := hNn.conj_mem ⟨x, hNC hx⟩ (by rw [mem_subgroupOf]; exact hx) ⟨_, hc'⟩
    rw [mem_subgroupOf] at hmem
    refine ⟨(g⁻¹ * c * g) * x * (g⁻¹ * c * g)⁻¹, by simpa using hmem, ?_⟩
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    group
  have hfds : ∀ g, derivedSeriesIn (f g) r0 = ⊥ := fun g => by
    simp only [f]; rw [derivedSeriesIn_map, hr0, Subgroup.map_bot]
  -- finite joins
  have hfin : ∀ s : Finset Nm, (∃ r,
      derivedSeriesIn (s.sup f) r = ⊥) ∧ Stab C (s.sup f) ∧ s.sup f ≤ C := by
    intro s
    induction s using Finset.induction_on with
    | empty =>
      refine ⟨⟨0, rfl⟩, ?_, bot_le⟩
      rw [Finset.sup_empty, stab_iff]
      intro c _
      rw [Subgroup.map_bot]
    | insert a s _ ih =>
      obtain ⟨⟨r, hr⟩, hst, hle⟩ := ih
      rw [Finset.sup_insert]
      refine ⟨⟨r0 + r, ?_⟩, stab_sup (hfst a) hst, sup_le (hfC a) hle⟩
      rw [← derivedSeriesIn_derivedSeriesIn, eq_bot_iff]
      calc derivedSeriesIn (derivedSeriesIn (f a ⊔ s.sup f) r0) r ≤ derivedSeriesIn (derivedSeriesIn
          (f a) r0 ⊔ s.sup f) r :=
            derivedSeriesIn_mono (derivedSeriesIn_sup_le (le_normalizer_of_stab (stab_mono_left (hfC
                a) hst)) r0) r
        _ = ⊥ := by rw [hfds, bot_sup_eq, hr]
  haveI : Fintype Nm := Fintype.ofFinite Nm
  set N' := ⨆ g : Nm, f g
  have hN' : N' = Finset.univ.sup f := (Finset.sup_univ_eq_iSup f).symm
  obtain ⟨hsolv, -, hle⟩ := hfin Finset.univ
  refine ⟨N', ?_, hN' ▸ hle, ?_, hN' ▸ hsolv⟩
  · intro x hx
    refine le_iSup f ⟨1, one_mem _⟩ ⟨x, hx, ?_⟩
    simp
  · rw [stab_iff]
    intro h hh
    rw [Subgroup.map_iSup]
    refine iSup_le fun g => le_iSup_of_le ⟨h * g, mul_mem hh g.2⟩ ?_
    exact (conjugateBy_conjugateBy h g N).le

/-! ### The facts about a maximal perfect `L ∈ F ∖ F'` -/

section Max

variable {F' F : Set (Subgroup G)} (hF' : Closed F') (hF : Closed F) {L : Subgroup G}
  (hLF' : L ∉ F') (hLp : ⁅L, L⁆ = L)
  (hmax : ∀ P ∈ F, P ∉ F' → ⁅P, P⁆ = P → Nat.card P ≤ Nat.card L)

include hF' hF hLF' hLp hmax

/-- Every `J ∈ F` containing `L` has perfect core `L`. -/
theorem key {J : Subgroup G} (hJ : J ∈ F) (hLJ : L ≤ J) : ∃ k, derivedSeriesIn J k = L := by
  obtain ⟨k, hk⟩ := exists_derivedSeriesIn_stable J
  have hLk := le_derivedSeriesIn_of_commutator_eq hLp hLJ k
  refine ⟨k, (Subgroup.eq_of_le_of_card_ge hLk (hmax _ (hF.le_mem J hJ _ (derivedSeriesIn_le_self J
      k))
    (fun h => hLF' (hF'.le_mem _ h L hLk)) (commutator_derivedSeriesIn_of_stable hk))).symm⟩

theorem stab_of_le {J : Subgroup G} (hJ : J ∈ F) (hLJ : L ≤ J) : Stab J L := by
  obtain ⟨k, hk⟩ := key hF' hF hLF' hLp hmax hJ hLJ
  exact hk ▸ stab_ds (stab_self J) k

variable {N' : Subgroup G} (hN'C : N' ≤ centralizer (L : Set G))
  (hN'st : Stab (normalizer (L : Set G)) N') {r : ℕ} (hr : derivedSeriesIn N' r = ⊥)

include hN'C hN'st hr

theorem claim3 (hLF : L ∈ F) {J : Subgroup G} (hJ : J ∈ F) (hLJ : L ≤ J) : J ⊔ N' ∈ F := by
  obtain ⟨k, hk⟩ := key hF' hF hLF' hLp hmax hJ hLJ
  have hJL : Stab J L := hk ▸ stab_ds (stab_self J) k
  have hJN : Stab J N' := stab_mono_left (le_normalizer_of_stab hJL) hN'st
  have hNL : Stab N' L := stab_of_le_centralizer hN'C
  refine hF.ext hLF (hLJ.trans le_sup_left) (stab_sup_left hJL hNL) (n := k + r) ?_
  rw [← derivedSeriesIn_derivedSeriesIn]
  calc derivedSeriesIn (derivedSeriesIn (J ⊔ N') k) r ≤ derivedSeriesIn (L ⊔ N') r :=
      derivedSeriesIn_mono ((derivedSeriesIn_sup_le (le_normalizer_of_stab hJN) k).trans (by rw
          [hk])) r
    _ = derivedSeriesIn (N' ⊔ L) r := by rw [sup_comm]
    _ ≤ derivedSeriesIn N' r ⊔ L := derivedSeriesIn_sup_le (le_normalizer_of_stab hNL) r
    _ = L := by rw [hr, bot_sup_eq]

theorem claim4 {H : Subgroup G} (hHL : H ⊔ L ∈ F) (hLH : ¬ L ≤ H) : ¬ L ≤ H ⊔ N' := by
  intro hle
  obtain ⟨k, hk⟩ := key hF' hF hLF' hLp hmax hHL le_sup_right
  have hJL : Stab (H ⊔ L) L := by
    have := stab_ds (stab_self (H ⊔ L)) k; rwa [hk] at this
  have hHN : Stab H N' := stab_mono_left (le_sup_left.trans (le_normalizer_of_stab hJL)) hN'st
  have h1 : derivedSeriesIn (H ⊔ N') k ≤ (H ⊓ L) ⊔ N' :=
    (derivedSeriesIn_sup_le (le_normalizer_of_stab hHN) k).trans (sup_le_sup_right (le_inf
        (derivedSeriesIn_le_self H k)
      (hk ▸ derivedSeriesIn_mono le_sup_left k)) _)
  have hNHL : Stab N' (H ⊓ L) := stab_of_le_centralizer (hN'C.trans
    (centralizer_le fun x hx => (Subgroup.mem_inf.mp hx).2))
  have h2 : derivedSeriesIn (H ⊔ N') (k + r) ≤ H ⊓ L := by
    rw [← derivedSeriesIn_derivedSeriesIn]
    calc derivedSeriesIn (derivedSeriesIn (H ⊔ N') k) r ≤ derivedSeriesIn ((H ⊓ L) ⊔ N') r :=
        derivedSeriesIn_mono h1 r
      _ = derivedSeriesIn (N' ⊔ (H ⊓ L)) r := by rw [sup_comm]
      _ ≤ derivedSeriesIn N' r ⊔ (H ⊓ L) := derivedSeriesIn_sup_le (le_normalizer_of_stab hNHL) r
      _ = H ⊓ L := by rw [hr, bot_sup_eq]
  exact hLH ((le_derivedSeriesIn_of_commutator_eq hLp hle (k + r)).trans (h2.trans inf_le_left))

end Max

end CDCompact.OS5.P512
