/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S2.Lemma24
import CDCompact.OS.S4.Thm41.Core
import CDCompact.Shared.AlgebraicTopology.GCW.Acyclic
import CDCompact.Shared.GroupTheory.GroupAction.Orbit
import CDCompact.Shared.Data.Fintype.Card

/-!
# [OS02, Lemma 2.3] (and Lemma 2.4, second clause) without Prop. 1.3

Let `X` be a finite H-universal `(G, F)`-complex and, for `K ≤ G`, let
`a(K) = ∑_n (-1)^n #{n-cells σ | G_σ = K}`. Since all isotropy groups lie in `F`, for `L ∈ F`
`χ(X^L) = ∑_{K ≥ L} a(K)`, and this is `1` as `X^L` is acyclic. Downward induction over `F`
with `posetEuler_eq_sum_above` gives `a(K) = 1 - χ(N(F_{>K})) = [N(K):K] i_F(K)`
(`cellEulerStab_eq`). An orbit of type `G/H` contains exactly `[N(H):H]` cells with isotropy
exactly `H`, so `a(H) = [N(H):H] ∑_n (-1)^n c_n(H)`; this is Lemma 2.3.

[OS02] prove 2.3 through Prop. 1.3 (`X^{>H}` is homology equivalent to `N(F_{>H})`); counting
cells by isotropy avoids it. `F` need not be separating.
-/

open Set Topology Topology.RelCWComplex MulAction Finset

namespace CDCompact

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-! ### Cell stabilizers -/

section Stab

variable {G : Type} [Group G] {C : Set X} [CWComplex C] [MulAction G C]
  (hadm : IsAdmissibleAction G C)

/-- The stabilizer of a cell is the stabilizer of any of its interior points. -/
lemma cellStab_eq_stabilizer {n : ℕ} (i : cell C n) {x : C} (hx : (x : X) ∈ openCell n i) :
    Segev.cellStab hadm i = stabilizer G x := by
  refine le_antisymm (fun g hg => ?_) ?_
  · have hi : i ∈ fixedCells (C := C) (Segev.cellStab hadm i) n :=
      (Segev.mem_fixedCells_iff_le hadm).mpr le_rfl
    exact mem_stabilizer_iff.mpr (hi g hg x hx)
  · exact (Segev.mem_fixedCells_iff_le hadm).mp
      (mem_fixedCells_of_mem hadm _ hx fun h hh => mem_stabilizer_iff.mp hh)

/-- In a `(G, F)`-complex all cell stabilizers lie in `F`. -/
lemma cellStab_mem {F : Set (Subgroup G)} (hF : IsFComplex G C F) {n : ℕ} (i : cell C n) :
    Segev.cellStab hadm i ∈ F := by
  obtain ⟨x, hx⟩ := exists_mem_openCell _ i
  rw [cellStab_eq_stabilizer hadm i hx]
  exact hF x

end Stab

/-! ### Downward induction over `F` -/

section Induction

variable {G : Type} [Group G] [Finite G]

