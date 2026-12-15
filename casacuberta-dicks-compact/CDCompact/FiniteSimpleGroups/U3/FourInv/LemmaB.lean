/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PGL2.Dickson
import CDCompact.FiniteSimpleGroups.PGL2.Orders
import CDCompact.FiniteSimpleGroups.PGL2.Tau

/-!
# Lemma B (the Dickson step) inside `PGL₂(q)`

Let `F` be a field with `q = p^k ≥ 7` elements, `p` odd, and `X ≤ PGL₂(F)` a subgroup containing
* a Klein four-group: `a ≠ b`, both nontrivial involutions, `a b = b a`;
* an element `u ≠ 1` with `u^p = 1`;
* an element `g` with `τ(g) = tr² / det` generating `F` over `𝔽_p`, in the form
  `τ(g)^{p^j} = τ(g) → k ∣ j`, and, only for `q = 9`, `τ(g)² - 3τ(g) + 1 ≠ 0`.

**`index_le_two_of_gens`**: then `[PGL₂(F) : X] ≤ 2`; `sq_mem_of_gens`: `X` contains every square.

Proof: `PGLTwo.dickson_conj`.
* conjugate of the Borel `B`: an involution of `B` is `z ↦ -z + β` (`q` odd), and two commuting
  ones are equal (`not_klein_borel`);
* conjugates of `N` (order `2(q-1)`) and `Np` (order `2(q+1)`): `p ∤ 2(q ± 1)`;
* `A₄`, `S₄`, `A₅`: every element `x` has `x³ = 1`, `x⁴ = 1` or `x⁵ = 1` (`decide`); then `u` forces
  `p ∈ {3, 5}`, and the Frobenius lemma for `g` (`tauPGL_pow_eq_of_orderOf`) forces `k ∣ 1`,
  except for `x⁵ = 1`, `p = 3`, where it forces `k ∣ 2`, i.e. `q = 9`, and the small-order lemma
  `tau_of_pow_five` contradicts the `q = 9` hypothesis;
* `PSL₂(p^j)`, `PGL₂(p^j)`, `j ∣ k`: element orders divide `p`, `p^j ± 1`
  (`orderOf_dvd_of_dickson`), so the Frobenius lemma gives `k ∣ j`, i.e. `j = k`, and `X` has order
  `|PSL₂(q)|` or `|PGL₂(q)|`.

`pow_char_eq_one_of_tau_eq_four`: a matrix with `τ = 4` has `[A]^p = 1` (for the order-`p` element).
-/

open Matrix
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.U3FourInv

open PGLTwo

/-! ### Element orders in `A₄`, `S₄`, `A₅` -/

theorem perm_four_pow (x : Equiv.Perm (Fin 4)) : x ^ 3 = 1 ∨ x ^ 4 = 1 := by
  revert x; decide +kernel

theorem alt_five_pow (x : alternatingGroup (Fin 5)) : x ^ 3 = 1 ∨ x ^ 4 = 1 ∨ x ^ 5 = 1 := by
  revert x; decide +kernel

theorem pow_mem_exceptional {G : Type*} [Group G] {X : Subgroup G}
    (hX : Nonempty (X ≃* alternatingGroup (Fin 4)) ∨ Nonempty (X ≃* Equiv.Perm (Fin 4)) ∨
      Nonempty (X ≃* alternatingGroup (Fin 5))) {x : G} (hx : x ∈ X) :
    x ^ 3 = 1 ∨ x ^ 4 = 1 ∨ x ^ 5 = 1 := by
  have key : ∀ {H : Type} [Group H] (e : X ≃* H) (m : ℕ), e ⟨x, hx⟩ ^ m = 1 → x ^ m = 1 := by
    intro H _ e m h
    have : (⟨x, hx⟩ : X) ^ m = 1 := e.injective (by rw [map_pow, h, map_one])
    simpa using congrArg Subtype.val this
  rcases hX with ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩
  · rcases perm_four_pow (e ⟨x, hx⟩ : Equiv.Perm (Fin 4)) with h | h
    · exact Or.inl (key e 3 (Subtype.ext (by simpa using h)))
    · exact Or.inr (Or.inl (key e 4 (Subtype.ext (by simpa using h))))
  · rcases perm_four_pow (e ⟨x, hx⟩) with h | h
    · exact Or.inl (key e 3 h)
    · exact Or.inr (Or.inl (key e 4 h))
  · rcases alt_five_pow (e ⟨x, hx⟩) with h | h | h
    · exact Or.inl (key e 3 h)
    · exact Or.inr (Or.inl (key e 4 h))
    · exact Or.inr (Or.inr (key e 5 h))

