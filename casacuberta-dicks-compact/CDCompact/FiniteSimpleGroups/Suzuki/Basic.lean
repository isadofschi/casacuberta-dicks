/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CFSG.LieType.SuzukiSubgroups.Facts
import CFSG.VendorCompat.Sz.PointAction
import CFSG.VendorCompat.Sz.CardIsSz
import CFSG.LocalAnalysis.GLTheoremA.CatA.T1428SuzukiGroupEq
import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Simple
import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Perfect

/-!
# `Sz(q)`: the model and its Borel subgroup

`G = TauCeti.suzukiGroup n ≤ GL₄(𝔽_q)`, `q = 2^(2n+1)`, `θ = r = 2^(n+1)`. We connect `G` to the
vendored Axiom Suzuki theory and set up the concrete elements and subgroups.

* `CDCompact.Suzuki.isSz`: `IsSz (2n+1) G` (vendored `isSz_of_mulEquiv` + the bridge
  `blueprint_suzukiGroup_eq_tauCeti`), for `n ≥ 1`; hence
  `card_suzukiGroup`: `|G| = q²(q²+1)(q-1)`, `torusData` (the Axiom `SuzukiTorusData`: action on the
  `q²+1` Sylow `2`-subgroups, two-point stabilizers cyclic of order `q-1`, a nonidentity element
  fixes at most two points, `S` regular on the other points), `fusionBenderBorel`,
  `isPGroup_centralizer` (centralizers of involutions are `2`-groups), `normalizer_le_normalizer`
  (`N(P) ≤ N(Q)` for `1 ≠ P ≤ Q` Sylow).
* Elements of `G`: `u a b` (unipotent), `h κ` (torus), `w` (Weyl), with multiplication rules.
* Subgroups of `G`: `S = {u a b}`, `T = {h κ}`, `B = T S`, with `|S| = q²`, `|T| = q-1`,
  `|B| = q²(q-1)`, `S ⊓ T = ⊥`, the `(0,0)` matrix entry of `h κ * u a b` is `κ`.
* `w * h κ * w = h κ⁻¹`; Bruhat `G = B ∪ B w B` (`mem_B_or`).
-/

open TauCeti TauCeti.Suzuki

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.Suzuki

/-- The field `𝔽_q`, `q = 2^(2n+1)`. -/
abbrev Fq (n : ℕ) : Type := GaloisField 2 (2 * n + 1)

/-- The group `Sz(2^(2n+1))` as a type. -/
abbrev G (n : ℕ) : Type := ↥(suzukiGroup n)

variable {n : ℕ}

instance : Finite (G n) := inferInstance

theorem card_Fq (n : ℕ) : Nat.card (Fq n) = 2 ^ (2 * n + 1) :=
  GaloisField.card 2 (2 * n + 1) (by omega)

theorem card_units_Fq (n : ℕ) : Nat.card (Fq n)ˣ = 2 ^ (2 * n + 1) - 1 := by
  rw [Nat.card_units, card_Fq]

/-! ### The bridge to the vendored Axiom theory -/

/-- `Sz(2^(2n+1))` of TauCeti is isomorphic to Axiom's `Sz n`. -/
def mulEquivSz (n : ℕ) : G n ≃* CFSG.Open.Sz n :=
  (MulEquiv.subgroupCongr
      (CFSG.LocalAnalysis.GLTheoremA.blueprint_suzukiGroup_eq_tauCeti n)).symm.trans
    (CFSG.SignalizerFunctorTheorem.NearModels.Suzuki.nonempty_mulEquiv_sz_suzukiGroup n).some.symm

theorem isSz (hn : 1 ≤ n) : CFSG.Quasithin.IsSz (2 * n + 1) (G n) :=
  CFSG.LieType.SuzukiSubgroups.isSz_of_mulEquiv hn (mulEquivSz n)

/-- Any group isomorphic to `Sz(2^(2j+1))` (`j ≥ 1`) is an `IsSz` group. -/
theorem isSz_of_mulEquiv {j : ℕ} (hj : 1 ≤ j) {X : Type} [Group X] (e : X ≃* G j) :
    CFSG.Quasithin.IsSz (2 * j + 1) X :=
  CFSG.LieType.SuzukiSubgroups.isSz_of_mulEquiv hj (e.trans (mulEquivSz j))

