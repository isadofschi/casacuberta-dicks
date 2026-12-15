/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.H1.Coord.Centre
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Subfield.Arith

/-!
# (H1) steps 5–6: `α` is semilinear; `f ∣ k`, `k/f` odd

Pure field theory, `K₀ = 𝔽_{q₀²}`, `K = 𝔽_{q²}`:
* `exists_mul_σ_eq`: the norm `x ↦ x σ(x)` maps onto the `σ`-fixed field;
* `subfield_eq_top`: a subfield of `𝔽_{q₀²}` with more than `q₀` elements is everything;
* `exists_ringHom_of_torus`: an additive `α` with `α(1) ≠ 0` and `α(λ²/σ₀λ · a) = m_λ α(a)` is
  `α(1)·ι` for a ring hom `ι` (the multipliers `{s | ι'(s a) = ι'(s) ι'(a)}` form a subfield containing
  the image of `λ ↦ λ²/σ₀λ`, of size `≥ (q₀²-1)/3 > q₀`);
* `parity`: if moreover `ψ(N₀ a) = N(c ι(a))`, then `f ∣ k`, `k/f` is odd, `img ι ⊆ fixF(2f)`,
  `σ ∘ ι = ι ∘ σ₀`, and `ψ = N(c)·ι` on `𝔽_{q₀}`.
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete

noncomputable section

namespace CDCompact.HartleyCover

section General

variable {L : Type} [Field L] [Finite L] [CharP L 2] {m : ℕ} (hL : Nat.card L = (2 ^ m) ^ 2)

include hL in
/-- The norm `x ↦ x·σ(x)` is onto the fixed field of `σ`. -/
theorem exists_mul_σ_eq (hm : 1 ≤ m) {c : L} (hc : unitaryInvolution L 2 m c = c) :
    ∃ x : L, x * unitaryInvolution L 2 m x = c := by
  by_cases h0 : c = 0
  · exact ⟨0, by simp [h0]⟩
  have hq : 1 < 2 ^ m := Nat.one_lt_two_pow (by omega)
  have hcard : Nat.card Lˣ = (2 ^ m - 1) * (2 ^ m + 1) := by
    rw [Nat.card_units, hL, mul_comm, ← Nat.sq_sub_sq, one_pow]
  have hz : (Units.mk0 c h0) ^ (2 ^ m - 1) = 1 := by
    apply Units.ext
    simp only [Units.val_pow_eq_pow_val, Units.val_mk0, Units.val_one]
    rw [unitaryInvolution_apply] at hc
    have : c ^ (2 ^ m - 1) * c = 1 * c := by
      rw [← pow_succ, Nat.sub_add_cancel hq.le, hc, one_mul]
    exact mul_right_cancel₀ h0 this
  obtain ⟨e, -, he⟩ := exists_pow_eq_of_pow_eq_one (by omega) (dvd_of_eq hcard.symm) hz
  refine ⟨e, ?_⟩
  rw [unitaryInvolution_apply, ← pow_succ', ← Units.val_pow_eq_pow_val, he, Units.val_mk0]

include hL in
/-- A subfield of `𝔽_{q₀²}` with more than `q₀` elements is everything. -/
theorem subfield_eq_top (hm : 1 ≤ m) {S : Subfield L} (h : 2 ^ m < Nat.card S) : S = ⊤ := by
  classical
  have := Fintype.ofFinite L
  have := Fintype.ofFinite S
  have hS : (2 ^ m) ^ 2 = Nat.card S ^ Module.finrank S L := by
    rw [← hL, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]; exact Module.card_eq_pow_finrank
  have hn : Module.finrank S L = 1 := by
    rcases Nat.lt_trichotomy (Module.finrank S L) 1 with h0 | h1 | h2
    · rw [show Module.finrank S L = 0 by omega, pow_zero] at hS
      have : 1 < (2 ^ m) ^ 2 := Nat.one_lt_pow two_ne_zero (Nat.one_lt_two_pow (by omega))
      exact absurd hS (ne_of_gt this)
    · exact h1
    · have : (2 ^ m) ^ 2 < Nat.card S ^ Module.finrank S L :=
        lt_of_lt_of_le (Nat.pow_lt_pow_left h two_ne_zero)
          (Nat.pow_le_pow_right (lt_of_le_of_lt (Nat.zero_le _) h) h2)
      exact absurd hS (ne_of_lt this)
  rw [hn, pow_one] at hS
  have hT : S.toAddSubgroup = ⊤ := AddSubgroup.eq_top_of_card_eq _ (by rw [hL]; exact hS.symm)
  ext x
  simp only [Subfield.mem_top, iff_true]
  have : x ∈ S.toAddSubgroup := hT ▸ AddSubgroup.mem_top x
  exact this

end General

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2)
variable {K₀ : Type} [Field K₀] [Finite K₀] [CharP K₀ 2] {f : ℕ}
variable (hF₀ : Nat.card K₀ = (2 ^ f) ^ 2)

