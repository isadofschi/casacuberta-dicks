/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.PermComplex.Attach
import CDCompact.Shared.Data.Finsupp.Basic
import CDCompact.Shared.GroupTheory.GroupAction.Quotient

/-!
# Homology of attached layers ([OS02, Lemma B.1, Prop. 0.2(b)])

Let `L` be a layer of new cells on `C`, and consider a subcomplex of `L.ext` made of a family
`T` of old cells and a family `U` of new cells, i.e. `extFam T U n = inl '' T n ∪ inr '' U n`.

* `exactAt_ext`: the extended family is exact in degree `m` provided
  1. (*killing*) every `T`-cycle in degree `m + 1` is a boundary of `T` plus the boundary of a
     combination of new `U`-cells of degree `m + 2`;
  2. (*independence*) a combination of new `U`-cells of degree `m + 1` whose boundary is the
     boundary of a `T`-chain is zero.
  This single statement contains the chain-level content of [OS02, Lemma B.1] used in
  [OS02, Prop. 0.2(a,b,c)].
* `exactAt_ext_iff_of_empty`: with no new cells, exactness is unchanged.
* `fixOf_ext`: the `K`-fixed cells of `L.ext` are the old `K`-fixed cells and the new `K`-fixed
  cells. For orbits of type `G/H` (`attachLayer`), the new `K`-fixed cells are the `(q, i)` with
  `K ≤ q H q⁻¹` (`orbCell_fixed_iff`), so nothing new is `K`-fixed unless `K` is subconjugate to
  `H` (`attachLayer_fixOf_eq`).
-/

open Finsupp MulAction Set

namespace CDCompact.Smith.PermComplex

namespace Layer

variable {G : Type} [Group G] {C : PermComplex.{0} G ℤ} (L : Layer C)

/-- The boundary of new cells, extended linearly. -/
noncomputable def bL (n : ℕ) : (L.N (n + 1) →₀ ℤ) →ₗ[ℤ] (C.S n →₀ ℤ) :=
  linearCombination ℤ (L.b n)