/-- `posetEuler_eq_sum_above` for an upward closed `𝓗 ⊆ F`, as a `Finset` sum. -/
lemma posetEuler_upClosed [Fintype (Subgroup G)] (F 𝓗 : Set (Subgroup G)) [DecidablePred (· ∈ 𝓗)]
    (h𝓗F : 𝓗 ⊆ F) (hup : ∀ H ∈ 𝓗, ∀ K ∈ F, H ≤ K → K ∈ 𝓗) :
    posetEuler 𝓗 = ∑ K ∈ Finset.univ.filter (· ∈ 𝓗), (1 - posetEuler (famAbove F K)) := by
  rw [posetEuler_eq_sum_above, finsum_eq_sum_of_fintype,
    Finset.sum_subtype (Finset.univ.filter (· ∈ 𝓗)) (p := (· ∈ 𝓗)) (fun _ => by simp)]
  refine Finset.sum_congr rfl fun H _ => ?_
  congr 1
  exact posetEuler_congr
    { toFun := fun y => ⟨y.1.1, h𝓗F y.1.2, y.2⟩
      invFun := fun K => ⟨⟨K.1, hup H.1 H.2 K.1 K.2.1 K.2.2.le⟩, K.2.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      map_rel_iff' := Iff.rfl }

open Classical in
/-- **Downward induction.** If `∑_{K ∈ F, K ≥ L} a(K) = 1` for every `L ∈ F`, then
`a(K) = 1 - χ(N(F_{>K}))` for every `K ∈ F`. -/
theorem eq_one_sub_posetEuler [Fintype (Subgroup G)] (F : Set (Subgroup G))
    (a : Subgroup G → ℤ)
    (h1 : ∀ L ∈ F, ∑ K ∈ Finset.univ.filter (fun K => K ∈ F ∧ L ≤ K), a K = 1) :
    ∀ K ∈ F, a K = 1 - posetEuler (famAbove F K) := by
  classical
  intro K
  induction K using WellFoundedGT.induction with
  | _ K ih =>
  intro hK
  have h := h1 K hK
  have hsplit : Finset.univ.filter (fun K' => K' ∈ F ∧ K ≤ K') =
      insert K (Finset.univ.filter (· ∈ famAbove F K)) := by
    ext K'
    have hmem : K' ∈ famAbove F K ↔ K' ∈ F ∧ K < K' := Iff.rfl
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert, hmem]
    constructor
    · rintro ⟨hF, hle⟩
      rcases eq_or_lt_of_le hle with rfl | hlt
      · exact Or.inl rfl
      · exact Or.inr ⟨hF, hlt⟩
    · rintro (rfl | ⟨hF, hlt⟩)
      · exact ⟨hK, le_rfl⟩
      · exact ⟨hF, hlt.le⟩
  rw [hsplit, Finset.sum_insert (by rw [Finset.mem_filter]; exact fun h => lt_irrefl K h.2.2)]
    at h
  rw [Finset.sum_congr rfl fun K' hK' =>
    ih K' (Finset.mem_filter.mp hK').2.2 (Finset.mem_filter.mp hK').2.1] at h
  have hP := posetEuler_upClosed F (famAbove F K) (fun _ h => h.1)
    (fun H hH K' hK' hle => ⟨hK', lt_of_lt_of_le hH.2 hle⟩)
  linarith

end Induction

/-! ### Counting cells by isotropy -/

section Cells

variable {G : Type} [Group G] [Finite G] {C : Set X} [CWComplex C] [MulAction G C]
  (hadm : IsAdmissibleAction G C)

/-- The number of `n`-cells with isotropy exactly `K`. -/
noncomputable def stabCount (n : ℕ) (K : Subgroup G) : ℕ :=
  Nat.card {i : cell C n // Segev.cellStab hadm i = K}

/-- `a(K) = ∑_{n < N} (-1)^n #{n-cells with isotropy K}`. -/
noncomputable def stabEuler (N : ℕ) (K : Subgroup G) : ℤ :=
  ∑ n ∈ range N, (-1 : ℤ) ^ n * (stabCount (C := C) hadm n K : ℤ)

variable {F : Set (Subgroup G)}

open Classical in
/-- **`a(K) = 1 - χ(N(F_{>K}))`** for `K ∈ F`, in a finite H-universal `(G, F)`-complex, with
`N` a dimension bound. -/
theorem stabEuler_eq [Fintype (Subgroup G)]
    (hfin : ∀ n, Finite (cell C n)) (hU : IsHUniversal G C F) (N : ℕ)
    (hN : ∀ n, N ≤ n → IsEmpty (cell C n)) :
    ∀ K ∈ F, stabEuler (C := C) hadm N K = 1 - posetEuler (famAbove F K) := by
  classical
  refine eq_one_sub_posetEuler F _ fun L hL => ?_
  have hchi := IsAcyclic.alternating_sum_card_subcomplex_I_eq_one (fixedSubcomplex hadm L) hfin
    (by rw [coe_fixedSubcomplex]; exact hU.2 L hL) N hN
  rw [← hchi]
  simp only [stabEuler]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun n _ => ?_
  have : Fintype (cell C n) := Fintype.ofFinite _
  have hcount : Nat.card ((fixedSubcomplex hadm L).I n) =
      ∑ K ∈ Finset.univ.filter (fun K => K ∈ F ∧ L ≤ K), stabCount (C := C) hadm n K := by
    have e : Nat.card ((fixedSubcomplex hadm L).I n) =
        Nat.card {i : cell C n // (fun K => K ∈ F ∧ L ≤ K) (Segev.cellStab hadm i)} :=
      Nat.card_congr (Equiv.subtypeEquivRight fun i => by
        rw [Smith.fixedSubcomplex_I, Segev.mem_fixedCells_iff_le hadm]
        exact ⟨fun h => ⟨cellStab_mem hadm hU.1 i, h⟩, fun h => h.2⟩)
    rw [e]
    exact Nat.card_subtype_comp_eq_sum (Segev.cellStab hadm) (fun K => K ∈ F ∧ L ≤ K)
  rw [hcount]
  push_cast
  rw [Finset.mul_sum]

end Cells

/-! ### Orbits of a given type -/

/-- **An orbit of type `G/H` contains `[N(H):H]` points with stabilizer exactly `H`.** -/
theorem card_stab_eq_relIndex_mul {G α : Type} [Group G] [Finite G] [MulAction G α] [Finite α]
    (H : Subgroup G) :
    Nat.card {i : α // stabilizer G i = H} =
      H.relIndex (Subgroup.normalizer (H : Set G)) * Nat.card {ω : orbitRel.Quotient G α //
        ∃ i : α, (Quotient.mk _ i : orbitRel.Quotient G α) = ω ∧
          IsConjSubgroup (stabilizer G i) H} := by
  classical
  set N := Subgroup.normalizer (H : Set G)
  set Q := {ω : orbitRel.Quotient G α // ∃ i : α,
    (Quotient.mk _ i : orbitRel.Quotient G α) = ω ∧ IsConjSubgroup (stabilizer G i) H}
  have : Fintype Q := Fintype.ofFinite Q
  let π : {i : α // stabilizer G i = H} → Q := fun t =>
    ⟨Quotient.mk _ t.1, t.1, rfl, 1, by rw [t.2]; ext x; simp⟩
  have hfib : ∀ q : Q, Nat.card {t // π t = q} = H.relIndex N := by
    intro q
    obtain ⟨i, hi, g, hg⟩ := q.2
    set a := g • i
    have ha : stabilizer G a = H := by rw [stabilizer_smul_eq_stabilizer_map_conj, hg]
    have hqa : (Quotient.mk _ a : orbitRel.Quotient G α) = q.1 := by
      rw [← hi]
      exact Quotient.sound (orbitRel_apply.mpr ⟨g, rfl⟩)
    have e1 : {t // π t = q} ≃ {j : α // (Quotient.mk _ j : orbitRel.Quotient G α) = q.1 ∧
        stabilizer G j = H} :=
      { toFun := fun t => ⟨t.1.1, congrArg Subtype.val t.2, t.1.2⟩
        invFun := fun j => ⟨⟨j.1, j.2.2⟩, Subtype.ext j.2.1⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl }
    have hset : {j : α | (Quotient.mk _ j : orbitRel.Quotient G α) = q.1 ∧
        stabilizer G j = H} = orbit N a := by
      ext j
      simp only [Set.mem_ofPred_eq, mem_orbit_iff]
      constructor
      · rintro ⟨hj, hjH⟩
        rw [← hqa] at hj
        obtain ⟨g', hg'⟩ := orbitRel_apply.mp (Quotient.exact hj)
        have hg'H : H.map (MulAut.conj g') = H := by
          have := stabilizer_smul_eq_stabilizer_map_conj g' a
          rw [show g' • a = j from hg', hjH, ha] at this
          exact this.symm
        exact ⟨⟨g', Subgroup.mem_normalizer_iff_map_conj_eq.mpr hg'H⟩, hg'⟩
      · rintro ⟨n, rfl⟩
        refine ⟨?_, ?_⟩
        · rw [← hqa]
          exact Quotient.sound (orbitRel_apply.mpr ⟨n, rfl⟩)
        · rw [Subgroup.smul_def, stabilizer_smul_eq_stabilizer_map_conj, ha]
          exact Subgroup.mem_normalizer_iff_map_conj_eq.mp n.2
    have hstab : stabilizer N a = H.subgroupOf N := by
      ext n
      rw [mem_stabilizer_iff, Subgroup.mem_subgroupOf, Subgroup.smul_def, ← ha,
        mem_stabilizer_iff]
    rw [Nat.card_congr e1, ← Set.coe_setOf, hset, Nat.card_coe_set_eq, ← index_stabilizer, hstab]
    rfl
  rw [← Nat.card_congr (Equiv.sigmaFiberEquiv π), Nat.card_sigma]
  simp only [hfib, Finset.sum_const, Finset.card_univ, smul_eq_mul]
  rw [Nat.card_eq_fintype_card (α := Q)]
  ring

/-! ### Lemma 2.3 -/

/-- **[OS02, Lemma 2.3]**. Let `F` be separating, `X` a finite H-universal
`(G, F)`-complex and `H ∈ F`. Then `i_F(H) = ∑_n (-1)^n c_n(H)`.

**[OS02, Lemma 2.3]**, proved by counting cells by isotropy (no Prop. 1.3). -/
theorem osLemma23 :
    ∀ (G : Type) [Group G] [Finite G] (F : Set (Subgroup G)), IsSeparatingFamily F →
      ∀ (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C]
        [RelCWComplex.Finite C] [MulAction G C] (hadm : IsAdmissibleAction G C),
        IsHUniversal G C F →
        ∀ H ∈ F, eulerIndex F H = ∑ᶠ n : ℕ, (-1 : ℚ) ^ n * (orbitTypeCount hadm H n : ℚ) := by
  intro G _ _ F _ X _ _ C _ _ _ hadm hU H hH
  classical
  have : Fintype (Subgroup G) := Fintype.ofFinite _
  have hfin : ∀ n, Finite (cell C n) := fun n => RelCWComplex.FiniteType.finite_cell n
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp
    (RelCWComplex.FiniteDimensional.eventually_isEmpty_cell (C := C) (D := (∅ : Set X)))
  have ha := stabEuler_eq hadm hfin hU N hN H hH
  have hcount : ∀ n, stabCount (C := C) hadm n H =
      H.relIndex (Subgroup.normalizer (H : Set G)) * orbitTypeCount hadm H n := fun n => by
    letI := Smith.cellAction hadm n
    exact card_stab_eq_relIndex_mul H
  have hzero : ∀ n, N ≤ n → orbitTypeCount hadm H n = 0 := by
    intro n hn
    letI := Smith.cellAction hadm n
    have := hN n hn
    rw [orbitTypeCount, Nat.card_eq_zero]
    left
    exact ⟨fun ω => (hN n hn).false ω.2.choose⟩
  have hsum : ∑ᶠ n : ℕ, (-1 : ℚ) ^ n * (orbitTypeCount hadm H n : ℚ) =
      ∑ n ∈ range N, (-1 : ℚ) ^ n * (orbitTypeCount hadm H n : ℚ) := by
    refine finsum_eq_sum_of_support_subset _ fun n hn => ?_
    rw [Finset.coe_range, Set.mem_Iio]
    by_contra h
    exact hn (by show (-1 : ℚ) ^ n * _ = 0; rw [hzero n (not_lt.mp h)]; simp)
  have hidx : (H.relIndex (Subgroup.normalizer (H : Set G)) : ℚ) ≠ 0 := by
    have : H.relIndex (Subgroup.normalizer (H : Set G)) ≠ 0 :=
      Subgroup.index_ne_zero_of_finite (H := H.subgroupOf (Subgroup.normalizer (H : Set G)))
    exact_mod_cast this
  have ha' : ((stabEuler (C := C) hadm N H : ℤ) : ℚ) =
      (H.relIndex (Subgroup.normalizer (H : Set G)) : ℚ) *
        ∑ n ∈ range N, (-1 : ℚ) ^ n * (orbitTypeCount hadm H n : ℚ) := by
    simp only [stabEuler, hcount]
    push_cast
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun n _ => ?_
    ring
  rw [hsum, eulerIndex, div_eq_iff hidx]
  rw [ha] at ha'
  push_cast at ha'
  linear_combination ha'

/-! ### Lemma 2.4, second clause -/

/-- **[OS02, Lemma 2.4], second clause**: `χ(X^𝓗) = χ(N(𝓗))` for `𝓗 ⊆ F` upward closed in `F`,
counted on the cells with isotropy in `𝓗`. -/
theorem osLemma24_cells {G : Type} [Group G] [Finite G] {F : Set (Subgroup G)} {C : Set X}
    [CWComplex C] [RelCWComplex.Finite C] [MulAction G C] (hadm : IsAdmissibleAction G C)
    (hU : IsHUniversal G C F) (𝓗 : Set (Subgroup G)) (h𝓗F : 𝓗 ⊆ F)
    (hup : ∀ H ∈ 𝓗, ∀ K ∈ F, H ≤ K → K ∈ 𝓗) :
    relCellEuler (cellsOff hadm 𝓗) = posetEuler 𝓗 := by
  classical
  have : Fintype (Subgroup G) := Fintype.ofFinite _
  have hfin : ∀ n, Finite (cell C n) := fun n => RelCWComplex.FiniteType.finite_cell n
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp
    (RelCWComplex.FiniteDimensional.eventually_isEmpty_cell (C := C) (D := (∅ : Set X)))
  have hcells : ∀ n, Nat.card {i : cell C n // i ∉ cellsOff hadm 𝓗 n} =
      ∑ K ∈ Finset.univ.filter (· ∈ 𝓗), stabCount (C := C) hadm n K := fun n => by
    have : Fintype (cell C n) := Fintype.ofFinite _
    have e : Nat.card {i : cell C n // i ∉ cellsOff hadm 𝓗 n} =
        Nat.card {i : cell C n // (· ∈ 𝓗) (Segev.cellStab hadm i)} :=
      Nat.card_congr (Equiv.subtypeEquivRight fun i => by
        simp only [cellsOff, Set.mem_ofPred_eq, not_not]; rfl)
    rw [e]
    exact Nat.card_subtype_comp_eq_sum (Segev.cellStab hadm) (· ∈ 𝓗)
  have hsupp : relCellEuler (cellsOff hadm 𝓗) = ∑ n ∈ range N, (-1 : ℤ) ^ n *
      (Nat.card {i : cell C n // i ∉ cellsOff hadm 𝓗 n} : ℤ) := by
    refine finsum_eq_sum_of_support_subset _ fun n hn => ?_
    rw [Finset.coe_range, Set.mem_Iio]
    by_contra h
    refine hn ?_
    show (-1 : ℤ) ^ n * _ = 0
    have := hN n (not_lt.mp h)
    rw [Nat.card_eq_zero.mpr (Or.inl ⟨fun i => this.false i.1⟩)]
    simp
  rw [hsupp, posetEuler_upClosed F 𝓗 h𝓗F hup]
  simp only [hcells]
  push_cast
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun K hK => ?_
  rw [← stabEuler_eq hadm hfin hU N hN K (h𝓗F (Finset.mem_filter.mp hK).2), stabEuler]

/-! ### Lemma 2.4, third clause -/

/-- **[OS02, Lemma 2.4], third clause**: for `𝓗 ⊆ F` upward closed in `F` and closed under
conjugation, `χ(X^𝓗/G) = ∑_{H ∈ 𝓗} i_F(H) / [G : N(H)]`. -/
theorem osLemma24_orbits {G : Type} [Group G] [Finite G] {F : Set (Subgroup G)} {C : Set X}
    [CWComplex C] [RelCWComplex.Finite C] [MulAction G C] (hadm : IsAdmissibleAction G C)
    (hU : IsHUniversal G C F) (𝓗 : Set (Subgroup G)) (h𝓗F : 𝓗 ⊆ F) (hconj : IsConjClosed 𝓗) :
    (relOrbitEuler hadm (cellsOff hadm 𝓗) : ℚ) = ∑ᶠ (H : Subgroup G) (_ : H ∈ 𝓗),
      eulerIndex F H / ((Subgroup.normalizer (H : Set G)).index : ℚ) := by
  classical
  have : Fintype (Subgroup G) := Fintype.ofFinite _
  have hfin : ∀ n, Finite (cell C n) := fun n => RelCWComplex.FiniteType.finite_cell n
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp
    (RelCWComplex.FiniteDimensional.eventually_isEmpty_cell (C := C) (D := (∅ : Set X)))
  have hidx : ∀ K : Subgroup G, (K.index : ℚ) ≠ 0 := fun K => by
    exact_mod_cast Subgroup.index_ne_zero_of_finite
  -- orbits of cells with isotropy in `𝓗`
  have horb : ∀ n, (Nat.card (orbitsOff hadm (cellsOff hadm 𝓗) n) : ℚ) =
      ∑ K ∈ Finset.univ.filter (· ∈ 𝓗),
        (stabCount (C := C) hadm n K : ℚ) / (K.index : ℚ) := fun n => by
    letI := Smith.cellAction hadm n
    have : Fintype (cell C n) := Fintype.ofFinite _
    have hP : ∀ (g : G) (i : cell C n), stabilizer G i ∈ 𝓗 → stabilizer G (g • i) ∈ 𝓗 :=
      fun g i hi => by rw [stabilizer_smul_eq_stabilizer_map_conj]; exact hconj _ hi g
    have e : Nat.card (orbitsOff hadm (cellsOff hadm 𝓗) n) =
        Nat.card {ω : orbitRel.Quotient G (cell C n) // ∀ i : cell C n,
          (Quotient.mk _ i : orbitRel.Quotient G (cell C n)) = ω → stabilizer G i ∈ 𝓗} :=
      Nat.card_congr (Equiv.subtypeEquivRight fun ω => by
        simp only [cellsOff, Set.mem_ofPred_eq, not_not])
    rw [e, MulAction.card_orbits_eq_sum_one_div_index (fun i : cell C n => stabilizer G i ∈ 𝓗)
      hP]
    rw [← Finset.sum_fiberwise_of_maps_to (g := fun i : cell C n => stabilizer G i)
      (t := Finset.univ.filter (· ∈ 𝓗)) (fun i hi => by simpa using hi)]
    refine Finset.sum_congr rfl fun K hK => ?_
    have hK𝓗 : K ∈ 𝓗 := (Finset.mem_filter.mp hK).2
    have hcard : ((Finset.univ.filter (fun i : cell C n => stabilizer G i ∈ 𝓗)).filter
        (fun i => stabilizer G i = K)).card = stabCount (C := C) hadm n K := by
      rw [stabCount, Nat.card_eq_fintype_card, Fintype.card_subtype, Finset.filter_filter]
      congr 1
      refine Finset.filter_congr fun i _ => ⟨fun h => h.2, fun h => ⟨?_, h⟩⟩
      rw [show stabilizer G i = K from h]
      exact hK𝓗
    rw [Finset.sum_congr rfl fun i hi =>
      show (1 : ℚ) / ((stabilizer G i).index : ℚ) = 1 / (K.index : ℚ) by
        rw [(Finset.mem_filter.mp hi).2],
      Finset.sum_const, hcard, nsmul_eq_mul, mul_one_div]
  have hsupp : relOrbitEuler hadm (cellsOff hadm 𝓗) = ∑ n ∈ range N, (-1 : ℤ) ^ n *
      (Nat.card (orbitsOff hadm (cellsOff hadm 𝓗) n) : ℤ) := by
    refine finsum_eq_sum_of_support_subset _ fun n hn => ?_
    rw [Finset.coe_range, Set.mem_Iio]
    by_contra h
    refine hn ?_
    show (-1 : ℤ) ^ n * _ = 0
    have hE := hN n (not_lt.mp h)
    letI := Smith.cellAction hadm n
    rw [Nat.card_eq_zero.mpr (Or.inl ⟨fun ω => hE.false ω.1.out⟩)]
    simp
  have hfs : (∑ᶠ (H : Subgroup G) (_ : H ∈ 𝓗),
      eulerIndex F H / ((Subgroup.normalizer (H : Set G)).index : ℚ)) =
      ∑ H ∈ Finset.univ.filter (· ∈ 𝓗),
        eulerIndex F H / ((Subgroup.normalizer (H : Set G)).index : ℚ) := by
    rw [← finsum_mem_coe_finset]
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.setOf_mem_eq]
  rw [hsupp, hfs]
  push_cast
  simp only [horb, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun K hK => ?_
  have hKF := h𝓗F (Finset.mem_filter.mp hK).2
  have ha := stabEuler_eq hadm hfin hU N hN K hKF
  have hmul : (K.relIndex (Subgroup.normalizer (K : Set G)) : ℚ) *
      ((Subgroup.normalizer (K : Set G)).index : ℚ) = (K.index : ℚ) := by
    exact_mod_cast Subgroup.relIndex_mul_index (Subgroup.le_normalizer)
  rw [eulerIndex, div_div, hmul, ← Int.cast_one, ← Int.cast_sub, ← ha, stabEuler]
  push_cast
  rw [Finset.sum_div]
  refine Finset.sum_congr rfl fun n _ => ?_
  ring

/-- **[OS02, Lemma 2.4]**. Let `F` be separating, `X` a finite
H-universal `(G, F)`-complex and `𝓗 ⊆ F` upward closed in `F`. Then
* `χ(N(𝓗)) = ∑_{H ∈ 𝓗} [N(H):H] i_F(H)`;
* `χ(X^𝓗) = χ(N(𝓗))`, with `χ(X^𝓗)` counted on the cells with isotropy in `𝓗`;
* if `𝓗` is closed under conjugation, `χ(X^𝓗/G) = ∑_{H ∈ 𝓗/conj} i_F(H)`, written as
  `∑_{H ∈ 𝓗} i_F(H) / [G : N(H)]` (as in `osCor25`).

**[OS02, Lemma 2.4]**, all three clauses (no Prop. 1.3; `F` need not be separating). -/
theorem osLemma24 :
    ∀ (G : Type) [Group G] [Finite G] (F : Set (Subgroup G)), IsSeparatingFamily F →
      ∀ (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X) [CWComplex C]
        [RelCWComplex.Finite C] [MulAction G C] (hadm : IsAdmissibleAction G C),
        IsHUniversal G C F →
        ∀ 𝓗 : Set (Subgroup G), 𝓗 ⊆ F → (∀ H ∈ 𝓗, ∀ K ∈ F, H ≤ K → K ∈ 𝓗) →
          ((posetEuler 𝓗 : ℚ) = ∑ᶠ (H : Subgroup G) (_ : H ∈ 𝓗),
              (H.relIndex (Subgroup.normalizer (H : Set G)) : ℚ) * eulerIndex F H) ∧
          relCellEuler (cellsOff hadm 𝓗) = posetEuler 𝓗 ∧
          (IsConjClosed 𝓗 →
            (relOrbitEuler hadm (cellsOff hadm 𝓗) : ℚ) = ∑ᶠ (H : Subgroup G) (_ : H ∈ 𝓗),
              eulerIndex F H / ((Subgroup.normalizer (H : Set G)).index : ℚ)) := by
  intro G _ _ F _ X _ _ C _ _ _ hadm hU 𝓗 h𝓗F hup
  exact ⟨osLemma24_nerve F 𝓗 h𝓗F hup, osLemma24_cells hadm hU 𝓗 h𝓗F hup,
    fun hconj => osLemma24_orbits hadm hU 𝓗 h𝓗F hconj⟩

end CDCompact