section Field

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

/-! ### The Borel case -/

/-- For `q` odd, a nontrivial involution of the Borel subgroup is `z ↦ -z + β`. -/
theorem eq_aff_neg_one_of_mem_borel (h2 : ringChar F ≠ 2) {y : PGL(2, F)} (hy : y ∈ borel F)
    (hy1 : y ≠ 1) (hy2 : y * y = 1) : ∃ β, y = aff (-1) β := by
  obtain ⟨α, β, rfl⟩ := mem_borel_iff.mp hy
  rw [aff_mul, ← aff_one_zero] at hy2
  obtain ⟨h1, h2'⟩ := aff_inj hy2
  have hα : (α : F) * α = 1 := by simpa using congrArg Units.val h1
  rcases mul_self_eq_one_iff.mp hα with h | h
  · exfalso; apply hy1
    have hα1 : α = 1 := Units.ext h
    subst hα1
    have h2F : (2 : F) ≠ 0 := Ring.two_ne_zero h2
    have : (2 : F) * β = 0 := by simp at h2'; linear_combination h2'
    rw [(mul_eq_zero.mp this).resolve_left h2F, aff_one_zero]
  · exact ⟨β, by rw [show α = -1 from Units.ext (by simpa using h)]⟩

/-- For `q` odd, the Borel subgroup contains no Klein four-group. -/
theorem not_klein_borel (h2 : ringChar F ≠ 2) {x y : PGL(2, F)} (hx : x ∈ borel F)
    (hy : y ∈ borel F) (hx1 : x ≠ 1) (hy1 : y ≠ 1) (hxy : x ≠ y) (hx2 : x * x = 1)
    (hy2 : y * y = 1) (hc : x * y = y * x) : False := by
  obtain ⟨β, rfl⟩ := eq_aff_neg_one_of_mem_borel h2 hx hx1 hx2
  obtain ⟨γ, rfl⟩ := eq_aff_neg_one_of_mem_borel h2 hy hy1 hy2
  rw [aff_mul, aff_mul] at hc
  obtain ⟨-, hc2⟩ := aff_inj hc
  apply hxy
  have h2F : (2 : F) ≠ 0 := Ring.two_ne_zero h2
  simp only [Units.val_neg, Units.val_one] at hc2
  have : (2 : F) * (β - γ) = 0 := by linear_combination hc2
  rw [sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_left h2F)]

theorem not_le_conj_borel_of_klein (h2 : ringChar F ≠ 2) {X : Subgroup PGL(2, F)}
    {a b : PGL(2, F)} (ha : a ∈ X) (hb : b ∈ X) (ha1 : a ≠ 1) (hb1 : b ≠ 1) (hab : a ≠ b)
    (ha2 : a ^ 2 = 1) (hb2 : b ^ 2 = 1) (hcomm : a * b = b * a) (c : PGL(2, F))
    (hc : X ≤ (borel F).map (MulAut.conj c).toMonoidHom) : False := by
  have hinj : Function.Injective (MulAut.conj c).toMonoidHom := (MulAut.conj c).injective
  obtain ⟨x, hx, rfl⟩ := Subgroup.mem_map.mp (hc ha)
  obtain ⟨y, hy, rfl⟩ := Subgroup.mem_map.mp (hc hb)
  refine not_klein_borel h2 hx hy (fun h => ha1 (by rw [h, map_one]))
    (fun h => hb1 (by rw [h, map_one])) (fun h => hab (by rw [h]))
    (hinj (by rw [map_mul, ← sq, ha2, map_one])) (hinj (by rw [map_mul, ← sq, hb2, map_one]))
    (hinj (by rw [map_mul, map_mul, hcomm]))

/-! ### The cases `N`, `Np` -/

theorem orderOf_dvd_of_le_map_conj {S X : Subgroup PGL(2, F)} {c u : PGL(2, F)}
    (hX : X ≤ S.map (MulAut.conj c).toMonoidHom) (hu : u ∈ X) : orderOf u ∣ Nat.card S := by
  have h := Subgroup.orderOf_dvd_natCard _ (hX hu)
  rwa [Subgroup.card_map_of_injective (MulAut.conj c).injective] at h

theorem not_dvd_two_mul_pow_sub_one {p k : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) (hk : k ≠ 0) :
    ¬ p ∣ 2 * (p ^ k - 1) := by
  intro h
  rcases (Nat.Prime.dvd_mul hp).mp h with h | h
  · exact hp2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp h)
  · have h1 : p ∣ p ^ k := dvd_pow_self p hk
    have h3 := Nat.dvd_sub h1 h
    have hpk : 1 ≤ p ^ k := Nat.one_le_pow _ _ hp.pos
    rw [Nat.sub_sub_self hpk] at h3
    exact hp.one_lt.ne' (Nat.dvd_one.mp h3)

