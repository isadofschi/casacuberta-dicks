/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Representations.SuitableRepB
import CDCompact.Shared.RepresentationTheory.Unitary
import TauCeti.LinearAlgebra.Matrix.Trace.Basic
import CDCompact.CD.Moduli.UniversalUnique
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import TauCeti.GroupTheory.SpecificGroups.Dihedral.Basic
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# [SC25, Prop. 7.10] (ii)–(v): existence of `A`, `C` for the dihedral pattern

`exists_suitableRep_dihedral`: let `x, y ∈ G` with `ord x = n` odd `≥ 3`, `ord y = 2`,
`y x y⁻¹ = x⁻¹`, and let `ρ : G → U(n s)` (`s ≥ 1`) have character `0` on `x^i` (`0 < i < n`)
and `δ s` on every `x^i y` (`δ = ±1`). Then there are `A, C ∈ U(n s)` satisfying (ii)–(v) of
[SC25, Prop. 7.10] for `G_{v₁} = ⟨x, y⟩`, `G_{η₀} = ⟨x⟩`, `G_{η₁} = ⟨y⟩` (in fact `C = 1` works).

This covers the three cases of the paper: `PSL₂(2ⁿ)` (`s = 1`, `δ = -1`), `q ≡ 3 mod 8`
(`s = 1`, `δ = 1`) and `Sz(q)` (`s = r/2`, `δ = -1`).

Proof: `ρ|⟨x,y⟩` (pulled back to the dihedral group of order `2n`, `TauCeti.dihedralHom`) has the
character of the model of `SuitableRepB`, so it is conjugate to the model by an invertible
matrix (`Matrix.UnitaryGroup.exists_conj_of_trace_eq`), hence by a unitary one
(`unitaryEquivalence`); then transport `DihModel.model_suitable` along the reindexing and the
conjugation (`SuitableSets.map`).

## Source

[SC25, Prop. 7.10] (ii)–(v).
-/

open Matrix

namespace CDCompact

/-! ### Homomorphisms out of the dihedral group -/

section DihedralHom

variable {K : Type*} [Group K] {n : ℕ} [NeZero n] {s t : K}

private lemma dihedralHom_r_val (hs : s * s = 1) (ht : t * t = 1) (hn : (s * t) ^ n = 1)
    (i : ZMod n) : TauCeti.dihedralHom hs ht hn (.r i) = (s * t) ^ i.val := by
  rw [TauCeti.dihedralHom_r, ZMod.cast_eq_val, zpow_natCast]

private lemma dihedralHom_sr_val (hs : s * s = 1) (ht : t * t = 1) (hn : (s * t) ^ n = 1)
    (i : ZMod n) : TauCeti.dihedralHom hs ht hn (.sr i) = s * (s * t) ^ i.val := by
  rw [TauCeti.dihedralHom_sr, ZMod.cast_eq_val, zpow_natCast]

/-- `b` and `b a` are involutions with product `a`, when `b² = 1` and `b a b = a⁻¹`. -/
private lemma mul_mul_self_eq_one {a b : K} (hab : b * a * b = a⁻¹) : (b * a) * (b * a) = 1 := by
  rw [← mul_assoc, hab, inv_mul_cancel]

private lemma mul_mul_eq {a b : K} (hb : b * b = 1) : b * (b * a) = a := by
  rw [← mul_assoc, hb, one_mul]

end DihedralHom

/-! ### Character of the model -/

namespace DihModel

variable {k s : ℕ} {ξ δ : ℂ}

