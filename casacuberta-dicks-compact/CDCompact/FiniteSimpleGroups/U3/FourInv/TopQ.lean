/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.TolMain

/-!
# A subgroup of `SU₃` containing the whole unipotent radical at a point is everything


Setting: a hyperbolic frame `(a, e, b)` (`U3OddConcrete.Frame`, `herm(e,e) = 1`) and
`H ≤ SUid σ 3` such that
* (`hQ`) for every `x ∈ K` some `g ∈ H` lies in the unipotent radical `Q_a` with parameter `x`
  (`g a = a`, `g e = e + x a`, i.e. `F.IsQ g x`);
* (`hmove`) some `g ∈ H` moves `⟨a⟩` off `a^⊥`: `herm(a, g a) ≠ 0`.

Then (`top_of_isQ`) `H = SUid σ 3`:
* `exists_tv`: commutators of `Q_a`-elements with parameters `1, x'` are transvections at `a` with
  parameter `x' - σx'`, and every trace-zero `c` has this form (`exists_sub_sigma_eq`), so
  `H ⊇ Z_a` (all transvections at `a`);
* `exists_smul_b_eq`: `Q_a ∩ H` is transitive on the isotropic `w` with `herm(a,w) = 1`;
* `exists_smul_a_eq`: hence `H` is transitive on isotropic points (vector form);
* conjugating `Z_a` gives every transvection, and Axiom's `T_eq_top` concludes. This replaces
  `TolMain.top_of_transvection`, whose `hcyc` hypothesis holds only for prime `q`.

`Frame.ofExpand` builds a Tol frame from the orthogonality relations and the expansion formula.
-/

open CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary Matrix

set_option linter.unusedSectionVars false

namespace CDCompact.U3FourInv

open U3OddConcrete

variable {K : Type} [Field K] {σ : K ≃+* K}

/-- A Tol frame from `herm(a,a) = herm(b,b) = 0`, `herm(a,b) = herm(e,e) = 1`, `e ⊥ a, b` and the
coordinate expansion. -/
def Frame.ofExpand (hσ : ∀ c, σ (σ c) = c) (a e b : Fin 3 → K) (haa : herm σ a a = 0)
    (hbb : herm σ b b = 0) (hab : herm σ a b = 1) (hee : herm σ e e = 1) (hae : herm σ a e = 0)
    (hbe : herm σ b e = 0)
    (expand : ∀ v, v = herm σ b v • a + herm σ e v • e + herm σ a v • b) : Frame σ where
  a := a
  e := e
  b := b
  haa := haa
  hbb := hbb
  hab := hab
  hba := by rw [herm_conj σ hσ a b, hab, map_one]
  hee := hee
  hae := hae
  hea := herm_eq_zero_comm σ hσ hae
  hbe := hbe
  heb := herm_eq_zero_comm σ hσ hbe
  expand := expand
  hdet := by
    intro h
    obtain ⟨w, hw0, hw⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr h
    apply hw0
    have hM : (Matrix.of fun i j => ![a, e, b] j i) *ᵥ w = w 0 • a + w 1 • e + w 2 • b := by
      ext i
      simp [mulVec, dotProduct, Fin.sum_univ_three]
      ring
    rw [hM] at hw
    have hba : herm σ b a = 1 := by rw [herm_conj σ hσ a b, hab, map_one]
    have hea : herm σ e a = 0 := herm_eq_zero_comm σ hσ hae
    have heb : herm σ e b = 0 := herm_eq_zero_comm σ hσ hbe
    have e0 := congrArg (herm σ b) hw
    have e1 := congrArg (herm σ e) hw
    have e2 := congrArg (herm σ a) hw
    simp only [herm_add_right, herm_smul_right, herm_zero_right, haa, hbb, hab, hba, hee, hae,
      hbe, hea, heb] at e0 e1 e2
    ext i
    fin_cases i
    · simpa using e0
    · simpa using e1
    · simpa using e2

/-- Every trace-zero element is `x - σ x`. -/
theorem exists_sub_sigma_eq (hσ : IsUnitaryInvolution σ) {c : K} (hc : c + σ c = 0) :
    ∃ x : K, x - σ x = c := by
  obtain ⟨κ, hκ⟩ := hσ.exists_ne
  have hd : κ - σ κ ≠ 0 := fun h => hκ (sub_eq_zero.mp h).symm
  have hl : σ (c / (κ - σ κ)) = c / (κ - σ κ) := by
    rw [map_div₀, map_sub, hσ.invol, show σ c = -c by linear_combination hc]
    rw [show σ κ - κ = -(κ - σ κ) by ring, neg_div_neg_eq]
  refine ⟨c / (κ - σ κ) * κ, ?_⟩
  rw [map_mul, hl]
  field_simp

namespace FrameQ

variable (F : Frame σ)

theorem herm_b_a : herm σ F.b F.a = 1 := F.hba

