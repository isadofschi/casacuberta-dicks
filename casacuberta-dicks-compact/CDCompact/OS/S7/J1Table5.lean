/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.J1.J1Checks
import CDCompact.FiniteSimpleGroups.WitnessFree.Simple
import CDCompact.OS.S7.OSList
import CDCompact.OS.S7.SporadicData
import CDCompact.Shared.GroupTheory.GroupAction.Basic

/-!
# The [OS02, Table 5] row of `J₁`

`J1Table5.table5Data : SporadicTable5Data SporadicName.J1.Group`, with
* `K₁ = Stab(0) ≅ 2³:7:3` (order `168`) in the action on `1045` points (`J1Model`);
* `K₂ = ` the setwise stabilizer of `{0, p1}` (`= N(7) ≅ 7:6`, order `42`);
* `K₃ = ⟨s, t⟩ = C(z) ≅ 3 × D₁₀` (order `30`), `z ∈ K₁₂` of order `3`;
* `K₁₂ = Stab(0) ∩ Stab(p1)` (order `21`), `K₁₃, K₂₃` of order `6`, `K = K₁ ∩ K₂ ∩ K₃` of order `3`.

Orders come from orbit–stabilizer and `|J₁| = 175560` (TauCeti): the action is transitive, the
orbit of `p1` under `K₁` has `8` points, and `(0, p1, p2)` is a base (`K₁₂` is regular on the
orbit of `p2`), so elements are determined by the images of the base. `K₁` is maximal because
an orbit of an overgroup `L > K₁` on `0` is a union of `K₁`-orbits (sizes `1, 8, 28, 56³,
168⁵`) of size dividing `1045` (`sum_dvd_1045`). `K₁₂` is maximal in `K₁` since `K₁₂` cycles
the other `7` points of the orbit of `p1`; `K` has prime index `7` in `K₁₂`. The normalizer
fields follow from maximality and explicit non-normality witnesses.
-/

namespace CDCompact.J1Table5

open MulAction TauCeti

/-! ### Generalities -/

