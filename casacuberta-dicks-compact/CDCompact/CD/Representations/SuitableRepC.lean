/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Lie.CentralizerU
import CDCompact.Shared.Algebra.BigOperators.Subgroup
import CDCompact.FiniteSimpleGroups.Data.SL2Data
import CDCompact.FiniteSimpleGroups.SL2.Char.Main
import CDCompact.Shared.GroupTheory.Subgroup.Basic

/-!
# [PSC25, Prop. 4.2]: the representation of `SL₂(q)`, `q ≡ 5 mod 8`

From the character values `sl2CharExt` (`FiniteSimpleGroups/SL2/Char/`) and the lifted
group data `SL2Data D` over `D : PSL2OddData G p q` (`FiniteSimpleGroups/Data/SL2Data.lean`) we obtain
`ρ₀ : Ĝ →* U((q − 1)/2)` with `SL2RepFacts`:

* `norm_top`: `⟨χ, χ⟩_Ĝ = 1`; `z_neg`: `ρ₀(z) = −1` (so `ρ₀(ker π)` is central);
* (i) `norm_B`, `schur_B`: `ρ₀` is irreducible on the Borel subgroup `Ĝ_{v₀} = B.comap π`;
* (ii) `dim_c`: `dim C(ρ₀(Ĝ_{η₁})) = (q − 1)²/8`, `Ĝ_{η₁} = ⟨c⟩.comap π ≅ C₄`;
* (iii) `dim_p`: `dim C(ρ₀(Ĝ_{v₂})) = (q − 1)/4`, `Ĝ_{v₂} = Dp.comap π = 2D_{q+1}`.

The dimensions are those of complex commutants; `SL2RepFacts.dimCent_c`, `dimCent_p`,
`dimCent_B` give them as `Comb.dimCent (ULI m) (toUL ρ₀)` (real dimension of the centralizer in
`U(m)`, [SC25, Lemma 7.5]).

Also: `card_mul_finrank_ge` (`2m² ≤ |L| · dim C(ρ₀(L))` for every `L ∋ z`), the lower bound
used in the Lean proof of [PSC25, Prop. 7.2].

Proof of (ii), (iii) ([PSC25, Prop. 4.1 (iii), (iv)]): the preimage of an involution has order `4`
(`SL2Data.orderOf_eq_four`), so `χ = 0` there; `|H.comap π| = 2|H|` (`SL2Data.card_comap`);
`2D_{q+1} = Cp ∪ {order 4}`, `z ∈ Cp` (Cauchy and uniqueness of the involution) and `|χ| = 1` on
`Cp ∖ {1, z}`. Then `Σ_{C₄} |χ|² = 2m²` and `Σ_{2D_{q+1}} |χ|² = 2m² + (q − 1)`.

## Source

[PSC25, Props. 4.1 (iii)–(iv), 4.2]. The bound `card_mul_finrank_ge` is used in the Lean proof of
[PSC25, Prop. 7.2].
-/

open scoped Manifold ContDiff Matrix Matrix.Norms.Operator CDCompact.ULInst
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
  LieGroup.minSmoothness_of_isRCLikeNormedField

namespace CDCompact.SuitableRepC

noncomputable section

open Matrix Module CDCompact.OSExamples

/-! ### Generic lemmas -/

section Generic

variable {Γ : Type} [Group Γ]

variable {m : ℕ}

theorem normSq_utr_one (ρ : Γ →* U m) : ‖utr (ρ 1)‖ ^ 2 = (m : ℝ) ^ 2 := by
  have h : (ρ 1 : Matrix (Fin m) (Fin m) ℂ) = 1 := by rw [map_one]; rfl
  show ‖trace (ρ 1 : Matrix (Fin m) (Fin m) ℂ)‖ ^ 2 = (m : ℝ) ^ 2
  rw [h, trace_one, Fintype.card_fin, Complex.norm_natCast]