/-- **`|Sz(q)| = q²(q²+1)(q-1)`**. -/
theorem card_suzukiGroup (hn : 1 ≤ n) :
    Nat.card (G n) = (2 ^ (2 * n + 1)) ^ 2 * ((2 ^ (2 * n + 1)) ^ 2 + 1) * (2 ^ (2 * n + 1) - 1) := by
  rw [CFSG.Quasithin.card_of_isSz (isSz hn)]
  ring

/-- The Axiom `SuzukiTorusData` of `Sz(q)`. -/
theorem torusData (hn : 1 ≤ n) : CFSG.GroupTheory.SuzukiTorusData (G n) (2 ^ (2 * n + 1)) :=
  CFSG.LocalAnalysis.UniquenessCase.UC22.szPointActionFacts_holds _ _
    (CFSG.GH74.Filter.lieModel_of_suzuki (isSz hn))

theorem fusionBenderBorel (hn : 1 ≤ n) :
    CFSG.Open.fusionBenderBorel (G n) (2 ^ (2 * n + 1)) 2 :=
  CFSG.LieType.SuzukiSubgroups.fusionBenderBorel_of_isSz (isSz hn)

theorem isPGroup_centralizer (hn : 1 ≤ n) {x : G n} (hx : orderOf x = 2) :
    IsPGroup 2 (Subgroup.centralizer ({x} : Set (G n))) :=
  CFSG.LieType.SuzukiSubgroups.isPGroup_centralizer_of_isSz (isSz hn) hx

theorem card_normalizer_sylow (hn : 1 ≤ n) (Q : Sylow 2 (G n)) :
    Nat.card (Subgroup.normalizer ((Q : Subgroup (G n)) : Set (G n))) =
      (2 ^ (2 * n + 1)) ^ 2 * (2 ^ (2 * n + 1) - 1) :=
  CFSG.LieType.SuzukiSubgroups.card_normalizer_sylow_of_isSz (isSz hn) Q

theorem normalizer_le_normalizer (hn : 1 ≤ n) (Q : Sylow 2 (G n)) {P : Subgroup (G n)}
    (hPQ : P ≤ Q) (hP : P ≠ ⊥) :
    Subgroup.normalizer (P : Set (G n)) ≤ Subgroup.normalizer ((Q : Subgroup (G n)) : Set (G n)) :=
  CFSG.LieType.SuzukiSubgroups.normalizer_le_normalizer_sylow_of_isSz (isSz hn) Q hPQ hP

theorem isSimpleGroup (hn : 1 ≤ n) : IsSimpleGroup (G n) :=
  isSimpleGroup_suzukiGroup n (by omega)

theorem not_isSolvable (hn : 1 ≤ n) : ¬ Group.IsSolvable (G n) := by
  have : Group.IsPerfect (G n) := isPerfect_suzukiGroup (by omega)
  have := (isSimpleGroup hn).toNontrivial
  exact Group.IsPerfect.not_isSolvable (G n)

/-! ### Elements -/

variable (n) in
/-- The unipotent element `u(a, b)` of `Sz(q)`. -/
def u (a b : Fq n) : G n := ⟨unipotent n a b, unipotent_mem_suzukiGroup a b⟩

variable (n) in
/-- The torus element `h(κ)` of `Sz(q)`. -/
def h (κ : (Fq n)ˣ) : G n := ⟨torus n κ, torus_mem_suzukiGroup n κ⟩

variable (n) in
/-- The Weyl element `w` of `Sz(q)`. -/
def w : G n := weylOf n

@[simp] theorem coe_u (a b : Fq n) : ((u n a b : G n) : GL (Fin 4) (Fq n)) = unipotent n a b := rfl
@[simp] theorem coe_h (κ : (Fq n)ˣ) : ((h n κ : G n) : GL (Fin 4) (Fq n)) = torus n κ := rfl
@[simp] theorem coe_w : ((w n : G n) : GL (Fin 4) (Fq n)) = weyl n := rfl

theorem u_mul_u (a b c d : Fq n) :
    u n a b * u n c d = u n (a + c) (b + d + a * c ^ 2 ^ (n + 1)) :=
  Subtype.ext (unipotent_mul_unipotent n a b c d)

theorem u_inv (a b : Fq n) : (u n a b)⁻¹ = u n a (b + a * a ^ 2 ^ (n + 1)) :=
  Subtype.ext (unipotent_inv n a b)

theorem u_inj {a b c d : Fq n} : u n a b = u n c d ↔ a = c ∧ b = d := by
  rw [← unipotent_inj (n := n)]
  exact Subtype.ext_iff

