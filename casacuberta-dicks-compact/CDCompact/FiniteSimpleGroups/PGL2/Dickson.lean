/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PGL2.Nonsplit

/-!
# Dickson's theorem for `PGL₂(q)`, conjugacy form

* `PGLTwo.emb : PGL₂(F) ↪ PSL₂(E)`, `E = 𝔽_{q²}`: every determinant becomes a square in `E`
  (`X² - d` has a root in `E`), so `PGL₂(F) → PGL₂(E)` lands in the image of `PSL₂(E)`;
* `PGLTwo.exists_fixed_of_isPGroup`, `PGLTwo.exists_le_conj_borel_of_normal_pGroup`: a
  `p`-subgroup fixes a point of `P¹(F)`, and a subgroup normalizing a nontrivial `p`-subgroup lies
  in a conjugate of `B`;
* **`PGLTwo.dickson_conj`**: every subgroup of `PGL₂(q)`, `q = p^k ≥ 4`, lies in a conjugate of
  `B`, `N` or `Np`, or is isomorphic to `A₄`, `S₄`, `A₅`, `PSL₂(p^j)` or `PGL₂(p^j)` with
  `1 ≤ j ∣ k`. Proof: the vendored isomorphism-type list `dickson_psl2_subgroup_list` for the image
  in `PSL₂(q²)`, converted back to `PGL₂(q)` as in `PSL2.dickson_conj`; a subgroup `≅ PSL₂(p^m)`
  with `m ∣ 2k` has `m ∣ k` by orders (`gcd(p^{2m}-1, p^{2k}-1) = p^m - 1` otherwise).
-/

open Matrix MulAction OnePoint
open CFSG.Glauberman.Dickson
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PGLTwo

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

local notation "ι" => algebraMap F (PSL2.nsE F)

/-! ### Fixed points -/

theorem exists_le_conj_borel_of_fixed {H : Subgroup PGL(2, F)} {x : OnePoint F}
    (hx : ∀ h ∈ H, h • x = x) : ∃ g : PGL(2, F), H ≤ (borel F).map (MulAut.conj g).toMonoidHom := by
  obtain ⟨g, hg⟩ := exists_smul_infty x
  refine ⟨g, ?_⟩
  rw [conj_borel, hg]
  exact fun h hh => hx h hh

/-- A `p`-subgroup of `PGL₂(q)` fixes a point of `P¹(F)`. -/
theorem exists_fixed_of_isPGroup {H : Subgroup PGL(2, F)} (hH : IsPGroup (ringChar F) H) :
    ∃ x : OnePoint F, ∀ h ∈ H, h • x = x := by
  have : Fact (ringChar F).Prime := ⟨CharP.char_is_prime F (ringChar F)⟩
  have hmod := hH.card_modEq_card_fixedPoints (OnePoint F)
  by_cases hne : (MulAction.fixedPoints H (OnePoint F)).Nonempty
  · obtain ⟨x, hx⟩ := hne
    exact ⟨x, fun h hh => hx ⟨h, hh⟩⟩
  · rw [Set.not_nonempty_iff_eq_empty] at hne
    have h0 : Nat.card (MulAction.fixedPoints H (OnePoint F)) = 0 := by
      rw [hne]; simp
    rw [h0] at hmod
    have h1 := PSL2.card_onePoint_modEq (F := F)
    have := (h1.symm.trans hmod)
    have hp1 := (CharP.char_is_prime F (ringChar F)).one_lt
    rw [Nat.ModEq, Nat.zero_mod, Nat.mod_eq_of_lt hp1] at this
    exact absurd this one_ne_zero