theorem normSq_utr_of_neg (ρ : Γ →* U m) {z : Γ}
    (hz : (ρ z : Matrix (Fin m) (Fin m) ℂ) = -1) : ‖utr (ρ z)‖ ^ 2 = (m : ℝ) ^ 2 := by
  show ‖trace (ρ z : Matrix (Fin m) (Fin m) ℂ)‖ ^ 2 = (m : ℝ) ^ 2
  rw [hz, trace_neg, trace_one, Fintype.card_fin, norm_neg, Complex.norm_natCast]

/-- **Lower bound for the commutant of a subgroup containing `z`, `ρ(z) = −1`.** The elements `1`
and `z` contribute `2m²` to `Σ_L |χ|²`. Used in the Lean proof of [PSC25, Prop. 7.2]. -/
theorem card_mul_finrank_ge (ρ : Γ →* U m) (L : Subgroup Γ) [Finite L] {z : Γ} (hz1 : z ≠ 1)
    (hzL : z ∈ L) (hz : (ρ z : Matrix (Fin m) (Fin m) ℂ) = -1) :
    2 * m ^ 2 ≤ Nat.card L * finrank ℂ (commutantOn ρ L) := by
  classical
  let _ : Fintype L := Fintype.ofFinite L
  have hcard : (Nat.card L : ℝ) ≠ 0 := Nat.cast_ne_zero.mpr Nat.card_pos.ne'
  have hfr := finrank_commutantOn_real ρ L
  rw [← Nat.card_eq_fintype_card] at hfr
  set f : Γ → ℝ := fun g => ‖utr (ρ g)‖ ^ 2 with hfdef
  have hsum : ∑ g : L, ‖Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ)‖ ^ 2 =
      ∑ g : L, f g := rfl
  have hS : ∑ s ∈ ({1, z} : Finset Γ), f s ≤ ∑ g : L, f g := by
    have h1 : ∑ g : L, f g = ∑ x ∈ (Finset.univ : Finset L).map
        (Function.Embedding.subtype (· ∈ L)), f x := by rw [Finset.sum_map]; rfl
    rw [h1]
    apply Finset.sum_le_sum_of_subset_of_nonneg
    · intro s hs
      simp only [Finset.mem_insert, Finset.mem_singleton] at hs
      simp only [Finset.mem_map, Finset.mem_univ, true_and, Function.Embedding.coe_subtype]
      rcases hs with rfl | rfl
      · exact ⟨⟨1, L.one_mem⟩, rfl⟩
      · exact ⟨⟨s, hzL⟩, rfl⟩
    · intro _ _ _; exact sq_nonneg _
  rw [Finset.sum_pair hz1.symm] at hS
  have h1 : f 1 = (m : ℝ) ^ 2 := normSq_utr_one ρ
  have h2 : f z = (m : ℝ) ^ 2 := normSq_utr_of_neg ρ hz
  rw [h1, h2] at hS
  have key : ((Nat.card L * finrank ℂ (commutantOn ρ L) : ℕ) : ℝ) = ∑ g : L, f g := by
    push_cast
    rw [hfr, hsum, ← mul_assoc, mul_inv_cancel₀ hcard, one_mul]
  have : ((2 * m ^ 2 : ℕ) : ℝ) ≤ ((Nat.card L * finrank ℂ (commutantOn ρ L) : ℕ) : ℝ) := by
    rw [key]; push_cast; linarith
  exact_mod_cast this

end Generic

end

end CDCompact.SuitableRepC

/-! ### Facts about `SL2Data` -/

namespace CDCompact.OSExamples.SL2Data

open CDCompact.SuitableRepC

variable {Ĝ G : Type} [Group Ĝ] [Group G] {p q : ℕ} {D : PSL2OddData G p q} (E : SL2Data Ĝ D)

theorem z_ne_one : E.z ≠ 1 := by
  intro h
  have := E.order_z
  rw [h, orderOf_one] at this
  exact absurd this (by norm_num)

