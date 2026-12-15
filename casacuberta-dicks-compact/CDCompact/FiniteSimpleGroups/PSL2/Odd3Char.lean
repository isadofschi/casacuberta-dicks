/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import CDCompact.FiniteSimpleGroups.Data.Groups
import CDCompact.Shared.RepresentationTheory.Unitary
import CFSG.CharacterTheory.PSL2Table
import CFSG.Dihedral.Glauberman.DicksonMaxList
import TauCeti.GroupTheory.OrderOfElement.Basic

/-!
# `psl2Odd3CharExt` from the vendored AxiomMath/CFSG character table of `PSL₂(q)`

The character table of `PSL₂(q)`, `q` odd, is vendored from AxiomMath/CFSG
(`vendor/axiom-cfsg/CFSG/CharacterTheory/PSL2Table.lean`). Its irreducible characters
are `CFSG.BlocksIrr`: characters of irreducible finite-dimensional complex representations.

* §1 (generic): a character in `BlocksIrr G` of degree `n` is the trace of a unitary
  representation `G →* U n` (via `Representation.exists_unitaryGroup_trace_eq_character`).
-/

open Matrix

namespace CDCompact

section Generic

variable {G : Type} [Group G]

/-- **Unitarization with prescribed trace** (`Representation.exists_unitaryGroup_trace_eq_character`
for an irreducible character). -/
theorem exists_unitary_of_mem_blocksIrr [Finite G] {χ : G → ℂ} (hχ : χ ∈ CFSG.BlocksIrr G)
    {n : ℕ} (hn : χ 1 = n) : ∃ ρ : G →* U n, ∀ g, utr (ρ g) = χ g := by
  obtain ⟨V, _, _, _, ρ, -, rfl⟩ := hχ
  have hd : Module.finrank ℂ V = n := by
    rw [Representation.char_one] at hn
    exact_mod_cast hn
  exact ρ.exists_unitaryGroup_trace_eq_character hd

theorem classFun_of_mem_blocksIrr {χ : G → ℂ} (hχ : χ ∈ CFSG.BlocksIrr G) {g x : G}
    (h : IsConj g x) : χ g = χ x := by
  obtain ⟨V, _, _, _, ρ, -, rfl⟩ := hχ
  obtain ⟨c, hc⟩ := isConj_iff.mp h
  rw [← hc, Representation.char_conj]

/-- A hom `β : C →* ℂˣ` with `β² = 1`, `β ≠ 1`, on a group of order `2m` with `m` odd, sends
every involution to `-1` (its kernel has index `2`, hence odd order). -/
theorem units_hom_involution_eq_neg_one {C : Type} [Group C] [Finite C] (β : C →* ℂˣ)
    (hβ1 : β ≠ 1) (hβ2 : β ^ 2 = 1) {m : ℕ} (hm : Odd m) (hC : Nat.card C = 2 * m)
    {x : C} (hx : orderOf x = 2) : (β x : ℂ) = -1 := by
  have hpm : ∀ c : C, (β c : ℂ) = 1 ∨ (β c : ℂ) = -1 := by
    intro c
    have h := congrArg (fun f : C →* ℂˣ => ((f c : ℂˣ) : ℂ)) hβ2
    simp only [MonoidHom.pow_apply, Units.val_pow_eq_pow_val, MonoidHom.one_apply,
      Units.val_one] at h
    exact mul_self_eq_one_iff.mp (by rw [← sq]; exact h)
  obtain ⟨a, ha⟩ : ∃ a : C, (β a : ℂ) = -1 := by
    by_contra hcon
    push_neg at hcon
    exact hβ1 (MonoidHom.ext fun c => Units.ext ((hpm c).resolve_right (hcon c)))
  have hidx : β.ker.index = 2 := by
    rw [Subgroup.index_eq_two_iff]
    refine ⟨a, fun b => ?_⟩
    simp only [MonoidHom.mem_ker, ← Units.val_eq_one, map_mul, Units.val_mul, ha]
    rcases hpm b with h | h <;> rw [h] <;> norm_num
  have hker : Nat.card β.ker = m := by
    have := β.ker.card_mul_index
    rw [hidx, hC] at this
    omega
  by_contra hne
  have hmem : x ∈ β.ker := by
    rw [MonoidHom.mem_ker, ← Units.val_eq_one]
    exact (hpm x).resolve_right hne
  have hdvd : orderOf (⟨x, hmem⟩ : β.ker) ∣ Nat.card β.ker := orderOf_dvd_natCard _
  rw [Subgroup.orderOf_mk, hx, hker] at hdvd
  exact (Nat.not_even_iff_odd.mpr hm) (even_iff_two_dvd.mpr hdvd)

end Generic

section PSL2

open CFSG CFSG.PSL2Table
open scoped MatrixGroups

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

