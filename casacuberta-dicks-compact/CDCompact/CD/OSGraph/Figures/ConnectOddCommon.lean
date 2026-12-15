/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.OSGraph.Figures.ConnectEven
import CDCompact.OS.S3.Examples.TableOdd
import CDCompact.Shared.GroupTheory.Subgroup.Basic
import CDCompact.Shared.Data.Fin.Cases

/-!
# How the orbits connect for `PSL₂(q)`, `q` odd: common steps
([SC25, Prop. 3.10])

Let `D : PSL2OddData G p q` with `11 ≤ q`, and let `K` be an OS complex (`OSCx K`) whose edge
orbits are those of [OS02, Example 3.5]: one orbit each with stabilizers conjugate to `T, W, Y, ⟨c⟩`
(`OddEdgeTypes`). Vertex types: `B, Dm, Dp, Tet` (internally a family `v : Fin 4 → K.V` with
`G_{v i} = oddMax B Dm Dp Tet i`).

Common steps (`ConnectOdd.common`, `ConnectOdd.stepC`, `ConnectOdd.stageY`):
* `T`-orbit: PL in `X^T`, `τ = Dm`: pattern `B–Dm` (`patT`);
* `W`-orbit: PL in `X^W`, `τ = Tet`: pattern `Tet–D₊` (`patW`);
* `Y`-orbit: PL in `X^Y`, `τ = Tet`: pattern `Tet–X` with `3 ∣ |X|` (`patY`);
* `C`-orbit: PL in `X^{⟨c⟩}`, `τ = D₋`, then leaf + path slide (`slideC` of `ConnectEven`) to any
  `c`-fixed vertex of type `≠ D₋` (`stepC`);
* `Y`-slide when `3 ∣ (q−1)/2`: leaf + path slide with `τ = Tet` to a `Y`-fixed Borel vertex
  (`stepY`, `stageY`).

`connect_of_exact` / `howOrbitsConnect_of` reduce a figure statement to exact edge
representatives (stabilizers `T, W, Y, ⟨c⟩`) and a vertex family `v`. The five cases are in
`ConnectOdd.lean`. Only `PSL2OddData` and arithmetic on `q` are used.

## Source

[SC25, Prop. 3.10], the steps common to all odd cases.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_conjugateBy_inv conjugateBy_eq_of_mem_normalizer conjugateBy_inf conjugateBy_inv_conjugateBy conjugateBy_mono conjugateBy_mul conjugateBy_one conjugateBy_zpowers mem_conjugateBy normalizer_conjugateBy)
open Subgroup (isSolvable_of_le)
open Set MulAction CDCompact.Comb CDCompact.OSChain

namespace CDCompact.OSExamples

open CDCompact.Comb.CombComplex
open ConnectEven (ce_le_stab ce_le_stabE ce_not_end ce_vtype_of ce_orbit_stab)

variable {G : Type} [Group G]

/-! ### Edge-orbit data and the figures -/

/-- **Edge orbits of [OS02, Example 3.5]**: one orbit each with stabilizers conjugate to
`T, W, Y, ⟨c⟩`, and no other orbit. -/
structure OddEdgeTypes {p q : ℕ} (D : PSL2OddData G p q) (K : CombComplex G)
    (eT eW eY ec : K.E) : Prop where
  stab_eT : ∃ g : G, stabilizer G eT = conjugateBy g D.T
  stab_eW : ∃ g : G, stabilizer G eW = conjugateBy g D.W
  stab_eY : ∃ g : G, stabilizer G eY = conjugateBy g D.Y
  stab_ec : ∃ g : G, stabilizer G ec = conjugateBy g (Subgroup.zpowers D.c)
  orbits : ∀ e : K.E, K.eorb e = K.eorb eT ∨ K.eorb e = K.eorb eW ∨ K.eorb e = K.eorb eY ∨
    K.eorb e = K.eorb ec

/-- The edge data survive rewiring (same cells and actions). -/
lemma OddEdgeTypes.rewire {p q : ℕ} {D : PSL2OddData G p q} {K : CombComplex G}
    {eT eW eY ec : K.E} (hE : OddEdgeTypes D K eT eW eY ec) (R : Rewire K) :
    OddEdgeTypes D R.cx eT eW eY ec :=
  ⟨hE.1, hE.2, hE.3, hE.4, hE.5⟩

namespace ConnectOdd

/-! ### Indices of `D₊`, `D₋` -/

/-- Index of `D₊` among `B, Dm, Dp, Tet`. -/
def ipl (q : ℕ) : Fin 4 := if q % 8 = 3 then 2 else 1

/-- Index of `D₋` among `B, Dm, Dp, Tet`. -/
def imi (q : ℕ) : Fin 4 := if q % 8 = 3 then 1 else 2