theorem not_dvd_two_mul_pow_add_one {p k : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) (hk : k ≠ 0) :
    ¬ p ∣ 2 * (p ^ k + 1) := by
  intro h
  rcases (Nat.Prime.dvd_mul hp).mp h with h | h
  · exact hp2 ((Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp h)
  · have h1 : p ∣ p ^ k := dvd_pow_self p hk
    exact hp.one_lt.ne' (Nat.dvd_one.mp ((Nat.dvd_add_right h1).mp h))

/-! ### `τ = 4` gives order `p` -/

/-- A matrix with `τ(A) = 4` has `[A]^p = 1` in `PGL₂` (char `p` odd): `A = t/2 + N`, `N² = 0`. -/
theorem pow_char_eq_one_of_tau_eq_four {p : ℕ} [hp : Fact p.Prime] [CharP F p] (hp2 : p ≠ 2)
    (A : GL (Fin 2) F) (hA : tau (A : Matrix (Fin 2) (Fin 2) F) = 4) : PGLTwo.mk A ^ p = 1 := by
  set M := (A : Matrix (Fin 2) (Fin 2) F)
  have hd : M.det ≠ 0 := A.det_ne_zero
  have h2 : (2 : F) ≠ 0 := by
    intro h
    have := (CharP.cast_eq_zero_iff F p 2).mp (by exact_mod_cast h)
    exact hp2 ((Nat.prime_dvd_prime_iff_eq hp.out Nat.prime_two).mp this)
  have htd : M.trace ^ 2 = 4 * M.det := by
    unfold tau at hA; rw [div_eq_iff hd] at hA; exact hA
  set N := M - (M.trace / 2) • (1 : Matrix (Fin 2) (Fin 2) F) with hN
  have hN2 : N ^ 2 = 0 := by
    rw [trace_fin_two, det_fin_two] at htd
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [hN, sq, Matrix.mul_apply, Fin.sum_univ_two, trace_fin_two] <;>
      field_simp
    · linear_combination htd
    · ring
    · ring
    · linear_combination htd
  have hc : Commute ((M.trace / 2) • (1 : Matrix (Fin 2) (Fin 2) F)) N :=
    (Commute.one_left N).smul_left _
  have hM : M = (M.trace / 2) • (1 : Matrix (Fin 2) (Fin 2) F) + N := by rw [hN, add_sub_cancel]
  have hpow : M ^ p = ((M.trace / 2) ^ p) • (1 : Matrix (Fin 2) (Fin 2) F) := by
    conv_lhs => rw [hM]
    rw [add_pow_char_of_commute (p := p) hc, smul_pow, one_pow,
      show N ^ p = 0 from by
        rw [show p = 2 + (p - 2) by have := hp.out.two_le; omega, pow_add, hN2, zero_mul],
      add_zero]
  rw [← map_pow]
  apply Matrix.ProjGenLinGroup.mk_eq_one.mpr
  apply Matrix.GeneralLinearGroup.mem_center_iff_val_mem_range_scalar.mpr
  refine ⟨(M.trace / 2) ^ p, ?_⟩
  rw [Units.val_pow_eq_pow_val, hpow, scalar_apply, smul_one_eq_diagonal]

/-! ### Lemma B -/

/-- The cases `A₄`, `S₄`, `A₅` of Lemma B. -/
theorem not_exceptional_of_gens {p k : ℕ} [hp : Fact p.Prime] (hF : Fintype.card F = p ^ k)
    (hp2 : p ≠ 2) (hq : 7 ≤ p ^ k) {X : Subgroup PGL(2, F)}
    (hpow : ∀ x ∈ X, x ^ 3 = 1 ∨ x ^ 4 = 1 ∨ x ^ 5 = 1) {u g : PGL(2, F)}
    (hu : u ∈ X) (hu1 : u ≠ 1) (hup : u ^ p = 1)
    (hg : g ∈ X) (hgen : ∀ j, tauPGL g ^ p ^ j = tauPGL g → k ∣ j)
    (h9 : p ^ k = 9 → tauPGL g ^ 2 - 3 * tauPGL g + 1 ≠ 0) : False := by
  have hk : k ≠ 0 := by rintro rfl; simp at hq
  have hpF : ringChar F = p := PSL2.ringChar_eq_of_card hF hk
  have : CharP F p := ringChar.of_eq hpF
  have hup' : orderOf u = p := orderOf_eq_prime hup hu1
  have hp35 : p = 3 ∨ p = 5 := by
    have h2 := hp.out.two_le
    rcases hpow u hu with h | h | h <;> have hd := hup' ▸ orderOf_dvd_of_pow_eq_one h <;>
      have := Nat.le_of_dvd (by norm_num) hd <;> interval_cases p <;>
      first | exact Or.inl rfl | exact Or.inr rfl | exact absurd rfl hp2 |
        exact absurd hp.out (by norm_num)
  have hk1 : ¬ k ∣ 1 := by
    intro h
    obtain rfl : k = 1 := Nat.dvd_one.mp h
    rcases hp35 with rfl | rfl <;> norm_num at hq
  have hfr : ∀ j, (orderOf g ∣ p ∨ orderOf g ∣ p ^ j - 1 ∨ orderOf g ∣ p ^ j + 1) → k ∣ j :=
    fun j h => hgen j (tauPGL_pow_eq_of_orderOf g j h)
  rcases hpow g hg with h | h | h
  · have ho := orderOf_dvd_of_pow_eq_one h
    apply hk1; apply hfr 1
    rcases hp35 with rfl | rfl
    · exact Or.inl ho
    · exact Or.inr (Or.inr (ho.trans (by norm_num)))
  · have ho := orderOf_dvd_of_pow_eq_one h
    apply hk1; apply hfr 1
    rcases hp35 with rfl | rfl
    · exact Or.inr (Or.inr (ho.trans (by norm_num)))
    · exact Or.inr (Or.inl (ho.trans (by norm_num)))
  · have ho := orderOf_dvd_of_pow_eq_one h
    rcases hp35 with rfl | rfl
    · have hk2 : k ∣ 2 := hfr 2 (Or.inr (Or.inr (ho.trans (by norm_num))))
      have hk' : k = 2 := by
        rcases (Nat.dvd_prime Nat.prime_two).mp hk2 with h' | h'
        · exact (hk1 (by rw [h'])).elim
        · exact h'
      by_cases hg1 : g = 1
      · apply hk1; apply hfr 1; left; rw [hg1, orderOf_one]; exact one_dvd _
      obtain ⟨A, rfl⟩ := Matrix.ProjGenLinGroup.mk_surjective g
      apply h9 (by rw [hk']; norm_num)
      rw [tauPGL_mk]
      exact tau_of_pow_five (notMem_range_scalar_of_mk_ne_one hg1) A.det_ne_zero
        (pow_mem_range_scalar_of_mk_pow h)
    · apply hk1; apply hfr 1; exact Or.inl ho

/-- **Lemma B** (abstract `PGL₂` form). Let `|F| = q = p^k ≥ 7`, `p`
odd, and let `X ≤ PGL₂(F)` contain two distinct commuting nontrivial involutions `a, b`, a
nontrivial `u` with `u^p = 1`, and `g` with `τ(g)^{p^j} = τ(g) → k ∣ j` (`τ = tr²/det`) and, if
`q = 9`, `τ(g)² - 3τ(g) + 1 ≠ 0`. Then `[PGL₂(F) : X] ≤ 2`. -/
theorem index_le_two_of_gens {p k : ℕ} [hp : Fact p.Prime] (hF : Fintype.card F = p ^ k)
    (hp2 : p ≠ 2) (hq : 7 ≤ p ^ k) {X : Subgroup PGL(2, F)}
    {a b u g : PGL(2, F)} (ha : a ∈ X) (hb : b ∈ X) (ha1 : a ≠ 1) (hb1 : b ≠ 1) (hab : a ≠ b)
    (ha2 : a ^ 2 = 1) (hb2 : b ^ 2 = 1) (hcomm : a * b = b * a)
    (hu : u ∈ X) (hu1 : u ≠ 1) (hup : u ^ p = 1)
    (hg : g ∈ X) (hgen : ∀ j, tauPGL g ^ p ^ j = tauPGL g → k ∣ j)
    (h9 : p ^ k = 9 → tauPGL g ^ 2 - 3 * tauPGL g + 1 ≠ 0) :
    X.index ≤ 2 := by
  classical
  have hk : k ≠ 0 := by rintro rfl; simp at hq
  have hpF : ringChar F = p := PSL2.ringChar_eq_of_card hF hk
  have : CharP F p := ringChar.of_eq hpF
  have h2F : ringChar F ≠ 2 := hpF ▸ hp2
  have hq3 : 3 ≤ Fintype.card F := by rw [hF]; omega
  have hup' : orderOf u = p := orderOf_eq_prime hup hu1
  rcases dickson_conj hF (by omega) X with ⟨c, hc⟩ | ⟨c, hc⟩ | ⟨c, hc⟩ | hA4 | hS4 | hA5 |
      ⟨j, hj1, hjk, hH⟩
  · exact (not_le_conj_borel_of_klein h2F ha hb ha1 hb1 hab ha2 hb2 hcomm c hc).elim
  · have := orderOf_dvd_of_le_map_conj hc hu
    rw [hup', card_monomial hq3, hF] at this
    exact (not_dvd_two_mul_pow_sub_one hp.out hp2 hk this).elim
  · have := orderOf_dvd_of_le_map_conj hc hu
    rw [hup', card_nsNormalizer, hF] at this
    exact (not_dvd_two_mul_pow_add_one hp.out hp2 hk this).elim
  · exact (not_exceptional_of_gens hF hp2 hq (fun x hx => pow_mem_exceptional (Or.inl hA4) hx)
      hu hu1 hup hg hgen h9).elim
  · exact (not_exceptional_of_gens hF hp2 hq
      (fun x hx => pow_mem_exceptional (Or.inr (Or.inl hS4)) hx) hu hu1 hup hg hgen h9).elim
  · exact (not_exceptional_of_gens hF hp2 hq
      (fun x hx => pow_mem_exceptional (Or.inr (Or.inr hA5)) hx) hu hu1 hup hg hgen h9).elim
  · have hj0 : j ≠ 0 := by omega
    have hord := orderOf_dvd_of_dickson hj1 hH ⟨g, hg⟩
    rw [Subgroup.orderOf_mk] at hord
    have hkj : k ∣ j := hgen j (tauPGL_pow_eq_of_orderOf g j hord)
    obtain rfl : j = k := Nat.dvd_antisymm hjk hkj
    have hidx := X.card_mul_index
    rw [PGLTwo.card_PGL, hF, ← pow_mul, mul_comm j 2] at hidx
    rcases hH with ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩
    · have hL := PSL2.card_PSL_galois p j hj0
      rw [← Nat.card_congr e.toEquiv] at hL
      have : X.index = Nat.gcd 2 (p ^ j - 1) :=
        Nat.eq_of_mul_eq_mul_left Nat.card_pos (hidx.trans hL.symm)
      rw [this]; exact Nat.le_of_dvd (by norm_num) (Nat.gcd_dvd_left _ _)
    · let := Fintype.ofFinite (GaloisField p j)
      have hG := PGLTwo.card_PGL (F := GaloisField p j)
      rw [← Nat.card_congr e.toEquiv, ← Nat.card_eq_fintype_card, GaloisField.card p j hj0,
        ← pow_mul, mul_comm j 2] at hG
      have : X.index = 1 :=
        Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := X)) (by rw [hidx, mul_one, hG])
      omega

/-- Under the hypotheses of `index_le_two_of_gens`, `X` contains every square of `PGL₂(F)`. -/
theorem sq_mem_of_gens {p k : ℕ} [Fact p.Prime] (hF : Fintype.card F = p ^ k)
    (hp2 : p ≠ 2) (hq : 7 ≤ p ^ k) {X : Subgroup PGL(2, F)}
    {a b u g : PGL(2, F)} (ha : a ∈ X) (hb : b ∈ X) (ha1 : a ≠ 1) (hb1 : b ≠ 1) (hab : a ≠ b)
    (ha2 : a ^ 2 = 1) (hb2 : b ^ 2 = 1) (hcomm : a * b = b * a)
    (hu : u ∈ X) (hu1 : u ≠ 1) (hup : u ^ p = 1)
    (hg : g ∈ X) (hgen : ∀ j, tauPGL g ^ p ^ j = tauPGL g → k ∣ j)
    (h9 : p ^ k = 9 → tauPGL g ^ 2 - 3 * tauPGL g + 1 ≠ 0) (x : PGL(2, F)) : x ^ 2 ∈ X := by
  have h := index_le_two_of_gens hF hp2 hq ha hb ha1 hb1 hab ha2 hb2 hcomm hu hu1 hup hg hgen h9
  have h0 : X.index ≠ 0 := Subgroup.index_ne_zero_of_finite
  rcases (by omega : X.index = 1 ∨ X.index = 2) with hi | hi
  · rw [Subgroup.index_eq_one.mp hi]; exact Subgroup.mem_top _
  · rw [sq]; exact Subgroup.mul_self_mem_of_index_two hi x

end Field

end CDCompact.U3FourInv

end