local notation "σ" => unitaryInvolution K 2 k
local notation "σ₀" => unitaryInvolution K₀ 2 f

variable (K₀ f) in
/-- `λ ↦ λ²/σ₀(λ)`. -/
def mHom : K₀ˣ →* K₀ˣ := powMonoidHom 2 / Units.map (unitaryInvolution K₀ 2 f).toMonoidHom

theorem mHom_apply (l : K₀ˣ) : ((mHom K₀ f l : K₀ˣ) : K₀) = l * l / σ₀ l := by
  simp [mHom, pow_two]

include hF₀ in
theorem card_mHom_range (hf : 2 ≤ f) : 2 ^ f < Nat.card (mHom K₀ f).range := by
  have hker : (mHom K₀ f).ker ≤ rootsOfUnity 3 K₀ := by
    intro l hl
    rw [mem_rootsOfUnity]
    rw [MonoidHom.mem_ker] at hl
    have h := congrArg Units.val hl
    rw [mHom_apply, Units.val_one] at h
    have hs : σ₀ (l : K₀) ≠ 0 := (map_ne_zero _).2 l.ne_zero
    have h2 : (l : K₀) * l = σ₀ l := by field_simp at h; linear_combination h
    have h4 : (l : K₀) ^ 3 * l = 1 * l := by
      have e1 := congrArg σ₀ h2
      rw [map_mul, σσ _ hF₀, ← h2] at e1
      linear_combination e1
    apply Units.ext
    rw [Units.val_pow_eq_pow_val, Units.val_one]
    exact mul_right_cancel₀ l.ne_zero h4
  have h3 : Nat.card (mHom K₀ f).ker ≤ 3 :=
    (Subgroup.card_le_of_le hker).trans (_root_.card_rootsOfUnity (k := 3) (R := K₀))
  have hkr := Subgroup.card_ker_mul_card_range (mHom K₀ f)
  rw [Nat.card_units, hF₀] at hkr
  have h4 : 4 ≤ 2 ^ f := by
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ f := Nat.pow_le_pow_right (by norm_num) hf
  have hQQ : 4 * 2 ^ f ≤ 2 ^ f * 2 ^ f := Nat.mul_le_mul_right _ h4
  have h3r : Nat.card (mHom K₀ f).ker * Nat.card (mHom K₀ f).range ≤
      3 * Nat.card (mHom K₀ f).range := Nat.mul_le_mul_right _ h3
  rw [sq] at hkr
  generalize 2 ^ f * 2 ^ f = P at hkr hQQ
  generalize Nat.card (mHom K₀ f).ker * Nat.card (mHom K₀ f).range = KR at hkr h3r
  omega