lemma ipl_ne_imi (q : ℕ) : ipl q ≠ imi q := by unfold ipl imi; split_ifs <;> decide
lemma ipl_ne_three (q : ℕ) : ipl q ≠ 3 := by unfold ipl; split_ifs <;> decide
lemma imi_ne_three (q : ℕ) : imi q ≠ 3 := by unfold imi; split_ifs <;> decide

variable {p q : ℕ} (D : PSL2OddData G p q)

lemma dplus_eq : dplus q D.Dm D.Dp = oddMax D.B D.Dm D.Dp D.Tet (ipl q) := by
  unfold dplus ipl; split_ifs <;> rfl

lemma dminus_eq : dminus q D.Dm D.Dp = oddMax D.B D.Dm D.Dp D.Tet (imi q) := by
  unfold dminus imi; split_ifs <;> rfl

/-! ### Small group facts -/


private lemma co_dvd [Finite G] {H X : Subgroup G} {g : G} (h : H ≤ conjugateBy g X) :
    Nat.card H ∣ Nat.card X := by
  have := Subgroup.card_dvd_of_le h
  rwa [card_conjugateBy] at this

include D in
lemma three_dvd_B (h : 3 ∣ Nat.card D.B) (h3 : q % 3 = 2) : False := by
  obtain ⟨k, hk⟩ := h
  have e := D.card_B
  rw [hk] at e
  have hm := Nat.mul_mod q (q - 1) 3
  rw [← e] at hm
  have h' : (q - 1) % 3 = 1 := by omega
  rw [h3, h'] at hm
  omega

include D in
lemma two_dvd_B (h5 : q % 8 = 5) : 2 ∣ Nat.card D.B := by
  have e := D.card_B
  have hm := Nat.mul_mod q (q - 1) 4
  rw [← e] at hm
  have h1 : q % 4 = 1 := by omega
  have h2 : (q - 1) % 4 = 0 := by omega
  rw [h1, h2] at hm
  omega

/-- `D₋' ⊓ C(c) = ⟨c⟩` for every `D₋`-conjugate containing `c` (transport of `Dminus_cent`). -/
lemma cent_c {g : G} (hc : D.c ∈ conjugateBy g (dminus q D.Dm D.Dp)) :
    conjugateBy g (dminus q D.Dm D.Dp) ⊓ Subgroup.normalizer (Subgroup.zpowers D.c : Set G) = Subgroup.zpowers D.c := by
  rw [mem_conjugateBy] at hc
  have ho : orderOf (g⁻¹ * D.c * g) = 2 := by
    have := orderOf_conj g⁻¹ D.c
    simpa using this.trans D.order_c
  have h := D.Dminus_cent _ hc ho
  have hz : conjugateBy g (Subgroup.zpowers (g⁻¹ * D.c * g)) = Subgroup.zpowers D.c := by
    rw [conjugateBy_zpowers]; congr 1; group
  have := congrArg (conjugateBy g) h
  rw [conjugateBy_inf, ← normalizer_conjugateBy, hz] at this
  exact this

/-- `Tet' ⊓ N(Y) = Y` for every `Tet`-conjugate containing `Y` (Sylow inside). -/
lemma cent_Y {g : G} (hY : D.Y ≤ conjugateBy g D.Tet) : conjugateBy g D.Tet ⊓ Subgroup.normalizer (D.Y : Set G) = D.Y := by
  have hY' : conjugateBy g⁻¹ D.Y ≤ D.Tet := by
    have := conjugateBy_mono (g := g⁻¹) hY
    rwa [conjugateBy_inv_conjugateBy] at this
  obtain ⟨t, ht, hte⟩ := D.Tet_syl3 _ hY' ⟨g⁻¹, rfl⟩
  have h1 : conjugateBy (g * t) D.Tet = conjugateBy g D.Tet := by
    rw [conjugateBy_mul, conjugateBy_eq_of_mem_normalizer (Subgroup.le_normalizer ht)]
  have h2 : conjugateBy (g * t) D.Y = D.Y := by
    rw [conjugateBy_mul, hte, conjugateBy_conjugateBy_inv]
  have := congrArg (conjugateBy (g * t)) D.Tet_inf_normalizer_Y
  rw [conjugateBy_inf, ← normalizer_conjugateBy, h1, h2] at this
  exact this

/-! ### Vertex and edge types -/

variable [Finite G] {K : CombComplex G}

lemma vne (hK : OSCx K) {v : Fin 4 → K.V}
    (hv : ∀ i, stabilizer G (v i) = oddMax D.B D.Dm D.Dp D.Tet i) {i j : Fin 4} (hij : i ≠ j) :
    K.vtype (v i) ≠ K.vtype (v j) := by
  intro h
  obtain ⟨g, hg⟩ := hK.vtype_eq_iff_conj.mp h
  rw [hv, hv] at hg
  exact hij (D.core.nonconj g j i hg.symm).symm

/-- Every `H`-fixed vertex has the type of some `v i`, with `H` in a conjugate of `M i`. -/
lemma fixed_type (hK : OSCx K) {v : Fin 4 → K.V}
    (hv : ∀ i, stabilizer G (v i) = oddMax D.B D.Dm D.Dp D.Tet i) {H : Subgroup G} {w : K.V}
    (hw : ∀ h ∈ H, h • w = w) :
    ∃ i g, K.vtype w = K.vtype (v i) ∧ H ≤ conjugateBy g (oddMax D.B D.Dm D.Dp D.Tet i) := by
  obtain ⟨i, g, h⟩ := D.core.cover _ (hK.maxSolv_vertex w)
  refine ⟨i, g, ce_vtype_of hK (g := g) (by rw [h, hv]), ?_⟩
  rw [← h]; exact ce_le_stab hw

omit [Finite G] in
/-- If `H` lies in a conjugate of `M i`, some `H`-fixed vertex has the type of `v i`. -/
lemma fixed_of_le {v : Fin 4 → K.V}
    (hv : ∀ i, stabilizer G (v i) = oddMax D.B D.Dm D.Dp D.Tet i) {H : Subgroup G} {i : Fin 4}
    {g : G} (h : H ≤ conjugateBy g (oddMax D.B D.Dm D.Dp D.Tet i)) :
    ∃ w : K.V, (∀ x ∈ H, x • w = w) ∧ K.vtype w = K.vtype (v i) :=
  ⟨g • v i, (MulAction.forall_smul_smul_eq_iff_le_conjugateBy H g (v i)).mpr (by rw [hv]; exact h),
    K.vtype_smul g (v i)⟩

omit [Finite G] in
lemma fixed_self {v : Fin 4 → K.V}
    (hv : ∀ i, stabilizer G (v i) = oddMax D.B D.Dm D.Dp D.Tet i) {H : Subgroup G} {i : Fin 4}
    (h : H ≤ oddMax D.B D.Dm D.Dp D.Tet i) : ∀ x ∈ H, x • v i = v i :=
  fun x hx => mem_stabilizer_iff.mp (by rw [hv]; exact h hx)

/-- A `c`-fixed vertex of the type of `v i` when `|M i|` is even. -/
lemma cfixed {v : Fin 4 → K.V}
    (hv : ∀ i, stabilizer G (v i) = oddMax D.B D.Dm D.Dp D.Tet i) {i : Fin 4}
    (h : 2 ∣ Nat.card (oddMax D.B D.Dm D.Dp D.Tet i)) :
    ∃ w : K.V, (∀ x ∈ Subgroup.zpowers D.c, x • w = w) ∧ K.vtype w = K.vtype (v i) := by
  obtain ⟨g, hg⟩ := exists_inv_mem_cj D.core.inv_conj D.order_c h
  exact fixed_of_le D hv (Subgroup.zpowers_le.mpr hg)

omit [Finite G] in
/-- `H`-fixed edges lie in an orbit whose stabilizers contain a conjugate of `H`. -/
lemma edge_type {eT eW eY ec : K.E} (hE : OddEdgeTypes D K eT eW eY ec) {H : Subgroup G}
    {e : K.E} (he : e ∈ K.FE H) :
    (K.eorb e = K.eorb eT ∧ ∃ g, H ≤ conjugateBy g D.T) ∨ (K.eorb e = K.eorb eW ∧ ∃ g, H ≤ conjugateBy g D.W) ∨
      (K.eorb e = K.eorb eY ∧ ∃ g, H ≤ conjugateBy g D.Y) ∨
      (K.eorb e = K.eorb ec ∧ ∃ g, H ≤ conjugateBy g (Subgroup.zpowers D.c)) := by
  have hle := ce_le_stabE he
  rcases hE.orbits e with h | h | h | h
  · obtain ⟨g, hg⟩ := ce_orbit_stab hE.stab_eT h
    exact Or.inl ⟨h, g, by rw [← hg]; exact hle⟩
  · obtain ⟨g, hg⟩ := ce_orbit_stab hE.stab_eW h
    exact Or.inr (Or.inl ⟨h, g, by rw [← hg]; exact hle⟩)
  · obtain ⟨g, hg⟩ := ce_orbit_stab hE.stab_eY h
    exact Or.inr (Or.inr (Or.inl ⟨h, g, by rw [← hg]; exact hle⟩))
  · obtain ⟨g, hg⟩ := ce_orbit_stab hE.stab_ec h
    exact Or.inr (Or.inr (Or.inr ⟨h, g, by rw [← hg]; exact hle⟩))


lemma eorb_ne {e f : K.E} {A B : Subgroup G} (he : stabilizer G e = A)
    (hf : stabilizer G f = B) (hc : Nat.card A ≠ Nat.card B) : K.eorb e ≠ K.eorb f := by
  intro h
  obtain ⟨g, hg⟩ := ce_orbit_stab ⟨1, by rw [hf, conjugateBy_one]⟩ h
  apply hc
  rw [← he, hg, card_conjugateBy]


private lemma or_of_xor {a b : Prop} (h : Xor a b) : a ∨ b := by
  rcases h with ⟨h1, -⟩ | ⟨h1, -⟩
  · exact Or.inl h1
  · exact Or.inr h1

/-! ### Common steps -/

section Common

variable (hq : 11 ≤ q) (hq8 : q % 8 = 3 ∨ q % 8 = 5) (hK : OSCx K) {eT eW eY ec : K.E}
  (hE : OddEdgeTypes D K eT eW eY ec) {v : Fin 4 → K.V}
  (hv : ∀ i, stabilizer G (v i) = oddMax D.B D.Dm D.Dp D.Tet i)
include hK hE hv

include hq in
/-- **The `T`-orbit** (PL in `X^T`, `τ = Dm`): `B–Dm`. -/
theorem patT : K.pattern (K.eorb eT) = s(K.vtype (v 0), K.vtype (v 1)) := by
  have h5 := D.five_le_T hq
  have hne : D.T ≠ ⊥ := Subgroup.ne_bot_of_one_lt_card (by omega)
  have hs : Group.IsSolvable D.T := isSolvable_of_le D.T_le_B D.B_max.1
  obtain ⟨-, -, -, τ', hτ', hpat, w, hw, hwτ⟩ :=
    hK.patternLemma hne hs (j₀ := K.eorb eT) (τ := K.vtype (v 1))
      ⟨v 1, fixed_self D hv (i := 1) (by rw [D.M1]; exact D.T_le_Dm), rfl⟩
      ⟨v 0, fixed_self D hv (i := 0) (by rw [D.M0]; exact D.T_le_B),
        vne D hK hv (by decide)⟩
      (fun e he _ => by
        rcases edge_type D hE he with ⟨h, -⟩ | ⟨-, g, hg⟩ | ⟨-, g, hg⟩ | ⟨-, g, hg⟩
        · exact h
        all_goals exfalso; have hc := Subgroup.card_le_of_le hg; rw [card_conjugateBy] at hc
        · rw [D.card_W] at hc; omega
        · rw [D.card_Y] at hc; omega
        · rw [D.card_zc] at hc; omega)
  subst hwτ
  obtain ⟨i, g, hi, hle⟩ := fixed_type D hK hv hw
  have : i = 0 := by
    rcases Fin.four_cases i with rfl | rfl | rfl | rfl
    · rfl
    · exact absurd hi hτ'
    · exfalso
      have hd := co_dvd hle
      rw [D.M2, D.card_Dp] at hd
      have hT := D.card_T
      have e : q + 1 = Nat.card D.T * 2 + 2 := by omega
      rw [e] at hd
      have h2 : Nat.card D.T ∣ 2 := (Nat.dvd_add_right (Dvd.intro 2 rfl)).mp hd
      have := Nat.le_of_dvd (by norm_num) h2
      omega
    · rw [D.M3] at hle
      exact absurd hle (D.T_not_le_Tet g)
  subst this
  rw [hpat, hi, Sym2.eq_swap]

include hq8 in
/-- **The `W`-orbit** (PL in `X^W`, `τ = Tet`): `Tet–D₊`. -/
theorem patW : K.pattern (K.eorb eW) = s(K.vtype (v 3), K.vtype (v (ipl q))) := by
  have hne : D.W ≠ ⊥ := Subgroup.ne_bot_of_one_lt_card (by rw [D.card_W]; omega)
  have hs : Group.IsSolvable D.W := isSolvable_of_le D.W_le_Tet D.Tet_max.1
  obtain ⟨g₀, hg₀⟩ := D.DW_conj
  have hWle : D.W ≤ conjugateBy g₀ (oddMax D.B D.Dm D.Dp D.Tet (ipl q)) := by
    rw [← dplus_eq D, ← hg₀]; exact D.W_le_DW
  obtain ⟨w₀, hw₀, hw₀t⟩ := fixed_of_le D hv hWle
  obtain ⟨-, -, -, τ', hτ', hpat, w, hw, hwτ⟩ :=
    hK.patternLemma hne hs (j₀ := K.eorb eW) (τ := K.vtype (v 3))
      ⟨v 3, fixed_self D hv (i := 3) (by rw [D.M3]; exact D.W_le_Tet), rfl⟩
      ⟨w₀, hw₀, by rw [hw₀t]; exact vne D hK hv (ipl_ne_three q)⟩
      (fun e he _ => by
        rcases edge_type D hE he with ⟨-, g, hg⟩ | ⟨h, -⟩ | ⟨-, g, hg⟩ | ⟨-, g, hg⟩
        · have hd := co_dvd hg
          rw [D.card_W] at hd
          exact (D.four_not_dvd_T hq8 hd).elim
        · exact h
        · exfalso; have hc := Subgroup.card_le_of_le hg
          rw [card_conjugateBy, D.card_W, D.card_Y] at hc; omega
        · exfalso; have hc := Subgroup.card_le_of_le hg
          rw [card_conjugateBy, D.card_W, D.card_zc] at hc; omega)
  subst hwτ
  obtain ⟨i, g, hi, hle⟩ := fixed_type D hK hv hw
  have hd := co_dvd hle
  rw [D.card_W] at hd
  have : i = ipl q := by
    rcases Fin.four_cases i with rfl | rfl | rfl | rfl
    · exact (D.four_not_dvd_B hq8 hd).elim
    · rw [D.M1, D.card_Dm] at hd
      unfold ipl
      rcases hq8 with h | h
      · exfalso; omega
      · simp [h]
    · rw [D.M2, D.card_Dp] at hd
      unfold ipl
      rcases hq8 with h | h
      · simp [h]
      · exfalso; omega
    · exact absurd hi hτ'
  subst this
  rw [hpat, hi]

/-- **The `Y`-orbit** (PL in `X^Y`, `τ = Tet`): `Tet–X` with `3 ∣ |X|`. -/
theorem patY (hpT : K.pattern (K.eorb eT) = s(K.vtype (v 0), K.vtype (v 1))) :
    ∃ i : Fin 4, i ≠ 3 ∧ 3 ∣ Nat.card (oddMax D.B D.Dm D.Dp D.Tet i) ∧
      K.pattern (K.eorb eY) = s(K.vtype (v 3), K.vtype (v i)) := by
  have hne : D.Y ≠ ⊥ := Subgroup.ne_bot_of_one_lt_card (by rw [D.card_Y]; omega)
  have hs : Group.IsSolvable D.Y := isSolvable_of_le D.Y_le_Tet D.Tet_max.1
  have hb : ∃ w : K.V, (∀ h ∈ D.Y, h • w = w) ∧ K.vtype w ≠ K.vtype (v 3) := by
    rcases D.Yloc with ⟨-, g, hg⟩ | ⟨-, g, hg⟩ | ⟨-, g, hg⟩
    · obtain ⟨w, hw, hwt⟩ := fixed_of_le D hv (H := D.Y) (i := 0) (g := g)
        (by rw [D.M0]; exact hg.trans (conjugateBy_mono D.T_le_B))
      exact ⟨w, hw, by rw [hwt]; exact vne D hK hv (by decide)⟩
    · obtain ⟨w, hw, hwt⟩ := fixed_of_le D hv (H := D.Y) (i := 2) (g := g) (by rw [D.M2]; exact hg)
      exact ⟨w, hw, by rw [hwt]; exact vne D hK hv (by decide)⟩
    · obtain ⟨w, hw, hwt⟩ := fixed_of_le D hv (H := D.Y) (i := 0) (g := g)
        (by rw [D.M0]; exact hg.trans (conjugateBy_mono D.U_le_B))
      exact ⟨w, hw, by rw [hwt]; exact vne D hK hv (by decide)⟩
  obtain ⟨-, -, -, τ', hτ', hpat, w, hw, hwτ⟩ :=
    hK.patternLemma hne hs (j₀ := K.eorb eY) (τ := K.vtype (v 3))
      ⟨v 3, fixed_self D hv (i := 3) (by rw [D.M3]; exact D.Y_le_Tet), rfl⟩ hb
      (fun e he hx => by
        rcases edge_type D hE he with ⟨h, -⟩ | ⟨-, g, hg⟩ | ⟨h, -⟩ | ⟨-, g, hg⟩
        · exact (ce_not_end (by rw [h]; exact hpT) (vne D hK hv (i := 3) (j := 0) (by decide))
            (vne D hK hv (i := 3) (j := 1) (by decide)) (or_of_xor hx)).elim
        · exfalso; have hd := co_dvd hg; rw [D.card_Y, D.card_W] at hd; omega
        · exact h
        · exfalso; have hd := co_dvd hg; rw [D.card_Y, D.card_zc] at hd; omega)
  subst hwτ
  obtain ⟨i, g, hi, hle⟩ := fixed_type D hK hv hw
  refine ⟨i, fun h3 => hτ' (by rw [hi, h3]), ?_, by rw [hpat, hi]⟩
  have hd := co_dvd hle
  rwa [D.card_Y] at hd

include hq hq8 in
/-- **Common steps**: the `T`- and `W`-orbits are forced, and the `Y`-orbit
joins `Tet` to a type of order divisible by `3`. -/
theorem common :
    K.pattern (K.eorb eT) = s(K.vtype (v 0), K.vtype (v 1)) ∧
      K.pattern (K.eorb eW) = s(K.vtype (v 3), K.vtype (v (ipl q))) ∧
      ∃ i : Fin 4, i ≠ 3 ∧ 3 ∣ Nat.card (oddMax D.B D.Dm D.Dp D.Tet i) ∧
        K.pattern (K.eorb eY) = s(K.vtype (v 3), K.vtype (v i)) := by
  have hpT := patT D hq hK hE hv
  exact ⟨hpT, patW D hq8 hK hE hv, patY D hK hE hv hpT⟩

include hq8 in
/-- (L2) for `⟨c⟩` at `D₋`: `c`-fixed edges at `D₋` vertices lie in the `C`-orbit. -/
lemma L2c (hpT : K.pattern (K.eorb eT) = s(K.vtype (v 0), K.vtype (v 1)))
    (hpW : K.pattern (K.eorb eW) = s(K.vtype (v 3), K.vtype (v (ipl q)))) :
    ∀ e ∈ K.FE (Subgroup.zpowers D.c), (K.vtype (K.src e) = K.vtype (v (imi q)) ∨
      K.vtype (K.tgt e) = K.vtype (v (imi q))) → K.eorb e = K.eorb ec := by
  intro e he hx
  rcases edge_type D hE he with ⟨h, g, hg⟩ | ⟨h, -⟩ | ⟨-, g, hg⟩ | ⟨h, -⟩
  · exfalso
    rcases hq8 with h8 | h8
    · have hd := co_dvd hg
      rw [D.card_zc] at hd
      have := D.card_T
      omega
    · have him : imi q = 2 := by simp [imi, h8]
      rw [him] at hx
      exact ce_not_end (by rw [h]; exact hpT) (vne D hK hv (i := 2) (j := 0) (by decide))
        (vne D hK hv (i := 2) (j := 1) (by decide)) hx
  · exact (ce_not_end (by rw [h]; exact hpW) (vne D hK hv (imi_ne_three q))
      (vne D hK hv (ipl_ne_imi q).symm) hx).elim
  · exfalso; have hd := co_dvd hg; rw [D.card_zc, D.card_Y] at hd; omega
  · exact h

omit hE in
/-- (L1) for `⟨c⟩` at `D₋` (row `⟨c⟩`). -/
lemma L1c : ∀ x : K.V, (∀ h ∈ Subgroup.zpowers D.c, h • x = x) →
    K.vtype x = K.vtype (v (imi q)) →
      stabilizer G x ⊓ Subgroup.normalizer (Subgroup.zpowers D.c : Set G) ≤ Subgroup.zpowers D.c := by
  intro x hx hxt
  obtain ⟨g, hg⟩ := hK.vtype_eq_iff_conj.mp hxt
  rw [hv, ← dminus_eq D] at hg
  have hc : D.c ∈ conjugateBy g (dminus q D.Dm D.Dp) := by
    rw [← hg]; exact ce_le_stab hx (Subgroup.mem_zpowers D.c)
  exact le_of_eq (by rw [hg, cent_c D hc])

include hq8 in
/-- **The `C`-orbit and the `C`-slide**: PL in `X^{⟨c⟩}` with `τ = D₋`, then leaf + path slide
of the other end to any `c`-fixed vertex `w` of type `≠ D₋`. -/
theorem stepC (hec : stabilizer G ec = Subgroup.zpowers D.c)
    (hpT : K.pattern (K.eorb eT) = s(K.vtype (v 0), K.vtype (v 1)))
    (hpW : K.pattern (K.eorb eW) = s(K.vtype (v 3), K.vtype (v (ipl q))))
    {w : K.V} (hw : ∀ h ∈ Subgroup.zpowers D.c, h • w = w)
    (hwt : K.vtype w ≠ K.vtype (v (imi q))) :
    ∃ R : Rewire K, OSCx R.cx ∧ (∀ j, j ≠ K.eorb ec → R.cx.pattern j = K.pattern j) ∧
      R.cx.pattern (K.eorb ec) = s(K.vtype (v (imi q)), K.vtype w) := by
  have L2 := L2c D hq8 hK hE hv hpT hpW
  have hs : Group.IsSolvable (Subgroup.zpowers D.c) := isSolvable_of_le D.zc_le_Tet D.Tet_max.1
  have hc := D.c_mem_gc hq8
  rw [dminus_eq D] at hc
  obtain ⟨-, -, -, τ', hτ', hpat, -⟩ :=
    hK.patternLemma D.zc_ne_bot hs (j₀ := K.eorb ec) (τ := K.vtype (v (imi q)))
      (fixed_of_le D hv (Subgroup.zpowers_le.mpr hc))
      ⟨v 3, fixed_self D hv (i := 3) (by rw [D.M3]; exact D.zc_le_Tet),
        vne D hK hv (imi_ne_three q).symm⟩
      (fun e he hx => L2 e he (or_of_xor hx))
  exact slideC hK hec hτ'.symm hpat (L1c D hK hv) L2 hw hwt

omit hE in
/-- (L1) for `Y` at `Tet`. -/
lemma L1Y : ∀ x : K.V, (∀ h ∈ D.Y, h • x = x) → K.vtype x = K.vtype (v 3) →
    stabilizer G x ⊓ Subgroup.normalizer (D.Y : Set G) ≤ D.Y := by
  intro x hx hxt
  obtain ⟨g, hg⟩ := hK.vtype_eq_iff_conj.mp hxt
  rw [hv, D.M3] at hg
  have hY : D.Y ≤ conjugateBy g D.Tet := by rw [← hg]; exact ce_le_stab hx
  exact le_of_eq (by rw [hg, cent_Y D hY])

/-- **The `Y`-slide** (`3 ∣ (q−1)/2`): from `Tet–Dm` to `Tet–B`. -/
theorem stepY (hq3 : q % 3 = 1) (hey : stabilizer G eY = D.Y)
    (hpT : K.pattern (K.eorb eT) = s(K.vtype (v 0), K.vtype (v 1)))
    (hpY : K.pattern (K.eorb eY) = s(K.vtype (v 3), K.vtype (v 1))) :
    ∃ R : Rewire K, OSCx R.cx ∧ (∀ j, j ≠ K.eorb eY → R.cx.pattern j = K.pattern j) ∧
      R.cx.pattern (K.eorb eY) = s(K.vtype (v 3), K.vtype (v 0)) := by
  obtain ⟨w, hw, hwt⟩ : ∃ w : K.V, (∀ h ∈ D.Y, h • w = w) ∧ K.vtype w = K.vtype (v 0) := by
    rcases D.Yloc with ⟨-, g, hg⟩ | ⟨h3, -⟩ | ⟨-, g, hg⟩
    · exact fixed_of_le D hv (i := 0) (g := g) (by rw [D.M0]; exact hg.trans (conjugateBy_mono D.T_le_B))
    · exfalso; omega
    · exact fixed_of_le D hv (i := 0) (g := g) (by rw [D.M0]; exact hg.trans (conjugateBy_mono D.U_le_B))
  have L2 : ∀ e ∈ K.FE D.Y, (K.vtype (K.src e) = K.vtype (v 3) ∨
      K.vtype (K.tgt e) = K.vtype (v 3)) → K.eorb e = K.eorb eY := by
    intro e he hx
    rcases edge_type D hE he with ⟨h, -⟩ | ⟨-, g, hg⟩ | ⟨h, -⟩ | ⟨-, g, hg⟩
    · exact (ce_not_end (by rw [h]; exact hpT) (vne D hK hv (i := 3) (j := 0) (by decide))
        (vne D hK hv (i := 3) (j := 1) (by decide)) hx).elim
    · exfalso; have hd := co_dvd hg; rw [D.card_Y, D.card_W] at hd; omega
    · exact h
    · exfalso; have hd := co_dvd hg; rw [D.card_Y, D.card_zc] at hd; omega
  obtain ⟨R, hR, hoth, hself⟩ := slideC hK hey (vne D hK hv (i := 3) (j := 1) (by decide)) hpY (L1Y D hK hv) L2 hw
    (by rw [hwt]; exact vne D hK hv (by decide))
  exact ⟨R, hR, hoth, by rw [hself, hwt]⟩

/-- `3 ∣ (q−1)/2`: after at most one `Y`-slide the `Y`-orbit is `Tet–B`. -/
theorem stageY (hq3 : q % 3 = 1) (hey : stabilizer G eY = D.Y)
    (hpT : K.pattern (K.eorb eT) = s(K.vtype (v 0), K.vtype (v 1))) {i : Fin 4} (hi3 : i ≠ 3)
    (hi : 3 ∣ Nat.card (oddMax D.B D.Dm D.Dp D.Tet i))
    (hpY : K.pattern (K.eorb eY) = s(K.vtype (v 3), K.vtype (v i))) :
    ∃ R : Rewire K, OSCx R.cx ∧ (∀ j, j ≠ K.eorb eY → R.cx.pattern j = K.pattern j) ∧
      R.cx.pattern (K.eorb eY) = s(K.vtype (v 3), K.vtype (v 0)) := by
  rcases Fin.four_cases i with rfl | rfl | rfl | rfl
  · exact ⟨Rewire.refl K, hK, fun _ _ => rfl, hpY⟩
  · exact stepY D hK hE hv hq3 hey hpT hpY
  · rw [D.M2, D.card_Dp] at hi; omega
  · exact absurd rfl hi3

end Common

/-! ### Reduction to exact representatives -/

omit [Finite G] in
/-- From any `OddEdgeTypes` representatives and vertices `vB, vm, vp, vt` to the exact
representatives and the family `v`, for a figure `Fig` given in that normal form. -/
theorem connect_of_exact
    (Fig : (K : CombComplex G) → (jT jW jY jC : orbitRel.Quotient G K.E) →
      K.V → K.V → K.V → K.V → Prop)
    (hmain : ∀ {K : CombComplex G}, OSCx K → ∀ {eT eW eY ec : K.E},
      OddEdgeTypes D K eT eW eY ec → stabilizer G eT = D.T → stabilizer G eW = D.W →
      stabilizer G eY = D.Y → stabilizer G ec = Subgroup.zpowers D.c →
      ∀ v : Fin 4 → K.V, (∀ i, stabilizer G (v i) = oddMax D.B D.Dm D.Dp D.Tet i) →
      ∃ R : Rewire K, OSCx R.cx ∧
        Fig R.cx (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) (v 0) (v 1) (v 2) (v 3))
    (hK : OSCx K) {eT eW eY ec : K.E} (hE : OddEdgeTypes D K eT eW eY ec) {vB vm vp vt : K.V}
    (hB : stabilizer G vB = D.B) (hm : stabilizer G vm = D.Dm) (hp : stabilizer G vp = D.Dp)
    (ht : stabilizer G vt = D.Tet) :
    ∃ R : Rewire K, OSCx R.cx ∧
      Fig R.cx (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt := by
  obtain ⟨gT, hgT⟩ := hE.stab_eT
  obtain ⟨gW, hgW⟩ := hE.stab_eW
  obtain ⟨gY, hgY⟩ := hE.stab_eY
  obtain ⟨gc, hgc⟩ := hE.stab_ec
  have nz : ∀ {e : K.E} {X : Subgroup G} {g : G}, stabilizer G e = conjugateBy g X →
      stabilizer G (g⁻¹ • e) = X := by
    intro e X g h
    rw [stabilizer_smul_eq_stabilizer_map_conj, h]
    exact conjugateBy_inv_conjugateBy g X
  have hE' : OddEdgeTypes D K (gT⁻¹ • eT) (gW⁻¹ • eW) (gY⁻¹ • eY) (gc⁻¹ • ec) :=
    ⟨⟨1, by rw [nz hgT, conjugateBy_one]⟩, ⟨1, by rw [nz hgW, conjugateBy_one]⟩, ⟨1, by rw [nz hgY, conjugateBy_one]⟩,
      ⟨1, by rw [nz hgc, conjugateBy_one]⟩,
      fun e => by simp only [K.eorb_smul]; exact hE.orbits e⟩
  have hv : ∀ i, stabilizer G (![vB, vm, vp, vt] i) = oddMax D.B D.Dm D.Dp D.Tet i := by
    intro i
    rcases Fin.four_cases i with rfl | rfl | rfl | rfl
    · exact hB
    · exact hm
    · exact hp
    · exact ht
  obtain ⟨R, hR, hF⟩ := hmain hK hE' (nz hgT) (nz hgW) (nz hgY) (nz hgc) _ hv
  simp only [K.eorb_smul] at hF
  exact ⟨R, hR, hF⟩

/-- The existence form of `connect_of_exact` (to be composed with Example 3.5). -/
theorem howOrbitsConnect_of
    (Fig : (K : CombComplex G) → (jT jW jY jC : orbitRel.Quotient G K.E) →
      K.V → K.V → K.V → K.V → Prop)
    (hconn : ∀ {K : CombComplex G}, OSCx K → ∀ {eT eW eY ec : K.E},
      OddEdgeTypes D K eT eW eY ec → ∀ {vB vm vp vt : K.V}, stabilizer G vB = D.B →
      stabilizer G vm = D.Dm → stabilizer G vp = D.Dp → stabilizer G vt = D.Tet →
      ∃ R : Rewire K, OSCx R.cx ∧
        Fig R.cx (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt)
    (h : ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec) :
    ∃ K : CombComplex G, OSCx K ∧ ∃ eT eW eY ec : K.E, OddEdgeTypes D K eT eW eY ec ∧
      ∀ vB vm vp vt : K.V, stabilizer G vB = D.B → stabilizer G vm = D.Dm →
        stabilizer G vp = D.Dp → stabilizer G vt = D.Tet →
        Fig K (K.eorb eT) (K.eorb eW) (K.eorb eY) (K.eorb ec) vB vm vp vt := by
  obtain ⟨K, hK, eT, eW, eY, ec, hE⟩ := h
  obtain ⟨vB, hB, -⟩ := hK.stabParam.existsUnique D.B D.B_max
  obtain ⟨vm, hm, -⟩ := hK.stabParam.existsUnique D.Dm D.Dm_max
  obtain ⟨vp, hp, -⟩ := hK.stabParam.existsUnique D.Dp D.Dp_max
  obtain ⟨vt, ht, -⟩ := hK.stabParam.existsUnique D.Tet D.Tet_max
  obtain ⟨R, hR, hF⟩ := hconn hK hE hB hm hp ht
  refine ⟨R.cx, hR, eT, eW, eY, ec, hE.rewire R, fun vB' vm' vp' vt' hB' hm' hp' ht' => ?_⟩
  have e1 : vB' = vB := hR.stabParam.eq_of_stab (hB'.trans hB.symm)
  have e2 : vm' = vm := hR.stabParam.eq_of_stab (hm'.trans hm.symm)
  have e3 : vp' = vp := hR.stabParam.eq_of_stab (hp'.trans hp.symm)
  have e4 : vt' = vt := hR.stabParam.eq_of_stab (ht'.trans ht.symm)
  subst e1 e2 e3 e4
  exact hF

end ConnectOdd


end CDCompact.OSExamples