theorem map_eq_one_iff {g : Ĝ} : E.π g = 1 ↔ g = 1 ∨ g = E.z := by
  constructor
  · intro h
    have hk : g ∈ E.π.ker := h
    rw [E.ker_eq] at hk
    exact Subgroup.eq_one_or_eq_of_mem_zpowers_of_orderOf_eq_two E.order_z hk
  · rintro (rfl | rfl)
    · exact map_one _
    · have : E.z ∈ E.π.ker := by rw [E.ker_eq]; exact Subgroup.mem_zpowers _
      exact this

theorem map_z : E.π E.z = 1 := E.map_eq_one_iff.2 (Or.inr rfl)

/-- **Preimages of involutions have order `4`** ([PSC25, proof of Prop. 4.1 (iii), (iv)]). -/
theorem orderOf_eq_four {g : Ĝ} (h : orderOf (E.π g) = 2) : orderOf g = 4 := by
  have hg2 : E.π (g ^ 2) = 1 := by rw [map_pow, ← h, pow_orderOf_eq_one]
  have hne : E.π g ≠ 1 := by
    intro h1; rw [h1, orderOf_one] at h; exact absurd h (by norm_num)
  rcases E.map_eq_one_iff.1 hg2 with h1 | h1
  · exfalso
    have hd : orderOf g ∣ 2 := orderOf_dvd_of_pow_eq_one h1
    rcases (Nat.dvd_prime Nat.prime_two).1 hd with h' | h'
    · exact hne (by rw [orderOf_eq_one_iff.1 h', map_one])
    · exact hne (by rw [E.inv_unique g h', E.map_z])
  · have := orderOf_eq_prime_pow (p := 2) (n := 1) (x := g)
      (by rw [pow_one, h1]; exact E.z_ne_one)
      (by
        have : g ^ 2 ^ (1 + 1) = (g ^ 2) ^ 2 := by rw [← pow_mul]; norm_num
        rw [this, h1, ← E.order_z, pow_orderOf_eq_one])
    rw [this]; norm_num

/-- `|H.comap π| = 2 |H|`. -/
theorem card_comap [Finite Ĝ] (H : Subgroup G) : Nat.card (H.comap E.π) = 2 * Nat.card H := by
  have : Finite G := Finite.of_surjective _ E.surj
  have h1 := (H.comap E.π).card_mul_index
  have h2 := H.card_mul_index
  have h3 := Subgroup.card_ker_mul_card_of_surjective (f := E.π) E.surj
  have hk : Nat.card E.π.ker = 2 := by rw [E.ker_eq, Nat.card_zpowers, E.order_z]
  rw [Subgroup.index_comap_of_surjective H E.surj] at h1
  have hi : H.index ≠ 0 := Subgroup.index_ne_zero_of_finite
  rw [hk] at h3
  apply Nat.eq_of_mul_eq_mul_right (Nat.pos_of_ne_zero hi)
  rw [h1, ← h3, ← h2, mul_assoc]

theorem z_mem_comap (H : Subgroup G) : E.z ∈ H.comap E.π := by
  show E.π E.z ∈ H
  rw [E.map_z]; exact H.one_mem

theorem z_mem_Cp [Finite Ĝ] (hq : Even (q + 1)) : E.z ∈ E.Cp := by
  classical
  let _ : Fintype E.Cp := Fintype.ofFinite _
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card (G := E.Cp) 2
    (by rw [← Nat.card_eq_fintype_card, E.card_Cp]; exact even_iff_two_dvd.mp hq)
  have hx' : orderOf (x : Ĝ) = 2 := by rw [Subgroup.orderOf_coe]; exact hx
  rw [← E.inv_unique _ hx']
  exact x.2

end CDCompact.OSExamples.SL2Data

namespace CDCompact.SuitableRepC

noncomputable section

open Matrix Module CDCompact.OSExamples

/-! ### The package -/

variable {Ĝ : Type} [Group Ĝ]

/-- The representation-theoretic inputs of [PSC25, §4] (`q ≡ 5 mod 8`, `m = (q − 1)/2`). `B`, `Lc`,
`Lp` are the vertex/edge groups `Ĝ_{v₀} = B̂`, `Ĝ_{η₁} ≅ C₄`, `Ĝ_{v₂} = 2D_{q+1}`. -/
structure SL2RepFacts [Fintype Ĝ] {m : ℕ} (ρ : Ĝ →* U m) (q : ℕ) (z : Ĝ)
    (B Lc Lp : Subgroup Ĝ) : Prop where
  /-- `⟨χ, χ⟩_Ĝ = 1` -/
  norm_top : (Fintype.card Ĝ : ℝ)⁻¹ * ∑ g : Ĝ, ‖utr (ρ g)‖ ^ 2 = 1
  /-- `ρ(z) = −1`, `z` the generator of `ker π` -/
  z_neg : (ρ z : Matrix (Fin m) (Fin m) ℂ) = -1
  /-- (i) `⟨χ|_B, χ|_B⟩ = 1` -/
  norm_B : (Nat.card B : ℝ)⁻¹ * ∑ᶠ b : B, ‖utr (ρ b)‖ ^ 2 = 1
  /-- (i) Schur form on `B` -/
  schur_B : ∀ A : Matrix (Fin m) (Fin m) ℂ,
    (∀ g ∈ B, A * (ρ g : Matrix (Fin m) (Fin m) ℂ) = (ρ g : Matrix (Fin m) (Fin m) ℂ) * A) →
    ∃ c : ℂ, A = c • (1 : Matrix (Fin m) (Fin m) ℂ)
  /-- (ii) `dim C(ρ(Ĝ_{η₁})) = (q − 1)²/8` -/
  dim_c : finrank ℂ (commutantOn ρ Lc) = (q - 1) ^ 2 / 8
  /-- (iii) `dim C(ρ(Ĝ_{v₂})) = (q − 1)/4` -/
  dim_p : finrank ℂ (commutantOn ρ Lp) = (q - 1) / 4

section Facts

variable [Fintype Ĝ] {m q : ℕ} {ρ : Ĝ →* U m} {z : Ĝ} {B Lc Lp : Subgroup Ĝ}

theorem SL2RepFacts.finrank_B (h : SL2RepFacts ρ q z B Lc Lp) :
    finrank ℂ (commutantOn ρ B) = 1 := by
  classical
  let _ : Fintype B := Fintype.ofFinite B
  have hfr := finrank_commutantOn_real ρ B
  rw [← Nat.card_eq_fintype_card] at hfr
  have hn := h.norm_B
  rw [finsum_eq_sum_of_fintype] at hn
  have : (finrank ℂ (commutantOn ρ B) : ℝ) = 1 := by rw [hfr]; exact hn
  exact_mod_cast this

/-- (i) as a centralizer dimension at `UL m`. -/
theorem SL2RepFacts.dimCent_B (h : SL2RepFacts ρ q z B Lc Lp) :
    Comb.dimCent (ULI m) (toUL ρ) B = 1 := by
  rw [dimCent_UL_eq_finrank_commutantOn, h.finrank_B]

/-- (ii) as a centralizer dimension at `UL m`. -/
theorem SL2RepFacts.dimCent_c (h : SL2RepFacts ρ q z B Lc Lp) :
    Comb.dimCent (ULI m) (toUL ρ) Lc = (q - 1) ^ 2 / 8 := by
  rw [dimCent_UL_eq_finrank_commutantOn, h.dim_c]

/-- (iii) as a centralizer dimension at `UL m`. -/
theorem SL2RepFacts.dimCent_p (h : SL2RepFacts ρ q z B Lc Lp) :
    Comb.dimCent (ULI m) (toUL ρ) Lp = (q - 1) / 4 := by
  rw [dimCent_UL_eq_finrank_commutantOn, h.dim_p]

/-- `ρ` is scalar on `⟨z⟩`, hence `dim C(ρ(⟨z⟩)) = m²` (the free edge classes of `K'`). -/
theorem SL2RepFacts.dimCent_z (h : SL2RepFacts ρ q z B Lc Lp) (hz : orderOf z = 2) :
    Comb.dimCent (ULI m) (toUL ρ) (Subgroup.zpowers z) = m ^ 2 := by
  apply dimCent_UL_of_scalar
  intro g hg
  rcases Subgroup.eq_one_or_eq_of_mem_zpowers_of_orderOf_eq_two hz hg with rfl | rfl
  · refine ⟨1, ?_⟩
    rw [one_smul, map_one]; rfl
  · exact ⟨-1, by rw [h.z_neg, neg_smul, one_smul]⟩

end Facts

/-! ### [PSC25, Prop. 4.2] -/

/-- **[PSC25, Prop. 4.2], from the character values.** The clauses of `sl2CharExt` for a given
`ρ : Ĝ →* U m`, `m = (Q − 1)/2`, `Q ≡ 5 mod 8`, give `SL2RepFacts`. -/
theorem sl2RepFacts_of [Fintype Ĝ] {m Q p : ℕ} (ρ : Ĝ →* U m) (hq : Q % 8 = 5)
    (hm : m = (Q - 1) / 2) {G : Type} [Group G] {D : PSL2OddData G p Q} (E : SL2Data Ĝ D)
    (htop : ∑ g : Ĝ, ‖utr (ρ g)‖ ^ 2 = (Fintype.card Ĝ : ℝ))
    (hB : ∀ B : Subgroup Ĝ, Nat.card B = Q * (Q - 1) →
        ∑ᶠ b : B, ‖utr (ρ b)‖ ^ 2 = (Nat.card B : ℝ))
    (hz : ∀ g : Ĝ, orderOf g = 2 → (ρ g : Matrix (Fin m) (Fin m) ℂ) = -1)
    (h0 : ∀ g : Ĝ, g ≠ 1 → orderOf g ≠ 2 → orderOf g ∣ Q - 1 → utr (ρ g) = 0)
    (hodd : ∀ g : Ĝ, g ≠ 1 → orderOf g ∣ Q + 1 → Odd (orderOf g) → utr (ρ g) = -1)
    (heven : ∀ g : Ĝ, orderOf g ≠ 2 → orderOf g ∣ Q + 1 → Even (orderOf g) → utr (ρ g) = 1) :
    SL2RepFacts ρ Q E.z (D.B.comap E.π) ((Subgroup.zpowers D.c).comap E.π) (D.Dp.comap E.π) := by
  classical
  obtain ⟨u, hQu⟩ : ∃ u, Q = 8 * u + 5 := ⟨Q / 8, by omega⟩
  have hmu : m = 4 * u + 2 := by omega
  have hmr : (m : ℝ) = 4 * u + 2 := by rw [hmu]; push_cast; ring
  have hQr : (Q : ℝ) = 8 * u + 5 := by rw [hQu]; push_cast; ring
  have hzneg : (ρ E.z : Matrix (Fin m) (Fin m) ℂ) = -1 := hz _ E.order_z
  have h4 : ∀ g : Ĝ, orderOf g = 4 → ‖utr (ρ g)‖ ^ 2 = 0 := by
    intro g hg
    rw [h0 g (fun h => by rw [h, orderOf_one] at hg; exact absurd hg (by norm_num))
      (by rw [hg]; norm_num) (by rw [hg]; exact Nat.dvd_of_mod_eq_zero (by omega))]
    simp
  -- (i)
  have hBc : Nat.card (D.B.comap E.π) = Q * (Q - 1) := by rw [E.card_comap, D.card_B]
  have hnB : (Nat.card (D.B.comap E.π) : ℝ)⁻¹ *
      ∑ᶠ b : D.B.comap E.π, ‖utr (ρ b)‖ ^ 2 = 1 := by
    rw [hB _ hBc]
    exact inv_mul_cancel₀ (Nat.cast_ne_zero.mpr Nat.card_pos.ne')
  refine ⟨?_, hzneg, hnB, ?_, ?_, ?_⟩
  · rw [htop]
    exact inv_mul_cancel₀ (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)
  · let _ : Fintype (D.B.comap E.π) := Fintype.ofFinite _
    apply scalar_of_charNorm_eq_one' ρ _
    rw [← Nat.card_eq_fintype_card, ← finsum_eq_sum_of_fintype]
    exact hnB
  -- (ii)
  · set L := (Subgroup.zpowers D.c).comap E.π with hL
    let _ : Fintype L := Fintype.ofFinite L
    have hcL : Nat.card L = 4 := by rw [E.card_comap, Nat.card_zpowers, D.order_c]
    have hsum : ∑ g : L, ‖Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ)‖ ^ 2 =
        2 * (m : ℝ) ^ 2 := by
      refine (Subgroup.sum_coe_eq_sum_of_support L (fun g : Ĝ => ‖utr (ρ g)‖ ^ 2) {1, E.z}
        ?_ ?_).trans ?_
      · intro s hs
        simp only [Finset.mem_insert, Finset.mem_singleton] at hs
        rcases hs with rfl | rfl
        · exact L.one_mem
        · exact E.z_mem_comap _
      · intro g hg hgS
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hgS
        rcases Subgroup.eq_one_or_eq_of_mem_zpowers_of_orderOf_eq_two D.order_c hg with h1 | h1
        · rcases E.map_eq_one_iff.1 h1 with h2 | h2
          · exact absurd h2 hgS.1
          · exact absurd h2 hgS.2
        · exact h4 g (E.orderOf_eq_four (by rw [h1, D.order_c]))
      · rw [Finset.sum_pair E.z_ne_one.symm]
        show ‖utr (ρ 1)‖ ^ 2 + ‖utr (ρ E.z)‖ ^ 2 = _
        rw [normSq_utr_one, normSq_utr_of_neg ρ hzneg]
        ring
    have hfr := finrank_commutantOn_real ρ L
    rw [← Nat.card_eq_fintype_card, hcL, hsum] at hfr
    have h2 : (finrank ℂ (commutantOn ρ L) : ℝ) = ((2 * (2 * u + 1) ^ 2 : ℕ) : ℝ) := by
      rw [hfr, hmr]; push_cast; ring
    have h3 : finrank ℂ (commutantOn ρ L) = 2 * (2 * u + 1) ^ 2 := by exact_mod_cast h2
    rw [h3, show Q - 1 = 8 * u + 4 by omega]
    symm
    apply Nat.div_eq_of_eq_mul_left (by norm_num)
    ring
  -- (iii)
  · set L := D.Dp.comap E.π with hL
    let _ : Fintype L := Fintype.ofFinite L
    let _ : Fintype E.Cp := Fintype.ofFinite E.Cp
    have hcL : Nat.card L = 2 * (Q + 1) := by rw [E.card_comap, D.card_Dp]
    have hzC : E.z ∈ E.Cp := E.z_mem_Cp ⟨4 * u + 3, by omega⟩
    set f : Ĝ → ℝ := fun g => ‖utr (ρ g)‖ ^ 2 with hf
    have hs1 : ∑ g : L, f g = ∑ g : E.Cp, f g :=
      Subgroup.sum_coe_eq_sum_coe_of_le L E.Cp f E.Cp_le fun g hg hgC => h4 g (E.Dp_four g hg hgC)
    have hs2 : ∑ g : E.Cp, f g = ∑ g : E.Cp, (1 : ℝ) + ∑ g : E.Cp, (f g - 1) := by
      rw [← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun _ _ => by ring
    have hs3 : ∑ g : E.Cp, (1 : ℝ) = (Q : ℝ) + 1 := by
      rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one, ← Nat.card_eq_fintype_card,
        E.card_Cp]
      push_cast; ring
    have hs4 : ∑ g : E.Cp, (f g - 1) = 2 * ((m : ℝ) ^ 2 - 1) := by
      refine (Subgroup.sum_coe_eq_sum_of_support E.Cp (fun g : Ĝ => f g - 1) {1, E.z} ?_ ?_).trans
        ?_
      · intro s hs
        simp only [Finset.mem_insert, Finset.mem_singleton] at hs
        rcases hs with rfl | rfl
        · exact E.Cp.one_mem
        · exact hzC
      · intro g hg hgS
        simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hgS
        have hd : orderOf g ∣ Q + 1 := by
          rw [← E.card_Cp]; exact Subgroup.orderOf_dvd_natCard E.Cp hg
        have h2 : orderOf g ≠ 2 := fun h => hgS.2 (E.inv_unique g h)
        show ‖utr (ρ g)‖ ^ 2 - 1 = 0
        rcases Nat.even_or_odd (orderOf g) with he | ho
        · rw [heven g h2 hd he]; simp
        · rw [hodd g hgS.1 hd ho]; simp
      · rw [Finset.sum_pair E.z_ne_one.symm]
        show (‖utr (ρ 1)‖ ^ 2 - 1) + (‖utr (ρ E.z)‖ ^ 2 - 1) = _
        rw [normSq_utr_one, normSq_utr_of_neg ρ hzneg]
        ring
    have hfr := finrank_commutantOn_real ρ L
    have hsum : ∑ g : L, ‖Matrix.trace (ρ g : Matrix (Fin m) (Fin m) ℂ)‖ ^ 2 =
        (m : ℝ) * (2 * m + 2) := by
      show ∑ g : L, f g = _
      rw [hs1, hs2, hs3, hs4, hQr, hmr]
      ring
    rw [← Nat.card_eq_fintype_card, hcL, hsum] at hfr
    have h2 : ((2 * finrank ℂ (commutantOn ρ L) : ℕ) : ℝ) = (m : ℝ) := by
      rw [Nat.cast_mul, hfr]
      push_cast
      rw [hQr, hmr]
      field_simp
      ring
    have h3 : 2 * finrank ℂ (commutantOn ρ L) = m := by exact_mod_cast h2
    omega

/-- **[PSC25, Prop. 4.2].** Let `Ĝ ≅ SL₂(q)`, `q = pᵏ ≡ 5 mod 8`, `q > 5`, with lifted group data
`E : SL2Data Ĝ D` over `D : PSL2OddData G p q`. Then there is `ρ₀ : Ĝ →* U((q − 1)/2)` with
`⟨χ, χ⟩ = 1`, `ρ₀(z) = −1`, (i) irreducible on `Ĝ_{v₀} = B.comap π`, (ii)
`dim C(ρ₀(⟨c⟩.comap π)) = (q − 1)²/8`, (iii) `dim C(ρ₀(Dp.comap π)) = (q − 1)/4`. -/
theorem exists_sl2RepFacts [Fintype Ĝ] {p k : ℕ} (hq : p ^ k % 8 = 5)
    (hq5 : 5 < p ^ k) (hĜ : IsSL2 Ĝ p k) {G : Type} [Group G] {D : PSL2OddData G p (p ^ k)}
    (E : SL2Data Ĝ D) :
    ∃ ρ : Ĝ →* U ((p ^ k - 1) / 2), SL2RepFacts ρ (p ^ k) E.z (D.B.comap E.π)
      ((Subgroup.zpowers D.c).comap E.π) (D.Dp.comap E.π) := by
  obtain ⟨ρ, htop, hB, hz, h0, hodd, heven⟩ := sl2CharExt Ĝ p k hq hq5 hĜ
  exact ⟨ρ, sl2RepFacts_of ρ hq rfl E htop hB hz h0 hodd heven⟩

end

end CDCompact.SuitableRepC