lemma extD_mapDomain_inr (n : ℕ) (c : L.N (n + 1) →₀ ℤ) :
    L.extD n (mapDomain Sum.inr c) = mapDomain Sum.inl (L.bL n c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [mapDomain_add, map_add, hx, hy]
  | single y c =>
    rw [mapDomain_single,
      show (single (Sum.inr y) c : C.S (n + 1) ⊕ L.N (n + 1) →₀ ℤ) = c • single (Sum.inr y) 1
        by simp, map_zsmul, extD_single_inr, bL, linearCombination_single, mapDomain_smul]

/-- A family of cells of `L.ext` made of old cells `T` and new cells `U`. -/
def extFam (T : ∀ n, Set (C.S n)) (U : ∀ n, Set (L.N n)) (n : ℕ) : Set (C.S n ⊕ L.N n) :=
  Sum.inl '' T n ∪ Sum.inr '' U n

variable {L}

lemma comap_inl_mem {T : ∀ n, Set (C.S n)} {U : ∀ n, Set (L.N n)} {n : ℕ}
    {x : C.S n ⊕ L.N n →₀ ℤ} (hx : x ∈ supported ℤ ℤ (L.extFam T U n)) :
    comapDomain Sum.inl x Sum.inl_injective.injOn ∈ supported ℤ ℤ (T n) := by
  rw [mem_supported] at hx ⊢
  intro a ha
  have h : Sum.inl a ∈ x.support := by
    rw [Finset.mem_coe, Finsupp.mem_support_iff] at ha
    rw [Finsupp.mem_support_iff]
    simpa [comapDomain_apply] using ha
  rcases hx (Finset.mem_coe.mpr h) with ⟨t, ht, he⟩ | ⟨u, _, he⟩
  · exact Sum.inl_injective he ▸ ht
  · exact absurd he (by simp)

lemma comap_inr_mem {T : ∀ n, Set (C.S n)} {U : ∀ n, Set (L.N n)} {n : ℕ}
    {x : C.S n ⊕ L.N n →₀ ℤ} (hx : x ∈ supported ℤ ℤ (L.extFam T U n)) :
    comapDomain Sum.inr x Sum.inr_injective.injOn ∈ supported ℤ ℤ (U n) := by
  rw [mem_supported] at hx ⊢
  intro a ha
  have h : Sum.inr a ∈ x.support := by
    rw [Finset.mem_coe, Finsupp.mem_support_iff] at ha
    rw [Finsupp.mem_support_iff]
    simpa [comapDomain_apply] using ha
  rcases hx (Finset.mem_coe.mpr h) with ⟨t, _, he⟩ | ⟨u, hu, he⟩
  · exact absurd he (by simp)
  · exact Sum.inr_injective he ▸ hu

lemma inl_mem_extFam {T : ∀ n, Set (C.S n)} {U : ∀ n, Set (L.N n)} {n : ℕ}
    {a : C.S n →₀ ℤ} (ha : a ∈ supported ℤ ℤ (T n)) :
    mapDomain Sum.inl a ∈ supported ℤ ℤ (L.extFam T U n) :=
  supported_mono subset_union_left (mapDomain_mem_supported Sum.inl (Set.mapsTo_image _ _) ha)

lemma inr_mem_extFam {T : ∀ n, Set (C.S n)} {U : ∀ n, Set (L.N n)} {n : ℕ}
    {c : L.N n →₀ ℤ} (hc : c ∈ supported ℤ ℤ (U n)) :
    mapDomain Sum.inr c ∈ supported ℤ ℤ (L.extFam T U n) :=
  supported_mono subset_union_right (mapDomain_mem_supported Sum.inr (Set.mapsTo_image _ _) hc)

lemma extD_split (n : ℕ) (x : C.S (n + 1) ⊕ L.N (n + 1) →₀ ℤ) :
    L.extD n x = mapDomain Sum.inl (C.d n (comapDomain Sum.inl x Sum.inl_injective.injOn) +
      L.bL n (comapDomain Sum.inr x Sum.inr_injective.injOn)) := by
  conv_lhs => rw [← mapDomain_inl_add_mapDomain_inr x]
  rw [map_add, extD_mapDomain_inl, extD_mapDomain_inr, mapDomain_add]

/-- **Exactness of an extended family.** -/
theorem exactAt_ext {T : ∀ n, Set (C.S n)} {U : ∀ n, Set (L.N n)} (m : ℕ)
    (hkill : ∀ z ∈ supported ℤ ℤ (T (m + 1)), C.d m z = 0 →
      ∃ v ∈ supported ℤ ℤ (T (m + 2)), ∃ c ∈ supported ℤ ℤ (U (m + 2)),
        C.d (m + 1) v + L.bL (m + 1) c = z)
    (hind : ∀ c ∈ supported ℤ ℤ (U (m + 1)), ∀ v ∈ supported ℤ ℤ (T (m + 1)),
      L.bL m c = C.d m v → c = 0) :
    ExactAt L.ext.d (fun n => supported ℤ ℤ (L.extFam T U n)) m := by
  intro w hw hdw
  change L.extD m w = 0 at hdw
  set a := comapDomain Sum.inl w Sum.inl_injective.injOn
  set c := comapDomain Sum.inr w Sum.inr_injective.injOn
  have ha : a ∈ supported ℤ ℤ (T (m + 1)) := comap_inl_mem hw
  have hc : c ∈ supported ℤ ℤ (U (m + 1)) := comap_inr_mem hw
  rw [extD_split] at hdw
  have hsum : C.d m a + L.bL m c = 0 :=
    mapDomain_injective Sum.inl_injective (by rw [hdw, mapDomain_zero])
  have hc0 : c = 0 := hind c hc (-a) (Submodule.neg_mem _ ha) (by
    rw [map_neg]; exact eq_neg_of_add_eq_zero_right hsum)
  rw [hc0, map_zero, add_zero] at hsum
  obtain ⟨v, hv, c', hc', hvc⟩ := hkill a ha hsum
  refine ⟨mapDomain Sum.inl v + mapDomain Sum.inr c',
    Submodule.add_mem _ (inl_mem_extFam hv) (inr_mem_extFam hc'), ?_⟩
  change L.extD (m + 1) _ = w
  rw [map_add, extD_mapDomain_inl, extD_mapDomain_inr, ← mapDomain_add, hvc,
    ← mapDomain_inl_add_mapDomain_inr w]
  change mapDomain Sum.inl a = mapDomain Sum.inl a + mapDomain Sum.inr c
  rw [hc0, mapDomain_zero, add_zero]

/-- **No new cells: exactness unchanged.** -/
theorem exactAt_ext_iff_of_empty {T : ∀ n, Set (C.S n)} {U : ∀ n, Set (L.N n)}
    (hU : ∀ n, U n = ∅) (m : ℕ) :
    ExactAt L.ext.d (fun n => supported ℤ ℤ (L.extFam T U n)) m ↔
      ExactAt C.d (fun n => supported ℤ ℤ (T n)) m := by
  have hc0 : ∀ n (c : L.N n →₀ ℤ), c ∈ supported ℤ ℤ (U n) → c = 0 := by
    intro n c hc
    rw [hU n, supported_empty] at hc
    exact (Submodule.mem_bot ℤ).mp hc
  constructor
  · intro h z hz hdz
    obtain ⟨w, hw, hdw⟩ := h (mapDomain Sum.inl z) (inl_mem_extFam hz)
      (by change L.extD m _ = 0; rw [extD_mapDomain_inl, hdz, mapDomain_zero])
    change L.extD (m + 1) w = _ at hdw
    rw [extD_split, hc0 _ _ (comap_inr_mem hw), map_zero, add_zero] at hdw
    exact ⟨_, comap_inl_mem hw, mapDomain_injective Sum.inl_injective hdw⟩
  · intro h
    refine exactAt_ext m (fun z hz hdz => ?_) (fun c hc _ _ _ => hc0 _ c hc)
    obtain ⟨v, hv, hvz⟩ := h z hz hdz
    exact ⟨v, hv, 0, zero_mem _, by rw [map_zero, add_zero, hvz]⟩

/-- The `K`-fixed cells of the extension. -/
lemma fixOf_ext (K : Set G) (n : ℕ) :
    L.ext.FixOf K n = L.extFam (C.FixOf K) (fun n => {y : L.N n | ∀ h ∈ K, h • y = y}) n := by
  ext x
  have hl : ∀ (h : G) (s : C.S n),
      h • (Sum.inl s : C.S n ⊕ L.N n) = Sum.inl s ↔ h • s = s := fun h s => by
    rw [Sum.smul_inl, Sum.inl.injEq]
  have hr : ∀ (h : G) (y : L.N n),
      h • (Sum.inr y : C.S n ⊕ L.N n) = Sum.inr y ↔ h • y = y := fun h y => by
    rw [Sum.smul_inr, Sum.inr.injEq]
  rcases x with s | y
  · constructor
    · intro hs
      exact Or.inl ⟨s, fun h hh => (hl h s).mp (hs h hh), rfl⟩
    · rintro (⟨t, ht, he⟩ | ⟨u, _, he⟩)
      · cases he
        exact fun h hh => (hl h s).mpr (ht h hh)
      · cases he
  · constructor
    · intro hy
      exact Or.inr ⟨y, fun h hh => (hr h y).mp (hy h hh), rfl⟩
    · rintro (⟨t, _, he⟩ | ⟨u, hu, he⟩)
      · cases he
      · cases he
        exact fun h hh => (hr h y).mpr (hu h hh)

end Layer

/-! ### Fixed cells of orbits `G/H` -/

section Orbits

variable {G : Type} [Group G] {H : Subgroup G}

variable {C : PermComplex.{0} G ℤ} {ι : ℕ → Type} {z : ∀ n, ι (n + 1) → (C.S n →₀ ℤ)}
  {hz : ∀ n i, z n i ∈ supported ℤ ℤ (C.FixOf (H : Set G) n)}
  {hcyc : ∀ m i, C.d m (z (m + 1) i) = 0}

/-- **Attached orbits are invisible to subgroups not subconjugate to `H`.** -/
lemma attachLayer_newFix_empty (K : Subgroup G)
    (hK : ∀ g : G, ¬ K ≤ H.map (MulAut.conj g).toMonoidHom) (n : ℕ) :
    {y : (C.attachLayer z hz hcyc).N n | ∀ h ∈ (K : Set G), h • y = y} = ∅ := by
  refine eq_empty_of_forall_notMem fun y hy =>
    hK y.1.out ((QuotientGroup.forall_smul_eq_self_iff_le_map_conj_out y.1 K).mp ?_)
  intro k hk
  exact congrArg Prod.fst (hy k hk)

/-- **`K`-fixed sets are unchanged by attaching orbits `G/H` when `K` is not subconjugate to
`H`.** -/
theorem attachLayer_fixExact_iff (K : Subgroup G)
    (hK : ∀ g : G, ¬ K ≤ H.map (MulAut.conj g).toMonoidHom) :
    (C.attachLayer z hz hcyc).ext.FixExact (K : Set G) ↔ C.FixExact (K : Set G) := by
  unfold FixExact
  simp only [Layer.fixOf_ext]
  exact forall_congr' fun m =>
    Layer.exactAt_ext_iff_of_empty (attachLayer_newFix_empty K hK) m

end Orbits

end CDCompact.Smith.PermComplex
