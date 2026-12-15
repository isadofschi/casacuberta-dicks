/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Tol

/-!
# TOL, the transvection case and the assembly

`top_of_transvection`: a subgroup of `SU₃` transitive on the isotropic points and containing a
nontrivial transvection is everything, provided the trace-zero group `{c | c + σc = 0}` is
generated (as an additive monoid) by any of its nonzero elements (true for `q` prime).

`eq_or_top_of_le`: the transitive-overgroup lemma.
-/

open CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary Matrix

namespace CDCompact.U3OddConcrete

variable {K : Type} [Field K] {σ : K ≃+* K}

theorem pow_smul_of_tv {g : SUid σ 3} {a : Fin 3 → K} {c : K} (ha : herm σ a a = 0)
    (hg : ∀ v, g • v = v + (c * herm σ a v) • a) (n : ℕ) (v : Fin 3 → K) :
    (g ^ n) • v = v + ((n : K) * c * herm σ a v) • a := by
  induction n generalizing v with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, mul_smul, hg, ih]
    simp only [herm_add_right, herm_smul_right, ha, mul_zero, add_zero, Nat.cast_succ]
    module

/-- **Transvection case of TOL.** -/
theorem top_of_transvection (hσ : IsUnitaryInvolution σ) (H : Subgroup (SUid σ 3))
    (htr : MulAction.IsPretransitive H (isoPts σ 3))
    (hcyc : ∀ c c' : K, c ≠ 0 → c + σ c = 0 → c' + σ c' = 0 → ∃ n : ℕ, c' = (n : K) * c)
    (h3 : ∃ s : K, s ≠ 0 ∧ σ s * s ≠ 1)
    {a : Fin 3 → K} (ha0 : a ≠ 0) (ha : herm σ a a = 0) {t : SUid σ 3} {c : K} (ht : t ∈ H)
    (hc0 : c ≠ 0) (hc : c + σ c = 0) (htv : ∀ v, t • v = v + (c * herm σ a v) • a) :
    H = ⊤ := by
  rw [eq_top_iff, ← T_eq_top hσ (by norm_num) (fun _ => h3), T, Subgroup.closure_le]
  rintro g ⟨a', c', ha', hc', hg⟩
  by_cases ha'0 : a' = 0
  · have : g = 1 := by
      apply ext_smul; intro v; rw [hg, ha'0]; simp
    rw [this]; exact H.one_mem
  obtain ⟨k, hk⟩ := MulAction.exists_smul_eq H (pt a ha0 ha) (pt a' ha'0 ha')
  have hk' : (k : SUid σ 3) • pt a ha0 ha = pt a' ha'0 ha' := hk
  rw [smul_pt, pt_eq_pt_iff] at hk'
  obtain ⟨s, hs⟩ := hk'
  have hs0 : s ≠ 0 := by
    rintro rfl
    rw [zero_smul] at hs
    exact ha0 ((smul_eq_zero_iff_eq (k : SUid σ 3)).mp hs.symm)
  set c₁ := c * (σ s * s)
  have hc₁0 : c₁ ≠ 0 := mul_ne_zero hc0 (mul_ne_zero ((map_ne_zero σ).mpr hs0) hs0)
  have hc₁ : c₁ + σ c₁ = 0 := by
    simp only [c₁, map_mul, hσ.invol]
    linear_combination (σ s * s) * hc
  have hconj : ∀ v, ((k : SUid σ 3) * t * (k : SUid σ 3)⁻¹) • v =
      v + (c₁ * herm σ a' v) • a' := by
    intro v
    rw [conj_smul_of_tv _ _ htv, ← hs, herm_smul_left, smul_smul]
    congr 1; congr 1; simp only [c₁]; ring
  obtain ⟨n, hn⟩ := hcyc c₁ c' hc₁0 hc₁ hc'
  have hmem : ((k : SUid σ 3) * t * (k : SUid σ 3)⁻¹) ^ n ∈ H :=
    H.pow_mem (H.mul_mem (H.mul_mem k.2 ht) (H.inv_mem k.2)) n
  have : g = ((k : SUid σ 3) * t * (k : SUid σ 3)⁻¹) ^ n := by
    apply ext_smul; intro v
    rw [hg, pow_smul_of_tv ha' hconj, hn, mul_assoc]
  rw [this]; exact hmem

namespace Frame

variable (F : Frame σ)

theorem isPretransitive_of_le {X H : Subgroup (SUid σ 3)} (hXH : X ≤ H)
    (htr : MulAction.IsPretransitive X (isoPts σ 3)) :
    MulAction.IsPretransitive H (isoPts σ 3) := by
  refine ⟨fun x y => ?_⟩
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq X x y
  exact ⟨⟨g, hXH g.2⟩, hg⟩

/-- Every isotropic vector is a multiple of `a` or of `z a + x e + b`. -/
theorem param (_hσ : ∀ c, σ (σ c) = c) {v : Fin 3 → K} (hv : herm σ v v = 0) :
    (∃ c : K, v = c • F.a) ∨ ∃ s x z : K, v = s • (z • F.a + x • F.e + F.b) ∧
      herm σ (z • F.a + x • F.e + F.b) (z • F.a + x • F.e + F.b) = 0 := by
  set β := herm σ F.b v
  set γ := herm σ F.e v
  set δ := herm σ F.a v
  have hexp : v = β • F.a + γ • F.e + δ • F.b := F.expand v
  have hvv : herm σ v v = σ β * δ + σ δ * β + σ γ * γ := by
    conv_lhs => rw [hexp]
    simp only [herm_add_left, herm_add_right, herm_smul_left, herm_smul_right, F.haa, F.hbb,
      F.hab, F.hba, F.hee, F.hae, F.hea, F.hbe, F.heb]
    ring
  by_cases hδ : δ = 0
  · left
    refine ⟨β, ?_⟩
    have h0 : σ γ * γ = 0 := by
      have h := hv
      rw [hvv, hδ, map_zero] at h
      simpa using h
    have hγ : γ = 0 := by
      rcases mul_eq_zero.mp h0 with h | h
      · exact (map_eq_zero_iff σ σ.injective).mp h
      · exact h
    rw [hexp, hγ, hδ, zero_smul, zero_smul, add_zero, add_zero]
  · right
    refine ⟨δ, γ / δ, β / δ, ?_, ?_⟩
    · rw [smul_add, smul_add, smul_smul, smul_smul, mul_div_cancel₀ _ hδ,
        mul_div_cancel₀ _ hδ]
      exact hexp
    · have hw : (β / δ) • F.a + (γ / δ) • F.e + F.b = δ⁻¹ • v := by
        conv_rhs => rw [hexp]
        rw [smul_add, smul_add, smul_smul, smul_smul, smul_smul, inv_mul_cancel₀ hδ, one_smul,
          div_eq_inv_mul, div_eq_inv_mul]
      rw [hw, herm_smul_left, herm_smul_right, hv, mul_zero, mul_zero]

variable [Finite K]

instance : Finite (isoPts σ 3) := by
  have : Finite (Projectivization K (Fin 3 → K)) :=
    Finite.of_surjective (fun v : {v : Fin 3 → K // v ≠ 0} => Projectivization.mk K v.1 v.2)
      (fun x => ⟨⟨x.rep, x.rep_ne_zero⟩, x.mk_rep⟩)
  exact Subtype.finite

/-- **TOL**. -/
theorem eq_or_top_of_le (hσ : IsUnitaryInvolution σ)
    (hcyc : ∀ c c' : K, c ≠ 0 → c + σ c = 0 → c' + σ c' = 0 → ∃ n : ℕ, c' = (n : K) * c)
    (h3 : ∃ s : K, s ≠ 0 ∧ σ s * s ≠ 1)
    {X H : Subgroup (SUid σ 3)} (hXH : X ≤ H) (htr : MulAction.IsPretransitive X (isoPts σ 3))
    {u₀ : SUid σ 3} {x₀ : K} (hu₀ : u₀ ∈ X) (hx₀ : x₀ ≠ 0) (hQ : F.IsQ u₀ x₀)
    (hcard : Nat.card (isoPts σ 3) * (Nat.card {x : K // σ x * x₀ = σ x₀ * x} *
        Nat.card {l : Kˣ // σ ((l : K) ^ 2 / σ l) = (l : K) ^ 2 / σ l}) ≤ Nat.card X) :
    H = X ∨ H = ⊤ := by
  have htrH := isPretransitive_of_le hXH htr
  by_cases NT : ∀ h ∈ H, h • F.a = F.a → h • F.e = F.e → h = 1
  · left
    have hst := F.card_stab_le H NT (hXH hu₀) hx₀ hQ
    have horb : Nat.card (MulAction.orbit H F.ptA) ≤ Nat.card (isoPts σ 3) :=
      Nat.card_le_card_of_injective (fun x => (x : isoPts σ 3)) Subtype.val_injective
    have hH : Nat.card H ≤ Nat.card X := by
      rw [← (MulAction.stabilizer H F.ptA).index_mul_card, MulAction.index_stabilizer]
      exact le_trans (Nat.mul_le_mul horb hst) hcard
    exact (Subgroup.eq_of_le_of_card_ge hXH hH).symm
  · right
    push Not at NT
    obtain ⟨h, hH, ha, he, h1⟩ := NT
    set c := herm σ F.b (h • F.b)
    have hc0 : c ≠ 0 := by
      intro hc
      apply h1; apply ext_smul; intro v
      rw [smul_of_fix ha he v]
      simp [c, hc]
    exact top_of_transvection hσ H htrH hcyc h3 F.a_ne_zero F.haa hH hc0
      (trace_zero_of_fix ha he hσ.invol) (smul_of_fix ha he)

end Frame

end CDCompact.U3OddConcrete