theorem u_eq_one_iff {a b : Fq n} : u n a b = 1 ↔ a = 0 ∧ b = 0 := by
  rw [← unipotent_eq_one_iff (n := n)]
  exact Subtype.ext_iff

@[simp] theorem u_zero_zero : u n 0 0 = 1 := u_eq_one_iff.mpr ⟨rfl, rfl⟩

theorem h_mul (κ μ : (Fq n)ˣ) : h n (κ * μ) = h n κ * h n μ :=
  Subtype.ext (map_mul (torus n) κ μ)

@[simp] theorem h_one : h n 1 = 1 := Subtype.ext (map_one (torus n))

theorem h_inv (κ : (Fq n)ˣ) : h n κ⁻¹ = (h n κ)⁻¹ :=
  Subtype.ext (map_inv (torus n) κ)

theorem h_conj_u (κ : (Fq n)ˣ) (a b : Fq n) :
    h n κ * u n a b * (h n κ)⁻¹ =
      u n ((κ : Fq n) ^ 2 ^ (n + 1) / (κ : Fq n) ^ 2 * a) (b / (κ : Fq n) ^ 2 ^ (n + 1)) :=
  Subtype.ext (torus_mul_unipotent_mul_torus_inv n κ a b)

theorem w_mul_w : w n * w n = 1 := weylOf_mul_weylOf n

theorem w_inv : (w n)⁻¹ = w n := inv_eq_of_mul_eq_one_right w_mul_w

/-- The `(0,0)` entry of `h κ * u a b` is `κ`. -/
theorem torus_mul_unipotent_apply_zero_zero (κ : (Fq n)ˣ) (a b : Fq n) :
    ((torus n κ * unipotent n a b : GL (Fin 4) (Fq n)) : Matrix (Fin 4) (Fin 4) (Fq n)) 0 0 =
      κ := by
  simp [Matrix.mul_apply, Matrix.diagonal_apply]

theorem h_mul_u_inj {κ μ : (Fq n)ˣ} {a b c d : Fq n} :
    h n κ * u n a b = h n μ * u n c d ↔ κ = μ ∧ a = c ∧ b = d := by
  refine ⟨fun hx => ?_, fun ⟨h1, h2, h3⟩ => by rw [h1, h2, h3]⟩
  have hκ : κ = μ := by
    have e := congrArg (fun x : G n =>
      (((x : GL (Fin 4) (Fq n)) : Matrix (Fin 4) (Fin 4) (Fq n)) 0 0)) hx
    simp only [Subgroup.coe_mul, coe_h, coe_u, torus_mul_unipotent_apply_zero_zero] at e
    exact Units.ext e
  subst hκ
  exact ⟨rfl, u_inj.mp (mul_left_cancel hx)⟩

/-- `w h(κ) w = h(κ⁻¹)`. -/
theorem weyl_mul_torus_mul_weyl (κ : (Fq n)ˣ) :
    weyl n * torus n κ * weyl n = torus n κ⁻¹ := by
  apply Matrix.GeneralLinearGroup.ext
  intro i j
  simp only [Units.val_mul, coe_weyl, coe_torus]
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_four, Matrix.diagonal_apply, inv_pow]
  all_goals ring

theorem w_mul_h_mul_w (κ : (Fq n)ˣ) : w n * h n κ * w n = h n κ⁻¹ :=
  Subtype.ext (weyl_mul_torus_mul_weyl κ)

/-! ### Subgroups -/

variable (n) in
/-- The Sylow `2`-subgroup `S = {u(a, b)}`. -/
abbrev S : Subgroup (G n) := unipotentSubgroupOf n

variable (n) in
/-- The split torus `T = {h(κ)}`. -/
abbrev T : Subgroup (G n) := (torus n).range.subgroupOf (suzukiGroup n)

variable (n) in
/-- The Borel subgroup `B = T S`. -/
abbrev B : Subgroup (G n) := borelSubgroupOf n

theorem mem_S {x : G n} : x ∈ S n ↔ ∃ a b, u n a b = x := by
  rw [Subgroup.mem_subgroupOf, mem_unipotentSubgroup]
  exact exists₂_congr fun a b => ⟨fun e => Subtype.ext e, fun e => congrArg Subtype.val e⟩

theorem mem_T {x : G n} : x ∈ T n ↔ ∃ κ, h n κ = x := by
  rw [Subgroup.mem_subgroupOf, MonoidHom.mem_range]
  exact exists_congr fun κ => ⟨fun e => Subtype.ext e, fun e => congrArg Subtype.val e⟩

