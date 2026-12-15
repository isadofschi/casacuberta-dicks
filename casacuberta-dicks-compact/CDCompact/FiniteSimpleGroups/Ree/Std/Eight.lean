/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Std.Four

/-!
# The four-group normalizer `M3` and the Sylow `2`-normalizer of `²G₂(q)`

`FourData D`: a subgroup `E ∋ x₀` of order `8` and exponent `2` (a conjugate of Axiom's `E₈`);
`V_L = E ⊓ L` is a four-group of `L ≅ L₂(q)` and `E = ⟨x₀⟩ × V_L`.

* `FourData.card_nrm_VL`: `|N(V_L)| = 6(q + 1)`: `|N| = o₁ o₂ |C(V_L)|` with `o₁ ≤ 3`, `o₂ ≤ 2`
  (orbits of `N` on `V_L ∖ 1` and of `N ∩ C(a)` on `V_L ∖ {1, a}`), `|C(V_L)| = 2(q + 1)`,
  `3 ∣ |N_L(V_L)| = 12` and `16 ∤ |G|`;
* `FourData.isSolvable_nrm_VL`: `C(V_L) ⊴ N(V_L)` solvable with quotient of order `3`;
* `FourData.card_nrm_E`, `card_nrm_eight`: `|N(E)| = 7 · 24 = 168` for every `E` of order `8`
  (Burnside: `N(E)` is transitive on `E ∖ 1`; `N(E) ∩ C(x₀) = ⟨x₀⟩ × N_L(V_L)`).
-/

open Subgroup (card_conjugateBy conjugateBy conj_mem_conjugateBy mem_conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep
open scoped MatrixGroups

namespace CDCompact.ReeStdProof

variable {G : Type} [Group G] {m : ℕ}

lemma rq_mod_three' (a : ℕ) : rq a % 3 = 0 := by
  rw [rq, pow_succ]; exact Nat.mul_mod_left _ _

/-- `E ∋ x₀` of order `8` and exponent `2`. -/
structure FourData (D : InvData G m) where
  E : Subgroup G
  card_E : Nat.card E = 8
  elem : ∀ e ∈ E, e * e = 1
  x_mem : D.x₀ ∈ E

lemma exists_fourData (hA : ReeAx G m) (D : InvData G m) : Nonempty (FourData D) := by
  obtain ⟨E₀, hE₀, h2⟩ := hA.elem8
  have hne : E₀ ≠ ⊥ := by
    intro h; rw [h, Subgroup.card_bot] at hE₀; omega
  obtain ⟨⟨t, ht⟩, ht1⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp hne
  have ht1' : t ≠ 1 := fun h => ht1 (Subtype.ext h)
  have htt : t * t = 1 := by rw [← sq]; exact h2 t ht
  obtain ⟨g, hg⟩ := D.conj t (orderOf_eq_two_of_mul_self_eq_one htt ht1')
  have hF : Subgroup.IsFourGroup E₀ → True := fun _ => trivial
  refine ⟨⟨conjugateBy g E₀, by rw [Subgroup.card_map_of_injective (MulEquiv.injective _), hE₀], ?_,
    hg ▸ conj_mem_conjugateBy ht⟩⟩
  intro v hv
  have h1 : (g⁻¹ * v * g) * (g⁻¹ * v * g) = 1 := by rw [← sq]; exact h2 _ (mem_conjugateBy.mp hv)
  calc v * v = g * ((g⁻¹ * v * g) * (g⁻¹ * v * g)) * g⁻¹ := by group
    _ = 1 := by rw [h1]; group

namespace FourData

variable {D : InvData G m} (F : FourData D)

/-- `V_L = E ⊓ L`. -/
def VL : Subgroup G := F.E ⊓ D.L

lemma VL_le_L : F.VL ≤ D.L := inf_le_right

lemma VL_le_E : F.VL ≤ F.E := inf_le_left

lemma E_comm {x y : G} (hx : x ∈ F.E) (hy : y ∈ F.E) : x * y = y * x :=
  Subgroup.mul_comm_of_forall_sq_eq_one (fun e he => (sq e).trans (F.elem e he)) hx hy

lemma E_eq : F.E = Subgroup.zpowers D.x₀ ⊔ F.VL := by
  apply le_antisymm
  · intro e he
    have hc : e ∈ Subgroup.centralizer ({D.x₀} : Set G) :=
      Subgroup.mem_centralizer_singleton_iff.mpr (F.E_comm he F.x_mem)
    obtain ⟨l, hl, rfl | rfl⟩ := D.decomp hc
    · exact Subgroup.mem_sup_right ⟨he, hl⟩
    · have hlE : l ∈ F.E := by
        have : l = D.x₀ * (D.x₀ * l) := by rw [← mul_assoc, D.x_mul_x, one_mul]
        rw [this]; exact F.E.mul_mem F.x_mem he
      exact Subgroup.mul_mem _ (Subgroup.mem_sup_left (Subgroup.mem_zpowers _))
        (Subgroup.mem_sup_right ⟨hlE, hl⟩)
  · rw [sup_le_iff, Subgroup.zpowers_le]
    exact ⟨F.x_mem, F.VL_le_E⟩

lemma inf_VL : Subgroup.zpowers D.x₀ ⊓ F.VL = ⊥ := by
  rw [eq_bot_iff, ← D.inf_bot]; exact inf_le_inf_left _ F.VL_le_L

lemma card_VL : Nat.card F.VL = 4 := by
  have h := Subgroup.card_sup_of_commute (fun a ha l hl => D.comm_zpowers_L a ha l (F.VL_le_L hl)) F.inf_VL
  rw [← F.E_eq, F.card_E, D.card_zpowers] at h
  omega

lemma four_VL : Subgroup.IsFourGroup F.VL := ⟨F.card_VL, fun v hv => F.elem v (F.VL_le_E hv)⟩

/-- `|N(V_L)| = 6(q + 1)`. -/
theorem card_nrm_VL [Finite G] (hA : ReeAx G m) :
    Nat.card (Subgroup.normalizer (F.VL : Set G)) = 6 * (rq m + 1) := by
  set V := F.VL
  have hV := F.four_VL
  obtain ⟨a, ha, ha1, -⟩ := Subgroup.exists_mem_ne_ne_of_card_eq_four hV.1 1 1
  obtain ⟨b, hb, hb1, hba⟩ := Subgroup.exists_mem_ne_ne_of_card_eq_four hV.1 1 a
  -- `N` on `V ∖ 1`
  set T1 : Set G := (V : Set G) \ {1}
  have hT1 : T1.ncard = 3 := by
    have h4 : (V : Set G).ncard = 4 := by
      rw [← Nat.card_coe_set_eq, SetLike.coe_sort_coe, hV.1]
    have : T1.ncard + 1 = (V : Set G).ncard :=
      Set.ncard_sdiff_singleton_add_one (s := (V : Set G)) V.one_mem (Set.toFinite _)
    omega
  obtain ⟨o₁, ho₁, hN⟩ := Subgroup.exists_card_eq_mul_card_inf_centralizer (Subgroup.normalizer (V : Set G)) a T1 (by
    intro h hh
    refine ⟨(Subgroup.mem_normalizer_iff.mp hh a).mp ha, ?_⟩
    intro h1
    apply ha1
    have : h * a * h⁻¹ = 1 := h1
    calc a = h⁻¹ * (h * a * h⁻¹) * h := by group
      _ = 1 := by rw [this]; group)
  -- `N ∩ C(a)` on `V ∖ {1, a}`
  set T2 : Set G := T1 \ {a}
  have hT2 : T2.ncard = 2 := by
    have : T2.ncard + 1 = T1.ncard :=
      Set.ncard_sdiff_singleton_add_one (s := T1) (a := a) ⟨ha, ha1⟩ (Set.toFinite _)
    omega
  obtain ⟨o₂, ho₂, hNa⟩ := Subgroup.exists_card_eq_mul_card_inf_centralizer (Subgroup.normalizer (V : Set G) ⊓ Subgroup.centralizer {a}) b T2 (by
    intro h hh
    obtain ⟨hhN, hha⟩ := Subgroup.mem_inf.mp hh
    have hha' : h * a * h⁻¹ = a := by
      rw [(Subgroup.mem_centralizer_singleton_iff.mp hha).eq]; group
    refine ⟨⟨(Subgroup.mem_normalizer_iff.mp hhN b).mp hb, ?_⟩, ?_⟩
    · intro h1
      apply hb1
      have : h * b * h⁻¹ = 1 := h1
      calc b = h⁻¹ * (h * b * h⁻¹) * h := by group
        _ = 1 := by rw [this]; group
    · intro h1
      apply hba
      have : h * b * h⁻¹ = a := h1
      calc b = h⁻¹ * (h * b * h⁻¹) * h := by group
        _ = h⁻¹ * (h * a * h⁻¹) * h := by rw [this, hha']
        _ = a := by group)
  have hC : Subgroup.normalizer (V : Set G) ⊓ Subgroup.centralizer {a} ⊓ Subgroup.centralizer {b} =
      Subgroup.centralizer (V : Set G) := by
    rw [Subgroup.IsFourGroup.centralizer_eq_inf hV ha hb ha1 hb1 (Ne.symm hba), inf_assoc]
    apply inf_eq_right.mpr
    rw [← Subgroup.IsFourGroup.centralizer_eq_inf hV ha hb ha1 hb1 (Ne.symm hba)]
    exact Subgroup.centralizer_le_normalizer _
  rw [hC, (D.card_cent_four hV).1] at hNa
  rw [hNa] at hN
  -- arithmetic
  have h12 : 12 ∣ Nat.card (Subgroup.normalizer (V : Set G)) := by
    rw [← D.card_L_nrm_four hA.one_le F.VL_le_L F.card_VL]
    exact Subgroup.card_dvd_of_le inf_le_right
  have h16 : ¬ 16 ∣ Nat.card (Subgroup.normalizer (V : Set G)) := fun h =>
    hA.not_sixteen_dvd (h.trans (Subgroup.card_subgroup_dvd_card _))
  have hpos : 0 < Nat.card (Subgroup.normalizer (V : Set G)) := Nat.card_pos
  have h3 := rq_mod_three' m
  have h8 := rq_mod_eight m
  set c := rq m + 1
  have hc3 : c % 3 = 1 := by omega
  have hc8 : c % 8 = 4 := by omega
  rw [hN] at h12 h16 hpos ⊢
  rw [hT1] at ho₁
  rw [hT2] at ho₂
  interval_cases o₁ <;> interval_cases o₂ <;> omega

/-- `M3 = N(V_L)` is solvable: `C(V_L) ⊴ N(V_L)` is solvable with quotient of order `3`. -/
theorem isSolvable_nrm_VL [Finite G] (hA : ReeAx G m) : Group.IsSolvable (Subgroup.normalizer (F.VL : Set G)) := by
  set V := F.VL
  set N := Subgroup.normalizer (V : Set G)
  set K := (Subgroup.centralizer (V : Set G)).subgroupOf N
  have hKn : K.Normal := Subgroup.normal_subgroupOf_centralizer_normalizer _
  obtain ⟨hCc, hCs⟩ := D.card_cent_four F.four_VL
  have hK : Group.IsSolvable K := Group.isSolvable_of_surjective
    (f := (Subgroup.subgroupOfEquivOfLe (Subgroup.centralizer_le_normalizer _)).symm.toMonoidHom)
    (MulEquiv.surjective _)
  have hcardK : Nat.card K = 2 * (rq m + 1) := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe (Subgroup.centralizer_le_normalizer _)).toEquiv, hCc]
  have hQ : Nat.card (N ⧸ K) = 3 := by
    have h := Subgroup.card_eq_card_quotient_mul_card_subgroup K
    rw [F.card_nrm_VL hA, hcardK] at h
    have : 0 < 2 * (rq m + 1) := by positivity
    nlinarith
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hcyc : IsCyclic (N ⧸ K) := isCyclic_of_prime_card hQ
  have hQs : Group.IsSolvable (N ⧸ K) := by
    letI := hcyc.commGroup
    exact Group.isSolvable_of_comm mul_comm
  refine Group.isSolvable_of_ker_le_range K.subtype (QuotientGroup.mk' K) ?_
  rw [QuotientGroup.ker_mk', Subgroup.range_subtype]

/-- `N(E) ∩ C(x₀) = ⟨x₀⟩ ⊔ N_L(V_L)`. -/
lemma nrm_E_inf_C :
    Subgroup.normalizer (F.E : Set G) ⊓ Subgroup.centralizer {D.x₀} =
      Subgroup.zpowers D.x₀ ⊔ (D.L ⊓ Subgroup.normalizer (F.VL : Set G)) := by
  have hxN : D.x₀ ∈ Subgroup.normalizer (F.E : Set G) := Subgroup.le_normalizer F.x_mem
  apply le_antisymm
  · intro y hy
    obtain ⟨hyN, hyC⟩ := Subgroup.mem_inf.mp hy
    obtain ⟨l, hl, hyl⟩ := D.decomp hyC
    have hlN : l ∈ Subgroup.normalizer (F.E : Set G) := by
      rcases hyl with rfl | rfl
      · exact hyN
      · have : l = D.x₀ * (D.x₀ * l) := by rw [← mul_assoc, D.x_mul_x, one_mul]
        rw [this]; exact (Subgroup.normalizer (F.E : Set G)).mul_mem hxN hyN
    have hlV : l ∈ Subgroup.normalizer (F.VL : Set G) := by
      rw [Subgroup.mem_normalizer_iff]
      intro v
      constructor
      · rintro ⟨hvE, hvL⟩
        exact ⟨(Subgroup.mem_normalizer_iff.mp hlN v).mp hvE,
          D.L.mul_mem (D.L.mul_mem hl hvL) (D.L.inv_mem hl)⟩
      · rintro ⟨hvE, hvL⟩
        refine ⟨(Subgroup.mem_normalizer_iff.mp hlN v).mpr hvE, ?_⟩
        have : v = l⁻¹ * (l * v * l⁻¹) * l := by group
        rw [this]
        exact D.L.mul_mem (D.L.mul_mem (D.L.inv_mem hl) hvL) hl
    rcases hyl with rfl | rfl
    · exact Subgroup.mem_sup_right ⟨hl, hlV⟩
    · exact Subgroup.mul_mem _ (Subgroup.mem_sup_left (Subgroup.mem_zpowers _))
        (Subgroup.mem_sup_right ⟨hl, hlV⟩)
  · rw [sup_le_iff, Subgroup.zpowers_le]
    refine ⟨⟨hxN, Subgroup.mem_centralizer_singleton_iff.mpr rfl⟩, ?_⟩
    rintro l ⟨hl, hlV⟩
    refine ⟨?_, D.le hl⟩
    apply Subgroup.mem_normalizer_of_map_conj_eq
    have hz : (Subgroup.zpowers D.x₀).map (MulAut.conj l).toMonoidHom = Subgroup.zpowers D.x₀ := by
      rw [MonoidHom.map_zpowers]
      congr 1
      simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      rw [← D.comm_L hl]; group
    rw [F.E_eq, Subgroup.map_sup, hz, Subgroup.map_conj_eq_of_mem_normalizer hlV]

lemma card_nrm_E_inf_C (hm : 1 ≤ m) :
    Nat.card ↥(Subgroup.normalizer (F.E : Set G) ⊓ Subgroup.centralizer {D.x₀}) = 24 := by
  rw [F.nrm_E_inf_C, Subgroup.card_sup_of_commute (fun a ha l hl => D.comm_zpowers_L a ha l
    (Subgroup.mem_inf.mp hl).1)
    (by rw [eq_bot_iff, ← D.inf_bot]; exact inf_le_inf_left _ inf_le_left), D.card_zpowers,
    D.card_L_nrm_four hm F.VL_le_L F.card_VL]

/-- `|N(E)| = 168`. -/
theorem card_nrm_E [Finite G] (hA : ReeAx G m) : Nat.card (Subgroup.normalizer (F.E : Set G)) = 168 := by
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨k, hk, hk2⟩ := hA.card_eq_eight_mul
  have hfac : (Nat.card G).factorization 2 = 3 := by
    apply factorization_eq_of_dvd Nat.prime_two (by rw [hk]; omega) ⟨k, by rw [hk]; norm_num⟩
    rintro ⟨c, hc⟩
    rw [hk] at hc
    exact hk2 ⟨c, by omega⟩
  set P : Sylow 2 G := Sylow.ofCard F.E (by rw [F.card_E, hfac]; norm_num)
  have hPE : (P : Subgroup G) = F.E := rfl
  haveI : IsMulCommutative (P : Subgroup G) :=
    ⟨⟨fun a b => Subtype.ext (F.E_comm a.2 b.2)⟩⟩
  set T : Set G := (F.E : Set G) \ {1}
  have hT : T.ncard = 7 := by
    have h8 : (F.E : Set G).ncard = 8 := by
      rw [← Nat.card_coe_set_eq, SetLike.coe_sort_coe, F.card_E]
    have : T.ncard + 1 = (F.E : Set G).ncard :=
      Set.ncard_sdiff_singleton_add_one (s := (F.E : Set G)) F.E.one_mem (Set.toFinite _)
    omega
  have h := Subgroup.card_eq_ncard_mul_card_inf_centralizer (Subgroup.normalizer (F.E : Set G)) D.x₀ T (by
    intro y
    constructor
    · rintro ⟨hyE, hy1⟩
      have hy1' : y ≠ 1 := hy1
      obtain ⟨g, hg⟩ := D.conj y (orderOf_eq_two_of_mul_self_eq_one (F.elem y hyE) hy1')
      have hy : g⁻¹ * D.x₀ * g = y := by rw [← hg]; group
      obtain ⟨n, hn, hn'⟩ := P.conj_eq_normalizer_conj_of_mem D.x₀ g F.x_mem (by rw [hy]; exact hyE)
      refine ⟨n⁻¹, (Subgroup.normalizer (F.E : Set G)).inv_mem hn, ?_⟩
      rw [← hy, hn', inv_inv]
    · rintro ⟨h, hh, rfl⟩
      refine ⟨(Subgroup.mem_normalizer_iff.mp hh _).mp F.x_mem, ?_⟩
      intro h1
      apply D.x_ne_one
      have : h * D.x₀ * h⁻¹ = 1 := h1
      calc D.x₀ = h⁻¹ * (h * D.x₀ * h⁻¹) * h := by group
        _ = 1 := by rw [this]; group)
  rw [h, hT, F.card_nrm_E_inf_C hA.one_le]

end FourData

/-- **`|N(E)| = 168` for every subgroup `E` of order `8`** ([Kl, p. 62], [Wa, p. 63]). -/
theorem card_nrm_eight {G : Type} [Group G] {m : ℕ} (hA : ReeAx G m) (E : Subgroup G)
    (hE : Nat.card E = 8) : Nat.card (Subgroup.normalizer (E : Set G)) = 168 := by
  haveI := hA.finite
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set D := hA.invData
  obtain ⟨F⟩ := exists_fourData hA D
  obtain ⟨k, hk, hk2⟩ := hA.card_eq_eight_mul
  have hp : ∀ {X : Subgroup G}, Nat.card X = 8 → IsPGroup 2 X := fun hX =>
    IsPGroup.of_card (n := 3) (by rw [hX]; norm_num)
  obtain ⟨g, -, hg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (St := ⊤) (P := F.E) (Q := E) le_top (hp F.card_E)
    (k := k) (by rw [Subgroup.card_top, hk, F.card_E]) hk2 (hp hE) le_top
  have heq : E = conjugateBy g F.E :=
    Subgroup.eq_of_le_of_card_ge hg (by rw [card_conjugateBy, F.card_E, hE])
  rw [heq, show conjugateBy g F.E = mapE (MulAut.conj g) F.E from rfl, nrm_mapE, card_mapE,
    F.card_nrm_E hA]

end CDCompact.ReeStdProof