include hF₀ in
/-- **Step 5**: `α = α(1)·ι` for a ring hom `ι`. -/
theorem exists_ringHom_of_torus (hf : 2 ≤ f) (α : K₀ → K) (hadd : ∀ a b, α (a + b) = α a + α b)
    (h1 : α 1 ≠ 0) (htor : ∀ l : K₀ˣ, ∃ m : K, ∀ a, α (l * l / σ₀ l * a) = m * α a) :
    ∃ ι : K₀ →+* K, ∀ a, α a = α 1 * ι a := by
  classical
  set ι' : K₀ → K := fun a => (α 1)⁻¹ * α a with hι'
  have hι'1 : ι' 1 = 1 := inv_mul_cancel₀ h1
  have h0 : α 0 = 0 := by
    have := hadd 0 0
    rw [add_zero] at this
    linear_combination -this
  have hι'0 : ι' 0 = 0 := by simp [hι', h0]
  have hι'add : ∀ x y, ι' (x + y) = ι' x + ι' y := by intro x y; simp [hι', hadd, mul_add]
  let T : Subsemiring K₀ :=
    { carrier := {s | ∀ a, ι' (s * a) = ι' s * ι' a}
      mul_mem' := fun {s t} hs ht a => by
        simp only [Set.mem_setOf_eq] at hs ht ⊢
        rw [mul_assoc s t a, hs (t * a), ht a, hs t]; ring
      one_mem' := fun a => by
        show ι' (1 * a) = ι' 1 * ι' a
        rw [one_mul, hι'1, one_mul]
      add_mem' := fun {s t} hs ht a => by
        simp only [Set.mem_setOf_eq] at hs ht ⊢
        rw [add_mul, hι'add, hι'add, hs, ht, add_mul]
      zero_mem' := fun a => by rw [zero_mul, hι'0, zero_mul] }
  have := Fintype.ofFinite K₀
  have hinv : ∀ x : K₀, x ∈ T → x⁻¹ ∈ T := by
    intro x hx
    by_cases hx0 : x = 0
    · rw [hx0, _root_.inv_zero]; exact T.zero_mem
    have hc : 2 ≤ Fintype.card K₀ := by
      rw [← Nat.card_eq_fintype_card, hF₀]
      have : 2 ≤ 2 ^ f := Nat.le_self_pow (by omega) 2
      nlinarith
    have e : x⁻¹ = x ^ (Fintype.card K₀ - 2) := by
      symm
      apply eq_inv_of_mul_eq_one_left
      rw [← pow_succ, show Fintype.card K₀ - 2 + 1 = Fintype.card K₀ - 1 by omega,
        FiniteField.pow_card_sub_one_eq_one x hx0]
    rw [e]; exact T.pow_mem hx _
  let S : Subfield K₀ :=
    { T with
      neg_mem' := fun {x} hx => by rw [CharTwo.neg_eq]; exact hx
      inv_mem' := hinv }
  have hmem : ∀ l : K₀ˣ, (mHom K₀ f l : K₀) ∈ S := by
    intro l
    obtain ⟨m, hm⟩ := htor l
    show ∀ a, ι' (_ * a) = ι' _ * ι' a
    intro a
    simp only [hι', mHom_apply, hm, mul_one]
    have := hm 1
    rw [mul_one] at this
    rw [this]; field_simp
  have hcard : 2 ^ f < Nat.card S := by
    refine (card_mHom_range hF₀ hf).trans_le (Nat.card_le_card_of_injective
      (fun u : (mHom K₀ f).range => (⟨(u.1 : K₀), by obtain ⟨l, hl⟩ := u.2; rw [← hl]; exact hmem l⟩ : S))
      ?_)
    intro u v huv
    exact Subtype.ext (Units.ext (congrArg Subtype.val huv))
  have hS := subfield_eq_top hF₀ (by omega) hcard
  have hall : ∀ x a, ι' (x * a) = ι' x * ι' a := fun x =>
    (show x ∈ S from hS ▸ Subfield.mem_top x)
  let ι : K₀ →+* K :=
    { toFun := ι'
      map_one' := hι'1
      map_mul' := hall
      map_zero' := hι'0
      map_add' := hι'add }
  refine ⟨ι, fun a => ?_⟩
  show α a = α 1 * ((α 1)⁻¹ * α a)
  rw [mul_inv_cancel_left₀ h1]

include hF₀ in
theorem mul_σ₀_mem_fixF (a : K₀) : a * σ₀ a ∈ fixF K₀ f := by
  rw [mem_fixF, ← unitaryInvolution_apply K₀ 2 f, map_mul, σσ a hF₀, mul_comm]

include hF hF₀ in
/-- **Step 6**: `f ∣ k`, `k/f` odd, `img ι ⊆ fixF(2f)`, `σ ∘ ι = ι ∘ σ₀`. -/
theorem parity (hf : 2 ≤ f) (ι : K₀ →+* K) {c : K} (hc : c ≠ 0) (ψ : K₀ → K)
    (hψ : ∀ a, ψ (a * σ₀ a) = c * ι a * σ (c * ι a)) :
    ∃ (hfk : f ∣ k) (ho : Odd (k / f)), (∀ x, ι x ∈ fixF K (2 * f)) ∧
      (∀ x, σ (ι x) = ι (σ₀ x)) := by
  classical
  have := Fintype.ofFinite K₀
  have := Fintype.ofFinite K
  have hpow : ∀ x : K₀, x ^ 2 ^ (2 * f) = x := by
    intro x
    have := FiniteField.pow_card x
    rwa [← Nat.card_eq_fintype_card, hF₀, ← pow_mul, mul_comm] at this
  have hfix : ∀ x, ι x ∈ fixF K (2 * f) := fun x => mem_fixF.2 (by rw [← map_pow, hpow])
  have := Fintype.ofFinite ι.fieldRange
  have hR : Nat.card ι.fieldRange = (2 ^ f) ^ 2 := by
    rw [← hF₀]
    exact (Nat.card_congr ((Equiv.ofInjective ι ι.injective).trans
      (Equiv.subtypeEquivRight fun x => Set.mem_range.trans (RingHom.mem_fieldRange).symm))).symm
  have hS : (2 ^ k) ^ 2 = Nat.card ι.fieldRange ^ Module.finrank ι.fieldRange K := by
    rw [← hF, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]; exact Module.card_eq_pow_finrank
  set n := Module.finrank ι.fieldRange K
  rw [hR, ← pow_mul, ← pow_mul, ← pow_mul] at hS
  have h2 : k * 2 = f * n * 2 := by
    have := Nat.pow_right_injective le_rfl hS
    rw [this]; ring
  have hkn : k = f * n := Nat.eq_of_mul_eq_mul_right (by norm_num) h2
  have hfk : f ∣ k := ⟨n, hkn⟩
  have hdiv : k / f = n := by rw [hkn, Nat.mul_div_cancel_left _ (by omega)]
  have ho : Odd (k / f) := by
    rw [hdiv]
    by_contra hev
    obtain ⟨t, ht⟩ := Nat.not_odd_iff_even.1 hev
    have hid : ∀ x, σ (ι x) = ι x := by
      intro x
      rw [σ_pow, hkn, ht, show f * (t + t) = 2 * f * t by ring]
      exact pow_two_pow_mul_eq (mem_fixF.1 (hfix x)) t
    let g : K₀ → fixF K₀ f := fun a => ⟨a * σ₀ a, mul_σ₀_mem_fixF hF₀ a⟩
    have hcc : c * σ c ≠ 0 := mul_ne_zero hc ((map_ne_zero _).2 hc)
    have hg : Function.Injective g := by
      intro a b hab
      have e := congrArg (fun y : fixF K₀ f => ψ (y : K₀)) hab
      simp only [g, hψ, map_mul, hid] at e
      have e2 : (c * σ c) * ι (a ^ 2) = (c * σ c) * ι (b ^ 2) := by
        simp only [map_pow]; linear_combination e
      have e3 := ι.injective (mul_left_cancel₀ hcc e2)
      exact frobenius_inj K₀ 2 e3
    have hle := Nat.card_le_card_of_injective g hg
    rw [hF₀, card_fixF hF₀ (Dvd.intro_left 2 rfl)] at hle
    have : 2 ≤ 2 ^ f := Nat.le_self_pow (by omega) 2
    nlinarith
  refine ⟨hfk, ho, hfix, fun x => ?_⟩
  rw [σ_of_mem_fixF hF hfk ho (hfix x), ← map_pow, ← unitaryInvolution_apply K₀ 2 f]

include hF₀ in
/-- `ψ = N(c)·ι` on `𝔽_{q₀}`. -/
theorem ψ_eq (hf : 2 ≤ f) (ι : K₀ →+* K) (hσι : ∀ x, σ (ι x) = ι (σ₀ x)) (c : K) (ψ : K₀ → K)
    (hψ : ∀ a, ψ (a * σ₀ a) = c * ι a * σ (c * ι a)) {b : K₀} (hb : σ₀ b = b) :
    ψ b = c * σ c * ι b := by
  obtain ⟨a, rfl⟩ := exists_mul_σ_eq hF₀ (by omega) hb
  rw [hψ, map_mul σ, hσι, map_mul ι]; ring

end CDCompact.HartleyCover