theorem mem_B {x : G n} : x ∈ B n ↔ ∃ κ a b, h n κ * u n a b = x := by
  rw [Subgroup.mem_subgroupOf, mem_borelSubgroup]
  exact exists₃_congr fun κ a b => ⟨fun e => Subtype.ext e, fun e => congrArg Subtype.val e⟩

theorem u_mem_S (a b : Fq n) : u n a b ∈ S n := mem_S.mpr ⟨a, b, rfl⟩
theorem h_mem_T (κ : (Fq n)ˣ) : h n κ ∈ T n := mem_T.mpr ⟨κ, rfl⟩
theorem u_mem_B (a b : Fq n) : u n a b ∈ B n :=
  mem_B.mpr ⟨1, a, b, by rw [h_one, one_mul]⟩
theorem h_mem_B (κ : (Fq n)ˣ) : h n κ ∈ B n :=
  mem_B.mpr ⟨κ, 0, 0, by rw [u_zero_zero, mul_one]⟩

theorem S_le_B : S n ≤ B n := fun x hx => by
  obtain ⟨a, b, rfl⟩ := mem_S.mp hx
  exact u_mem_B a b

theorem T_le_B : T n ≤ B n := fun x hx => by
  obtain ⟨κ, rfl⟩ := mem_T.mp hx
  exact h_mem_B κ

theorem S_inf_T : S n ⊓ T n = ⊥ := by
  rw [eq_bot_iff]
  rintro x ⟨hS, hT⟩
  obtain ⟨a, b, rfl⟩ := mem_S.mp hS
  obtain ⟨κ, hκ⟩ := mem_T.mp hT
  have e : h n κ * u n 0 0 = h n 1 * u n a b := by rw [u_zero_zero, mul_one, h_one, one_mul, hκ]
  obtain ⟨-, ha, hb⟩ := h_mul_u_inj.mp e
  rw [Subgroup.mem_bot, ← ha, ← hb, u_zero_zero]

theorem h_injective : Function.Injective (h n) := by
  intro κ μ hx
  have e : h n κ * u n 0 0 = h n μ * u n 0 0 := by rw [hx]
  exact (h_mul_u_inj.mp e).1

theorem h_eq_one_iff {κ : (Fq n)ˣ} : h n κ = 1 ↔ κ = 1 := by
  rw [← h_one (n := n)]
  exact h_injective.eq_iff

theorem h_mem_S_iff {κ : (Fq n)ˣ} : h n κ ∈ S n ↔ κ = 1 := by
  refine ⟨fun hS => ?_, fun h1 => by rw [h1, h_one]; exact (S n).one_mem⟩
  have : h n κ ∈ S n ⊓ T n := ⟨hS, h_mem_T κ⟩
  rw [S_inf_T, Subgroup.mem_bot] at this
  exact h_eq_one_iff.mp this

theorem h_mul_u_mem_S_iff {κ : (Fq n)ˣ} {a b : Fq n} : h n κ * u n a b ∈ S n ↔ κ = 1 := by
  rw [(S n).mul_mem_cancel_right (u_mem_S a b), h_mem_S_iff]

theorem h_mul_u_mem_T_iff {κ : (Fq n)ˣ} {a b : Fq n} :
    h n κ * u n a b ∈ T n ↔ a = 0 ∧ b = 0 := by
  rw [(T n).mul_mem_cancel_left (h_mem_T κ), ← u_eq_one_iff]
  constructor
  · intro hT
    have : u n a b ∈ S n ⊓ T n := ⟨u_mem_S a b, hT⟩
    rwa [S_inf_T, Subgroup.mem_bot] at this
  · intro h1
    rw [h1]
    exact (T n).one_mem

theorem T_le_normalizer_S : T n ≤ Subgroup.normalizer ((S n : Subgroup (G n)) : Set (G n)) :=
  fun _ hx => borelSubgroupOf_le_normalizer n (T_le_B hx)

theorem B_le_normalizer_S : B n ≤ Subgroup.normalizer ((S n : Subgroup (G n)) : Set (G n)) :=
  borelSubgroupOf_le_normalizer n

/-! ### Orders -/

