/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Std.Facts

/-!
# The tori `M± = N(C±)` of `²G₂(q)` from Ward's local theory

`TorusFacts G N`: the output of Axiom's `ward_four` for one sign — an abelian `M` of order `N`
with `C(x) = M` for `1 ≠ x ∈ M`, `N(M) = M ⊔ W`, `W` cyclic of order `6`, `M ⊓ W = ⊥`, `W` acting
fixed-point-freely on `M`. Transport along `≃*`: `TorusFacts.of_equiv`.

`TorusFacts.rows`: if moreover `M` is cyclic (the tori `Z_{q ± √(3q) + 1}` of [Kl, Thm C]), then
`Mp = N(M)`, `MpC = M` satisfy every torus clause of `ReeStd`: `|N(M)| = 6|M|`, `N(M)` solvable,
`M ⊴ N(M)`, the action (a generator `c` of `W` acts on the cyclic `M` as `x ↦ x^Q`, and
fixed-point-freely, so `x^{Q^i} = x ⇒ x = 1` for `1 ≤ i ≤ 5`), and `N(P) = N(M)` for
`1 ≠ P ≤ M` (`C(P) = M`, and `P` is invariant under power maps).
-/

open TauCeti CDCompact.RankOne CDCompact.ReeRep

namespace CDCompact.ReeStdProof

variable {G : Type} [Group G]

