/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.Prop512Group
import CDCompact.OS.S5.Defs
import CDCompact.OS.S0.NerveQuillen
import CDCompact.OS.S0.NerveRemove

/-!
# [OS02, Prop. 5.12], chain level

`osProp512Chain`.

* `qisoAt_glue` (Mayer–Vietoris, relative form): if every chain of `A ∪ B` lies in `A` or in `B`,
  and `Δ(B)`, `Δ(A ∩ B)` are acyclic, then `Δ(A) ⊆ Δ(A ∪ B)` is a homology isomorphism.
* `step_qiso`: for a maximal perfect `L ∈ F ∖ F'` with `F'' = {H ∈ F | L ⊄ H}`,
  `Δ(F_{≥𝓗}) = Δ(F''_{≥𝓗}) ∪ Δ((K_L)_{≥𝓗})` with `K_L = {H | HL ∈ F}`; the chains of
  `(K_L)_{≥𝓗}` and of `(K_L)_{≥𝓗} ∩ F''` are contracted by `H ↦ H N'` (Lemma 0.3(b),
  `Nerve.exactAt_of_sup_mem`), `N'` the `N_G(L)`-normalized solvable subgroup of `C_G(L)`.
* `nerve_qiso`: induction on `|F ∖ F'|`, peeling off one maximal perfect `L` at a time.
* `condA_of_condB`: (b) ⇒ (a), with `N = C_G(L')`, `L'` the perfect core of `L C_G(L)`.
* The orbit statement follows by Prop. 5.5, map form (`EqChainMap.orbit_qisoAt`).
-/

open Finsupp Set CDCompact.Smith CDCompact.Nerve

namespace CDCompact.OS5.P512

open OSCore Subgroup

/-! ### Gluing along an acyclic intersection -/

section Glue

variable {α : Type} [PartialOrder α]

lemma inP_inter (A B : Set α) : ∀ n, inP (A ∩ B) n = inP A n ∩ inP B n
  | 0 => (Set.inter_self _).symm
  | 1 => (Set.inter_self _).symm
  | n + 2 => by
    ext σ
    change (∀ i, σ.1 i ∈ A ∩ B) ↔ (∀ i, σ.1 i ∈ A) ∧ (∀ i, σ.1 i ∈ B)
    exact forall_and