/-- The `a`-coordinate of `g b` for `g ∈ Q_a`. -/
theorem herm_b_mul_b {u v : SUid σ 3} {x y : K} (hu : F.IsQ u x) (hv : F.IsQ v y) :
    herm σ F.b ((u * v) • F.b) =
      herm σ F.b (u • F.b) + herm σ F.b (v • F.b) - σ y * x := by
  rw [mul_smul, Frame.gb_of_isQ hv]
  simp only [smul_add, smul_comm u _ F.a, smul_comm u _ F.e, hu.1, hu.2]
  rw [Frame.gb_of_isQ hu]
  simp only [herm_add_right, herm_smul_right, F.hba, F.hbe, F.hbb]
  ring

/-- Commutator of `Q_a`-elements with parameters `x, y`: a transvection at `a` with parameter
`σx·y - σy·x`. -/
theorem exists_tv_of_isQ {H : Subgroup (SUid σ 3)}
    {u v : SUid σ 3} {x y : K} (hu : F.IsQ u x) (hv : F.IsQ v y) (huH : u ∈ H) (hvH : v ∈ H) :
    ∃ t ∈ H, ∀ w, t • w = w + ((σ x * y - σ y * x) * herm σ F.a w) • F.a := by
  have h1 : F.IsQ (u * v) (x + y) := Frame.isQ_mul hu hv
  have h2 : F.IsQ (v * u) (x + y) := by rw [add_comm]; exact Frame.isQ_mul hv hu
  obtain ⟨t, ht⟩ : ∃ t, t = (v * u)⁻¹ * (u * v) := ⟨_, rfl⟩
  have htH : t ∈ H := ht ▸ H.mul_mem (H.inv_mem (H.mul_mem hvH huH)) (H.mul_mem huH hvH)
  have hta : t • F.a = F.a := by
    rw [ht, mul_smul, h1.1, inv_smul_eq_iff, h2.1]
  have hte : t • F.e = F.e := by
    rw [ht, mul_smul, h1.2, inv_smul_eq_iff, h2.2]
  refine ⟨t, htH, fun w => ?_⟩
  rw [Frame.smul_of_fix hta hte w]
  congr 3
  have key : herm σ F.b ((u * v) • F.b) = herm σ F.b ((v * u) • (t • F.b)) := by
    rw [← mul_smul, ht, mul_inv_cancel_left]
  rw [Frame.smul_of_fix hta hte F.b, smul_add, smul_comm (v * u) _ F.a, h2.1,
    herm_add_right, herm_smul_right, F.hab, F.hba, mul_one, mul_one] at key
  rw [herm_b_mul_b F hu hv, herm_b_mul_b F hv hu] at key
  linear_combination -key

variable {H : Subgroup (SUid σ 3)}
  (hQ : ∀ x : K, ∃ g ∈ H, F.IsQ g x)

include hQ

/-- `H ⊇ Z_a`: every transvection at `a` lies in `H`. -/
theorem exists_tv (hσ : IsUnitaryInvolution σ) {c : K} (hc : c + σ c = 0) :
    ∃ t ∈ H, ∀ w, t • w = w + (c * herm σ F.a w) • F.a := by
  obtain ⟨y, hy⟩ := exists_sub_sigma_eq hσ hc
  obtain ⟨u, huH, hu⟩ := hQ 1
  obtain ⟨v, hvH, hv⟩ := hQ y
  obtain ⟨t, htH, ht⟩ := exists_tv_of_isQ F hu hv huH hvH
  refine ⟨t, htH, fun w => ?_⟩
  rw [ht, map_one, one_mul, mul_one, hy]

/-- `H ∩ Q_a` is transitive on the isotropic `w` with `herm(a,w) = 1`. -/
theorem exists_smul_b_eq (hσ : IsUnitaryInvolution σ) {w : Fin 3 → K} (hw : herm σ w w = 0)
    (haw : herm σ F.a w = 1) : ∃ g ∈ H, g • F.b = w := by
  set β := herm σ F.b w
  set γ := herm σ F.e w
  have hexp : w = β • F.a + γ • F.e + F.b := by
    conv_lhs => rw [F.expand w]
    rw [haw, one_smul]
  obtain ⟨g, hgH, hg⟩ := hQ (-σ γ)
  have hgb := Frame.gb_of_isQ hg
  rw [map_neg, hσ.invol, neg_neg] at hgb
  set β₀ := herm σ F.b (g • F.b)
  have hww : σ β + β + σ γ * γ = 0 := by
    have h := hw
    rw [hexp] at h
    simp only [herm_add_left, herm_add_right, herm_smul_left, herm_smul_right, F.haa, F.hbb,
      F.hab, F.hba, F.hee, F.hae, F.hea, F.hbe, F.heb] at h
    linear_combination h
  have hgg : σ β₀ + β₀ + σ γ * γ = 0 := by
    have h := herm_smul_smul σ g F.b F.b
    rw [F.hbb, hgb] at h
    simp only [herm_add_left, herm_add_right, herm_smul_left, herm_smul_right, F.haa, F.hbb,
      F.hab, F.hba, F.hee, F.hae, F.hea, F.hbe, F.heb] at h
    linear_combination h
  have hc : (β - β₀) + σ (β - β₀) = 0 := by
    rw [map_sub]; linear_combination hww - hgg
  obtain ⟨t, htH, ht⟩ := exists_tv F hQ hσ hc
  refine ⟨t * g, H.mul_mem htH hgH, ?_⟩
  rw [mul_smul, ht, hgb, hexp]
  simp only [herm_add_right, herm_smul_right, F.haa, F.hae, F.hab]
  module