/-- `|N_G(⟨x⟩)|` is even for every `x` of order `3` (the `ReeStd` clause `three_norm_even`; Ward's
class list, derived from Axiom's Ward data in `ThreeNorm.lean`). -/
def ReeThreeNormEven (G : Type) [Group G] : Prop :=
  ∀ x : G, orderOf x = 3 → Even (Nat.card (Subgroup.normalizer (Subgroup.zpowers x : Set G)))

/-- Ward's torus data for one sign (Axiom `ward_four`). -/
def TorusFacts (G : Type) [Group G] (N : ℕ) : Prop :=
  ∃ M W : Subgroup G, (∀ x ∈ M, ∀ y ∈ M, x * y = y * x) ∧ Nat.card M = N ∧
    (∀ x ∈ M, x ≠ 1 → Subgroup.centralizer {x} = M) ∧ IsCyclic W ∧ Nat.card W = 6 ∧
    M ⊓ W = ⊥ ∧ Subgroup.normalizer (M : Set G) = M ⊔ W ∧ (∀ w ∈ W, w ≠ 1 → M ⊓ Subgroup.centralizer {w} = ⊥)

lemma TorusFacts.of_equiv {G' : Type} [Group G'] {N : ℕ} (e : G ≃* G') (h : TorusFacts G' N) :
    TorusFacts G N := by
  obtain ⟨M, W, hc, hN, hC, hW, hW6, hMW, hn, hf⟩ := h
  refine ⟨mapE e.symm M, mapE e.symm W, ?_, by rw [card_mapE, hN], ?_, ?_,
    by rw [card_mapE, hW6], by rw [← mapE_inf, hMW, mapE_bot], by rw [nrm_mapE, hn, mapE_sup], ?_⟩
  · intro x hx y hy
    rw [mem_mapE, MulEquiv.symm_symm] at hx hy
    apply e.injective; rw [map_mul, map_mul, hc _ hx _ hy]
  · intro x hx hx1
    rw [mem_mapE, MulEquiv.symm_symm] at hx
    have := hC (e x) hx (by rwa [Ne, map_eq_one_iff e e.injective])
    rw [show x = e.symm (e x) by simp, centralizer_singleton_mapE, this]
  · exact isCyclic_of_surjective (mapEIso (e := e.symm) W).symm.toMonoidHom
      (MulEquiv.surjective _)
  · intro w hw hw1
    rw [mem_mapE, MulEquiv.symm_symm] at hw
    have := hf (e w) hw (by rwa [Ne, map_eq_one_iff e e.injective])
    rw [show w = e.symm (e w) by simp, centralizer_singleton_mapE, ← mapE_inf, this, mapE_bot]

/-- A normalizing element acts on a cyclic subgroup by a power map. -/
lemma exists_pow_of_cyclic [Finite G] {M : Subgroup G} (hM : IsCyclic M) {n : G}
    (hn : n ∈ Subgroup.normalizer (M : Set G)) : ∃ Q : ℕ, 1 ≤ Q ∧ ∀ x ∈ M, n * x * n⁻¹ = x ^ Q := by
  obtain ⟨γ, hγ⟩ := IsCyclic.exists_generator (α := M)
  have hnγ : n * (γ : G) * n⁻¹ ∈ M := (Subgroup.mem_normalizer_iff.mp hn γ).mp γ.2
  obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp (hγ ⟨_, hnγ⟩)
  have hk' : (γ : G) ^ k = n * γ * n⁻¹ := by
    have := congrArg Subtype.val hk; simpa using this
  set o := orderOf (γ : G)
  have ho : 0 < o := orderOf_pos (γ : G)
  refine ⟨(k % o).toNat + o, by omega, fun x hx => ?_⟩
  obtain ⟨j, hj⟩ := Subgroup.mem_zpowers_iff.mp (hγ ⟨x, hx⟩)
  have hj' : (γ : G) ^ j = x := by have := congrArg Subtype.val hj; simpa using this
  have hQ : (γ : G) ^ (((k % o).toNat + o : ℕ) : ℤ) = (γ : G) ^ k := by
    rw [zpow_natCast, pow_add, pow_orderOf_eq_one, mul_one, ← zpow_natCast,
      Int.toNat_of_nonneg (Int.emod_nonneg _ (by exact_mod_cast ho.ne')), zpow_mod_orderOf]
  rw [← hj', ← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, hQ, hk']
  rw [conj_zpow]

variable [Finite G]


/-- The torus rows from Ward's data and cyclicity. -/
theorem TorusFacts.rows {N : ℕ} (h : TorusFacts G N) (hcyc : ∀ A : Subgroup G,
    (∀ x ∈ A, ∀ y ∈ A, x * y = y * x) → Nat.card A = N → IsCyclic A) :
    ∃ Mp MpC : Subgroup G, Nat.card Mp = 6 * N ∧ Group.IsSolvable Mp ∧ MpC ≤ Mp ∧
      (MpC.subgroupOf Mp).Normal ∧ (∀ x ∈ MpC, ∀ y ∈ MpC, x * y = y * x) ∧ Nat.card MpC = N ∧
      (∃ c ∈ Mp, orderOf c = 6 ∧ ∃ Q : ℕ, 1 ≤ Q ∧ (∀ x ∈ MpC, c * x * c⁻¹ = x ^ Q) ∧
        ∀ i, 1 ≤ i → i ≤ 5 → ∀ x ∈ MpC, x ^ (Q ^ i) = x → x = 1) ∧
      (∀ P : Subgroup G, P ≤ MpC → P ≠ ⊥ → Subgroup.normalizer (P : Set G) = Mp) := by
  obtain ⟨M, W, hc, hN, hC, hW, hW6, hMW, hn, hf⟩ := h
  have hMc : IsCyclic M := hcyc M hc hN
  have hWN : W ≤ Subgroup.normalizer (M : Set G) := hn ▸ le_sup_right
  -- `|N(M)| = |W| |M|`
  have hcard : Nat.card (Subgroup.normalizer (M : Set G)) = 6 * N := by
    have hset := Subgroup.coe_mul_of_left_le_normalizer_right W M hWN
    let f : W × M → G := fun p => (p.1 : G) * p.2
    have hinj : Function.Injective f := by
      rintro ⟨w, a⟩ ⟨w', a'⟩ h
      have h1 : (w' : G)⁻¹ * w = a' * (a : G)⁻¹ := by
        have : (w : G) * a = w' * a' := h
        calc (w' : G)⁻¹ * w = (w' : G)⁻¹ * (w * a) * (a : G)⁻¹ := by group
          _ = (w' : G)⁻¹ * (w' * a') * (a : G)⁻¹ := by rw [this]
          _ = a' * (a : G)⁻¹ := by group
      have hm : (w' : G)⁻¹ * w ∈ M ⊓ W :=
        ⟨h1 ▸ M.mul_mem a'.2 (M.inv_mem a.2), W.mul_mem (W.inv_mem w'.2) w.2⟩
      rw [hMW, Subgroup.mem_bot] at hm
      have hw : (w : G) = w' := by
        calc (w : G) = w' * ((w' : G)⁻¹ * w) := by group
          _ = w' := by rw [hm, mul_one]
      have ha : (a : G) = a' := by
        have : (a' : G) * (a : G)⁻¹ = 1 := h1 ▸ hm
        calc (a : G) = (a' * (a : G)⁻¹)⁻¹ * a' := by group
          _ = a' := by rw [this]; group
      exact Prod.ext (Subtype.ext hw) (Subtype.ext ha)
    have hrange : Set.range f = ((Subgroup.normalizer (M : Set G) : Subgroup G) : Set G) := by
      rw [hn, sup_comm, hset]
      ext x
      simp only [Set.mem_range, Set.mem_mul, SetLike.mem_coe, f, Prod.exists]
      constructor
      · rintro ⟨w, a, rfl⟩; exact ⟨w, w.2, a, a.2, rfl⟩
      · rintro ⟨w, hw, a, ha, rfl⟩; exact ⟨⟨w, hw⟩, ⟨a, ha⟩, rfl⟩
    have := Nat.card_congr (Equiv.ofInjective f hinj)
    rw [hrange, Nat.card_prod, hW6, hN] at this
    exact this.symm
  -- the action of a generator `c` of `W`
  obtain ⟨c, hcgen⟩ := IsCyclic.exists_generator (α := W)
  have hc6 : orderOf (c : G) = 6 := by
    rw [Subgroup.orderOf_coe, orderOf_eq_card_of_forall_mem_zpowers hcgen, hW6]
  have hcN : (c : G) ∈ Subgroup.normalizer (M : Set G) := hWN c.2
  obtain ⟨Q, hQ1, hQ⟩ := exists_pow_of_cyclic hMc hcN
  have hpowi : ∀ i : ℕ, ∀ x ∈ M, (c : G) ^ i * x * ((c : G) ^ i)⁻¹ = x ^ (Q ^ i) := by
    intro i
    induction i with
    | zero => intro x _; simp
    | succ i ih =>
      intro x hx
      rw [pow_succ, pow_succ, pow_mul]
      calc (c : G) ^ i * c * x * ((c : G) ^ i * c)⁻¹
          = (c : G) ^ i * (c * x * (c : G)⁻¹) * ((c : G) ^ i)⁻¹ := by group
        _ = (c : G) ^ i * x ^ Q * ((c : G) ^ i)⁻¹ := by rw [hQ x hx]
        _ = ((c : G) ^ i * x * ((c : G) ^ i)⁻¹) ^ Q := by
          rw [← MulAut.conj_apply, map_pow, MulAut.conj_apply]
        _ = (x ^ Q ^ i) ^ Q := by rw [ih x hx]
  refine ⟨Subgroup.normalizer (M : Set G), M, hcard, ?_, Subgroup.le_normalizer, Subgroup.normal_in_normalizer, hc, hN,
    ⟨c, hcN, hc6, Q, hQ1, hQ, ?_⟩, ?_⟩
  · -- solvable: `M` abelian normal, quotient the image of the cyclic `W`
    set K := M.subgroupOf (Subgroup.normalizer (M : Set G))
    haveI hK : K.Normal := Subgroup.normal_in_normalizer
    have hKs : Group.IsSolvable K := Group.isSolvable_of_comm fun a b =>
      Subtype.ext (Subtype.ext (hc _ (Subgroup.mem_subgroupOf.mp a.2) _
        (Subgroup.mem_subgroupOf.mp b.2)))
    have hset := Subgroup.coe_mul_of_left_le_normalizer_right W M hWN
    have hsurj : ∀ y : Subgroup.normalizer (M : Set G) ⧸ K, ∃ w ∈ W, ∃ hw : w ∈ Subgroup.normalizer (M : Set G),
        (QuotientGroup.mk (⟨w, hw⟩ : Subgroup.normalizer (M : Set G)) : Subgroup.normalizer (M : Set G) ⧸ K) = y := by
      intro y
      obtain ⟨⟨n, hnN⟩, rfl⟩ := QuotientGroup.mk_surjective y
      have : n ∈ ((W ⊔ M : Subgroup G) : Set G) := by rw [sup_comm, ← hn]; exact hnN
      rw [hset] at this
      obtain ⟨w, hw, a, ha, rfl⟩ := Set.mem_mul.mp this
      refine ⟨w, hw, hWN hw, ?_⟩
      rw [QuotientGroup.eq]
      rw [Subgroup.mem_subgroupOf]
      simpa using ha
    have hQs : Group.IsSolvable (Subgroup.normalizer (M : Set G) ⧸ K) := Group.isSolvable_of_comm fun a b => by
      obtain ⟨w, hw, hwN, rfl⟩ := hsurj a
      obtain ⟨v, hv, hvN, rfl⟩ := hsurj b
      rw [← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul]
      congr 1
      apply Subtype.ext
      simp only [Subgroup.coe_mul]
      letI := hW.commGroup
      exact congrArg Subtype.val (mul_comm (⟨w, hw⟩ : W) ⟨v, hv⟩)
    refine Group.isSolvable_of_ker_le_range K.subtype (QuotientGroup.mk' K) ?_
    rw [QuotientGroup.ker_mk', Subgroup.range_subtype]
  · intro i h1 h5 x hx hfix
    have hci : (c : G) ^ i ∈ W := W.pow_mem c.2 i
    have hci1 : (c : G) ^ i ≠ 1 := by
      intro h
      have := orderOf_dvd_of_pow_eq_one h
      rw [hc6] at this
      have := Nat.le_of_dvd (by omega) this
      omega
    have hxC : x ∈ M ⊓ Subgroup.centralizer {(c : G) ^ i} := by
      refine ⟨hx, Subgroup.mem_centralizer_singleton_iff.mpr ?_⟩
      have := hpowi i x hx
      rw [hfix] at this
      calc x * (c : G) ^ i = (c : G) ^ i * x * ((c : G) ^ i)⁻¹ * (c : G) ^ i := by rw [this]
        _ = (c : G) ^ i * x := by group
    rw [hf _ hci hci1, Subgroup.mem_bot] at hxC
    exact hxC
  · -- `N(P) = N(M)`
    intro P hPM hP
    obtain ⟨⟨x₀, hx₀⟩, hx₀1⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp hP
    have hx₀1' : x₀ ≠ 1 := fun h => hx₀1 (Subtype.ext h)
    have hCP : Subgroup.centralizer (P : Set G) = M := by
      apply le_antisymm
      · rw [← hC x₀ (hPM hx₀) hx₀1']
        exact Subgroup.centralizer_le (by simpa using hx₀)
      · intro y hy
        rw [Subgroup.mem_centralizer_iff]
        intro z hz
        exact hc _ (hPM hz) _ hy
    apply le_antisymm
    · intro n hnP
      rw [Subgroup.mem_normalizer_iff]
      intro y
      have key : ∀ n y : G, n ∈ Subgroup.normalizer (P : Set G) → y ∈ M → n * y * n⁻¹ ∈ M := by
        intro n y hn hy
        rw [← hCP, Subgroup.mem_centralizer_iff]
        intro z hz
        have hz' : n⁻¹ * z * n ∈ P := by
          have := (Subgroup.mem_normalizer_iff.mp ((Subgroup.normalizer (P : Set G)).inv_mem hn) z).mp hz
          simpa using this
        have := hc _ (hPM hz') _ hy
        calc z * (n * y * n⁻¹) = n * ((n⁻¹ * z * n) * y) * n⁻¹ := by group
          _ = n * (y * (n⁻¹ * z * n)) * n⁻¹ := by rw [this]
          _ = n * y * n⁻¹ * z := by group
      refine ⟨key n y hnP, fun hy => ?_⟩
      have := key n⁻¹ _ ((Subgroup.normalizer (P : Set G)).inv_mem hnP) hy
      simpa [mul_assoc] using this
    · intro n hnM
      rw [Subgroup.mem_normalizer_iff]
      intro y
      obtain ⟨Q₁, -, hQ₁⟩ := exists_pow_of_cyclic hMc hnM
      obtain ⟨Q₂, -, hQ₂⟩ := exists_pow_of_cyclic hMc ((Subgroup.normalizer (M : Set G)).inv_mem hnM)
      constructor
      · intro hy; rw [hQ₁ y (hPM hy)]; exact P.pow_mem hy _
      · intro hy
        have h2 := hQ₂ _ (hPM hy)
        have : y = n⁻¹ * (n * y * n⁻¹) * n⁻¹⁻¹ := by group
        rw [this, h2]; exact P.pow_mem hy _

end CDCompact.ReeStdProof