/-- **Gluing along an acyclic intersection** (relative Mayer–Vietoris). -/
theorem qisoAt_glue (A B : Set α) (hcov : ∀ n, inP (A ∪ B) n ⊆ inP A n ∪ inP B n)
    (hB : ∀ m, ExactAt (od α) (fun n => supported ℤ ℤ (inP B n)) m)
    (hAB : ∀ m, ExactAt (od α) (fun n => supported ℤ ℤ (inP (A ∩ B) n)) m) (m : ℕ) :
    QIsoAt (od α) (od α) (fun n => supported ℤ ℤ (inP A n))
      (fun n => supported ℤ ℤ (inP (A ∪ B) n)) (fun _ => LinearMap.id) m := by
  have hsplit : ∀ n (z : oS α n →₀ ℤ), z ∈ supported ℤ ℤ (inP (A ∪ B) n) →
      ∃ x ∈ supported ℤ ℤ (inP A n), ∃ y ∈ supported ℤ ℤ (inP B n), z = x + y := by
    intro n z hz
    have := supported_mono (hcov n) hz
    rw [supported_union] at this
    obtain ⟨x, hx, y, hy, rfl⟩ := Submodule.mem_sup.mp this
    exact ⟨x, hx, y, hy, rfl⟩
  have hint : ∀ n (z : oS α n →₀ ℤ), z ∈ supported ℤ ℤ (inP A n) →
      z ∈ supported ℤ ℤ (inP B n) → z ∈ supported ℤ ℤ (inP (A ∩ B) n) := by
    intro n z h1 h2
    rw [inP_inter, supported_inter]
    exact ⟨h1, h2⟩
  have hIA : ∀ n, supported ℤ ℤ (inP (A ∩ B) n) ≤ supported ℤ ℤ (inP A n) :=
    fun n => supported_mono (inP_mono inter_subset_left n)
  have hIB : ∀ n, supported ℤ ℤ (inP (A ∩ B) n) ≤ supported ℤ ℤ (inP B n) :=
    fun n => supported_mono (inP_mono inter_subset_right n)
  have hBU : ∀ n, supported ℤ ℤ (inP B n) ≤ supported ℤ ℤ (inP (A ∪ B) n) :=
    fun n => supported_mono (inP_mono subset_union_right n)
  constructor
  · intro z hz hdz
    obtain ⟨x, hx, y, hy, rfl⟩ := hsplit _ z hz
    have hyx : od α m y = -od α m x := by
      rw [map_add] at hdz; exact eq_neg_of_add_eq_zero_right hdz
    have hdy : od α m y ∈ supported ℤ ℤ (inP (A ∩ B) m) := by
      refine hint m _ ?_ (od_mem_inP B m hy)
      rw [hyx]; exact Submodule.neg_mem _ (od_mem_inP A m hx)
    obtain ⟨u, hu, hdu⟩ : ∃ u ∈ supported ℤ ℤ (inP (A ∩ B) (m + 1)), od α m u = od α m y := by
      rcases m with _ | k
      · exact ⟨0, zero_mem _, Finsupp.ext fun s => isEmptyElim (α := PEmpty) s⟩
      · exact hAB k _ hdy (od_od k y)
    obtain ⟨b, hb, hdb⟩ := hB m (y - u) (sub_mem hy (hIB _ hu)) (by rw [map_sub, hdu, sub_self])
    refine ⟨x + u, add_mem hx (hIA _ hu), ?_, b, hBU _ hb, ?_⟩
    · rw [map_add, hdu, ← map_add]; exact hdz
    · simp only [LinearMap.id_apply]; rw [hdb]; abel
  · intro x hx hdx w hw hxw
    simp only [LinearMap.id_apply] at hxw
    obtain ⟨a, ha, b, hb, rfl⟩ := hsplit _ w hw
    have hbx : od α (m + 1) b = x - od α (m + 1) a := by rw [hxw, map_add]; abel
    have hdb : od α (m + 1) b ∈ supported ℤ ℤ (inP (A ∩ B) (m + 1)) := by
      refine hint _ _ ?_ (od_mem_inP B _ hb)
      rw [hbx]; exact sub_mem hx (od_mem_inP A _ ha)
    obtain ⟨c, hc, hdc⟩ := hAB m _ hdb (od_od m b)
    exact ⟨a + c, add_mem ha (hIA _ hc), by rw [map_add, hdc, hxw, map_add]⟩

end Glue

/-! ### One step: removing the members above a maximal perfect `L` -/

variable {G : Type} [Group G]