theorem card_S : Nat.card (S n) = (2 ^ (2 * n + 1)) ^ 2 := by
  have e : Nat.card (Fq n × Fq n) = Nat.card (S n) := by
    refine Nat.card_eq_of_bijective (fun p => ⟨u n p.1 p.2, u_mem_S p.1 p.2⟩) ⟨?_, ?_⟩
    · rintro ⟨a, b⟩ ⟨c, d⟩ hx
      obtain ⟨h1, h2⟩ := u_inj.mp (congrArg Subtype.val hx); simp only at h1 h2
      rw [h1, h2]
    · rintro ⟨x, hx⟩
      obtain ⟨a, b, rfl⟩ := mem_S.mp hx
      exact ⟨(a, b), rfl⟩
  rw [← e, Nat.card_prod, card_Fq, sq]

theorem card_T : Nat.card (T n) = 2 ^ (2 * n + 1) - 1 := by
  have e : Nat.card (Fq n)ˣ = Nat.card (T n) := by
    refine Nat.card_eq_of_bijective (fun κ => ⟨h n κ, h_mem_T κ⟩) ⟨?_, ?_⟩
    · intro κ μ hx
      exact h_injective (congrArg Subtype.val hx)
    · rintro ⟨x, hx⟩
      obtain ⟨κ, rfl⟩ := mem_T.mp hx
      exact ⟨κ, rfl⟩
  rw [← e, card_units_Fq]

theorem card_B : Nat.card (B n) = (2 ^ (2 * n + 1)) ^ 2 * (2 ^ (2 * n + 1) - 1) := by
  have e : Nat.card ((Fq n)ˣ × Fq n × Fq n) = Nat.card (B n) := by
    refine Nat.card_eq_of_bijective (fun p => ⟨h n p.1 * u n p.2.1 p.2.2,
      mem_B.mpr ⟨_, _, _, rfl⟩⟩) ⟨?_, ?_⟩
    · rintro ⟨κ, a, b⟩ ⟨μ, c, d⟩ hx
      obtain ⟨h1, h2, h3⟩ := h_mul_u_inj.mp (congrArg Subtype.val hx); simp only at h1 h2 h3
      rw [h1, h2, h3]
    · rintro ⟨x, hx⟩
      obtain ⟨κ, a, b, rfl⟩ := mem_B.mp hx
      exact ⟨(κ, a, b), rfl⟩
  rw [← e, Nat.card_prod, Nat.card_prod, card_units_Fq, card_Fq]
  ring

/-! ### Bruhat decomposition -/

/-- `G = B ∪ B w B`. -/
theorem mem_B_or (hn : 1 ≤ n) (x : G n) :
    x ∈ B n ∨ ∃ b₁ ∈ B n, ∃ b₂ ∈ B n, x = b₁ * w n * b₂ := by
  rcases mem_borelSubgroupOf_or_mem_doubleCoset n (by omega) x with hx | hx
  · exact Or.inl hx
  · obtain ⟨b₁, hb₁, b₂, hb₂, rfl⟩ := DoubleCoset.mem_doubleCoset.mp hx
    exact Or.inr ⟨b₁, hb₁, b₂, hb₂, rfl⟩

theorem w_not_mem_B : w n ∉ B n := by
  intro hw
  have h1 : w n * u n 1 0 * w n ∈ B n :=
    (B n).mul_mem ((B n).mul_mem hw (u_mem_B 1 0)) hw
  have := (weyl_mul_unipotent_mul_weyl_mem_borelSubgroup_iff n (a := 1) (b := 0)).mp
    (Subgroup.mem_subgroupOf.mp h1)
  exact one_ne_zero this.1

/-- **`B` is a maximal subgroup of `Sz(q)`.** -/
theorem B_isCoatom (hn : 1 ≤ n) : IsCoatom (B n) := by
  refine ⟨fun h => w_not_mem_B (h ▸ Subgroup.mem_top _), fun H hBH => ?_⟩
  obtain ⟨x, hxH, hxB⟩ := IsConcreteLE.exists_of_lt hBH
  have hwH : w n ∈ H := by
    rcases mem_B_or hn x with hx | ⟨b₁, hb₁, b₂, hb₂, rfl⟩
    · exact absurd hx hxB
    · have : w n = b₁⁻¹ * (b₁ * w n * b₂) * b₂⁻¹ := by group
      rw [this]
      exact H.mul_mem (H.mul_mem (H.inv_mem (hBH.le hb₁)) hxH) (H.inv_mem (hBH.le hb₂))
  rw [eq_top_iff]
  intro y _
  rcases mem_B_or hn y with hy | ⟨b₁, hb₁, b₂, hb₂, rfl⟩
  · exact hBH.le hy
  · exact H.mul_mem (H.mul_mem (hBH.le hb₁) hwH) (hBH.le hb₂)

end CDCompact.Suzuki