/-- The character `halfPlus` of `PSL₂(q)`, `q ≡ 3 mod 8`, has all the properties of
`psl2Odd3CharExt` except the Borel clause (stated with values instead of a representation). -/
theorem halfPlus_props (hF : ringChar F ≠ 2) (hq : 5 ≤ Fintype.card F)
    (hq3 : Fintype.card F % 8 = 3) {p : ℕ} (hp : p.Prime) {k : ℕ}
    (hcard : Fintype.card F = p ^ k) {ν : F} (hν : ¬ IsSquare ν) {ψ : AddChar F ℂ}
    (hψ : ψ.IsPrimitive) :
    halfPlus hF ψ ν ∈ BlocksIrr PSL(2, F) ∧
    halfPlus hF ψ ν 1 = ((Fintype.card F - 1) / 2 : ℕ) ∧
    (∀ g : PSL(2, F), g ≠ 1 → orderOf g ∣ (Fintype.card F - 1) / 2 → halfPlus hF ψ ν g = 0) ∧
    (∀ g : PSL(2, F), orderOf g = 2 → halfPlus hF ψ ν g = 1) ∧
    (∀ g : PSL(2, F), orderOf g = p →
      ‖halfPlus hF ψ ν g‖ ^ 2 = ((Fintype.card F + 1 : ℕ) : ℝ) / 4) ∧
    (∀ g : PSL(2, F), g = 1 ∨ orderOf g = p ∨ orderOf g ∣ (Fintype.card F - 1) / 2 ∨
      orderOf g ∣ (Fintype.card F + 1) / 2) := by
  set q := Fintype.card F with hqdef
  have h2 : (2 : F) ≠ 0 := Ring.two_ne_zero hF
  have hm1 : ¬ IsSquare (-1 : F) := by
    rw [isSquare_neg_one_iff_mod_four hF]; omega
  have hmem : halfPlus hF ψ ν ∈ BlocksIrr PSL(2, F) := (psl2_character_table hF hq hν hψ).2.2.2.2.1
  have hS := card_splitTorus (F := F) h2
  have hN := card_nonsplitTorus hF hν
  have hU := card_unipotent (F := F) h2
  have hpq : p ∣ q := by
    rw [hcard]; exact dvd_pow_self p (by rintro rfl; simp [hcard] at hq)
  -- orders of torus elements
  have ord_split : ∀ x ∈ splitTorus F, orderOf x ∣ (q - 1) / 2 := fun x hx => by
    have := Subgroup.orderOf_dvd_natCard (splitTorus F) hx
    rwa [show Nat.card (splitTorus F) = (q - 1) / 2 by omega] at this
  have ord_nonsplit : ∀ x ∈ nonsplitTorus ν, orderOf x ∣ (q + 1) / 2 := fun x hx => by
    have := Subgroup.orderOf_dvd_natCard (nonsplitTorus ν) hx
    rwa [show Nat.card (nonsplitTorus ν) = (q + 1) / 2 by omega] at this
  have ord_unip : ∀ t : F, t ≠ 0 → orderOf (mk (unip t)) = p := by
    intro t ht
    have hpF : (p : F) = 0 := by
      have h0 : ((p ^ k : ℕ) : F) = 0 := by rw [← hcard]; exact FiniteField.cast_card_eq_zero F
      push_cast at h0
      exact pow_eq_zero_iff (by rintro rfl; simp at hcard; omega) |>.mp h0
    have hpow : ∀ n : ℕ, unip t ^ n = unip ((n : F) * t) := by
      intro n
      induction n with
      | zero => simp [unip_zero]
      | succ n ih => rw [pow_succ, ih, ← unip_add]; push_cast; ring_nf
    haveI : Fact p.Prime := ⟨hp⟩
    apply orderOf_eq_prime
    · rw [← map_pow, hpow, hpF, zero_mul, unip_zero, map_one]
    · intro h1
      rcases (mk_eq_one_iff _).mp h1 with h | h
      · have := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 0 1) h
        simp [unip] at this
        exact ht this
      · have := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 0 0) h
        simp [unip] at this
        exact h2 (by linear_combination this)
  have hcop : ∀ d : ℕ, d ∣ (q - 1) / 2 → d ∣ (q + 1) / 2 → d = 1 := by
    intro d h1 h2'
    have : d ∣ (q + 1) / 2 - (q - 1) / 2 := Nat.dvd_sub h2' h1
    rwa [show (q + 1) / 2 - (q - 1) / 2 = 1 by omega, Nat.dvd_one] at this
  have hpnd : ∀ d : ℕ, d ∣ (q - 1) / 2 ∨ d ∣ (q + 1) / 2 → ¬ p ∣ d := by
    rintro d hd hpd
    have hp1 : p ∣ 1 := by
      rcases hd with hd | hd
      · have h' : p ∣ q - 1 := hpd.trans (hd.trans (Nat.div_dvd_of_dvd (by omega)))
        have := Nat.dvd_sub hpq h'
        rwa [show q - (q - 1) = 1 by omega] at this
      · have h' : p ∣ q + 1 := hpd.trans (hd.trans (Nat.div_dvd_of_dvd (by omega)))
        have := Nat.dvd_sub h' hpq
        rwa [show q + 1 - q = 1 by omega] at this
    exact hp.one_lt.ne' (Nat.dvd_one.mp hp1)
  refine ⟨hmem, ?_, ?_, ?_, ?_, ?_⟩
  · rw [halfPlus_one hF ψ hν, normTwoDegree, if_neg hm1]
    have hodd : q % 2 = 1 := by omega
    rw [Nat.cast_div (by omega) (by norm_num), Nat.cast_sub (by omega)]
    push_cast; ring
  · intro g hg1 hgo
    rcases conj_cases hF hq hν g with rfl | hc | hc | ⟨x, hx, hx1, hc⟩ | ⟨x, hx, hx1, hc⟩
    · exact absurd rfl hg1
    · exfalso
      rw [hc.orderOf_eq, ord_unip 1 one_ne_zero] at hgo
      exact hpnd p (Or.inl hgo) dvd_rfl
    · exfalso
      rw [hc.orderOf_eq, ord_unip ν (by rintro rfl; exact hν ⟨0, by simp⟩)] at hgo
      exact hpnd p (Or.inl hgo) dvd_rfl
    · rw [classFun_of_mem_blocksIrr hmem hc, halfPlus_of_mem_splitTorus hF ψ hν hx hx1,
        if_neg hm1]
    · exfalso
      rw [hc.orderOf_eq] at hgo
      exact hx1 (orderOf_eq_one_iff.mp (hcop _ hgo (ord_nonsplit x hx)))
  · intro g hg
    obtain ⟨x, hx, hc⟩ := (involution_conj_torus hF hq hν hg).2 hm1
    have hx1 : x ≠ 1 := by
      rintro rfl; rw [hc.orderOf_eq, orderOf_one] at hg; omega
    rw [classFun_of_mem_blocksIrr hmem hc, halfPlus_of_mem_nonsplitTorus hF ψ hν hx hx1,
      if_neg hm1]
    obtain ⟨hβ1, hβ2⟩ := nonsplitQuadChar_spec hF hν hm1
    rw [units_hom_involution_eq_neg_one _ hβ1 hβ2 (m := (q + 1) / 4) ?_ ?_ ?_]
    · norm_num
    · rw [Nat.odd_iff]; omega
    · omega
    · rw [Subgroup.orderOf_mk, ← hc.orderOf_eq, hg]
  · intro g hg
    have key : ∀ t : F, t ≠ 0 →
        ‖halfPlus hF ψ ν (mk (unip t))‖ ^ 2 = ((q + 1 : ℕ) : ℝ) / 4 := by
      intro t ht
      rw [halfPlus_unip hF hψ hν ht]
      have heps : epsSign F = -1 := by simp [epsSign, hm1]
      have hconjG : starRingEnd ℂ (quadGauss ψ) = -quadGauss ψ := by
        rw [conj_quadGauss, quadChar_neg_one_eq, if_neg hm1]; ring
      have hGG := quadGauss_mul_conj hF hψ
      rw [hconjG] at hGG
      have hs := quadChar_sq_of_ne_zero ht
      have hsr := quadChar_real t
      set z := (epsSign F + quadChar F t * quadGauss ψ) / 2 with hz
      have hzz : z * starRingEnd ℂ z = ((q + 1 : ℕ) : ℂ) / 4 := by
        rw [hz, heps]
        simp only [map_div₀, map_add, map_mul, map_neg, map_one, hsr, hconjG, map_ofNat]
        push_cast
        linear_combination (quadChar F t ^ 2 / 4) * hGG + ((q : ℂ) / 4) * hs
      have h1 : ((‖z‖ ^ 2 : ℝ) : ℂ) = ((q + 1 : ℕ) : ℂ) / 4 := by
        rw [← hzz, Complex.mul_conj, Complex.normSq_eq_norm_sq]
      have h1' : ((‖z‖ ^ 2 : ℝ) : ℂ) = ((((q + 1 : ℕ) : ℝ) / 4 : ℝ) : ℂ) := by
        rw [h1]; push_cast; ring
      exact_mod_cast h1'
    rcases conj_cases hF hq hν g with rfl | hc | hc | ⟨x, hx, -, hc⟩ | ⟨x, hx, -, hc⟩
    · rw [orderOf_one] at hg; exact absurd hg hp.one_lt.ne
    · rw [classFun_of_mem_blocksIrr hmem hc]; exact key 1 one_ne_zero
    · rw [classFun_of_mem_blocksIrr hmem hc]; exact key ν (by rintro rfl; exact hν ⟨0, by simp⟩)
    · exact absurd dvd_rfl (hpnd p (Or.inl (hg ▸ hc.orderOf_eq ▸ ord_split x hx)))
    · exact absurd dvd_rfl (hpnd p (Or.inr (hg ▸ hc.orderOf_eq ▸ ord_nonsplit x hx)))
  · intro g
    rcases conj_cases hF hq hν g with h | hc | hc | ⟨x, hx, -, hc⟩ | ⟨x, hx, -, hc⟩
    · exact Or.inl h
    · exact Or.inr (Or.inl ((hc.orderOf_eq).trans (ord_unip 1 one_ne_zero)))
    · exact Or.inr (Or.inl ((hc.orderOf_eq).trans
        (ord_unip ν (by rintro rfl; exact hν ⟨0, by simp⟩))))
    · exact Or.inr (Or.inr (Or.inl ((hc.orderOf_eq) ▸ ord_split x hx)))
    · exact Or.inr (Or.inr (Or.inr ((hc.orderOf_eq) ▸ ord_nonsplit x hx)))