variable (hmove : ∃ g ∈ H, herm σ F.a (g • F.a) ≠ 0)
include hmove

/-- `H` is transitive on isotropic points (vector form). -/
theorem exists_smul_a_eq (hσ : IsUnitaryInvolution σ) {v : Fin 3 → K} (hv0 : v ≠ 0)
    (hv : herm σ v v = 0) : ∃ g ∈ H, ∃ s : K, s ≠ 0 ∧ g • F.a = s • v := by
  rcases F.param hσ.invol hv with ⟨c, hc⟩ | ⟨s, x, z, hvs, hw⟩
  · have hc0 : c ≠ 0 := by rintro rfl; rw [zero_smul] at hc; exact hv0 hc
    refine ⟨1, H.one_mem, c⁻¹, inv_ne_zero hc0, ?_⟩
    rw [one_smul, hc, smul_smul, inv_mul_cancel₀ hc0, one_smul]
  · set w := z • F.a + x • F.e + F.b
    have hs0 : s ≠ 0 := by rintro rfl; rw [zero_smul] at hvs; exact hv0 hvs
    have haw : herm σ F.a w = 1 := by
      simp only [w, herm_add_right, herm_smul_right, F.haa, F.hae, F.hab]; ring
    obtain ⟨g0, hg0H, hg0⟩ := hmove
    set δ := herm σ F.a (g0 • F.a)
    set w0 := δ⁻¹ • (g0 • F.a)
    have hw0 : herm σ w0 w0 = 0 := by
      simp only [w0, herm_smul_left, herm_smul_right, herm_smul_smul, F.haa, mul_zero]
    have haw0 : herm σ F.a w0 = 1 := by
      simp only [w0, herm_smul_right]; exact inv_mul_cancel₀ hg0
    obtain ⟨g1, hg1H, hg1⟩ := exists_smul_b_eq F hQ hσ hw0 haw0
    obtain ⟨g2, hg2H, hg2⟩ := exists_smul_b_eq F hQ hσ hw haw
    refine ⟨g2 * g1⁻¹ * g0, H.mul_mem (H.mul_mem hg2H (H.inv_mem hg1H)) hg0H, δ / s, ?_, ?_⟩
    · exact div_ne_zero hg0 hs0
    · have h1 : g1⁻¹ • w0 = F.b := by rw [inv_smul_eq_iff, hg1]
      have h0 : g0 • F.a = δ • w0 := by
        simp only [w0, smul_smul, mul_inv_cancel₀ hg0, one_smul]
      rw [mul_smul, h0, smul_comm (g2 * g1⁻¹) δ w0, mul_smul, h1, hg2, hvs, smul_smul,
        div_mul_cancel₀ _ hs0]

/-- **`H = SU₃`** (the `T_eq_top` step with all of `Z_a`). -/
theorem top_of_isQ (hσ : IsUnitaryInvolution σ) (h3 : ∃ s : K, s ≠ 0 ∧ σ s * s ≠ 1) :
    H = ⊤ := by
  rw [eq_top_iff, ← T_eq_top hσ (by norm_num) (fun _ => h3), T, Subgroup.closure_le]
  rintro g ⟨a', c', ha', hc', hg⟩
  by_cases ha'0 : a' = 0
  · have : g = 1 := by
      apply ext_smul; intro v; rw [hg, ha'0]; simp
    rw [this]; exact H.one_mem
  obtain ⟨k, hkH, s, hs0, hk⟩ := exists_smul_a_eq F hQ hmove hσ ha'0 ha'
  have hσs : σ s ≠ 0 := (map_ne_zero σ).mpr hs0
  set c := c' / (σ s * s)
  have hc : c + σ c = 0 := by
    simp only [c, map_div₀, map_mul, hσ.invol]
    rw [show σ c' = -c' by linear_combination hc']
    field_simp
    ring
  obtain ⟨t, htH, ht⟩ := exists_tv F hQ hσ hc
  have hmem : k * t * k⁻¹ ∈ H := H.mul_mem (H.mul_mem hkH htH) (H.inv_mem hkH)
  have : g = k * t * k⁻¹ := by
    apply ext_smul; intro v
    rw [hg, conj_smul_of_tv _ _ ht, hk, herm_smul_left, smul_smul]
    congr 2
    simp only [c]
    field_simp
  rw [this]; exact hmem

end FrameQ

end CDCompact.U3FourInv
