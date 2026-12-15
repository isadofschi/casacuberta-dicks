/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Std.Facts
import CFSG.Walter.Ree.Model.Fusion
import CFSG.LieType.Ree.SmallReeBorelCosetAction
import CFSG.Adapters.TauCetiExceptional.ReeBridge
import CFSG.LieType.Ree.SmallReeModelSchreier

/-!
# `²G₂(q)`: the AxiomMath/CFSG facts on TauCeti's carrier

* `reeAx_gamma`: `ReeAx (reeGamma K a) a` for Axiom's matrix model `Γ = ²G₂(K) ≤ G₂(K)`,
  `|K| = 3^(2a+1)`, from `small_Ree_Borel_coset_Sylow_action` (the `2`-transitive action on
  `Γ/B`: orders, `U` Sylow `3`, `N(U) = B`, `U` regular on `Ω ∖ {∞}`, torus `N(U) ∩ N(U^n)`),
  `isSolvable_reeFixedBorel`, `reeFixedTorus_mul_comm`, `smallReeJTHyp` (`C(t) = ⟨t⟩ × L`,
  `L ≅ L₂(q)`), `small_Ree_prime_field_involution_fusion` (one class of involutions) and
  `smallRee_E8_sylow`. Derived here (abstractly, `ti_of_action`, `card_torus_of_action`): `U` is
  TI (a nontrivial element of `U` fixes only `∞`) and `|U| |T| = |B|` (orbit–stabilizer for `B`
  on `Ω ∖ {∞}`).
