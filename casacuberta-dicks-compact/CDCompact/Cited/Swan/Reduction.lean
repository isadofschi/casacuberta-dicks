/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Swan's theorem: the final arithmetic step (CRT and determinant trick)

Let `G` be a finite group, `R = ℤ[G]` and `P` an `R`-module.
We assume

* (A) `P` is `ℤ`-free of finite rank `r * |G|` and there is an injective `R`-linear
  `g : Rʳ → P`;
* (B) for every prime `p` there is an `R`-linear `f_p : Rʳ → P` which is surjective modulo `p`
  (`P = f_p(Rʳ) + pP`).

Then for every `n > 0` there is a free `R`-submodule `F ⊆ P` with `P/F` finite of order coprime
to `n` (`CDCompact.Swan.of_ratFree_of_modP`).

Proof: combine the `f_p` (`p ∣ n`) into one `f` by Chinese remainder (`exists_surjMod_of_forall`);
by the determinant trick (`exists_injective_add_smul`) some `f + m k g` is injective, where
`m = ∏ p`; it stays surjective mod `p`; its range is free, of finite index, and the quotient is
`p`-divisible and finite, hence has no `p`-torsion.
-/

open Matrix

namespace CDCompact.Swan

/-- Matrix form of the determinant trick: `det (A + m k B) ≠ 0` for some `k`, if `det B ≠ 0`. -/
lemma exists_det_ne_zero_add_smul {N : ℕ} (A B : Matrix (Fin N) (Fin N) ℤ) (hB : B.det ≠ 0)
    (m : ℤ) (hm : m ≠ 0) : ∃ k : ℤ, (A + (m * k) • B).det ≠ 0 := by
  by_contra hcon
  push_neg at hcon
  let φ := Int.castRingHom ℚ
  have hB' : (φ.mapMatrix B).det ≠ 0 := by
    rw [← RingHom.map_det]; simpa [φ] using hB
  have hunit : IsUnit (φ.mapMatrix B).det := isUnit_iff_ne_zero.mpr hB'
  set B' := φ.mapMatrix B with hB'def
  set A' := φ.mapMatrix A with hA'def
  set C := B'⁻¹ * A' with hC
  have key : ∀ k : ℤ,
      (Matrix.scalar (Fin N) (((m * k : ℤ) : ℚ)) - (-C)).det = 0 := by
    intro k
    have h0 := hcon k
    have h1 : B' * (C + Matrix.scalar (Fin N) (((m * k : ℤ) : ℚ))) =
        φ.mapMatrix (A + (m * k) • B) := by
      have hs : B' * Matrix.scalar (Fin N) (((m * k : ℤ) : ℚ)) = (((m * k : ℤ) : ℚ)) • B' := by
        ext i j
        simp [Matrix.scalar_apply, Matrix.mul_diagonal]
        ring
      rw [mul_add, hC, ← mul_assoc, Matrix.mul_nonsing_inv _ hunit, one_mul, hs, map_add,
        map_zsmul, Int.cast_smul_eq_zsmul ℚ]
    have h2 : (φ.mapMatrix (A + (m * k) • B)).det = 0 := by
      rw [← RingHom.map_det, h0, map_zero]
    rw [← h1, Matrix.det_mul] at h2
    rw [sub_neg_eq_add, add_comm]
    exact (mul_eq_zero.mp h2).resolve_left hB'
  have hinf : Set.Infinite {x : ℚ | (-C).charpoly.IsRoot x} := by
    refine Set.infinite_of_injective_forall_mem (f := fun k : ℤ => (((m * k : ℤ) : ℚ))) ?_ ?_
    · intro a b hab
      simp only [Int.cast_mul] at hab
      have : (m : ℚ) ≠ 0 := by exact_mod_cast hm
      exact_mod_cast mul_left_cancel₀ this hab
    · intro k
      simp only [Set.mem_setOf_eq, Polynomial.IsRoot, Matrix.eval_charpoly]
      exact key k
  exact (Matrix.charpoly_monic (-C)).ne_zero (Polynomial.eq_zero_of_infinite_isRoot _ hinf)