lemma trace_aM_pow (hξ : IsPrimitiveRoot ξ (2 * k + 1)) (j : ℕ) (hj0 : 0 < j)
    (hjn : j < 2 * k + 1) : trace (aM k s ξ ^ j) = 0 := by
  set z := ξ ^ j with hzdef
  have hz : ∀ m : ℕ, (ξ ^ m) ^ j = z ^ m := fun m => by rw [← pow_mul, mul_comm, pow_mul]
  have geo : ∑ l ∈ Finset.range (2 * k + 1), z ^ l = 0 := by
    have h := geom_sum_mul z (2 * k + 1)
    have hzn : z ^ (2 * k + 1) = 1 := by rw [hzdef, ← hz, hξ.pow_eq_one, one_pow]
    have hz1 : z - 1 ≠ 0 := sub_ne_zero.mpr (hξ.pow_ne_one_of_pos_of_lt (by omega) hjn)
    rw [hzn, sub_self] at h
    exact (mul_eq_zero.mp h).resolve_right hz1
  have key : ∑ i ∈ Finset.range k, z ^ (i + 1) + ∑ i ∈ Finset.range k, z ^ (2 * k - i) + 1 =
      ∑ l ∈ Finset.range (2 * k + 1), z ^ l := by
    rw [show 2 * k + 1 = (k + 1) + k by ring, Finset.sum_range_add, Finset.sum_range_succ']
    have : ∑ i ∈ Finset.range k, z ^ (2 * k - i) = ∑ i ∈ Finset.range k, z ^ (k + 1 + i) := by
      rw [← Finset.sum_range_reflect]
      refine Finset.sum_congr rfl fun i hi => ?_
      rw [Finset.mem_range] at hi
      congr 1
      omega
    rw [this, pow_zero]
    ring
  rw [aM, diagonal_pow, trace_diagonal]
  simp only [Fintype.sum_sum_type, w, Sum.elim_inl, Sum.elim_inr, Pi.pow_apply, Pi.one_apply,
    one_pow, Fintype.sum_prod_type, d1, d2, hz, Finset.sum_const, Finset.card_univ,
    Fintype.card_fin, nsmul_eq_mul]
  simp only [← Finset.mul_sum, mul_one]
  rw [Fin.sum_univ_eq_sum_range (fun i => z ^ (i + 1)) k,
    Fin.sum_univ_eq_sum_range (fun i => z ^ (2 * k - i)) k]
  linear_combination (s : ℂ) * (key.trans geo)

lemma trace_bM_mul_aM_pow (j : ℕ) : trace (bM k s δ * aM k s ξ ^ j) = s * δ := by
  rw [aM, diagonal_pow]
  simp [trace, mul_diagonal, Fintype.sum_sum_type, bM, w, mul_comm]

end DihModel

/-! ### The main theorem -/

open DihModel in
/-- **[SC25, Prop. 7.10] (ii)–(v), dihedral pattern.** Let `x, y ∈ G` generate a dihedral group
(`ord x = n` odd, `n ≥ 3`, `ord y = 2`, `y x y⁻¹ = x⁻¹`), and let `ρ : G → U(m)`, `m = n s`,
`s ≥ 1`, have trace `0` on `x^i` (`0 < i < n`) and `δ s` (`δ = ±1`) on all `x^i y`. Then there
are `A, C ∈ U(m)` (with `C = 1`) satisfying (ii)–(v) for `G_{v₁} = ⟨x, y⟩`, `G_{η₀} = ⟨x⟩`,
`G_{η₁} = ⟨y⟩`. -/
theorem exists_suitableRep_dihedral {G : Type} [Group G] {m n s : ℕ} (ρ : G →* U m)
    (x y : G) (δ : ℂ) (hn : Odd n) (hn3 : 3 ≤ n) (hs : 1 ≤ s) (hm : m = n * s)
    (hx : orderOf x = n) (hy : orderOf y = 2) (hyx : y * x * y⁻¹ = x⁻¹)
    (hδ : δ = 1 ∨ δ = -1)
    (htx : ∀ i : ℕ, 0 < i → i < n → trace (ρ (x ^ i) : Matrix (Fin m) (Fin m) ℂ) = 0)
    (hty : ∀ i : ℕ, trace (ρ (x ^ i * y) : Matrix (Fin m) (Fin m) ℂ) = δ * s) :
    ∃ A C : U m, SuitableRep ρ (Subgroup.closure {x, y}) (Subgroup.zpowers x)
      (Subgroup.zpowers y) A C := by
  obtain ⟨k, hkn⟩ := hn
  have hk : 1 ≤ k := by omega
  subst hm
  have : NeZero n := ⟨by omega⟩
  -- constants
  set ξ : ℂ := Complex.exp (2 * Real.pi * Complex.I / n) with hξdef
  have hξ : IsPrimitiveRoot ξ n := Complex.isPrimitiveRoot_exp n (by omega)
  have hξ' : IsPrimitiveRoot ξ (2 * k + 1) := hkn ▸ hξ
  set c : ℂ := ((Real.sqrt 2 / 2 : ℝ) : ℂ) with hcdef
  have hc' : star c = c := Complex.conj_ofReal _
  have hc : c * c * 2 = 1 := by
    have h2 : Real.sqrt 2 * Real.sqrt 2 = 2 := Real.mul_self_sqrt (by norm_num)
    rw [hcdef, ← Complex.ofReal_mul, ← Complex.ofReal_ofNat 2, ← Complex.ofReal_mul,
      Complex.ofReal_eq_one]
    nlinarith
  have hδ' : star δ = δ := by rcases hδ with rfl | rfl <;> simp
  have hδ2 : δ * δ = 1 := by rcases hδ with rfl | rfl <;> norm_num
  -- the model, reindexed to `Fin (n * s)`
  have hcard : Fintype.card (Idx k s) = n * s := by
    simp only [Idx, Fintype.card_sum, Fintype.card_prod, Fintype.card_fin, hkn]; ring
  let e : Idx k s ≃ Fin (n * s) := Fintype.equivFinOfCardEq hcard
  let F := reindexStarAlgEquiv ℂ ℂ e
  have hmodel := (model_suitable (δ := δ) hk hs hξ' hc' hc).map F
  let aU : U (n * s) := ⟨F (aM k s ξ), Unitary.map_mem F (aM_mem_unitary hξ')⟩
  let bU : U (n * s) := ⟨F (bM k s δ), Unitary.map_mem F (bM_mem_unitary hδ' hδ2)⟩
  let AU : U (n * s) := ⟨F (AM k s c), Unitary.map_mem F (AM_mem_unitary hc' hc)⟩
  have coe_aU_pow : ∀ j : ℕ, ((aU ^ j : U (n * s)) : Matrix (Fin (n * s)) (Fin (n * s)) ℂ) =
      F (aM k s ξ ^ j) := fun j => by
    rw [map_pow]; rfl
  have haU : aU ^ n = 1 := by
    apply Subtype.ext
    have h1 : aM k s ξ ^ n = 1 := by rw [hkn]; exact aM_pow_n hξ'
    rw [coe_aU_pow, h1, map_one]; rfl
  have hbU : bU * bU = 1 := by
    apply Subtype.ext
    change F (bM k s δ) * F (bM k s δ) = 1
    rw [← map_mul, bM_mul_bM hδ2, map_one]
  have habU : bU * aU * bU = aU⁻¹ := by
    apply eq_inv_of_mul_eq_one_left
    apply Subtype.ext
    change F (bM k s δ) * F (aM k s ξ) * F (bM k s δ) * F (aM k s ξ) = 1
    rw [← map_mul, ← map_mul, ← map_mul, bM_aM_bM_aM hξ' hδ2, map_one]
  -- the dihedral group and the two representations of it
  have hxn : x ^ n = 1 := hx ▸ pow_orderOf_eq_one x
  have hyy : y * y = 1 := by rw [← pow_two, ← hy]; exact pow_orderOf_eq_one y
  have hyi : y⁻¹ = y := inv_eq_of_mul_eq_one_right hyy
  have hyx' : y * x * y = x⁻¹ := by rw [hyi] at hyx; exact hyx
  have hst : y * (y * x) = x := mul_mul_eq hyy
  have hstU : bU * (bU * aU) = aU := mul_mul_eq hbU
  let φ := TauCeti.dihedralHom hyy (mul_mul_self_eq_one hyx') (by rw [hst]; exact hxn)
  let ψ := TauCeti.dihedralHom hbU (mul_mul_self_eq_one habU) (by rw [hstU]; exact haU)
  have htr : ∀ g, trace ((ρ.comp φ) g : Matrix (Fin (n * s)) (Fin (n * s)) ℂ) =
      trace (ψ g : Matrix (Fin (n * s)) (Fin (n * s)) ℂ) := by
    rintro (i | i)
    · simp only [MonoidHom.comp_apply, φ, ψ, dihedralHom_r_val, hst, hstU]
      rw [coe_aU_pow]
      change _ = trace (reindex e e (aM k s ξ ^ i.val))
      rw [trace_reindex_self]
      by_cases hi : i = 0
      · subst hi
        simp only [ZMod.val_zero, pow_zero, map_one]
        change trace (1 : Matrix (Fin (n * s)) (Fin (n * s)) ℂ) = _
        rw [trace_one, trace_one, hcard, Fintype.card_fin]
      · have h0 : 0 < i.val := ZMod.val_pos.2 hi
        have h1 : i.val < n := ZMod.val_lt i
        rw [htx _ h0 h1, trace_aM_pow hξ' _ h0 (hkn ▸ h1)]
    · simp only [MonoidHom.comp_apply, φ, ψ, dihedralHom_sr_val, hst, hstU]
      have : ((bU * aU ^ i.val : U (n * s)) : Matrix (Fin (n * s)) (Fin (n * s)) ℂ) =
          reindex e e (bM k s δ * aM k s ξ ^ i.val) := by
        change _ = F (bM k s δ * aM k s ξ ^ i.val)
        rw [map_mul, map_pow]; rfl
      have hL : trace (ρ (y * x ^ i.val) : Matrix (Fin (n * s)) (Fin (n * s)) ℂ) =
          trace (ρ (x ^ i.val * y) : Matrix (Fin (n * s)) (Fin (n * s)) ℂ) := by
        rw [map_mul, map_mul]
        exact Matrix.trace_mul_comm _ _
      rw [this, trace_reindex_self, trace_bM_mul_aM_pow, hL, hty, mul_comm]
  obtain ⟨P, P', hPP', hint⟩ := Matrix.UnitaryGroup.exists_conj_of_trace_eq (ρ.comp φ) ψ htr
  let Pu : GL (Fin (n * s)) ℂ := ⟨P, P', hPP', mul_eq_one_comm.mp hPP'⟩
  obtain ⟨Q, hQ⟩ := unitaryEquivalence (DihedralGroup n) (n * s) (ρ.comp φ) ψ ⟨Pu, hint⟩
  have : Fact (1 < n) := ⟨by omega⟩
  have hQx : ρ x = Q⁻¹ * aU * Q := by
    have := hQ (.r 1)
    simp only [MonoidHom.comp_apply, φ, ψ, dihedralHom_r_val, hst, hstU, ZMod.val_one, pow_one] at this
    rw [mul_assoc, ← this, ← mul_assoc, inv_mul_cancel, one_mul]
  have hQy : ρ y = Q⁻¹ * bU * Q := by
    have := hQ (.sr 0)
    simp only [MonoidHom.comp_apply, φ, ψ, dihedralHom_sr_val, hst, hstU, ZMod.val_zero, pow_zero,
      mul_one] at this
    rw [mul_assoc, ← this, ← mul_assoc, inv_mul_cancel, one_mul]
  -- transport along conjugation by `Q⁻¹`
  let f := Unitary.conjStarAlgAut ℂ (Matrix (Fin (n * s)) (Fin (n * s)) ℂ) Q⁻¹
  have hf : ∀ u : U (n * s), f (u : Matrix (Fin (n * s)) (Fin (n * s)) ℂ) =
      ((Q⁻¹ * u * Q : U (n * s)) : Matrix (Fin (n * s)) (Fin (n * s)) ℂ) := fun u => by
    have hsQ : star ((star Q : U (n * s)) : Matrix (Fin (n * s)) (Fin (n * s)) ℂ) =
        (Q : Matrix (Fin (n * s)) (Fin (n * s)) ℂ) := by simp
    simp only [f, Unitary.conjStarAlgAut_apply, ← Unitary.star_eq_inv]
    first
    | (rw [hsQ]; rfl)
    | simp
  have hfin := hmodel.map f
  have hfa : f (F (aM k s ξ)) = (ρ x : Matrix (Fin (n * s)) (Fin (n * s)) ℂ) := by
    rw [hQx]; exact hf aU
  have hfb : f (F (bM k s δ)) = (ρ y : Matrix (Fin (n * s)) (Fin (n * s)) ℂ) := by
    rw [hQy]; exact hf bU
  simp only [Set.image_pair, Set.image_singleton, hfa, hfb, map_one] at hfin
  refine ⟨Q⁻¹ * AU * Q, 1, (suitableRep_iff _ _ _ _ _ _).2 ?_⟩
  rw [← hf AU]
  refine hfin.congr ?_ ?_ ?_
  · rw [matComm_repImg_closure, Set.image_pair]
  · rw [Subgroup.zpowers_eq_closure, matComm_repImg_closure, Set.image_singleton]
  · rw [Subgroup.zpowers_eq_closure, matComm_repImg_closure, Set.image_singleton]

end CDCompact