* `ree_equiv_gamma`: TauCeti's `ReeGroup m hv ≃* reeGamma (GaloisField 3 (2m+1)) m`
  (`reeG2Bridge` + `small_Ree_model_Schreier`; as Axiom's `reeTitsModel_reeG2`).
* `reeAx`: `ReeAx (ReeGroup m hv) m`.
-/

open Subgroup (conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep
open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree
open CFSG.LieType.Ree.ReeTag CFSG.Walter.Ree.Model
open scoped MatrixGroups

namespace CDCompact.ReeStdProof

lemma factorization_three_of {k r n : ℕ} (hn : n = 3 ^ k * r) (hr : ¬ 3 ∣ r) :
    n.factorization 3 = k := by
  have hr0 : r ≠ 0 := by rintro rfl; exact hr (dvd_zero 3)
  apply factorization_eq_of_dvd Nat.prime_three (by rw [hn]; positivity) ⟨r, hn⟩
  rintro ⟨c, hc⟩
  rw [hn, pow_succ, mul_assoc] at hc
  exact hr ⟨c, Nat.eq_of_mul_eq_mul_left (by positivity) hc⟩

lemma rq_mod_three (a : ℕ) : rq a % 3 = 0 := by
  simp [rq, pow_succ, Nat.mul_mod_left]

lemma three_le_rq (a : ℕ) : 3 ≤ rq a := Nat.le_self_pow (by omega) 3

lemma not_three_dvd (a : ℕ) : ¬ 3 ∣ (rq a ^ 3 + 1) * (rq a - 1) := by
  have h0 := rq_mod_three a
  have hpos := three_le_rq a
  intro h
  rcases (Nat.Prime.dvd_mul Nat.prime_three).mp h with h | h
  · have : rq a ^ 3 % 3 = 0 := by rw [Nat.pow_mod, h0]
    omega
  · omega

/-- A `3`-subgroup of `G`, `|G| = q³(q³+1)(q−1)`, that is Sylow has order `q³`. -/
lemma card_sylow_three {G : Type} [Group G] [Finite G] {a : ℕ}
    (hG : Nat.card G = rq a ^ 3 * (rq a ^ 3 + 1) * (rq a - 1)) (P : Sylow 3 G) :
    Nat.card P = rq a ^ 3 := by
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  rw [Sylow.card_eq_multiplicity, factorization_three_of (k := 3 * (2 * a + 1))
    (r := ((rq a) ^ 3 + 1) * (rq a - 1)) (by rw [hG, pow_mul']; ring) (not_three_dvd a),
    pow_mul']

/-! ### The doubly transitive action, abstractly -/

section Action

variable {G : Type} [Group G] {B U : Subgroup G}
  (hstab : MulAction.stabilizer G (QuotientGroup.mk 1 : G ⧸ B) = B) (hUB : U ≤ B)

include hstab in
lemma mem_of_smul_base {g : G} (h : g • (QuotientGroup.mk 1 : G ⧸ B) = QuotientGroup.mk 1) :
    g ∈ B := by
  rw [← hstab]; exact h

include hstab in
lemma smul_base_of_mem {g : G} (h : g ∈ B) :
    g • (QuotientGroup.mk 1 : G ⧸ B) = QuotientGroup.mk 1 := by
  rw [← hstab] at h; exact h

include hstab hUB in
/-- If `U ≤ B = G_∞` acts regularly on `Ω ∖ {∞}`, then `U` is TI with normalizer inside `B`. -/
lemma ti_of_action
    (huniq : ∀ ω ω' : G ⧸ B, ω ≠ QuotientGroup.mk 1 → ω' ≠ QuotientGroup.mk 1 →
      ∃! u : U, (u : G) • ω = ω') (g : G) (hg : U ⊓ conjugateBy g U ≠ ⊥) : g ∈ B := by
  apply mem_of_smul_base hstab
  obtain ⟨⟨x, hx⟩, hx1⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp hg
  have hx1' : x ≠ 1 := fun h => hx1 (Subtype.ext h)
  obtain ⟨hxU, u, hu, hux⟩ := hx
  by_contra hω
  have hfix : x • (g • (QuotientGroup.mk 1 : G ⧸ B)) = g • QuotientGroup.mk 1 := by
    have hu1 := smul_base_of_mem hstab (hUB hu)
    rw [← hux]
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    rw [smul_smul, show g * u * g⁻¹ * g = g * u by group, mul_smul, hu1]
  obtain ⟨v, -, hv⟩ := huniq _ _ hω hω
  have e1 := hv ⟨x, hxU⟩ hfix
  have e2 := hv 1 (by simp)
  exact hx1' (congrArg Subtype.val (e1.trans e2.symm))

include hstab hUB in
/-- Orbit–stabilizer for `B` at `ω₁ = nB`: `|B ∩ N(U^n)| · |U| = |B|`. -/
lemma card_torus_of_action [Finite G] (hnrm : Subgroup.normalizer (U : Set G) = B) (n : G)
    (hne : (QuotientGroup.mk n : G ⧸ B) ≠ QuotientGroup.mk 1)
    (hbij : Set.BijOn (fun u : U => (u : G) • (QuotientGroup.mk n : G ⧸ B)) Set.univ
      {ω | ω ≠ QuotientGroup.mk 1}) :
    Nat.card ↥(Subgroup.normalizer (U : Set G) ⊓
        Subgroup.normalizer ((U.map (MulAut.conj n).toMonoidHom : Subgroup G) : Set G)) *
      Nat.card U = Nat.card B := by
  set ω₁ : G ⧸ B := QuotientGroup.mk n
  have horb : MulAction.orbit B ω₁ = {ω | ω ≠ QuotientGroup.mk 1} := by
    ext ω
    simp only [MulAction.mem_orbit_iff, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨b, rfl⟩ h
      apply hne
      have hb' := smul_base_of_mem hstab (B.inv_mem b.2)
      rw [Subgroup.smul_def] at h
      change ω₁ = _
      rw [← hb', ← h, smul_smul, inv_mul_cancel, one_smul]
    · intro h
      obtain ⟨u, -, hu⟩ := hbij.surjOn h
      exact ⟨⟨u, hUB u.2⟩, hu⟩
  have hcardorb : Nat.card (MulAction.orbit B ω₁) = Nat.card U := by
    rw [horb, ← Nat.card_congr hbij.equiv, Nat.card_univ]
  have hstabT : (MulAction.stabilizer B ω₁).map B.subtype =
      Subgroup.normalizer (U : Set G) ⊓
        Subgroup.normalizer ((U.map (MulAut.conj n).toMonoidHom : Subgroup G) : Set G) := by
    have key : ∀ y : G,
        y ∈ Subgroup.normalizer ((U.map (MulAut.conj n).toMonoidHom : Subgroup G) : Set G) ↔
          y • ω₁ = ω₁ := by
      intro y
      have m1 : n • (QuotientGroup.mk 1 : G ⧸ B) = ω₁ := by
        rw [MulAction.Quotient.smul_mk, smul_eq_mul, mul_one]
      rw [← Subgroup.map_equiv_normalizer_eq, hnrm, Subgroup.mem_map_equiv, MulAut.conj_symm_apply]
      constructor
      · intro h
        have h1 := smul_base_of_mem hstab h
        rw [← m1]
        calc y • n • (QuotientGroup.mk 1 : G ⧸ B)
            = n • ((n⁻¹ * y * n) • (QuotientGroup.mk 1 : G ⧸ B)) := by
              simp only [smul_smul]; congr 1; group
          _ = n • (QuotientGroup.mk 1 : G ⧸ B) := by rw [h1]
      · intro h
        apply mem_of_smul_base hstab
        calc (n⁻¹ * y * n) • (QuotientGroup.mk 1 : G ⧸ B)
            = n⁻¹ • (y • (n • (QuotientGroup.mk 1 : G ⧸ B))) := by
              rw [smul_smul, smul_smul, mul_assoc]
          _ = (QuotientGroup.mk 1 : G ⧸ B) := by rw [m1, h, ← m1, inv_smul_smul]
    ext y
    simp only [Subgroup.mem_map, MulAction.mem_stabilizer_iff, Subgroup.mem_inf, key, hnrm]
    constructor
    · rintro ⟨b, hb, rfl⟩
      exact ⟨b.2, hb⟩
    · rintro ⟨hy1, hy2⟩
      exact ⟨⟨y, hy1⟩, hy2, rfl⟩
  have hos := (MulAction.stabilizer B ω₁).card_mul_index
  rw [MulAction.index_stabilizer, ← Nat.card_coe_set_eq, hcardorb,
    ← Subgroup.card_map_of_injective B.subtype_injective, hstabT] at hos
  rw [← hos]

end Action

/-! ### Axiom's matrix model -/

section Gamma

variable {K : Type} [Field K] [Finite K] [CharP K G2.prime] {a : ℕ}

lemma card_gamma (hK : Nat.card K = 3 ^ (2 * a + 1)) :
    Nat.card (G2.reeGamma K a) = rq a ^ 3 * (rq a ^ 3 + 1) * (rq a - 1) := by
  obtain ⟨w₀, hw₀, -⟩ := weyl_longest_element G2.tag
  rw [(small_Ree_Borel_coset_Sylow_action a K hK w₀ hw₀).2.2.2.2.2.2.2.2.2.1]
  ring

lemma finite_gamma (hK : Nat.card K = 3 ^ (2 * a + 1)) : Finite (G2.reeGamma K a) := by
  apply Nat.finite_of_card_ne_zero
  rw [card_gamma hK]
  have := three_le_rq a
  exact mul_ne_zero (mul_ne_zero (by positivity) (by positivity)) (by omega)

lemma borel_gamma (hK : Nat.card K = 3 ^ (2 * a + 1)) :
    ∃ U T : Subgroup (G2.reeGamma K a), Nat.card U = (rq a) ^ 3 ∧
    Nat.card (Subgroup.normalizer (U : Set (G2.reeGamma K a))) = (rq a) ^ 3 * (rq a - 1) ∧
    Group.IsSolvable (Subgroup.normalizer (U : Set (G2.reeGamma K a))) ∧
    (∀ g, U ⊓ conjugateBy g U ≠ ⊥ → g ∈ Subgroup.normalizer (U : Set (G2.reeGamma K a))) ∧
    T ≤ Subgroup.normalizer (U : Set (G2.reeGamma K a)) ∧ Nat.card T = rq a - 1 ∧
    (∀ x ∈ T, ∀ y ∈ T, x * y = y * x) := by
  haveI := finite_gamma hK
  obtain ⟨w₀, hw₀, -⟩ := weyl_longest_element G2.tag
  obtain ⟨hn, hne, -, -, hbij, -, huniq, -, hcardB, -, ⟨P, hP⟩, hstab, -, hnrm, htor⟩ :=
    small_Ree_Borel_coset_Sylow_action a K hK w₀ hw₀
  have hUB : _ ≤ (G2.reeFixedBorel K a).subgroupOf (G2.reeGamma K a) := hnrm ▸ Subgroup.le_normalizer
  have hcB : Nat.card ((G2.reeFixedBorel K a).subgroupOf (G2.reeGamma K a)) =
      rq a ^ 3 * (rq a - 1) := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe reeFixedBorel_le_reeGamma).toEquiv, hcardB]
  have hcU : Nat.card ((G2.reeFixedPosUnipotent K a).subgroupOf (G2.reeGamma K a)) =
      rq a ^ 3 := by
    rw [← hP]; exact card_sylow_three (card_gamma hK) P
  refine ⟨_, (G2.reeFixedTorus K a).subgroupOf (G2.reeGamma K a), hcU, ?_, ?_,
    fun g hg => by rw [hnrm]; exact ti_of_action hstab hUB huniq g hg, ?_, ?_, ?_⟩
  · rw [hnrm, hcB]
  · rw [hnrm]
    have := isSolvable_reeFixedBorel (t := G2) (K := K) (a := a)
    exact Group.isSolvable_of_surjective (f := (Subgroup.subgroupOfEquivOfLe
      (reeFixedBorel_le_reeGamma (t := G2) (K := K) (a := a))).symm.toMonoidHom)
      (MulEquiv.surjective _)
  · rw [← htor]; exact inf_le_left
  · have h := card_torus_of_action hstab hUB hnrm _ hne hbij
    rw [htor, hcU, hcB, mul_comm] at h
    exact Nat.eq_of_mul_eq_mul_left (by positivity) h
  · intro x hx y hy
    exact Subtype.ext (reeFixedTorus_mul_comm hx hy)

lemma invol_gamma (ha : 1 ≤ a) (hK : Nat.card K = 3 ^ (2 * a + 1)) :
    ∃ (x₀ : G2.reeGamma K a) (L : Subgroup (G2.reeGamma K a)), orderOf x₀ = 2 ∧
    (∀ y, orderOf y = 2 → ∃ g, g * y * g⁻¹ = x₀) ∧
    L ≤ Subgroup.centralizer {x₀} ∧ x₀ ∉ L ∧
    Subgroup.centralizer {x₀} = Subgroup.zpowers x₀ ⊔ L ∧
    Nonempty (L ≃* PSL(2, GaloisField 3 (2 * a + 1))) := by
  obtain ⟨w₀, hw₀, -⟩ := weyl_longest_element G2.tag
  have J := smallReeJTHyp ha hK
  have ht : ((smallReeJTHyp ha hK).t : ModGL G2.tag K) = smallReeH a K (-1) := rfl
  obtain ⟨-, -, -, -, -, hf⟩ := small_Ree_prime_field_involution_fusion a K hK w₀ hw₀
  refine ⟨(smallReeJTHyp ha hK).t, (smallReeJTHyp ha hK).F, (smallReeJTHyp ha hK).orderOf_t, ?_,
    (smallReeJTHyp ha hK).le_centralizer, (smallReeJTHyp ha hK).t_not_mem,
    (smallReeJTHyp ha hK).centralizer_eq, ⟨(smallReeJTHyp ha hK).iso⟩⟩
  intro y hy
  have hy' : orderOf (y : ModGL G2.tag K) = 2 := by rw [Subgroup.orderOf_coe, hy]
  obtain ⟨g, hgΓ, hg⟩ := hf _ y.2 hy'
  refine ⟨⟨g, hgΓ⟩, Subtype.ext ?_⟩
  rw [Subgroup.coe_mul, Subgroup.coe_mul, ht]
  exact hg

lemma elem8_gamma (hK : Nat.card K = 3 ^ (2 * a + 1)) :
    ∃ E : Subgroup (G2.reeGamma K a), Nat.card E = 8 ∧ ∀ e ∈ E, e ^ 2 = 1 := by
  obtain ⟨w₀, hw₀, -⟩ := weyl_longest_element G2.tag
  obtain ⟨hE, hE8, -⟩ := smallRee_E8_sylow hK hw₀
  refine ⟨_, hE8, fun e he => ?_⟩
  haveI := hE
  exact CFSG.elemPow_eq_one_of_isElementaryAbelian e he

theorem reeAx_gamma (ha : 1 ≤ a) (hK : Nat.card K = 3 ^ (2 * a + 1)) :
    ReeAx (G2.reeGamma K a) a :=
  ⟨ha, card_gamma hK, borel_gamma hK, invol_gamma ha hK, elem8_gamma hK⟩

end Gamma

lemma one_le_of_valid {m : ℕ} (hv : (LieTypeIndex.reeG2 m).Valid) : 1 ≤ m := by
  have h := ((LieTypeIndex.valid_iff _).1 hv).1
  simpa [LieTypeIndex.inStandardRange_iff] using h

/-- `GaloisField 3 (2m+1)` has characteristic `G2.prime = 3`. -/
lemma charP_gf (m : ℕ) : CharP (GaloisField 3 (2 * m + 1)) G2.prime := by
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  haveI : Fintype (GaloisField 3 (2 * m + 1)) := Fintype.ofFinite _
  exact charP_of_card_eq_prime_pow (f := 2 * m + 1)
    (by rw [Fintype.card_eq_nat_card, GaloisField.card 3 (2 * m + 1) (by omega)]; rfl)

/-- TauCeti's carrier is Axiom's matrix model: `ReeGroup m hv ≃* ²G₂(𝔽_q)`. -/
theorem ree_equiv_gamma (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid) :
    haveI := charP_gf m
    Nonempty (ReeGroup m hv ≃* G2.reeGamma (GaloisField 3 (2 * m + 1)) m) := by
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  haveI := charP_gf m
  have ha := one_le_of_valid hv
  have hK : Nat.card (GaloisField 3 (2 * m + 1)) = 3 ^ (2 * m + 1) :=
    GaloisField.card 3 (2 * m + 1) (by omega)
  obtain ⟨φ⟩ := CFSG.TauCetiBridge.reeG2Bridge m hv (GaloisField 3 (2 * m + 1)) hK
  have hmod : ReeTitsModel (ReeGroup m hv) .twistedG2 3 (2 * m + 1) :=
    ⟨⟨Nat.prime_three, by omega, ⟨rfl, rfl, ⟨m, rfl⟩, by omega⟩⟩, m, rfl,
      ⟨GaloisField 3 (2 * m + 1), inferInstance, inferInstance, hK, ⟨φ.symm⟩⟩⟩
  obtain ⟨-, -, -, -, hiso⟩ := small_Ree_model_Schreier _ 3 (2 * m + 1) hmod
  exact hiso m (GaloisField 3 (2 * m + 1)) rfl hK ⟨φ.symm⟩

/-- **`ReeAx` on TauCeti's `²G₂(3^(2m+1))`** (all inputs from AxiomMath/CFSG). -/
theorem reeAx (m : ℕ) (hv : (LieTypeIndex.reeG2 m).Valid) : ReeAx (ReeGroup m hv) m := by
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  haveI := charP_gf m
  obtain ⟨e⟩ := ree_equiv_gamma m hv
  exact (reeAx_gamma (one_le_of_valid hv) (GaloisField.card 3 (2 * m + 1) (by omega))).of_equiv e

end CDCompact.ReeStdProof