/-- The determinant trick for `ℤ`-lattices of equal rank. -/
lemma exists_injective_add_smul {E P : Type*} [AddCommGroup E] [AddCommGroup P]
    [Module.Free ℤ E] [Module.Finite ℤ E] [Module.Free ℤ P] [Module.Finite ℤ P]
    (h : Module.finrank ℤ E = Module.finrank ℤ P) (f g : E →ₗ[ℤ] P)
    (hg : Function.Injective g) (m : ℤ) (hm : m ≠ 0) :
    ∃ k : ℤ, Function.Injective (f + (m * k) • g) := by
  let bE := Module.finBasis ℤ E
  let bP := (Module.finBasis ℤ P).reindex (finCongr h.symm)
  have inj_iff : ∀ φ : E →ₗ[ℤ] P,
      Function.Injective φ ↔ (LinearMap.toMatrix bE bP φ).det ≠ 0 := by
    intro φ
    constructor
    · intro hφ hdet
      obtain ⟨v, hv, hMv⟩ := Matrix.exists_mulVec_eq_zero_iff.mpr hdet
      apply hv
      have hx := LinearMap.toMatrix_mulVec_repr bE bP φ (∑ i, v i • bE i)
      rw [bE.repr_sum_self, hMv] at hx
      have : φ (∑ i, v i • bE i) = 0 := by
        apply bP.repr.injective
        ext i
        simpa using (congrFun hx i).symm
      have h0 := hφ (this.trans (map_zero φ).symm)
      have h1 : ⇑(bE.repr (∑ i, v i • bE i)) = v := bE.repr_sum_self v
      rw [h0, map_zero] at h1
      funext i
      simpa using (congrFun h1 i).symm
    · intro hdet
      rw [injective_iff_map_eq_zero]
      intro x hx
      by_contra hx0
      apply hdet
      refine Matrix.exists_mulVec_eq_zero_iff.mp ⟨bE.repr x, ?_, ?_⟩
      · intro h0
        apply hx0
        apply bE.repr.injective
        ext i
        simpa using congrArg (fun w => w i) h0
      · rw [LinearMap.toMatrix_mulVec_repr, hx, map_zero]; rfl
  have hB : (LinearMap.toMatrix bE bP g).det ≠ 0 := (inj_iff g).mp hg
  obtain ⟨k, hk⟩ := exists_det_ne_zero_add_smul (LinearMap.toMatrix bE bP f)
    (LinearMap.toMatrix bE bP g) hB m hm
  refine ⟨k, (inj_iff _).mpr ?_⟩
  rwa [map_add, map_zsmul]


/-- `h` is surjective modulo `p`: `P = h(E) + pP`. -/
def SurjMod {E P : Type*} [AddCommGroup P] (p : ℤ) (h : E → P) : Prop :=
  ∀ y : P, ∃ (x : E) (z : P), h x + p • z = y

lemma surjMod_add_smul {R E P : Type*} [Ring R] [AddCommGroup E] [Module R E] [AddCommGroup P]
    [Module R P] {p c : ℤ} (hc : p ∣ c) {f : E →ₗ[R] P} (g : E →ₗ[R] P)
    (hf : SurjMod p f) : SurjMod p (f + c • g) := by
  intro y
  obtain ⟨x, z, hxz⟩ := hf y
  obtain ⟨d, rfl⟩ := hc
  refine ⟨x, z - d • g x, ?_⟩
  rw [← hxz]
  simp [smul_sub, smul_smul]