/-- A subgroup of order divisible by `p` fixes at most one point. -/
theorem eq_of_fix_of_dvd_card {H : Subgroup PGL(2, F)} (hp : ringChar F ∣ Nat.card H)
    {x y : OnePoint F} (hx : H ≤ stabilizer PGL(2, F) x) (hy : H ≤ stabilizer PGL(2, F) y) :
    x = y := by
  by_contra hxy
  obtain ⟨k, hk⟩ := exists_stab_inf_stab hxy
  have hle : H ≤ (splitTorus F).map (MulAut.conj k).toMonoidHom := hk ▸ le_inf hx hy
  have h1 := hp.trans (dvd_card_sub_one_of_le_conj_splitTorus hle)
  have h2 := ringChar_dvd_card (F := F)
  have hq : 1 ≤ Fintype.card F := Fintype.card_pos
  have h3 := Nat.dvd_sub h2 h1
  rw [Nat.sub_sub_self hq] at h3
  exact CharP.ringChar_ne_one (Nat.dvd_one.mp h3)

/-- A subgroup normalizing a `p`-subgroup of order divisible by `p` lies in a conjugate of `B`. -/
theorem exists_le_conj_borel_of_normal_pGroup {H E : Subgroup PGL(2, F)}
    (hE : IsPGroup (ringChar F) E) (hpE : ringChar F ∣ Nat.card E)
    (hHE : ∀ h ∈ H, ∀ e ∈ E, h * e * h⁻¹ ∈ E) :
    ∃ g : PGL(2, F), H ≤ (borel F).map (MulAut.conj g).toMonoidHom := by
  obtain ⟨x, hx⟩ := exists_fixed_of_isPGroup hE
  refine exists_le_conj_borel_of_fixed (x := x) fun h hh => ?_
  have hEy : E ≤ MulAction.stabilizer PGL(2, F) (h • x) := by
    intro e he
    show e • h • x = h • x
    have := hx _ (hHE _ (H.inv_mem hh) e he)
    rw [inv_inv, mul_smul, mul_smul, inv_smul_eq_iff] at this
    exact this
  exact (eq_of_fix_of_dvd_card hpE (fun e he => hx e he) hEy).symm

/-! ### `PGL₂(F) ↪ PSL₂(E)` -/

theorem toE_mem_range (x : PGL(2, F)) :
    toE F x ∈ (h826_pslToPGL (K := PSL2.nsE F)).range := by
  obtain ⟨A, rfl⟩ := Matrix.ProjGenLinGroup.mk_surjective x
  obtain ⟨s, hs⟩ := PSL2.exists_root_quadratic (F := F) (c := 1) (e := 0)
    (f := -(A : Matrix (Fin 2) (Fin 2) F).det) one_ne_zero
  have hs2 : s ^ 2 = ι (A : Matrix (Fin 2) (Fin 2) F).det := by
    simp only [map_one, one_mul, map_zero, zero_mul, add_zero, map_neg] at hs
    linear_combination hs
  have hs0 : s ≠ 0 := by
    rintro rfl
    rw [zero_pow two_ne_zero, eq_comm, map_eq_zero_iff _ (algebraMap F _).injective] at hs2
    exact A.det_ne_zero hs2
  set M : Matrix (Fin 2) (Fin 2) (PSL2.nsE F) :=
    s⁻¹ • (Matrix.GeneralLinearGroup.map (algebraMap F (PSL2.nsE F)) A :
      Matrix (Fin 2) (Fin 2) (PSL2.nsE F))
  have hdet : (Matrix.GeneralLinearGroup.map (algebraMap F (PSL2.nsE F)) A :
      Matrix (Fin 2) (Fin 2) (PSL2.nsE F)).det = ι (A : Matrix (Fin 2) (Fin 2) F).det := by
    rw [RingHom.map_det]; rfl
  have hM : M.det = 1 := by
    rw [Matrix.det_smul, Fintype.card_fin, hdet, ← hs2, inv_pow,
      inv_mul_cancel₀ (pow_ne_zero 2 hs0)]
  let B : SL(2, PSL2.nsE F) := ⟨M, hM⟩
  refine ⟨QuotientGroup.mk' _ B, ?_⟩
  rw [h826_pslToPGL_mk B, toE_mk, Matrix.ProjGenLinGroup.mk_eq_mk_iff]
  refine ⟨Units.mk0 s hs0, ?_⟩
  apply Matrix.GeneralLinearGroup.ext
  intro i j
  rw [Matrix.GeneralLinearGroup.coe_mul, Matrix.GeneralLinearGroup.coe_scalar,
    Matrix.scalar_apply, Matrix.mul_diagonal]
  show (s⁻¹ • (Matrix.GeneralLinearGroup.map (algebraMap F (PSL2.nsE F)) A :
      Matrix (Fin 2) (Fin 2) (PSL2.nsE F))) i j * ((Units.mk0 s hs0 : (PSL2.nsE F)ˣ) : PSL2.nsE F) = _
  rw [Matrix.smul_apply, smul_eq_mul, Units.val_mk0, mul_comm, ← mul_assoc, mul_inv_cancel₀ hs0,
    one_mul]

