/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Kleidman.Local
import CDCompact.FiniteSimpleGroups.Ree.Std.Carrier
import CFSG.Walter.Ree.Model.JTHyp

/-!
# Janko–Thompson Theorem A on TauCeti's `²G₂(q)`

`reeJTA m hv : ReeJTA (ReeGroup m hv)`: for every involution `t` and `1 ≠ x ∈ C(t)` of order
prime to `6`, `C(x) ≤ C(t)`. From AxiomMath/CFSG: `JTHyp.jt_theoremA_of_ne_two` for
`smallReeJTHyp` (the involution `t = h(−1)` of the matrix model), one class of involutions
(`small_Ree_prime_field_involution_fusion`), and `ree_equiv_gamma`.
-/

open TauCeti CDCompact.RankOne CDCompact.ReeStdProof
open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree
open CFSG.LieType.Ree.ReeTag CFSG.Walter.Ree.Model

namespace CDCompact.ReeKleidman

section General

variable {G : Type} [Group G]

/-- `ReeJTA` from the statement for one involution `t₀` and one class of involutions. -/
lemma reeJTA_of_conj (t₀ : G) (hconj : ∀ y : G, orderOf y = 2 → ∃ g : G, g * y * g⁻¹ = t₀)
    (h₀ : ∀ x ∈ Subgroup.centralizer {t₀}, x ≠ 1 → Nat.Coprime (orderOf x) 6 →
      Subgroup.centralizer {x} ≤ Subgroup.centralizer {t₀}) : ReeJTA G := by
  intro t ht x hx hx1 hcop y hy
  obtain ⟨g, hg⟩ := hconj t ht
  have hx' : g * x * g⁻¹ ∈ Subgroup.centralizer {t₀} := by
    rw [Subgroup.mem_centralizer_singleton_iff, ← hg]
    have := (Subgroup.mem_centralizer_singleton_iff.mp hx).eq
    show g * x * g⁻¹ * (g * t * g⁻¹) = g * t * g⁻¹ * (g * x * g⁻¹)
    calc g * x * g⁻¹ * (g * t * g⁻¹) = g * (x * t) * g⁻¹ := by group
      _ = g * (t * x) * g⁻¹ := by rw [this]
      _ = _ := by group
  have hx1' : g * x * g⁻¹ ≠ 1 := by
    intro h; apply hx1
    calc x = g⁻¹ * (g * x * g⁻¹) * g := by group
      _ = 1 := by rw [h]; group
  have hcop' : Nat.Coprime (orderOf (g * x * g⁻¹)) 6 := by
    rwa [_root_.orderOf_conj]
  have hy' : g * y * g⁻¹ ∈ Subgroup.centralizer {g * x * g⁻¹} := by
    rw [Subgroup.mem_centralizer_singleton_iff]
    have := (Subgroup.mem_centralizer_singleton_iff.mp hy).eq
    show g * y * g⁻¹ * (g * x * g⁻¹) = g * x * g⁻¹ * (g * y * g⁻¹)
    calc g * y * g⁻¹ * (g * x * g⁻¹) = g * (y * x) * g⁻¹ := by group
      _ = g * (x * y) * g⁻¹ := by rw [this]
      _ = _ := by group
  have h1 := (Subgroup.mem_centralizer_singleton_iff.mp (h₀ _ hx' hx1' hcop' hy')).eq
  rw [← hg] at h1
  rw [Subgroup.mem_centralizer_singleton_iff]
  show y * t = t * y
  calc y * t = g⁻¹ * ((g * y * g⁻¹) * (g * t * g⁻¹)) * g := by group
    _ = g⁻¹ * ((g * t * g⁻¹) * (g * y * g⁻¹)) * g := by rw [h1]
    _ = t * y := by group

/-- Transport of `ReeJTA` along `≃*`. -/
lemma ReeJTA.of_equiv {G' : Type} [Group G'] (e : G ≃* G') (h : ReeJTA G') : ReeJTA G := by
  intro t ht x hx hx1 hcop y hy
  have hc : ∀ {a b : G}, a ∈ Subgroup.centralizer {b} ↔ e a ∈ Subgroup.centralizer {e b} := by
    intro a b
    rw [Subgroup.mem_centralizer_singleton_iff, Subgroup.mem_centralizer_singleton_iff]
    constructor
    · intro h'; exact h'.map e
    · intro h'; simpa using h'.map e.symm
  rw [hc] at hx hy ⊢
  exact h (e t) (by rwa [MulEquiv.orderOf_eq]) (e x) hx
    (by rwa [Ne, map_eq_one_iff e e.injective]) (by rwa [MulEquiv.orderOf_eq]) hy

end General

section Gamma

variable {K : Type} [Field K] [Finite K] [CharP K G2.prime] {a : ℕ}

/-- JT Theorem A on Axiom's matrix model, for all involutions. -/
theorem reeJTA_gamma (ha : 1 ≤ a) (hK : Nat.card K = 3 ^ (2 * a + 1)) :
    ReeJTA (G2.reeGamma K a) := by
  obtain ⟨w₀, hw₀, -⟩ := weyl_longest_element G2.tag
  have ht : ((smallReeJTHyp ha hK).t : ModGL G2.tag K) = smallReeH a K (-1) := rfl
  obtain ⟨-, -, -, -, -, hf⟩ := small_Ree_prime_field_involution_fusion a K hK w₀ hw₀
  refine reeJTA_of_conj (smallReeJTHyp ha hK).t ?_
    ((smallReeJTHyp ha hK).jt_theoremA_of_ne_two (by show (3 : ℕ) ≠ 2; decide)).2.2.2.1
  intro y hy
  have hy' : orderOf (y : ModGL G2.tag K) = 2 := by rw [Subgroup.orderOf_coe, hy]
  obtain ⟨g, hgΓ, hg⟩ := hf _ y.2 hy'
  refine ⟨⟨g, hgΓ⟩, Subtype.ext ?_⟩
  rw [Subgroup.coe_mul, Subgroup.coe_mul, ht]
  exact hg

end Gamma

/-- **JT Theorem A on TauCeti's `²G₂(3^(2m+1))`.** -/
theorem reeJTA (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid) : ReeJTA (ReeGroup m hv) := by
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  haveI := charP_gf m
  obtain ⟨e⟩ := ree_equiv_gamma m hv
  exact (reeJTA_gamma (one_le_of_valid hv) (GaloisField.card 3 (2 * m + 1) (by omega))).of_equiv e

end CDCompact.ReeKleidman