/-- Chinese remainder: maps that are surjective mod `p` for each `p ∈ S` can be merged. -/
lemma exists_surjMod_of_forall {R E P : Type*} [Ring R] [AddCommGroup E] [Module R E]
    [AddCommGroup P] [Module R P] (S : Finset ℕ) (hS : ∀ p ∈ S, p.Prime)
    (fp : ℕ → E →ₗ[R] P) (hfp : ∀ p ∈ S, SurjMod (p : ℤ) (fp p)) :
    ∃ f : E →ₗ[R] P, ∀ p ∈ S, SurjMod (p : ℤ) f := by
  have hex : ∀ p ∈ S, ∃ e : ℤ, (p : ℤ) ∣ e - 1 ∧ ∀ q ∈ S, q ≠ p → (q : ℤ) ∣ e := by
    intro p hp
    have hcop : IsCoprime (p : ℤ) (∏ q ∈ S.erase p, (q : ℤ)) := by
      apply IsCoprime.prod_right
      intro q hq
      have hq' := Finset.mem_erase.mp hq
      exact Nat.isCoprime_iff_coprime.mpr
        ((Nat.coprime_primes (hS p hp) (hS q hq'.2)).mpr (Ne.symm hq'.1))
    obtain ⟨a, b, hab⟩ := hcop
    refine ⟨b * ∏ q ∈ S.erase p, (q : ℤ), ⟨-a, by linear_combination hab⟩, fun q hq hqp => ?_⟩
    exact Dvd.dvd.mul_left (Finset.dvd_prod_of_mem (fun q : ℕ => (q : ℤ))
      (Finset.mem_erase.mpr ⟨hqp, hq⟩)) b
  choose! e he using hex
  refine ⟨∑ q ∈ S, e q • fp q, fun p hp y => ?_⟩
  obtain ⟨x, z, hxz⟩ := hfp p hp y
  have hdiff : ∀ q ∈ S, ∃ c : ℤ, e q - (if q = p then 1 else 0) = p * c := by
    intro q hq
    by_cases h : q = p
    · subst h
      obtain ⟨c, hc⟩ := (he q hq).1
      exact ⟨c, by simpa using hc⟩
    · obtain ⟨c, hc⟩ := (he q hq).2 p hp (Ne.symm h)
      exact ⟨c, by simp [h, hc]⟩
  choose! c hc using hdiff
  have hsum : ∑ q ∈ S, e q • fp q x =
      fp p x + (p : ℤ) • ∑ q ∈ S, c q • fp q x := by
    rw [Finset.smul_sum]
    have : ∀ q ∈ S, e q • fp q x =
        (if q = p then fp p x else 0) + (p : ℤ) • c q • fp q x := by
      intro q hq
      have h1 : e q = (if q = p then 1 else 0) + p * c q := by linarith [hc q hq]
      rw [h1, add_smul, smul_smul]
      split_ifs with h
      · subst h; simp
      · simp
    rw [Finset.sum_congr rfl this, Finset.sum_add_distrib, Finset.sum_ite_eq' S p, if_pos hp]
  have happ : (∑ q ∈ S, e q • fp q) x = ∑ q ∈ S, e q • fp q x := by
    simp [LinearMap.sum_apply]
  refine ⟨x, z - ∑ q ∈ S, c q • fp q x, ?_⟩
  rw [happ, hsum, smul_sub, ← hxz]
  abel


/-- **Swan, final arithmetic step.** Let `G` be finite and `P` a `ℤ[G]`-module which is
`ℤ`-free of rank `r * |G|`.

* (A) `g : ℤ[G]ʳ → P` is injective;
* (B) for every prime `p` there is an `R`-linear `f_p : ℤ[G]ʳ → P` with `P = f_p(ℤ[G]ʳ) + pP`
  (`SurjMod p f_p`).

Then for `n > 0` there is a free `ℤ[G]`-submodule `F ⊆ P` with `P/F` finite of order prime to
`n` (this is the body of `CDCompact.swan` for this `P`). -/
theorem of_ratFree_of_modP {G : Type} [Group G] [Finite G] (P : Type) [AddCommGroup P]
    [Module (MonoidAlgebra ℤ G) P] [Module.Free ℤ P] [Module.Finite ℤ P] (r : ℕ)
    (g : (Fin r → MonoidAlgebra ℤ G) →ₗ[MonoidAlgebra ℤ G] P) (hg : Function.Injective g)
    (hrank : Module.finrank ℤ P = r * Nat.card G)
    (hmod : ∀ p : ℕ, p.Prime →
      ∃ f : (Fin r → MonoidAlgebra ℤ G) →ₗ[MonoidAlgebra ℤ G] P, SurjMod (p : ℤ) f)
    (n : ℕ) (hn : 0 < n) :
    ∃ F : Submodule (MonoidAlgebra ℤ G) P,
      Module.Free (MonoidAlgebra ℤ G) F ∧ Finite (P ⧸ F) ∧ (Nat.card (P ⧸ F)).Coprime n := by
  classical
  let R := MonoidAlgebra ℤ G
  let E := Fin r → R
  have : Fintype G := Fintype.ofFinite G
  have : Module.Free ℤ R := Module.Free.of_equiv (MonoidAlgebra.coeffLinearEquiv ℤ).symm
  have : Module.Finite ℤ R := Module.Finite.equiv (MonoidAlgebra.coeffLinearEquiv ℤ).symm
  have hRrank : Module.finrank ℤ R = Nat.card G := by
    rw [(MonoidAlgebra.coeffLinearEquiv ℤ).finrank_eq, Module.finrank_finsupp_self,
      Nat.card_eq_fintype_card]
  have hE : Module.finrank ℤ E = Module.finrank ℤ P := by
    rw [hrank, Module.finrank_pi_fintype]
    simp [E, hRrank]
  -- primes dividing `n`, and their product
  set S := n.primeFactors with hSdef
  have hSprime : ∀ p ∈ S, p.Prime := fun p hp => Nat.prime_of_mem_primeFactors hp
  set m : ℤ := ∏ p ∈ S, (p : ℤ) with hmdef
  have hm : m ≠ 0 := Finset.prod_ne_zero_iff.mpr fun p hp => by
    exact_mod_cast (hSprime p hp).ne_zero
  have hex : ∀ p ∈ S, ∃ f : E →ₗ[R] P, SurjMod (p : ℤ) f := fun p hp => hmod p (hSprime p hp)
  choose! fp hfp using hex
  obtain ⟨f, hf⟩ := exists_surjMod_of_forall S hSprime fp hfp
  obtain ⟨k, hk⟩ := exists_injective_add_smul hE (f.restrictScalars ℤ) (g.restrictScalars ℤ) hg m hm
  let f' : E →ₗ[R] P := f + (m * k) • g
  have hcoe : (f'.restrictScalars ℤ) = f.restrictScalars ℤ + (m * k) • g.restrictScalars ℤ := by
    ext x; simp [f']
  have hinj : Function.Injective f' := by
    have : Function.Injective (f'.restrictScalars ℤ) := by rw [hcoe]; exact hk
    exact this
  have hf' : ∀ p ∈ S, SurjMod (p : ℤ) f' := fun p hp =>
    surjMod_add_smul (dvd_mul_of_dvd_left (Finset.dvd_prod_of_mem (fun q : ℕ => (q : ℤ)) hp) k) g
      (hf p hp)
  have hfinL : Finite (P ⧸ LinearMap.range (f'.restrictScalars ℤ)) := by
    apply Submodule.finiteQuotientOfFreeOfRankEq
    rw [← hE]
    exact (LinearEquiv.ofInjective (f'.restrictScalars ℤ) hinj).finrank_eq.symm
  have hfin : Finite (P ⧸ LinearMap.range f') := by
    have e := Submodule.Quotient.restrictScalarsEquiv (S := ℤ) (LinearMap.range f')
    have hr : (LinearMap.range f').restrictScalars ℤ = LinearMap.range (f'.restrictScalars ℤ) := by
      ext; simp
    rw [hr] at e
    exact Finite.of_equiv _ e.toEquiv
  refine ⟨LinearMap.range f', Module.Free.of_equiv (LinearEquiv.ofInjective f' hinj), hfin, ?_⟩
  have := hfin
  apply Nat.coprime_of_dvd
  intro p hp hpQ hpn
  have hpS : p ∈ S := Nat.mem_primeFactors.mpr ⟨hp, hpn, hn.ne'⟩
  have : Fact p.Prime := ⟨hp⟩
  have : Fintype (P ⧸ LinearMap.range f') := Fintype.ofFinite _
  have hsurj : Function.Surjective (fun q : P ⧸ LinearMap.range f' => p • q) := by
    intro q
    obtain ⟨y, rfl⟩ := Submodule.Quotient.mk_surjective _ q
    obtain ⟨x, z, hxz⟩ := hf' p hpS y
    refine ⟨Submodule.Quotient.mk z, ?_⟩
    have h0 : Submodule.mkQ (LinearMap.range f') (f' x) = 0 :=
      (Submodule.Quotient.mk_eq_zero _).mpr (LinearMap.mem_range_self f' x)
    show p • Submodule.mkQ (LinearMap.range f') z = Submodule.mkQ (LinearMap.range f') y
    rw [← hxz, map_add, h0, zero_add, map_zsmul, natCast_zsmul]
  have hinjQ := Finite.injective_iff_surjective.mpr hsurj
  obtain ⟨x, hx⟩ := exists_prime_addOrderOf_dvd_card (G := P ⧸ LinearMap.range f') p
    (by rwa [← Nat.card_eq_fintype_card])
  have h1 : p • x = 0 := by
    have := addOrderOf_nsmul_eq_zero x
    rwa [hx] at this
  have h2 : x = 0 := hinjQ (a₁ := x) (a₂ := 0) (by simp only [smul_zero]; exact h1)
  rw [h2, addOrderOf_zero] at hx
  exact hp.one_lt.ne hx

end CDCompact.Swan