theorem card_eq_21_of_dvd {n : ℕ} (hn : n ∣ 21) (h3 : 3 ∣ n) (hlt : 3 < n) (hlt' : n < 21) :
    False := by
  interval_cases n <;> omega

/-! ### The action -/

abbrev St (x : Fin 1045) : Subgroup G := stabilizer G x

theorem card_G : Nat.card G = 175560 := SporadicName.natCard_group_J1

theorem w_mem_St {n : ℕ} {x : Fin 1045} (h : wa n x = x) : w n ∈ St x := by
  rw [mem_stabilizer_iff, w_smul, h]

/-- `K₁`: the stabilizer of `0`. -/
def K1 : Subgroup G := St 0

/-- `K₁₂ = Stab(0) ∩ Stab(p1)`. -/
def K12 : Subgroup G := St 0 ⊓ St p1

theorem card_K1 : Nat.card K1 = 168 := by
  have h := ncard_orbit_subgroup_mul_card (⊤ : Subgroup G) (0 : Fin 1045)
  have horb : orbit (⊤ : Subgroup G) (0 : Fin 1045) = Set.univ := by
    refine Set.eq_univ_of_forall fun y ↦ ?_
    have := smul_mem_orbit_subgroup (Subgroup.mem_top (w (tw y))) (0 : Fin 1045)
    rwa [w_smul, trans_ok] at this
  have hfin : Nat.card (Fin 1045) = 1045 := by simp
  rw [horb, Set.ncard_univ, hfin, inf_top_eq, Subgroup.card_top, card_G] at h
  show Nat.card ↥(stabilizer G (0 : Fin 1045)) = 168
  omega

/-! ### Orbits of overgroups of `K₁` are unions of `K₁`-orbits -/

theorem clsWord_mem (y : Fin 1045) : w (clsWord y) ∈ K1 := w_mem_St (cls_ok y).1

theorem saturated {L : Subgroup G} (hL : K1 ≤ L) (x : Fin 1045) {y z : Fin 1045}
    (hy : y ∈ orbit L x) (hyz : cls y = cls z) : z ∈ orbit L x := by
  obtain ⟨g, hg, rfl⟩ := exists_smul_eq_of_mem_orbit_subgroup hy
  have hky : w (clsWord (g • x)) • rep (cls (g • x)) = g • x := by rw [w_smul, (cls_ok _).2]
  have hkz : w (clsWord z) • rep (cls (g • x)) = z := by rw [w_smul, hyz, (cls_ok _).2]
  have hmem : w (clsWord z) * (w (clsWord (g • x)))⁻¹ * g ∈ L :=
    mul_mem (mul_mem (hL (clsWord_mem z)) (inv_mem (hL (clsWord_mem _)))) hg
  have h' : (w (clsWord (g • x)))⁻¹ • g • x = rep (cls (g • x)) := by
    rw [inv_smul_eq_iff, hky]
  have := smul_mem_orbit_subgroup hmem x
  rwa [mul_smul, mul_smul, h', hkz] at this

open Classical in
theorem ncard_eq_sum {O : Set (Fin 1045)}
    (hO : ∀ y z, y ∈ O → cls y = cls z → z ∈ O) :
    O.ncard = ∑ i ∈ (Finset.univ.filter (· ∈ O)).image cls, szs i := by
  set T := Finset.univ.filter (· ∈ O)
  have hT : (T : Set (Fin 1045)) = O := by ext; simp [T]
  have hmaps : (T : Set (Fin 1045)).MapsTo cls (T.image cls) := by
    intro y hy
    exact Finset.mem_image_of_mem cls hy
  rw [← hT, Set.ncard_coe_finset, Finset.card_eq_sum_card_fiberwise hmaps]
  refine Finset.sum_congr rfl fun i hi ↦ ?_
  have hfil : T.filter (fun a ↦ cls a = i) = Finset.univ.filter (fun y ↦ cls y = i) := by
    ext z
    obtain ⟨y, hy, rfl⟩ := Finset.mem_image.mp hi
    have hyO : y ∈ O := by simpa [T] using hy
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    exact ⟨fun h ↦ h.2, fun h ↦ ⟨by simpa [T] using hO y z hyO h.symm, h⟩⟩
  rw [hfil, cls_card]

/-! ### `K₁` is maximal -/

theorem isCoatom_K1 : IsCoatom K1 := by
  refine ⟨fun h ↦ ?_, fun L hL ↦ ?_⟩
  · have hm : ga ∈ K1 := h ▸ Subgroup.mem_top ga
    have h1 : A 0 = 0 := by
      have := mem_stabilizer_iff.mp hm
      rwa [smul_def, φ_ga] at this
    exact absurd h1 (by decide +kernel)
  · have hle := hL.le
    have hos := ncard_orbit_subgroup_mul_card L (0 : Fin 1045)
    rw [show stabilizer G (0 : Fin 1045) ⊓ L = K1 from inf_eq_left.mpr hle, card_K1] at hos
    have hdvd : (orbit L (0 : Fin 1045)).ncard ∣ 1045 := by
      have h := Subgroup.card_subgroup_dvd_card L
      rw [← hos, card_G, show 175560 = 1045 * 168 by norm_num] at h
      exact Nat.dvd_of_mul_dvd_mul_right (by norm_num) h
    obtain ⟨I, h0, hIeq⟩ : ∃ I : Finset (Fin 11), (0 : Fin 11) ∈ I ∧
        (orbit L (0 : Fin 1045)).ncard = ∑ i ∈ I, szs i := by
      classical
      refine ⟨_, ?_, ncard_eq_sum fun y z hy hyz ↦ saturated hle 0 hy hyz⟩
      exact Finset.mem_image.mpr ⟨0, Finset.mem_filter.mpr ⟨Finset.mem_univ _,
        mem_orbit_self _⟩, (cls_eq_zero 0).mpr rfl⟩
    rw [hIeq] at hdvd hos
    rcases sum_dvd_1045 I h0 hdvd with hI | hI
    · rw [hI, Finset.sum_singleton] at hos
      have : L = K1 := (Subgroup.eq_of_le_of_card_ge hle (by
        rw [← hos, card_K1]; simp [szs])).symm
      exact absurd this hL.ne'
    · rw [hI, sum_univ_szs] at hos
      exact Subgroup.eq_top_of_card_eq L (by rw [card_G]; omega)

/-! ### `K₁₂` and the base -/

theorem card_K12 : Nat.card K12 = 21 ∧ ∀ y ∈ orbit K1 p1, cls y = c8 := by
  have hos := ncard_orbit_subgroup_mul_card K1 p1
  rw [card_K1] at hos
  obtain ⟨I, hI0, hIc8, hIeq, hIsub⟩ : ∃ I : Finset (Fin 11), (0 : Fin 11) ∉ I ∧ c8 ∈ I ∧
      (orbit K1 p1).ncard = ∑ i ∈ I, szs i ∧ ∀ y ∈ orbit K1 p1, cls y ∈ I := by
    classical
    refine ⟨_, ?_, ?_, ncard_eq_sum fun y z hy hyz ↦ saturated le_rfl p1 hy hyz, ?_⟩
    · intro h
      obtain ⟨y, hy, hy0⟩ := Finset.mem_image.mp h
      have hy : y ∈ orbit K1 p1 := (Finset.mem_filter.mp hy).2
      rw [cls_eq_zero] at hy0
      subst hy0
      obtain ⟨g, hg, hgy⟩ := exists_smul_eq_of_mem_orbit_subgroup hy
      have hg0 : g • (0 : Fin 1045) = 0 := mem_stabilizer_iff.mp hg
      rw [← hg0] at hgy
      exact p1_ne_zero (smul_left_cancel g hgy)
    · exact Finset.mem_image.mpr ⟨p1, Finset.mem_filter.mpr ⟨Finset.mem_univ _,
        mem_orbit_self _⟩, (cls_eq_c8 p1).mpr (Or.inl rfl)⟩
    · intro y hy
      exact Finset.mem_image.mpr ⟨y, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hy⟩, rfl⟩
  have hdvd : (orbit K1 p1).ncard ∣ 168 := ⟨_, hos.symm⟩
  rw [hIeq] at hdvd hos
  have hI := sum_dvd_168 I hI0 hIc8 hdvd
  rw [hI, Finset.sum_singleton, show szs c8 = 8 from rfl] at hos
  refine ⟨?_, fun y hy ↦ ?_⟩
  · rw [show K12 = stabilizer G p1 ⊓ K1 from inf_comm _ _]
    omega
  · simpa [hI] using hIsub y hy

theorem k12W_mem (j : Fin 21) : w (k12W j) ∈ K12 :=
  ⟨w_mem_St (k12_ok j).1, w_mem_St (k12_ok j).2⟩

theorem stab_base : St 0 ⊓ St p1 ⊓ St p2 = ⊥ := by
  have hos := ncard_orbit_subgroup_mul_card K12 p2
  rw [card_K12.1] at hos
  have hge : 21 ≤ (orbit K12 p2).ncard := by
    have hsub : Set.range (fun j : Fin 21 ↦ wa (k12W j) p2) ⊆ orbit K12 p2 := by
      rintro _ ⟨j, rfl⟩
      have := smul_mem_orbit_subgroup (k12W_mem j) p2
      rwa [w_smul] at this
    have hinj : Function.Injective (fun j : Fin 21 ↦ wa (k12W j) p2) := fun i j h ↦ k12_inj i j h
    have := Set.ncard_le_ncard hsub (Set.toFinite _)
    rwa [Set.ncard_range_of_injective hinj, Nat.card_eq_fintype_card, Fintype.card_fin] at this
  have hpos : 0 < Nat.card ↥(stabilizer G p2 ⊓ K12) := Nat.card_pos
  have h1 : Nat.card ↥(stabilizer G p2 ⊓ K12) = 1 := by
    rcases Nat.lt_or_ge 1 (Nat.card ↥(stabilizer G p2 ⊓ K12)) with h | h
    · nlinarith
    · omega
  rw [Subgroup.card_eq_one] at h1
  rw [inf_comm]
  exact h1

/-- **Elements are determined by the images of the base.** -/
theorem eq_of_base {g h : G} (h0 : g • (0 : Fin 1045) = h • 0) (h1 : g • p1 = h • p1)
    (h2 : g • p2 = h • p2) : g = h := by
  have hm : h⁻¹ * g ∈ St 0 ⊓ St p1 ⊓ St p2 := by
    refine Subgroup.mem_inf.mpr ⟨Subgroup.mem_inf.mpr ⟨?_, ?_⟩, ?_⟩ <;>
      rw [mem_stabilizer_iff, mul_smul, inv_smul_eq_iff]
    · exact h0
    · exact h1
    · exact h2
  rw [stab_base, Subgroup.mem_bot] at hm
  exact (inv_mul_eq_one.mp hm).symm

theorem eq_of_base' {g h : G} (hb : ∀ k : Fin 3, g • base k = h • base k) : g = h :=
  eq_of_base (hb 0) (hb 1) (hb 2)

/-! ### `K₂`: the setwise stabilizer of `{0, p1}` -/

/-- `K₂`, the stabilizer of the pair `{0, p1}`. -/
def K2 : Subgroup G where
  carrier := {g | (g • (0 : Fin 1045) = 0 ∧ g • p1 = p1) ∨ (g • (0 : Fin 1045) = p1 ∧ g • p1 = 0)}
  mul_mem' := by
    rintro g h (⟨hg0, hg1⟩ | ⟨hg0, hg1⟩) (⟨hh0, hh1⟩ | ⟨hh0, hh1⟩) <;>
      simp [mul_smul, hg0, hg1, hh0, hh1]
  one_mem' := Or.inl ⟨one_smul _ _, one_smul _ _⟩
  inv_mem' := by
    rintro g (⟨hg0, hg1⟩ | ⟨hg0, hg1⟩)
    · exact Or.inl ⟨inv_smul_eq_iff.mpr hg0.symm, inv_smul_eq_iff.mpr hg1.symm⟩
    · exact Or.inr ⟨inv_smul_eq_iff.mpr hg1.symm, inv_smul_eq_iff.mpr hg0.symm⟩

theorem mem_K2 {g : G} :
    g ∈ K2 ↔ (g • (0 : Fin 1045) = 0 ∧ g • p1 = p1) ∨ (g • (0 : Fin 1045) = p1 ∧ g • p1 = 0) :=
  Iff.rfl

theorem K1_inf_K2 : K1 ⊓ K2 = K12 := by
  ext g
  simp only [K1, K12, Subgroup.mem_inf, St, mem_stabilizer_iff, mem_K2]
  constructor
  · rintro ⟨h0, (⟨-, h1⟩ | ⟨h0', -⟩)⟩
    · exact ⟨h0, h1⟩
    · exact absurd (h0'.symm.trans h0) p1_ne_zero
  · rintro ⟨h0, h1⟩
    exact ⟨h0, Or.inl ⟨h0, h1⟩⟩

theorem card_K2 : Nat.card K2 = 42 := by
  have hos := ncard_orbit_subgroup_mul_card K2 (0 : Fin 1045)
  have hst : stabilizer G (0 : Fin 1045) ⊓ K2 = K12 := K1_inf_K2
  rw [hst, card_K12.1] at hos
  have horb : orbit K2 (0 : Fin 1045) = {0, p1} := by
    ext y
    constructor
    · intro hy
      obtain ⟨g, hg, rfl⟩ := exists_smul_eq_of_mem_orbit_subgroup hy
      rcases mem_K2.mp hg with ⟨h0, -⟩ | ⟨h0, -⟩ <;> simp [h0]
    · rintro (rfl | rfl)
      · exact mem_orbit_self _
      · have hτ : w tauW ∈ K2 := mem_K2.mpr (Or.inr (by rw [w_smul, w_smul]; exact tau_ok))
        have := smul_mem_orbit_subgroup hτ (0 : Fin 1045)
        rwa [w_smul, tau_ok.1] at this
  rw [horb, Set.ncard_pair p1_ne_zero.symm] at hos
  omega

/-! ### `K₃ = ⟨s, t⟩` -/

/-- The first generator of `K₃`. -/
def gs : G := w sW

/-- The second generator of `K₃`. -/
def gt : G := w tW

/-- `K₃ = ⟨s, t⟩ = C(z)`. -/
def K3 : Subgroup G := Subgroup.closure {gs, gt}

/-- The `30` elements of `K₃`. -/
def S (i : Fin 30) : G := evG gs gt (SW i)

theorem S_smul (i : Fin 30) (p : Fin 1045) : S i • p = Sa i p := by
  have hs : (gs • · : Fin 1045 → Fin 1045) = sa := funext fun q ↦ w_smul sW q
  have ht : (gt • · : Fin 1045 → Fin 1045) = ta := funext fun q ↦ w_smul tW q
  rw [S, evG_smul, hs, ht, Sa]

theorem S_base (i : Fin 30) (k : Fin 3) : S i • base k = simg i k := by
  rw [S_smul, simg_ok]

theorem S_smul0 (i : Fin 30) : S i • (0 : Fin 1045) = simg i 0 := S_base i 0

theorem S_smul1 (i : Fin 30) : S i • p1 = simg i 1 := S_base i 1

theorem S_smul2 (i : Fin 30) : S i • p2 = simg i 2 := S_base i 2

theorem S_mem (i : Fin 30) : S i ∈ K3 :=
  evG_mem (Subgroup.subset_closure (Set.mem_insert _ _))
    (Subgroup.subset_closure (Set.mem_insert_of_mem _ rfl)) _

theorem S_injective : Function.Injective S := fun i j h ↦
  simg_inj i j fun k ↦ by rw [← S_base, ← S_base, h]

theorem S_zero : S 0 = 1 := by
  rw [S, evG, SW_zero, List.map_nil, List.prod_nil]

theorem gs_mul_S (i : Fin 30) : gs * S i = S (sigS i) := eq_of_base' fun k ↦ by
  rw [mul_smul, S_base, S_base, gs, w_smul, ← sigS_ok]
  rfl

theorem gt_mul_S (i : Fin 30) : gt * S i = S (sigT i) := eq_of_base' fun k ↦ by
  rw [mul_smul, S_base, S_base, gt, w_smul, ← sigT_ok]
  rfl

theorem mem_K3 {g : G} : g ∈ K3 ↔ ∃ i, S i = g := by
  constructor
  · intro hg
    refine Subgroup.closure_induction_left (p := fun g _ ↦ ∃ i, S i = g) ⟨0, S_zero⟩
      ?_ ?_ hg
    · rintro x (rfl | rfl) y - ⟨i, rfl⟩
      · exact ⟨_, (gs_mul_S i).symm⟩
      · exact ⟨_, (gt_mul_S i).symm⟩
    · rintro x (rfl | rfl) y - ⟨i, rfl⟩
      · obtain ⟨j, rfl⟩ := sigS_surj i
        exact ⟨j, by rw [← gs_mul_S, inv_mul_cancel_left]⟩
      · obtain ⟨j, rfl⟩ := sigT_surj i
        exact ⟨j, by rw [← gt_mul_S, inv_mul_cancel_left]⟩
  · rintro ⟨i, rfl⟩
    exact S_mem i

/-- Cardinalities of `M ⊓ K₃` for `M` cut out by the images of `0` and `p1`. -/
theorem card_inf_K3 (M : Subgroup G) (P : Fin 1045 → Fin 1045 → Prop) [DecidableRel P]
    (hM : ∀ g, g ∈ M ↔ P (g • (0 : Fin 1045)) (g • p1)) :
    Nat.card ↥(M ⊓ K3) = (Finset.univ.filter fun i ↦ P (simg i 0) (simg i 1)).card := by
  have hset : ((M ⊓ K3 : Subgroup G) : Set G) =
      S '' ↑(Finset.univ.filter fun i ↦ P (simg i 0) (simg i 1)) := by
    ext g
    simp only [SetLike.mem_coe, Subgroup.mem_inf, mem_K3, Finset.coe_filter, Finset.mem_univ,
      true_and, Set.mem_image, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨hg, i, rfl⟩
      refine ⟨i, ?_, rfl⟩
      rw [hM, S_smul0, S_smul1] at hg
      exact hg
    · rintro ⟨i, hi, rfl⟩
      refine ⟨?_, i, rfl⟩
      rw [hM, S_smul0, S_smul1]
      exact hi
  rw [← SetLike.coe_sort_coe, Nat.card_coe_set_eq, hset,
    Set.ncard_image_of_injective _ S_injective, Set.ncard_coe_finset]

theorem card_K3 : Nat.card K3 = 30 := by
  have := (card_inf_K3 ⊤ (fun _ _ ↦ True) (fun g ↦ by simp)).trans card_S
  rwa [top_inf_eq] at this

theorem card_K1_K3 : Nat.card ↥(K1 ⊓ K3) = 6 :=
  (card_inf_K3 K1 (fun a _ ↦ a = 0) (fun _ ↦ Iff.rfl)).trans card_K13

theorem card_K2_K3 : Nat.card ↥(K2 ⊓ K3) = 6 :=
  (card_inf_K3 K2 (fun a b ↦ (a = 0 ∧ b = p1) ∨ (a = p1 ∧ b = 0)) (fun _ ↦ Iff.rfl)).trans
    card_K23

theorem mem_K12 {g : G} : g ∈ K12 ↔ g • (0 : Fin 1045) = 0 ∧ g • p1 = p1 := Iff.rfl

theorem card_K : Nat.card ↥(K1 ⊓ K2 ⊓ K3) = 3 := by
  rw [K1_inf_K2]
  exact (card_inf_K3 K12 (fun a b ↦ a = 0 ∧ b = p1) (fun _ ↦ Iff.rfl)).trans card_K123

/-! ### The fields -/

theorem lt_K12 : K1 ⊓ K2 < K1 := by
  refine lt_of_le_of_ne inf_le_left fun h ↦ ?_
  have h' : Nat.card ↥(K1 ⊓ K2) = Nat.card K1 := by rw [h]
  rw [K1_inf_K2, card_K12.1, card_K1] at h'
  omega

theorem max_K12 : ∀ H : Subgroup G, K1 ⊓ K2 < H → ¬ H < K1 := by
  intro H hlt hH
  rw [K1_inf_K2] at hlt
  obtain ⟨h, hh, hnot⟩ := IsConcreteLE.exists_of_lt hlt
  have hh0 : h • (0 : Fin 1045) = 0 := mem_stabilizer_iff.mp (hH.le hh)
  have hh1 : h • p1 ≠ p1 := fun h1 ↦ hnot ⟨hh0, h1⟩
  have hc : cls (h • p1) = c8 := card_K12.2 _ (smul_mem_orbit_subgroup (hH.le hh) p1)
  obtain ⟨i, hi⟩ := ((cls_eq_c8 _).mp hc).resolve_left hh1
  set O := orbit H p1
  have hu : w uW ∈ H := hlt.le ⟨w_mem_St u_ok.1, w_mem_St u_ok.2⟩
  have hiter : ∀ n : ℕ, ∀ x ∈ O, (wa uW)^[n] x ∈ O := by
    intro n
    induction n with
    | zero => exact fun x hx ↦ hx
    | succ n ih =>
      intro x hx
      rw [Function.iterate_succ_apply']
      obtain ⟨g, hg, hgx⟩ := exists_smul_eq_of_mem_orbit_subgroup (ih x hx)
      have := smul_mem_orbit_subgroup (mul_mem hu hg) p1
      rwa [mul_smul, w_smul, hgx] at this
  have hci : cyc i ∈ O := by rw [hi]; exact smul_mem_orbit_subgroup hh p1
  have hsub : (↑(insert p1 (Finset.univ.image cyc)) : Set (Fin 1045)) ⊆ O := by
    intro y hy
    simp only [Finset.coe_insert, Finset.coe_image, Finset.coe_univ, Set.image_univ,
      Set.mem_insert_iff, Set.mem_range] at hy
    rcases hy with rfl | ⟨j, rfl⟩
    · exact mem_orbit_self _
    · obtain ⟨n, hn⟩ := u_cyc i j
      rw [← hn]
      exact hiter _ _ hci
  have hge := Set.ncard_le_ncard hsub (Set.toFinite _)
  rw [Set.ncard_coe_finset, card_p1_cyc] at hge
  have hos := ncard_orbit_subgroup_mul_card H p1
  rw [show orbit H p1 = O from rfl] at hos
  have hst : stabilizer G p1 ⊓ H = K12 := by
    refine le_antisymm (fun g hg ↦ ⟨mem_stabilizer_iff.mp (hH.le hg.2), hg.1⟩) ?_
    exact le_inf (fun g hg ↦ hg.2) hlt.le
  rw [hst, card_K12.1] at hos
  have hcard : Nat.card K1 ≤ Nat.card H := by rw [card_K1]; omega
  exact hH.ne (Subgroup.eq_of_le_of_card_ge hH.le hcard)

theorem lt_K : K1 ⊓ K2 ⊓ K3 < K1 ⊓ K2 := by
  refine lt_of_le_of_ne inf_le_left fun h ↦ ?_
  have h' : Nat.card ↥(K1 ⊓ K2 ⊓ K3) = Nat.card ↥(K1 ⊓ K2) := by rw [h]
  rw [card_K, K1_inf_K2, card_K12.1] at h'
  omega

theorem max_K : ∀ H : Subgroup G, K1 ⊓ K2 ⊓ K3 < H → ¬ H < K1 ⊓ K2 := by
  intro H h1 h2
  have hd : Nat.card H ∣ 21 := by
    rw [← card_K12.1, ← K1_inf_K2]; exact Subgroup.card_dvd_of_le h2.le
  have h3 : 3 ∣ Nat.card H := by rw [← card_K]; exact Subgroup.card_dvd_of_le h1.le
  have hl1 := Subgroup.card_lt_of_lt h1
  have hl2 := Subgroup.card_lt_of_lt h2
  rw [card_K] at hl1
  rw [K1_inf_K2, card_K12.1] at hl2
  exact card_eq_21_of_dvd hd h3 hl1 hl2

theorem normalizer_K1 : Subgroup.normalizer (K1 : Set G) = K1 := by
  have hle : K1 ≤ Subgroup.normalizer (K1 : Set G) := fun g hg ↦
    Subgroup.mem_normalizer_iff.mpr fun h ↦ by
      constructor
      · intro hh; exact mul_mem (mul_mem hg hh) (inv_mem hg)
      · intro hh
        have := mul_mem (mul_mem (inv_mem hg) hh) hg
        simpa [mul_assoc] using this
  rcases hle.lt_or_eq with hlt | heq
  · have htop := isCoatom_K1.2 _ hlt
    have hga : ga ∈ Subgroup.normalizer (K1 : Set G) := htop ▸ Subgroup.mem_top ga
    have hx : w x1W ∈ K1 := w_mem_St w1_ok.2.1
    have hc : ga * w x1W * ga⁻¹ ∈ K1 := (Subgroup.mem_normalizer_iff.mp hga (w x1W)).mp hx
    have hq : ga • q1 = 0 := by rw [smul_def, φ_ga]; exact w1_ok.1
    have hm : w x1W • q1 ≠ q1 := by rw [w_smul]; exact w1_ok.2.2
    exact absurd (mem_stabilizer_iff.mp hc) (conj_smul_ne hq hm)
  · exact heq.symm

theorem normalizer_K12 :
    Subgroup.normalizer ((K1 ⊓ K2 : Subgroup G) : Set G) ⊓ K1 = K1 ⊓ K2 := by
  set X := Subgroup.normalizer ((K1 ⊓ K2 : Subgroup G) : Set G) ⊓ K1
  have hle : K1 ⊓ K2 ≤ X := le_inf (fun g hg ↦ Subgroup.mem_normalizer_iff.mpr fun h ↦ by
      constructor
      · intro hh; exact mul_mem (mul_mem hg hh) (inv_mem hg)
      · intro hh
        have := mul_mem (mul_mem (inv_mem hg) hh) hg
        simpa [mul_assoc] using this) inf_le_left
  rcases hle.lt_or_eq with hlt | heq
  · have hX : X = K1 := by
      by_contra hne
      exact max_K12 X hlt (lt_of_le_of_ne inf_le_right hne)
    have hk : w k2W ∈ K1 := w_mem_St w2_ok.1
    have hkX : w k2W ∈ X := by rw [hX]; exact hk
    have hkN : w k2W ∈ Subgroup.normalizer ((K1 ⊓ K2 : Subgroup G) : Set G) :=
      (Subgroup.mem_inf.mp hkX).1
    have hu : w uW ∈ K1 ⊓ K2 := by
      rw [K1_inf_K2]; exact ⟨w_mem_St u_ok.1, w_mem_St u_ok.2⟩
    have hc : w k2W * w uW * (w k2W)⁻¹ ∈ K1 ⊓ K2 :=
      (Subgroup.mem_normalizer_iff.mp hkN (w uW)).mp hu
    rw [K1_inf_K2] at hc
    have hq : w k2W • q2 = p1 := by rw [w_smul]; exact w2_ok.2.1
    have hm : w uW • q2 ≠ q2 := by rw [w_smul]; exact w2_ok.2.2
    exact absurd (mem_stabilizer_iff.mp (Subgroup.mem_inf.mp hc).2) (conj_smul_ne hq hm)
  · exact heq.symm

theorem normalizer_K : Subgroup.normalizer ((K1 ⊓ K2 ⊓ K3 : Subgroup G) : Set G) ⊓ (K1 ⊓ K2) =
    K1 ⊓ K2 ⊓ K3 := by
  set X := Subgroup.normalizer ((K1 ⊓ K2 ⊓ K3 : Subgroup G) : Set G) ⊓ (K1 ⊓ K2)
  have hle : K1 ⊓ K2 ⊓ K3 ≤ X := le_inf (fun g hg ↦ Subgroup.mem_normalizer_iff.mpr fun h ↦ by
      constructor
      · intro hh; exact mul_mem (mul_mem hg hh) (inv_mem hg)
      · intro hh
        have := mul_mem (mul_mem (inv_mem hg) hh) hg
        simpa [mul_assoc] using this) inf_le_left
  rcases hle.lt_or_eq with hlt | heq
  · have hX : X = K1 ⊓ K2 := by
      by_contra hne
      exact max_K X hlt (lt_of_le_of_ne inf_le_right hne)
    have hx12 : w x3W ∈ K12 := ⟨w_mem_St w3_ok.1, w_mem_St w3_ok.2.1⟩
    have hxX : w x3W ∈ X := by rw [hX, K1_inf_K2]; exact hx12
    have hx : w x3W ∈ Subgroup.normalizer ((K1 ⊓ K2 ⊓ K3 : Subgroup G) : Set G) :=
      (Subgroup.mem_inf.mp hxX).1
    have hz12 : S iz ∈ K12 :=
      ⟨mem_stabilizer_iff.mpr ((S_smul0 iz).trans iz_ok.1),
        mem_stabilizer_iff.mpr ((S_smul1 iz).trans iz_ok.2)⟩
    have hz : S iz ∈ K1 ⊓ K2 ⊓ K3 :=
      Subgroup.mem_inf.mpr ⟨by rw [K1_inf_K2]; exact hz12, S_mem iz⟩
    have hc : w x3W * S iz * (w x3W)⁻¹ ∈ K1 ⊓ K2 ⊓ K3 :=
      (Subgroup.mem_normalizer_iff.mp hx (S iz)).mp hz
    obtain ⟨hc12', hc3⟩ := Subgroup.mem_inf.mp hc
    obtain ⟨i, hi⟩ := mem_K3.mp hc3
    have hc12 : S i ∈ K12 := by rw [hi, ← K1_inf_K2]; exact hc12'
    have h0 : simg i 0 = 0 :=
      (S_smul0 i).symm.trans (mem_stabilizer_iff.mp (Subgroup.mem_inf.mp hc12).1)
    have h1 : simg i 1 = p1 :=
      (S_smul1 i).symm.trans (mem_stabilizer_iff.mp (Subgroup.mem_inf.mp hc12).2)
    have hp2 : (w x3W)⁻¹ • p2 = q3 := by rw [inv_smul_eq_iff, w_smul, w3_ok.2.2.1]
    exfalso
    refine w3_ok.2.2.2 i h0 h1 ?_
    rw [← S_smul2 i, hi, mul_smul, mul_smul, hp2, S_smul, w_smul]
  · exact heq.symm

theorem not_conj_triple :
    ¬ ∃ g : G, K1.map (MulAut.conj g).toMonoidHom = K1 ∧
      (K1 ⊓ K3).map (MulAut.conj g).toMonoidHom = K1 ⊓ K2 ∧
      (K1 ⊓ K2 ⊓ K3).map (MulAut.conj g).toMonoidHom = K1 ⊓ K2 ⊓ K3 := by
  rintro ⟨g, -, h, -⟩
  have h' : Nat.card ↥((K1 ⊓ K3).map (MulAut.conj g).toMonoidHom) = Nat.card ↥(K1 ⊓ K2) := by
    rw [h]
  rw [Subgroup.card_map_of_injective (f := (MulAut.conj g).toMonoidHom)
    (MulAut.conj g).injective, card_K1_K3, K1_inf_K2, card_K12.1] at h'
  omega

theorem not_conj {H : Subgroup G} (hH : Nat.card H ≠ 168) (g : G) :
    H.map (MulAut.conj g).toMonoidHom ≠ K1 := fun h ↦ by
  have h' : Nat.card ↥(H.map (MulAut.conj g).toMonoidHom) = Nat.card K1 := by rw [h]
  rw [Subgroup.card_map_of_injective (f := (MulAut.conj g).toMonoidHom)
    (MulAut.conj g).injective, card_K1] at h'
  exact hH h'

theorem card_quot (H : Subgroup G) {n : ℕ} (hn : Nat.card H = n) :
    n * Nat.card (G ⧸ H) = 175560 := by
  subst hn
  rw [← Subgroup.index_eq_card, Subgroup.card_mul_index, card_G]

theorem count : OS5.Coset.CountIneq ![K1, K2, K3] := by
  show Nat.card (G ⧸ (K1 ⊓ K2 ⊓ K3)) + (Nat.card (G ⧸ K1) + Nat.card (G ⧸ K2) +
      Nat.card (G ⧸ K3)) > Nat.card (G ⧸ (K2 ⊓ K3)) + Nat.card (G ⧸ (K1 ⊓ K3)) +
      Nat.card (G ⧸ (K1 ⊓ K2)) + Nat.card (G ⧸ (K1 ⊔ K2 ⊔ K3))
  have h0 := card_quot _ card_K
  have h1 := card_quot _ card_K1
  have h2 := card_quot _ card_K2
  have h3 := card_quot _ card_K3
  have h4 := card_quot _ card_K2_K3
  have h5 := card_quot _ card_K1_K3
  have h6 := card_quot _ (K1_inf_K2 ▸ card_K12.1 : Nat.card ↥(K1 ⊓ K2) = 21)
  have h7 : Nat.card (G ⧸ (K1 ⊔ K2 ⊔ K3)) ≤ Nat.card (G ⧸ K1) := by
    rw [← Subgroup.index_eq_card, ← Subgroup.index_eq_card]
    refine Nat.le_of_dvd ?_ (Subgroup.index_dvd_of_le (le_sup_left.trans le_sup_left))
    exact Nat.pos_of_ne_zero (Subgroup.index_ne_zero_of_finite)
  omega

/-- **The [OS02, Table 5] row of `J₁`.** -/
def table5Data : SporadicTable5Data SporadicName.J1.Group where
  K₁ := K1
  K₂ := K2
  K₃ := K3
  not_conj₂ := not_conj (by rw [card_K2]; norm_num)
  not_conj₃ := not_conj (by rw [card_K3]; norm_num)
  isCoatom₁ := isCoatom_K1
  lt₁₂ := lt_K12
  max₁₂ := max_K12
  lt₁₂₃ := lt_K
  max₁₂₃ := max_K
  normalizer₁ := normalizer_K1
  normalizer₁₂ := normalizer_K12
  normalizer₁₂₃ := normalizer_K
  not_conj_triple := not_conj_triple
  count := count
  noOSQuotient₁ := noOSQuotient_of_card_dvd_168 (dvd_of_eq card_K1)
  noOSQuotient₂ := noOSQuotient_of_noWitnessFreeQuotient
    (noWitnessFreeQuotient_of_card_lt_60 (lt_of_eq_of_lt card_K2 (by norm_num)))
  noOSQuotient₃ := noOSQuotient_of_noWitnessFreeQuotient
    (noWitnessFreeQuotient_of_card_lt_60 (lt_of_eq_of_lt card_K3 (by norm_num)))

end CDCompact.J1Table5