/-- An odd prime power `q ≡ 3 mod 8` is not a square: `q = pᵏ` with `k` odd. -/
theorem odd_exp_of_mod_eight {p k : ℕ} (h : p ^ k % 8 = 3) : Odd k := by
  by_contra hk
  obtain ⟨j, rfl⟩ := Nat.not_odd_iff_even.mp hk
  rw [← two_mul, pow_mul'] at h
  have : (p ^ j) % 8 < 8 := Nat.mod_lt _ (by norm_num)
  rw [Nat.pow_mod] at h
  interval_cases (p ^ j % 8) <;> simp_all

/-- `pᵃ·A = pᵇ·B` with `p ∤ A, B` forces `a = b`. -/
theorem eq_of_pow_mul_eq_pow_mul {p a b A B : ℕ} (hp : p.Prime) (hA : ¬ p ∣ A) (hB : ¬ p ∣ B)
    (h : p ^ a * A = p ^ b * B) : a = b := by
  rcases lt_trichotomy a b with hab | rfl | hab
  · exfalso; apply hA
    have h' : p ^ a * A = p ^ a * (p ^ (b - a) * B) := by
      rw [h, ← mul_assoc, ← pow_add, Nat.add_sub_cancel' hab.le]
    rw [Nat.eq_of_mul_eq_mul_left (pow_pos hp.pos a) h']
    exact dvd_mul_of_dvd_left (dvd_pow_self p (by omega)) B
  · rfl
  · exfalso; apply hB
    have h' : p ^ b * B = p ^ b * (p ^ (a - b) * A) := by
      rw [← h, ← mul_assoc, ← pow_add, Nat.add_sub_cancel' hab.le]
    rw [Nat.eq_of_mul_eq_mul_left (pow_pos hp.pos b) h']
    exact dvd_mul_of_dvd_left (dvd_pow_self p (by omega)) A

/-- **Borel subgroups via Dickson.** A subgroup of `PSL₂(q)` of order `q(q − 1)/2`,
`q = pᵏ ≡ 3 mod 8`, `q ≥ 11`, has a normal elementary abelian subgroup of order `q`. -/
theorem exists_normal_elemAbelian_of_card {p k : ℕ} [hp : Fact p.Prime] (hq11 : 11 ≤ p ^ k)
    (hq3 : p ^ k % 8 = 3) {F : Type} [Field F] [Finite F] (hF : Nat.card F = p ^ k)
    (H : Subgroup PSL(2, F)) (hH : 2 * Nat.card H = p ^ k * (p ^ k - 1)) :
    ∃ E : Subgroup H, E.Normal ∧ IsElementaryAbelian p E ∧ Nat.card E = p ^ k := by
  set q := p ^ k with hqdef
  have hp1 : 1 < p := hp.out.one_lt
  have hk1 : 1 ≤ k := by
    rcases Nat.eq_zero_or_pos k with rfl | h
    · simp [q] at hq11
    · exact h
  have hkodd := odd_exp_of_mod_eight hq3
  have hr : Nat.Coprime ((q - 1) / 2) p := by
    rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd hp.out]
    intro hd
    have h' : p ∣ q - 1 := hd.trans (Nat.div_dvd_of_dvd (by omega))
    have hpq : p ∣ q := dvd_pow_self p (by omega)
    have := Nat.dvd_sub hpq h'
    rw [show q - (q - 1) = 1 by omega] at this
    exact hp.out.one_lt.ne' (Nat.dvd_one.mp this)
  have hHcard : Nat.card H = q * ((q - 1) / 2) := by
    have : 2 ∣ q - 1 := by omega
    obtain ⟨r, hr'⟩ := this
    rw [hr', Nat.mul_div_cancel_left _ (by norm_num)]
    rw [hr'] at hH
    linarith
  have hbig : q + 1 < Nat.card H := by
    rw [hHcard]
    have : 5 ≤ (q - 1) / 2 := by omega
    nlinarith
  have hbig2 : 55 ≤ Nat.card H := by
    rw [hHcard]
    exact Nat.mul_le_mul hq11 (by omega : 5 ≤ (q - 1) / 2)
  have hbig' : q + 1 < q * ((q - 1) / 2) := hHcard ▸ hbig
  have hbig2' : 55 ≤ q * ((q - 1) / 2) := hHcard ▸ hbig2
  have hg : Nat.gcd 2 (p ^ k - 1) = 2 := Nat.gcd_eq_left (by rw [← hqdef]; omega)
  have hD := Glauberman.Dickson.dickson_psl2_subgroup_list hF H
  rw [hg, ← hqdef] at hD
  have hq0 : 0 < (q - 1) / 2 := by omega
  have hq0' : 0 < (q + 1) / 2 := by omega
  rcases hD with
    ⟨m, hm, hc, -⟩ | ⟨z, hz, hc, -⟩ | ⟨z, -, hz, ⟨e⟩⟩ | ⟨-, ⟨e⟩⟩ | ⟨-, ⟨e⟩⟩ | ⟨-, ⟨e⟩⟩ |
    ⟨m, t, -, hmk, -, htq, E, C, hEn, hEa, hEc, -, hCt, -, -, -, φ, -, ⟨e⟩⟩ |
    ⟨m, hm, ⟨e⟩⟩ | ⟨m, hm, ⟨e⟩⟩
  · -- elementary abelian: `q·r = pᵐ` with `r > 1` prime to `p`
    exfalso
    rw [hHcard] at hc
    have hdvd : (q - 1) / 2 ∣ p ^ m := hc ▸ dvd_mul_left _ _
    have := Nat.Coprime.eq_one_of_dvd (Nat.Coprime.pow_right m hr) hdvd
    omega
  · -- cyclic of order `z ∣ (q ± 1)/2`
    exfalso
    rw [hHcard] at hc
    rcases hz with hz | hz
    · have := Nat.le_of_dvd hq0' hz; omega
    · have := Nat.le_of_dvd hq0 hz; omega
  · -- dihedral of order `2z`
    exfalso
    have hcard := Nat.card_congr e.toEquiv
    rw [DihedralGroup.nat_card, hHcard] at hcard
    rcases hz with hz | hz
    · have := Nat.le_of_dvd hq0' hz; omega
    · have := Nat.le_of_dvd hq0 hz; omega
  · -- `A₄`
    exfalso
    have hcard := Nat.card_congr e.toEquiv
    have h24 : 2 * Nat.card (alternatingGroup (Fin 4)) = 24 := by
      rw [two_mul_nat_card_alternatingGroup, Nat.card_perm, Nat.card_eq_fintype_card,
        Fintype.card_fin]; rfl
    rw [hHcard] at hcard
    omega
  · -- `S₄`
    exfalso
    have hcard := Nat.card_congr e.toEquiv
    have h24 : Nat.card (Equiv.Perm (Fin 4)) = 24 := by
      rw [Nat.card_perm, Nat.card_eq_fintype_card, Fintype.card_fin]; rfl
    rw [hHcard] at hcard
    omega
  · -- `A₅`: `q(q − 1)/2 = 60` has no solution `q ≡ 3 mod 8`
    exfalso
    have hcard := Nat.card_congr e.toEquiv
    have h60 : 2 * Nat.card (alternatingGroup (Fin 5)) = 120 := by
      rw [two_mul_nat_card_alternatingGroup, Nat.card_perm, Nat.card_eq_fintype_card,
        Fintype.card_fin]; rfl
    rw [hHcard] at hcard
    have hle : q ≤ 12 := by
      by_contra hlt
      have : 5 ≤ (q - 1) / 2 := by omega
      nlinarith
    interval_cases q <;> omega
  · -- the Borel case
    refine ⟨E, hEn, hEa, ?_⟩
    rw [hEc]
    have hcard := Nat.card_congr e.toEquiv
    rw [SemidirectProduct.card, hEc, hHcard] at hcard
    have htdvd : Nat.card C ∣ (q - 1) / 2 := by
      rw [hCt]
      exact htq
    have hpr : ¬ p ∣ (q - 1) / 2 := (Nat.Prime.coprime_iff_not_dvd hp.out).mp hr.symm
    have hmk' : m = k := eq_of_pow_mul_eq_pow_mul hp.out (fun h => hpr (h.trans htdvd)) hpr
      hcard.symm
    rw [hmk']
  · -- `PSL₂(pᵐ)`, `m ∣ k`
    exfalso
    have hm0 : m ≠ 0 := by rintro rfl; rw [zero_dvd_iff] at hm; omega
    letI : Fintype (GaloisField p m) := Fintype.ofFinite _
    classical
    have hcardF : Fintype.card (GaloisField p m) = p ^ m := by
      rw [← Nat.card_eq_fintype_card, GaloisField.card p m hm0]
    have hp2 : p ≠ 2 := by rintro rfl; have : 2 ∣ q := dvd_pow_self 2 (by omega); omega
    have h2 : (2 : GaloisField p m) ≠ 0 := by
      intro h
      have := (CharP.cast_eq_zero_iff (GaloisField p m) p 2).mp (by exact_mod_cast h)
      exact hp2 ((Nat.prime_dvd_prime_iff_eq hp.out Nat.prime_two).mp this)
    have hc := CFSG.PSL2Table.card_PSL (F := GaloisField p m) h2
    rw [hcardF, ← Nat.card_congr e.toEquiv] at hc
    have hpA : ¬ p ∣ (p ^ m) ^ 2 - 1 := by
      intro hd
      have hpq : p ∣ (p ^ m) ^ 2 := dvd_pow (dvd_pow_self p hm0) two_ne_zero
      have := Nat.dvd_sub hpq hd
      rw [show (p ^ m) ^ 2 - ((p ^ m) ^ 2 - 1) = 1 by
        have : 1 ≤ (p ^ m) ^ 2 := Nat.one_le_pow _ _ (by positivity)
        omega] at this
      exact hp.out.one_lt.ne' (Nat.dvd_one.mp this)
    have hpB : ¬ p ∣ q - 1 := by
      intro hd
      have := Nat.dvd_sub (dvd_pow_self p (by omega) : p ∣ q) hd
      rw [show q - (q - 1) = 1 by omega] at this
      exact hp.out.one_lt.ne' (Nat.dvd_one.mp this)
    have heq : p ^ m * ((p ^ m) ^ 2 - 1) = p ^ k * (q - 1) := by
      rw [← hc, ← hqdef, mul_comm]; exact hH
    have hmk' := eq_of_pow_mul_eq_pow_mul hp.out hpA hpB heq
    subst hmk'
    rw [← hqdef] at heq
    have hq0 : 0 < q := by omega
    have : q ^ 2 - 1 = q - 1 := Nat.eq_of_mul_eq_mul_left hq0 heq
    have : q ^ 2 = q := by have : 1 ≤ q ^ 2 := Nat.one_le_pow _ _ hq0; omega
    nlinarith
  · -- `PGL₂(pᵐ)`, `2m ∣ k`: impossible since `k` is odd
    exfalso
    exact (Nat.not_even_iff_odd.mpr hkodd) (even_iff_two_dvd.mpr ((dvd_mul_right 2 m).trans hm))


/-- **The Borel sum.** If `H` has a normal elementary abelian `p`-subgroup `E` of order `q` and
index `d = (q − 1)/2`, and `χ` has the values of `halfPlus`, then `Σ_{h ∈ H} |χ(h)|² = |H|`. -/
theorem borel_sum {G : Type} [Group G] [Finite G] (χ : G → ℂ) {p q d : ℕ} (hp : p.Prime)
    (hd : 2 * d + 1 = q) (h1 : χ 1 = d)
    (hzero : ∀ g : G, g ≠ 1 → orderOf g ∣ d → χ g = 0)
    (hpval : ∀ g : G, orderOf g = p → ‖χ g‖ ^ 2 = ((q + 1 : ℕ) : ℝ) / 4)
    (hcls : ∀ g : G, g = 1 ∨ orderOf g = p ∨ orderOf g ∣ d ∨ orderOf g ∣ d + 1)
    (H : Subgroup G) (hcop : Nat.Coprime (d + 1) (Nat.card H)) (hpd : Nat.Coprime p d)
    (E : Subgroup H) [hEn : E.Normal] [hEa : IsElementaryAbelian p E] (hE : Nat.card E = q)
    (hH : Nat.card H = q * d) :
    ∑ᶠ h : H, ‖χ h‖ ^ 2 = (Nat.card H : ℝ) := by
  classical
  haveI : Fact p.Prime := ⟨hp⟩
  letI : Fintype H := Fintype.ofFinite H
  have hQ : Nat.card (H ⧸ E) = d := by
    have := E.card_eq_card_quotient_mul_card_subgroup
    rw [hE, hH] at this
    have hq0 : 0 < q := by omega
    nlinarith [this]
  -- elements of order `p` of `H` lie in `E`
  have hmemE : ∀ h : H, orderOf h = p → h ∈ E := by
    intro h hh
    have h1' : orderOf (QuotientGroup.mk h : H ⧸ E) ∣ p := hh ▸ orderOf_map_dvd (QuotientGroup.mk' E) h
    have h2' : orderOf (QuotientGroup.mk h : H ⧸ E) ∣ d := hQ ▸ orderOf_dvd_natCard _
    have : orderOf (QuotientGroup.mk h : H ⧸ E) = 1 :=
      Nat.eq_one_of_dvd_coprimes hpd h1' h2'
    rwa [orderOf_eq_one_iff, QuotientGroup.eq_one_iff] at this
  have hA : ∀ h : H, h ∉ E → χ h = 0 := by
    intro h hhE
    have hh1 : h ≠ 1 := fun h' => hhE (h' ▸ E.one_mem)
    have hord : orderOf (h : G) = orderOf h := Subgroup.orderOf_coe h
    rcases hcls h with h' | h' | h' | h'
    · exact absurd (Subtype.ext h') hh1
    · exact absurd (hmemE h (hord ▸ h')) hhE
    · exact hzero h (by simpa using hh1) h'
    · exfalso
      have hc : orderOf h ∣ Nat.card H := orderOf_dvd_natCard h
      rw [hord] at h'
      exact hh1 (orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes hcop h' hc))
  have hB : ∀ h : H, h ∈ E → h ≠ 1 → ‖χ h‖ ^ 2 = ((q + 1 : ℕ) : ℝ) / 4 := by
    intro h hhE hh1
    apply hpval
    rw [Subgroup.orderOf_coe]
    apply orderOf_eq_prime
    · exact CFSG.elemPow_eq_one_of_isElementaryAbelian (A := E) h hhE
    · exact hh1
  rw [finsum_eq_sum_of_fintype]
  have hfilter : ∑ h : H, ‖χ h‖ ^ 2 = ∑ h ∈ Finset.univ.filter (· ∈ E), ‖χ h‖ ^ 2 := by
    refine (Finset.sum_filter_of_ne (fun h _ hne => ?_)).symm
    by_contra hhE
    exact hne (by rw [hA h hhE, norm_zero]; ring)
  have hS1 : (1 : H) ∈ Finset.univ.filter (· ∈ E) := by simp [E.one_mem]
  have hcardS : (Finset.univ.filter (· ∈ E)).card = q := by
    rw [← hE, Nat.card_eq_fintype_card, Fintype.card_subtype]
  rw [hfilter, ← Finset.add_sum_erase _ _ hS1,
    Finset.sum_congr rfl (g := fun _ => ((q + 1 : ℕ) : ℝ) / 4) (fun h hh => by
      rw [Finset.mem_erase, Finset.mem_filter] at hh
      exact hB h hh.2.2 hh.1),
    Finset.sum_const, Finset.card_erase_of_mem hS1, hcardS, nsmul_eq_mul, hH]
  have h1H : ((1 : H) : G) = 1 := rfl
  rw [h1H, h1, Complex.norm_natCast]
  rw [← hd]
  push_cast [Nat.cast_sub (show 1 ≤ 2 * d + 1 by omega)]
  ring

/-- **Character of degree `(q − 1)/2` of `PSL₂(q)`, `q = pᵏ ≡ 3 mod 8`** ([Dornhoff, Thm. 38.1];
[SC25, Prop. 7.7]): irreducible, irreducible on every subgroup of the order of a Borel subgroup,
`0` on the nontrivial elements of order dividing `(q − 1)/2`, `1` on the involutions and
`|χ|² = (q + 1)/4` on the elements of order `p`; for every `G ≅ PSL₂(q)`, `q ≥ 11`. -/
theorem psl2Odd3CharExt :
    ∀ (G : Type) [Group G] [Fintype G] (p k : ℕ), p ^ k % 8 = 3 → 11 ≤ p ^ k → IsPSL2 G p k →
      ∃ ρ : G →* U ((p ^ k - 1) / 2),
        (∑ g : G, ‖utr (ρ g)‖ ^ 2 = (Fintype.card G : ℝ)) ∧
        (∀ B : Subgroup G, 2 * Nat.card B = p ^ k * (p ^ k - 1) →
          ∑ᶠ b : B, ‖utr (ρ b)‖ ^ 2 = (Nat.card B : ℝ)) ∧
        (∀ g : G, g ≠ 1 → orderOf g ∣ (p ^ k - 1) / 2 → utr (ρ g) = 0) ∧
        (∀ g : G, orderOf g = 2 → utr (ρ g) = 1) ∧
        (∀ g : G, orderOf g = p → ‖utr (ρ g)‖ ^ 2 = ((p ^ k + 1 : ℕ) : ℝ) / 4) := by
  intro G _ _ p k hq3 hq11 hG
  obtain ⟨hp, ⟨e⟩⟩ := hG
  haveI : Fact p.Prime := ⟨hp⟩
  set q := p ^ k with hqdef
  have hk0 : k ≠ 0 := by rintro rfl; simp [q] at hq11
  have hp2 : p ≠ 2 := by rintro rfl; have : 2 ∣ q := dvd_pow_self 2 hk0; omega
  letI : Fintype (GaloisField p k) := Fintype.ofFinite _
  classical
  set F := GaloisField p k
  have hcard : Fintype.card F = q := by
    rw [← Nat.card_eq_fintype_card, GaloisField.card p k hk0]
  have hF : ringChar F ≠ 2 := by rw [ringChar.eq F p]; exact hp2
  have hq5 : 5 ≤ Fintype.card F := by omega
  obtain ⟨ν, hν⟩ := FiniteField.exists_nonsquare hF
  obtain ⟨ψ, hψ1⟩ := (AddChar.exists_apply_ne_zero (a := (1 : F))).mpr one_ne_zero
  have hψ : ψ.IsPrimitive := AddChar.IsPrimitive.of_ne_one (fun h => hψ1 (by rw [h]; rfl))
  obtain ⟨hmem, h1, hzero, hinv, hpv, hcls⟩ :=
    halfPlus_props hF hq5 (by omega) hp hcard hν hψ
  set χ := halfPlus hF ψ ν
  rw [hcard] at h1 hzero hpv hcls
  obtain ⟨ρ0, hρ0⟩ := exists_unitary_of_mem_blocksIrr hmem h1
  refine ⟨ρ0.comp e.toMonoidHom, ?_, ?_, ?_, ?_, ?_⟩
  · -- `Σ |χ|² = |G|`
    have hn := CFSG.DirectProduct.blocksInnerProduct_self_of_mem hmem
    simp only [CFSG.BlocksInnerProduct] at hn
    have hsum : ∑ x : PSL(2, F), χ x * starRingEnd ℂ (χ x) = Nat.card PSL(2, F) := by
      have hc : (Nat.card PSL(2, F) : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
      field_simp at hn
      linear_combination hn
    have hsumR : ∑ x : PSL(2, F), ‖χ x‖ ^ 2 = (Nat.card PSL(2, F) : ℝ) := by
      have : ∀ x, χ x * starRingEnd ℂ (χ x) = ((‖χ x‖ ^ 2 : ℝ) : ℂ) := fun x => by
        rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
      simp only [this] at hsum
      exact_mod_cast hsum
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0]
    show ∑ x, ‖χ (e x)‖ ^ 2 = _
    rw [Fintype.sum_equiv e.toEquiv (fun x => ‖χ (e x)‖ ^ 2) (fun x => ‖χ x‖ ^ 2) (fun _ => rfl),
      show (Fintype.card G : ℝ) = Nat.card PSL(2, F) by
        rw [← Nat.card_eq_fintype_card, Nat.card_congr e.toEquiv]]
    convert hsumR
  · -- the Borel clause
    intro B hB
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0]
    let H : Subgroup PSL(2, F) := B.map e.toMonoidHom
    let eB : B ≃* H := B.equivMapOfInjective e.toMonoidHom e.injective
    have hBH : Nat.card B = Nat.card H := Nat.card_congr eB.toEquiv
    have hfs : (∑ᶠ b : B, ‖χ (e.toMonoidHom b)‖ ^ 2) = ∑ᶠ h : H, ‖χ h‖ ^ 2 :=
      finsum_comp_equiv eB.toEquiv (f := fun h : H => ‖χ h‖ ^ 2)
    rw [hfs, hBH]
    have hFc : Nat.card F = q := GaloisField.card p k hk0
    obtain ⟨E, hEn, hEa, hEc⟩ :=
      exists_normal_elemAbelian_of_card hq11 hq3 hFc H (hBH ▸ hB)
    have hd : 2 * ((q - 1) / 2) + 1 = q := by omega
    have hHc : Nat.card H = q * ((q - 1) / 2) := by
      have : 2 * Nat.card H = q * (q - 1) := hBH ▸ hB
      have h2 : 2 ∣ q - 1 := by omega
      obtain ⟨r, hr⟩ := h2
      rw [hr, Nat.mul_div_cancel_left _ (by norm_num)]
      rw [hr] at this; linarith
    have hpd : Nat.Coprime p ((q - 1) / 2) := by
      rw [Nat.Prime.coprime_iff_not_dvd hp]
      intro hd'
      have h' : p ∣ q - 1 := hd'.trans (Nat.div_dvd_of_dvd (by omega))
      have := Nat.dvd_sub (dvd_pow_self p hk0 : p ∣ q) h'
      rw [show q - (q - 1) = 1 by omega] at this
      exact hp.one_lt.ne' (Nat.dvd_one.mp this)
    have hcop : Nat.Coprime ((q - 1) / 2 + 1) (Nat.card H) := by
      rw [hHc]
      refine Nat.Coprime.mul_right ?_ ?_
      · refine Nat.Coprime.pow_right _ ((Nat.Prime.coprime_iff_not_dvd hp).mpr ?_).symm
        intro hd'
        have h' : p ∣ q + 1 := hd'.trans ⟨2, by omega⟩
        have := Nat.dvd_sub h' (dvd_pow_self p hk0 : p ∣ q)
        rw [show q + 1 - q = 1 by omega] at this
        exact hp.one_lt.ne' (Nat.dvd_one.mp this)
      · rw [Nat.coprime_comm, Nat.coprime_self_add_right]
        exact Nat.coprime_one_right _
    have hq1 : (q + 1) / 2 = (q - 1) / 2 + 1 := by omega
    exact borel_sum χ hp hd h1 hzero hpv (fun g => by rw [← hq1]; exact hcls g) H hcop hpd E
      hEc hHc
  · intro g hg1 hgo
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0]
    exact hzero (e g) (by simpa using hg1) (by rwa [MulEquiv.orderOf_eq])
  · intro g hg
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0]
    exact hinv (e g) (by rwa [MulEquiv.orderOf_eq])
  · intro g hg
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0]
    exact hpv (e g) (by rwa [MulEquiv.orderOf_eq])

end PSL2

end CDCompact