variable (F) in
/-- **`PGL₂(F) ↪ PSL₂(E)`**, `E = 𝔽_{q²}`. -/
def emb : PGL(2, F) →* PSL(2, PSL2.nsE F) :=
  (MonoidHom.ofInjective (h826_pslToPGL_injective (K := PSL2.nsE F))).symm.toMonoidHom.comp
    ((toE F).codRestrict _ toE_mem_range)

theorem emb_injective : Function.Injective (emb F) := by
  intro x y h
  apply toE_injective
  have h' := congrArg (MonoidHom.ofInjective (h826_pslToPGL_injective (K := PSL2.nsE F))) h
  simp only [emb, MonoidHom.coe_comp, Function.comp_apply, MulEquiv.coe_toMonoidHom,
    MulEquiv.apply_symm_apply] at h'
  exact congrArg Subtype.val h'

theorem natCard_nsE : Nat.card (PSL2.nsE F) = Fintype.card F ^ 2 := by
  haveI : Module.Finite F (PSL2.nsE F) :=
    (AdjoinRoot.powerBasis (PSL2.nsPoly_monic F).ne_zero).finite
  haveI : Finite (PSL2.nsE F) := Module.finite_of_finite F
  letI := Fintype.ofFinite (PSL2.nsE F)
  rw [Nat.card_eq_fintype_card, Module.card_eq_pow_finrank (K := F), PSL2.finrank_nsE]

/-! ### Orders -/