theorem step_qiso (𝓗 F : Set (Subgroup G)) (hFle : ∀ H ∈ F, ∀ K : Subgroup G, K ≤ H → K ∈ F)
    (L N' : Subgroup G) (hLF : L ∈ F)
    (hc3 : ∀ J ∈ F, L ≤ J → J ⊔ N' ∈ F)
    (hc4 : ∀ H : Subgroup G, H ⊔ L ∈ F → ¬ L ≤ H → ¬ L ≤ H ⊔ N')
    (hN'L : ¬ L ≤ N') (hNH : ∃ X ∈ 𝓗, X ≤ N') (m : ℕ) :
    QIsoAt (od (Subgroup G)) (od (Subgroup G))
      (fun n => supported ℤ ℤ (inP (famGe {H | H ∈ F ∧ ¬ L ≤ H} 𝓗) n))
      (fun n => supported ℤ ℤ (inP (famGe F 𝓗) n)) (fun _ => LinearMap.id) m := by
  set A := famGe {H | H ∈ F ∧ ¬ L ≤ H} 𝓗 with hAdef
  set B := famGe {H : Subgroup G | H ⊔ L ∈ F} 𝓗 with hBdef
  have hBF : ∀ H : Subgroup G, H ⊔ L ∈ F → H ∈ F := fun H h => hFle _ h H le_sup_left
  have hS : famGe F 𝓗 = A ∪ B := by
    ext H
    constructor
    · rintro ⟨hH, hX⟩
      by_cases hL : L ≤ H
      · exact Or.inr ⟨show H ⊔ L ∈ F by rwa [sup_eq_left.mpr hL], hX⟩
      · exact Or.inl ⟨⟨hH, hL⟩, hX⟩
    · rintro (⟨⟨hH, -⟩, hX⟩ | ⟨hH, hX⟩)
      · exact ⟨hH, hX⟩
      · exact ⟨hBF H hH, hX⟩
  have hN'F : N' ⊔ L ∈ F := by rw [sup_comm]; exact hc3 L hLF le_rfl
  have hsupF : ∀ H : Subgroup G, H ⊔ L ∈ F → (H ⊔ N') ⊔ L ∈ F := fun H hH =>
    hFle _ (hc3 _ hH le_sup_right) _
      (sup_le (sup_le (le_sup_left.trans le_sup_left) le_sup_right) (le_sup_right.trans le_sup_left))
  have hX' : ∀ H : Subgroup G, (∃ X ∈ 𝓗, X ≤ H) → ∃ X ∈ 𝓗, X ≤ H ⊔ N' := by
    rintro H ⟨X, hX, hXH⟩; exact ⟨X, hX, hXH.trans le_sup_left⟩
  rw [hS]
  refine qisoAt_glue A B ?_ ?_ ?_ m
  · intro n
    match n with
    | 0 => intro _ _; exact Or.inl (Set.mem_univ _)
    | 1 => intro _ _; exact Or.inl (Set.mem_univ _)
    | k + 2 =>
      intro σ hσ
      have hS' : ∀ j, σ.1 j ∈ famGe F 𝓗 := fun j => by rw [hS]; exact hσ j
      by_cases hall : ∀ i, σ.1 i ∈ A
      · exact Or.inl hall
      · right
        obtain ⟨i, hi⟩ := not_forall.mp hall
        have hLi : L ≤ σ.1 i := by
          by_contra h; exact hi ⟨⟨(hS' i).1, h⟩, (hS' i).2⟩
        have htop : σ.1 (Fin.last k) ∈ F := (hS' _).1
        have hLt : L ≤ σ.1 (Fin.last k) := hLi.trans (σ.2.monotone (Fin.le_last i))
        intro j
        exact ⟨hFle _ htop _ (sup_le (σ.2.monotone (Fin.le_last j)) hLt), (hS' j).2⟩
  · intro m'
    exact exactAt_of_sup_mem B (H₀ := N') ⟨hN'F, hNH⟩
      (fun H hH => ⟨hsupF H hH.1, hX' H hH.2⟩) m'
  · intro m'
    refine exactAt_of_sup_mem (A ∩ B) (H₀ := N') ⟨⟨⟨hBF _ hN'F, hN'L⟩, hNH⟩, ⟨hN'F, hNH⟩⟩
      (fun H hH => ?_) m'
    obtain ⟨⟨⟨-, hLH⟩, hX⟩, ⟨hHL, -⟩⟩ := hH
    exact ⟨⟨⟨hBF _ (hsupF H hHL), hc4 H hHL hLH⟩, hX' H hX⟩, ⟨hsupF H hHL, hX' H hX⟩⟩

/-! ### The induction -/

variable [Finite G]

/-- Hypothesis (a) of [OS02, Prop. 5.12]. -/
def CondA (F' F 𝓗 : Set (Subgroup G)) : Prop :=
  ∀ L ∈ F, L ∉ F' → ⁅L, L⁆ = L →
    ∃ N : Subgroup G, N ∈ 𝓗 ∧ Group.IsSolvable N ∧
      N ≤ Subgroup.centralizer (L : Set G) ∧
      (N.subgroupOf (Subgroup.centralizer (L : Set G))).Normal

/-- **[OS02, Prop. 5.12] under (a), nerve form**: `Δ(F'_{≥𝓗}) ⊆ Δ(F_{≥𝓗})` is a homology
isomorphism. -/
theorem nerve_qiso (𝓗 : Set (Subgroup G)) : ∀ (k : ℕ) (F' F : Set (Subgroup G)),
    Closed F' → Closed F → (⊥ : Subgroup G) ∈ F' → F' ⊆ F → (F \ F').ncard = k →
    CondA F' F 𝓗 → ∀ m, QIsoAt (od (Subgroup G)) (od (Subgroup G))
      (fun n => supported ℤ ℤ (inP (famGe F' 𝓗) n))
      (fun n => supported ℤ ℤ (inP (famGe F 𝓗) n)) (fun _ => LinearMap.id) m := by
  intro k
  induction k using Nat.strong_induction_on with
  | _ k ih =>
  intro F' F hF' hF hbot hsub hk hA m
  by_cases hEq : F ⊆ F'
  · have : F = F' := Subset.antisymm hEq hsub
    subst this
    exact qisoAt_refl m
  obtain ⟨H, hHF, hHF'⟩ := not_subset.mp hEq
  obtain ⟨j, hj⟩ := exists_derivedSeriesIn_stable H
  have hne : {P : Subgroup G | P ∈ F ∧ P ∉ F' ∧ ⁅P, P⁆ = P}.Nonempty :=
    ⟨derivedSeriesIn H j, hF.le_mem H hHF _ (derivedSeriesIn_le_self H j),
      fun hP => hHF' (hF'.ext hP (derivedSeriesIn_le_self H j) (stab_ds (stab_self H) j) (n := j)
          le_rfl),
      commutator_derivedSeriesIn_of_stable hj⟩
  obtain ⟨L, ⟨hLF, hLF', hLp⟩, hLmax⟩ :=
    Set.exists_max_image _ (fun P : Subgroup G => Nat.card P) (Set.toFinite _) hne
  have hmax : ∀ P ∈ F, P ∉ F' → ⁅P, P⁆ = P → Nat.card P ≤ Nat.card L :=
    fun P h1 h2 h3 => hLmax P ⟨h1, h2, h3⟩
  obtain ⟨N, hN𝓗, hNs, hNC, hNn⟩ := hA L hLF hLF' hLp
  obtain ⟨N', hNN', hN'C, hN'st, r, hr⟩ := exists_normalized L N hNC hNn hNs
  have hN'L : ¬ L ≤ N' := by
    intro hle
    have h0 : L = ⊥ := le_bot_iff.mp (hr ▸ le_derivedSeriesIn_of_commutator_eq hLp hle r)
    exact hLF' (h0 ▸ hbot)
  set F'' := {H : Subgroup G | H ∈ F ∧ ¬ L ≤ H} with hF''def
  have hF'' : Closed F'' := by
    refine ⟨fun H hH K hKH => ⟨hF.le_mem H hH.1 K hKH, fun hLK => hH.2 (hLK.trans hKH)⟩,
      fun H hH K hHK hn hs => ⟨hF.ext_mem H hH.1 K hHK hn hs, fun hLK => ?_⟩⟩
    have := hn
    obtain ⟨n, hn'⟩ := (isSolvable_quotient_subgroupOf_iff (Q := H) (K := K)).mp hs
    exact hH.2 ((le_derivedSeriesIn_of_commutator_eq hLp hLK n).trans hn')
  have hsub' : F' ⊆ F'' := fun H hH => ⟨hsub hH, fun hLH => hLF' (hF'.le_mem H hH L hLH)⟩
  have hlt : (F'' \ F').ncard < k := by
    rw [← hk]
    refine Set.ncard_lt_ncard ⟨fun H hH => ⟨hH.1.1, hH.2⟩, fun h => ?_⟩ (Set.toFinite _)
    exact (h ⟨hLF, hLF'⟩).1.2 le_rfl
  have h1 := ih _ hlt F' F'' hF' hF'' hbot hsub' rfl
    (fun P hP hP' hPp => hA P hP.1 hP' hPp) m
  have h2 := step_qiso 𝓗 F hF.le_mem L N' hLF
    (fun J hJ hLJ => claim3 hF' hF hLF' hLp hmax hN'C hN'st hr hLF hJ hLJ)
    (fun H hHL hLH => claim4 hF' hF hLF' hLp hmax hN'C hN'st hr hHL hLH)
    hN'L ⟨N, hN𝓗, hNN'⟩ m
  exact qisoAt_trans_id (supported_mono (inP_mono (famGe_mono hsub' 𝓗) _))
    (supported_mono (inP_mono (famGe_mono (F₀ := F'') (F := F) (fun H hH => hH.1) 𝓗) _)) h1 h2

/-! ### (b) ⇒ (a) -/

lemma exists_perfectRadical_eq : ∃ k, perfectRadical G = derivedSeriesIn ⊤ k ∧
    ∀ m, k ≤ m → derivedSeriesIn (⊤ : Subgroup G) m = derivedSeriesIn ⊤ k := by
  obtain ⟨k, hk⟩ := exists_derivedSeriesIn_stable (⊤ : Subgroup G)
  refine ⟨k, le_antisymm ?_ ?_, hk⟩
  · exact (iInf_le _ k).trans (derivedSeriesIn_top k).ge
  · refine le_iInf fun n => ?_
    rw [← derivedSeriesIn_top]
    rcases le_total n k with h | h
    · exact derivedSeriesIn_antitone _ h
    · exact (hk n h).ge

theorem condA_of_condB {F' F 𝓗 : Set (Subgroup G)} (hF' : Closed F') (hbot : (⊥ : Subgroup G) ∈ F')
    (hF : Closed F) (htop : (⊤ : Subgroup G) ∉ F) (hsimp : IsSimpleGroup (perfectRadical G))
    (hb : ∀ L : Subgroup G, ⁅L, L⁆ = L → L ≠ perfectRadical G → L ∉ F' →
      Subgroup.centralizer (L : Set G) ∈ 𝓗) : CondA F' F 𝓗 := by
  intro L hLF hLF' hLp
  set C := Subgroup.centralizer (L : Set G) with hCdef
  set X := L ⊔ C with hXdef
  obtain ⟨k, hk⟩ := exists_derivedSeriesIn_stable X
  set L' := derivedSeriesIn X k with hL'def
  have hL'p : ⁅L', L'⁆ = L' := commutator_derivedSeriesIn_of_stable hk
  have hLL' : L ≤ L' := le_derivedSeriesIn_of_commutator_eq hLp le_sup_left k
  have hXL : Stab X L := stab_sup_left (stab_self L) (stab_of_le_centralizer le_rfl)
  have hXL' : Stab X L' := stab_ds (stab_self X) k
  have hCC : Subgroup.centralizer (L' : Set G) ≤ C := Subgroup.centralizer_le hLL'
  refine ⟨Subgroup.centralizer (L' : Set G), hb L' hL'p ?_ (fun h => hLF' (hF'.le_mem _ h _ hLL')),
    ?_, hCC, normal_subgroupOf_of_stab (stab_centralizer (stab_mono_left le_sup_right hXL'))⟩
  · intro heq
    have hs : IsSimpleGroup L' := by rw [heq]; exact hsimp
    have hn : (L.subgroupOf L').Normal :=
      normal_subgroupOf_of_stab (stab_mono_left (derivedSeriesIn_le_self X k) hXL)
    have := hs
    have := hn
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal (L.subgroupOf L') with h | h
    · rw [Subgroup.subgroupOf_eq_bot] at h
      exact hLF' ((h.eq_bot_of_le hLL') ▸ hbot)
    · rw [Subgroup.subgroupOf_eq_top] at h
      have hLeq : L = perfectRadical G := (le_antisymm hLL' h).trans heq
      obtain ⟨kk, hkk, -⟩ := exists_perfectRadical_eq (G := G)
      rw [hkk] at hLeq
      refine htop (hF.ext hLF le_top ?_ (n := kk) hLeq.ge)
      rw [hLeq]; exact stab_ds (stab_self ⊤) kk
  · refine (isSolvable_iff_exists_derivedSeriesIn_eq_bot _).mpr ⟨k + 1, ?_⟩
    have hD : derivedSeriesIn (Subgroup.centralizer (L' : Set G)) k ≤ L' := derivedSeriesIn_mono
        (hCC.trans le_sup_right) k
    have hD2 := derivedSeriesIn_le_self (Subgroup.centralizer (L' : Set G)) k
    rw [derivedSeriesIn_succ, eq_bot_iff]
    calc _ ≤ ⁅Subgroup.centralizer (L' : Set G), L'⁆ := Subgroup.commutator_mono hD2 hD
      _ = ⊥ := Subgroup.commutator_eq_bot_iff_le_centralizer.mpr le_rfl

end CDCompact.OS5.P512

namespace CDCompact.OS5

open P512

/-- **[OS02, Prop. 5.12]**, chain level. Let `F' ⊊ F` be separating
and `𝓗 ⊆ F` a subfamily. Assume (a) for each perfect `L ∈ F ∖ F'` there is a solvable
`N ⊴ C_G(L)` with `N ∈ 𝓗`; or (b) `L_max` is simple and `C_G(L) ∈ 𝓗` for each perfect
subgroup `L ≠ L_max` of `G` not in `F'`. Then the inclusion `Δ(F'_{≥𝓗}) → Δ(F_{≥𝓗})` and its
orbit map `Δ(F'_{≥𝓗})/G → Δ(F_{≥𝓗})/G` are homology isomorphisms in every degree.

"Perfect" is `⁅L, L⁆ = L`; `L_max` is `perfectRadical G`. [OS02] concludes a homotopy
equivalence for the inclusion; the chain-level form records the homology isomorphism.

**[OS02, Prop. 5.12]**, chain level. -/
theorem osProp512Chain :
    ∀ (G : Type) [Group G] [Finite G] (F' F 𝓗 : Set (Subgroup G)),
      IsSeparatingFamily F' → IsSeparatingFamily F → ∀ hsub : F' ⊂ F, 𝓗 ⊆ F →
      IsConjClosed 𝓗 →
      ((∀ L ∈ F, L ∉ F' → ⁅L, L⁆ = L →
          ∃ N : Subgroup G, N ∈ 𝓗 ∧ Group.IsSolvable N ∧
            N ≤ Subgroup.centralizer (L : Set G) ∧
            (N.subgroupOf (Subgroup.centralizer (L : Set G))).Normal) ∨
        (IsSimpleGroup (perfectRadical G) ∧
          ∀ L : Subgroup G, ⁅L, L⁆ = L → L ≠ perfectRadical G → L ∉ F' →
            Subgroup.centralizer (L : Set G) ∈ 𝓗)) →
      (∀ m, QIsoAt (od (Subgroup G)) (od (Subgroup G))
        (fun n => supported ℤ ℤ (inP (famGe F' 𝓗) n)) (fun n => supported ℤ ℤ (inP (famGe F 𝓗) n))
        (fun _ => LinearMap.id) m) ∧
      ∀ (hP' : IsConjClosed (famGe F' 𝓗)) (hP : IsConjClosed (famGe F 𝓗)) (m : ℕ),
        QIsoAt ((Nerve.nerveC (famGe F' 𝓗) hP').orbitD ⊤) ((Nerve.nerveC (famGe F 𝓗) hP).orbitD ⊤)
          (fun _ => ⊤) (fun _ => ⊤) ((OS5.inclEq (famGe_mono hsub.subset 𝓗) hP' hP).fbar ⊤) m := by
  intro G _ _ F' F 𝓗 hF' hF hsub _ _ hab
  have hC' : Closed F' := ⟨hF'.le_mem, hF'.ext_mem⟩
  have hC : Closed F := ⟨hF.le_mem, hF.ext_mem⟩
  have hbot : (⊥ : Subgroup G) ∈ F' := by
    obtain ⟨H, hH⟩ := hF'.nonempty; exact hF'.le_mem H hH ⊥ bot_le
  have hA : CondA F' F 𝓗 := by
    rcases hab with ha | ⟨hsimp, hb⟩
    · exact ha
    · exact condA_of_condB hC' hbot hC hF.top_notMem hsimp hb
  have hnerve := nerve_qiso 𝓗 _ F' F hC' hC hbot hsub.subset rfl hA
  refine ⟨hnerve, fun hP' hP m => ?_⟩
  have hA' := nerveC_bounded (famGe F' 𝓗) hP'
  have hB' := nerveC_bounded (famGe F 𝓗) hP
  refine EqChainMap.orbit_qisoAt (inclEq (famGe_mono hsub.subset 𝓗) hP' hP) ⊤
    (N := max (Nat.card ↥(famGe F' 𝓗) + 2) (Nat.card ↥(famGe F 𝓗) + 2))
    (fun n hn => hA' n (le_trans (le_max_left _ _) hn))
    (fun n hn => hB' n (le_trans (le_max_right _ _) hn))
    (inferInstanceAs (IsEmpty PEmpty)) (inferInstanceAs (IsEmpty PEmpty)) (fun k => ?_) m
  have hr : range (OrderEmbedding.subtype (· ∈ famGe F 𝓗)) = famGe F 𝓗 := Subtype.range_coe
  refine qisoAt_of_embed (Set.inclusionOrderEmbedding (famGe_mono hsub.subset 𝓗)) (OrderEmbedding.subtype _) k ?_
  rw [Set.range_inclusionOrderEmbedding_trans_subtype, hr]
  exact hnerve k

end CDCompact.OS5