/-- `L₂(p^m)` with `m ∣ 2k` embeds in `PGL₂(p^k)` only if `m ∣ k`. -/
theorem dvd_of_card_psl_dvd {p m k : ℕ} (hp : p.Prime) (hm : m ∣ 2 * k) (hm0 : m ≠ 0)
    (h : p ^ m * (p ^ (2 * m) - 1) ∣ 2 * (p ^ k * (p ^ (2 * k) - 1))) : m ∣ k := by
  by_contra hmk
  have hk0 : k ≠ 0 := by rintro rfl; exact hmk (dvd_zero m)
  -- `gcd(m, k) = m / 2`
  set g := Nat.gcd m k with hg
  have hgm : g ∣ m := Nat.gcd_dvd_left m k
  have hmg : m ∣ 2 * g := by
    rw [hg, ← Nat.gcd_mul_left]
    exact Nat.dvd_gcd (dvd_mul_left m 2) hm
  obtain ⟨t, ht⟩ := hgm
  have hg0 : g ≠ 0 := fun h0 => hm0 (by rw [ht, h0, zero_mul])
  have ht2 : t = 2 := by
    obtain ⟨u, hu⟩ := hmg
    have : t * u = 2 := by
      have h' : g * 2 = g * (t * u) := by rw [mul_comm g 2, hu, ht]; ring
      exact (Nat.eq_of_mul_eq_mul_left (Nat.pos_of_ne_zero hg0) h').symm
    have htu : t ∣ 2 := ⟨u, this.symm⟩
    rcases (Nat.dvd_prime Nat.prime_two).mp htu with h1 | h1
    · exfalso
      apply hmk
      rw [ht, h1, mul_one, hg]
      exact Nat.gcd_dvd_right m k
    · exact h1
  have hgcd : Nat.gcd (2 * m) (2 * k) = m := by
    rw [Nat.gcd_mul_left, ← hg, ht, ht2, mul_comm]
  -- `p^{2m} - 1 ∣ 2 (p^m - 1)`
  have hcop : Nat.Coprime (p ^ (2 * m) - 1) (p ^ m) :=
    (PSL2.coprime_pow_pow_sub_one hp hm0 (by omega)).symm
  have h1 : p ^ (2 * m) - 1 ∣ 2 * (p ^ k * (p ^ (2 * k) - 1)) :=
    (dvd_mul_left _ _).trans h
  have h2 : p ^ (2 * m) - 1 ∣ 2 * (p ^ (2 * k) - 1) := by
    have hcop' : Nat.Coprime (p ^ (2 * m) - 1) (p ^ k) :=
      (PSL2.coprime_pow_pow_sub_one hp hk0 (by omega)).symm
    rw [show 2 * (p ^ k * (p ^ (2 * k) - 1)) = p ^ k * (2 * (p ^ (2 * k) - 1)) by ring] at h1
    exact hcop'.dvd_of_dvd_mul_left h1
  have h3 : p ^ (2 * m) - 1 ∣ 2 * (p ^ m - 1) := by
    have := Nat.dvd_gcd (dvd_mul_left (p ^ (2 * m) - 1) 2) h2
    rwa [Nat.gcd_mul_left, Nat.pow_sub_one_gcd_pow_sub_one, hgcd] at this
  have hp2 : 2 ≤ p ^ m := (Nat.one_lt_pow hm0 hp.one_lt)
  have hfac : p ^ (2 * m) - 1 = (p ^ m - 1) * (p ^ m + 1) := by
    rw [mul_comm 2 m, pow_mul, PSL2.sq_sub_one_eq]
  have hpos : 0 < 2 * (p ^ m - 1) := by omega
  have := Nat.le_of_dvd hpos h3
  rw [hfac] at this
  have h4 : (p ^ m - 1) * (p ^ m + 1) ≤ (p ^ m - 1) * 2 := by linarith
  have h5 := Nat.le_of_mul_le_mul_left h4 (by omega)
  omega

/-! ### Dickson's theorem -/

/-- **Dickson's theorem for `PGL₂(q)`, conjugacy form**: every subgroup of `PGL₂(q)`,
`q = p^k ≥ 4`, lies in a conjugate of `B`, `N` or `Np`, or is isomorphic to `A₄`, `S₄`, `A₅`,
`PSL₂(p^j)` or `PGL₂(p^j)` with `1 ≤ j ∣ k`. -/
theorem dickson_conj {p k : ℕ} [hp : Fact p.Prime] (hF : Fintype.card F = p ^ k)
    (hq : 4 ≤ p ^ k) (H : Subgroup PGL(2, F)) :
    (∃ g : PGL(2, F), H ≤ (borel F).map (MulAut.conj g).toMonoidHom) ∨
    (∃ g : PGL(2, F), H ≤ (monomial F).map (MulAut.conj g).toMonoidHom) ∨
    (∃ g : PGL(2, F), H ≤ (nsNormalizer F).map (MulAut.conj g).toMonoidHom) ∨
    Nonempty (H ≃* alternatingGroup (Fin 4)) ∨ Nonempty (H ≃* Equiv.Perm (Fin 4)) ∨
    Nonempty (H ≃* alternatingGroup (Fin 5)) ∨
    ∃ j, 1 ≤ j ∧ j ∣ k ∧
      (Nonempty (H ≃* PSL(2, GaloisField p j)) ∨
        Nonempty (H ≃* Matrix.ProjGenLinGroup (Fin 2) (GaloisField p j))) := by
  classical
  have hk : k ≠ 0 := by rintro rfl; simp at hq
  have hpF : ringChar F = p := PSL2.ringChar_eq_of_card hF hk
  have hq3 : 3 ≤ Fintype.card F := by rw [hF]; omega
  have hEn : Nat.card (PSL2.nsE F) = p ^ (2 * k) := by
    rw [natCard_nsE, hF, ← pow_mul, mul_comm]
  haveI : Module.Finite F (PSL2.nsE F) :=
    (AdjoinRoot.powerBasis (PSL2.nsPoly_monic F).ne_zero).finite
  haveI : Finite (PSL2.nsE F) := Module.finite_of_finite F
  set Hm := H.map (emb F)
  let e : H ≃* Hm := H.equivMapOfInjective (emb F) emb_injective
  have hcard : Nat.card H = Nat.card Hm := Nat.card_congr e.toEquiv
  have hcopz : ∀ z : ℕ, (z ∣ (p ^ (2 * k) + 1) / Nat.gcd 2 (p ^ (2 * k) - 1) ∨
      z ∣ (p ^ (2 * k) - 1) / Nat.gcd 2 (p ^ (2 * k) - 1)) → Nat.Coprime z p := by
    intro z hz
    rw [Nat.coprime_comm, hp.out.coprime_iff_not_dvd]
    intro hpz
    have hp2k : p ∣ p ^ (2 * k) := dvd_pow_self p (by omega)
    have h1 : 1 < p ^ (2 * k) := Nat.one_lt_pow (by omega) hp.out.one_lt
    have hg : Nat.gcd 2 (p ^ (2 * k) - 1) ∣ p ^ (2 * k) + 1 := by
      have := Nat.dvd_add (Nat.gcd_dvd_right 2 (p ^ (2 * k) - 1))
        (Nat.gcd_dvd_left 2 (p ^ (2 * k) - 1))
      rwa [show p ^ (2 * k) - 1 + 2 = p ^ (2 * k) + 1 by omega] at this
    rcases hz with hz | hz
    · have hz' := hpz.trans (hz.trans (Nat.div_dvd_of_dvd hg))
      have := (Nat.dvd_add_right hp2k).mp hz'
      exact hp.out.one_lt.ne' (Nat.dvd_one.mp this)
    · have hz' := hpz.trans (hz.trans (Nat.div_dvd_of_dvd (Nat.gcd_dvd_right _ _)))
      have := Nat.dvd_sub hp2k hz'
      rw [Nat.sub_sub_self h1.le] at this
      exact hp.out.one_lt.ne' (Nat.dvd_one.mp this)
  rcases dickson_psl2_subgroup_list hEn Hm with
    ⟨m, -, hmc, hel⟩ | ⟨z, -, -, hcyc⟩ | ⟨z, hz2, hz, ⟨eD⟩⟩ | ⟨-, ⟨eA4⟩⟩ | ⟨-, ⟨eS4⟩⟩ |
      ⟨-, ⟨eA5⟩⟩ | ⟨m, t, hm1, -, -, -, E, C, hE, hEel, hEcard, -⟩ | ⟨m, hmf, ⟨eL⟩⟩ |
      ⟨m, hmf, ⟨eG⟩⟩
  · -- elementary abelian `p`-group
    left
    have hP : IsPGroup p Hm := IsPGroup.of_card hmc
    obtain ⟨x, hx⟩ := exists_fixed_of_isPGroup (hpF ▸ hP.of_equiv e.symm)
    exact exists_le_conj_borel_of_fixed hx
  · -- cyclic
    haveI : IsCyclic H := isCyclic_of_surjective e.symm.toMonoidHom e.symm.surjective
    obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := H)
    rcases fixes_or_mem_conj_nsTorus (g : PGL(2, F)) with ⟨x, hx⟩ | ⟨y, hy⟩
    · left
      exact exists_le_conj_borel_of_fixed (x := x) fun h hh => Subgroup.le_of_forall_mem_zpowers
        (K := MulAction.stabilizer PGL(2, F) x) hg hx hh
    · right; right; left
      exact ⟨y, Subgroup.le_of_forall_mem_zpowers hg (Subgroup.map_mono nsTorus_le_nsNormalizer hy)⟩
  · -- dihedral
    obtain ⟨r, hr, hHr⟩ := PSL2.exists_rotation_of_dihedral (e.trans eD)
    have hr1 : r ≠ 1 := by
      rintro rfl; rw [orderOf_one] at hr; omega
    have hcop : Nat.Coprime (orderOf r) (ringChar F) := by
      rw [hr, hpF]; exact hcopz z hz
    rcases normalizer_le_conj_of_cyclic hq3 hr1 hcop with ⟨g, hg⟩ | ⟨g, hg⟩
    · exact Or.inr (Or.inl ⟨g, hHr.trans hg⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨g, hHr.trans hg⟩))
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨e.trans eA4⟩)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨e.trans eS4⟩))))
  · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨e.trans eA5⟩)))))
  · -- `E ⋊ C`: a normal `p`-subgroup
    left
    set Q : Subgroup H := E.comap e.toMonoidHom
    have hQn : Q.Normal := hE.comap _
    have hQmap : Q.map e.toMonoidHom = E :=
      Subgroup.map_comap_eq_self_of_surjective e.surjective E
    have hQcard : Nat.card Q = p ^ m := by
      rw [← hEcard, ← hQmap, Subgroup.card_map_of_injective e.injective]
    set P := Q.map H.subtype
    have hP : Nat.card P = p ^ m := by
      rw [Subgroup.card_map_of_injective H.subtype_injective, hQcard]
    refine exists_le_conj_borel_of_normal_pGroup (E := P)
      (hpF ▸ IsPGroup.of_card hP) (by rw [hP, hpF]; exact dvd_pow_self p (by omega)) ?_
    rintro h hh _ ⟨e0, he0, rfl⟩
    exact ⟨⟨h, hh⟩ * e0 * ⟨h, hh⟩⁻¹, hQn.conj_mem e0 he0 _, rfl⟩
  · -- `PSL₂(p^m)`, `m ∣ 2k`
    right; right; right; right; right; right
    have hm0 : m ≠ 0 := by rintro rfl; exact (by omega : 2 * k ≠ 0) (zero_dvd_iff.mp hmf)
    refine ⟨m, Nat.one_le_iff_ne_zero.mpr hm0, ?_, Or.inl ⟨e.trans eL⟩⟩
    apply dvd_of_card_psl_dvd hp.out hmf hm0
    have hL := PSL2.card_PSL_galois p m hm0
    have hG := card_PGL (F := F)
    have hdvd : Nat.card H ∣ Nat.card PGL(2, F) := Subgroup.card_subgroup_dvd_card H
    rw [hcard, Nat.card_congr eL.toEquiv] at hdvd
    rw [hG, hF, ← pow_mul, mul_comm k 2] at hdvd
    calc p ^ m * (p ^ (2 * m) - 1) = Nat.card (PSL(2, GaloisField p m)) * Nat.gcd 2 (p ^ m - 1) :=
          hL.symm
      _ ∣ (p ^ k * (p ^ (2 * k) - 1)) * 2 := Nat.mul_dvd_mul hdvd (Nat.gcd_dvd_left _ _)
      _ = 2 * (p ^ k * (p ^ (2 * k) - 1)) := mul_comm _ _
  · -- `PGL₂(p^m)`, `2m ∣ 2k`
    right; right; right; right; right; right
    have hmk : m ∣ k := Nat.dvd_of_mul_dvd_mul_left (by norm_num) hmf
    have hm0 : m ≠ 0 := by rintro rfl; exact hk (zero_dvd_iff.mp hmk)
    exact ⟨m, Nat.one_le_iff_ne_zero.mpr hm0, hmk, Or.inr ⟨e.trans eG⟩⟩

end PGLTwo

end
