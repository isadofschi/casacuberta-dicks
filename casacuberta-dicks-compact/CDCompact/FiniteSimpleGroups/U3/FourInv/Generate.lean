/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.FourInv.Embed
import CDCompact.FiniteSimpleGroups.U3.FourInv.LemmaB
import CDCompact.FiniteSimpleGroups.U3.FourInv.TopQ
import CDCompact.FiniteSimpleGroups.U3.FourInv.Field

/-!
# The four reflections generate `SU₃(q)`, `q` odd `≥ 7`

* `t₁ ≠ t₃`, `t₄ ≠ t₂` (`Config.t1_ne_t3`, `Config.t4_ne_t2`), so the degenerate-pair
  products `t₁t₃`, `t₄t₂` are `≠ 1`; with `τ = 4` they have order `p`.
* Lemma B transported along `ψ̄ : PGL₂(F₀) ↪ SU₃` (`sq_mem_of_frame`): if a subgroup `L` contains
  the images of a Klein pair, of an element with `τ = 4` (`≠ 1`) and of an element with
  `τ = 4ν`, then `ψ̄(x²) ∈ L` for all `x`. Instances: `psi4_sq_mem` (`L = ⟨t₁,t₂,t₃⟩`, frame
  `W₄`) and `psi1_sq_mem` (`L = ⟨t₂,t₃,t₄⟩`, frame `W₁`).
* The Tol frame `(y, n/(νs), z)` at the common isotropic `y` (`Config.frameY`); `ψ₄(unip b)` and `ψ₁(unip b)` lie in its unipotent radical with parameters `-2b/(νs)` and
  `-2b/(κνs)`; since `κ ∉ F₀` every parameter `x ∈ K` is reached (`Config.exists_isQ`).
  `ψ₄(lunip 1)` moves `⟨y⟩` (`Config.exists_move`).
* `TopQ.top_of_isQ` gives **`closure_t_eq_top`**: `⟨t₁, t₂, t₃, t₄⟩ = SUid σ 3`.
-/

open Matrix CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits
open scoped MatrixGroups
open PGLTwo (tau tauPGL tauPGL_mk)

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.U3FourInv

theorem lunip_add {F : Type*} [Field F] (c c' : F) : lunip (c + c') = lunip c * lunip c' := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [lunip, Matrix.mul_apply, Fin.sum_univ_two, add_comm]

/-- `t_r = t_{r'}` forces `r' ∈ K r`. -/
theorem eq_smul_of_refl_eq {K : Type*} [Field K] {σ : K ≃+* K} (hσ : ∀ c, σ (σ c) = c)
    (h2 : (2 : K) ≠ 0) {r r' : Fin 3 → K} (hr : herm σ r r ≠ 0) (hr' : herm σ r' r' ≠ 0)
    (h : refl hσ r hr = refl hσ r' hr') : r' = (herm σ r r' / herm σ r r) • r := by
  have e := refl_smul_self hσ r' hr'
  rw [← h, refl_smul] at e
  ext i
  have hi := congrFun e i
  simp only [Pi.add_apply, Pi.neg_apply, Pi.smul_apply, smul_eq_mul] at hi ⊢
  have : (2 : K) * (r' i - herm σ r r' / herm σ r r * r i) = 0 := by linear_combination -hi
  exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_left h2)

/-! ### Lemma B along an adjoint embedding -/

section Transport

variable {K : Type*} [Field K] {σ : K ≃+* K} {F : Type*} [Field F] [Fintype F] [DecidableEq F]
  {ι : F →+* K} {p k : ℕ} [hp : Fact p.Prime] [CharP F p]

/-- **Lemma B, transported**: if `L ≤ SU₃` contains the `ψ̄`-images of a
Klein pair, of a nontrivial element with `τ = 4` and of an element with `τ = 4ν`
(`ν = 1/(1-s²)`, `s` a generator of `F₀ˣ`), then `L` contains `ψ̄(x²)` for every `x`. -/
theorem sq_mem_of_frame (hF : Fintype.card F = p ^ k) (hp2 : p ≠ 2) (hq : 7 ≤ p ^ k)
    {s : Fˣ} (hs : ∀ x, x ∈ Subgroup.zpowers s)
    (hR : RealStr σ ι) (W : WFrame σ) {L : Subgroup (SUid σ 3)}
    {ta tb : SUid σ 3} (hta : ta ∈ (W.psi hR).range) (htb : tb ∈ (W.psi hR).range)
    (htaL : ta ∈ L) (htbL : tb ∈ L) (hta1 : ta ≠ 1) (htb1 : tb ≠ 1) (hab : ta ≠ tb)
    (hta2 : ta * ta = 1) (htb2 : tb * tb = 1) (hcomm : ta * tb = tb * ta)
    {gu gg : PGL(2, F)} (hguL : W.psiP hR gu ∈ L) (hgu1 : W.psiP hR gu ≠ 1)
    (hτu : ι (tauPGL gu) = 4)
    (hggL : W.psiP hR gg ∈ L) (hτg : ι (tauPGL gg) = 4 * ι (1 - (s : F) ^ 2)⁻¹)
    (x : PGL(2, F)) : W.psiP hR (x ^ 2) ∈ L := by
  rw [← W.range_psiP hR] at hta htb
  obtain ⟨ga, rfl⟩ := hta
  obtain ⟨gb, rfl⟩ := htb
  have hinj := W.psiP_injective hR
  have hk : k ≠ 0 := by rintro rfl; simp at hq
  have hτg' : tauPGL gg = 4 * (1 - (s : F) ^ 2)⁻¹ :=
    ι.injective (by rw [hτg, map_mul, map_ofNat])
  have hmem := sq_mem_of_gens (X := L.comap (W.psiP hR)) hF hp2 hq (a := ga) (b := gb)
    (u := gu) (g := gg) htaL htbL (fun h => hta1 (by rw [h, map_one]))
    (fun h => htb1 (by rw [h, map_one])) (fun h => hab (by rw [h]))
    (hinj (by rw [map_pow, sq, hta2, map_one])) (hinj (by rw [map_pow, sq, htb2, map_one]))
    (hinj (by rw [map_mul, map_mul, hcomm])) hguL (fun h => hgu1 (by rw [h, map_one]))
    (by
      obtain ⟨A, rfl⟩ := Matrix.ProjGenLinGroup.mk_surjective gu
      have h4 : tau (A : Matrix (Fin 2) (Fin 2) F) = 4 := by
        apply ι.injective
        rw [← tauPGL_mk, hτu, map_ofNat]
      exact pow_char_eq_one_of_tau_eq_four hp2 A h4)
    hggL
    (fun j h => dvd_of_four_nu_frob hF hp2 hs (by rwa [hτg'] at h))
    (fun h9 => by
      have hp3 : p = 3 := by
        have hd : p ∣ 3 ^ 2 := by
          rw [show (3 : ℕ) ^ 2 = p ^ k by rw [h9]; norm_num]; exact dvd_pow_self p hk
        exact (Nat.prime_dvd_prime_iff_eq hp.out Nat.prime_three).mp
          (hp.out.dvd_of_dvd_pow hd)
      rw [hτg']
      exact four_nu_q9 (hF.trans h9) hp3 hs) x
  exact hmem

end Transport

namespace Config

/-! ### The degenerate pairs are nontrivial -/

section P7

variable {K : Type*} [Field K] {F : Type*} [Field F] {σ : K ≃+* K} {ι : F →+* K}
  (hR : RealStr σ ι) (C : Config σ)
include hR

theorem t1_ne_t3 : C.t1 hR ≠ C.t3 hR := by
  intro h
  have e := eq_smul_of_refl_eq hR.invol hR.two_ne_zero _ _ h
  have e1 := congrFun e 1
  simp [r1, r3] at e1
  exact C.β_ne_zero e1

theorem t4_ne_t2 : C.t4 hR ≠ C.t2 hR := by
  intro h
  have e := eq_smul_of_refl_eq hR.invol hR.two_ne_zero _ _ h.symm
  have e0 := congrFun e 0
  simp [r2, r4] at e0

theorem inv_t3 : (C.t3 hR)⁻¹ = C.t3 hR := inv_eq_of_mul_eq_one_right (C.t3_sq hR)
theorem inv_t2 : (C.t2 hR)⁻¹ = C.t2 hR := inv_eq_of_mul_eq_one_right (C.t2_sq hR)

theorem t1_t3_ne_one : C.t1 hR * C.t3 hR ≠ 1 := by
  intro h
  apply C.t1_ne_t3 hR
  rw [eq_inv_of_mul_eq_one_left h, C.inv_t3 hR]

theorem t4_t2_ne_one : C.t4 hR * C.t2 hR ≠ 1 := by
  intro h
  apply C.t4_ne_t2 hR
  rw [eq_inv_of_mul_eq_one_left h, C.inv_t2 hR]

end P7

/-! ### Lemma B for `K₄` and `K₁` -/

section LemmaB

variable {K : Type*} [Field K] {σ : K ≃+* K} {F : Type*} [Field F] [Fintype F] [DecidableEq F]
  {ι : F →+* K} {p k : ℕ} [hp : Fact p.Prime] [CharP F p]
  (hR : RealStr σ ι) (C : Config σ)

/-- `X₄ = ⟨t₁, t₂, t₃⟩ ∋ ψ̄₄(x²)`. -/
theorem psi4_sq_mem (hF : Fintype.card F = p ^ k) (hp2 : p ≠ 2) (hq : 7 ≤ p ^ k)
    {s : Fˣ} (hs : ∀ x, x ∈ Subgroup.zpowers s) (hV : C.V = ι (1 - (s : F) ^ 2)⁻¹)
    (x : PGL(2, F)) :
    (C.W4 hR).psiP hR (x ^ 2) ∈ Subgroup.closure {C.t1 hR, C.t2 hR, C.t3 hR} := by
  obtain ⟨gu, hgu, hτu⟩ := C.K4_pair13 hR
  obtain ⟨gg, hgg, hτg⟩ := C.K4_pair23 hR
  have m1 : C.t1 hR ∈ Subgroup.closure {C.t1 hR, C.t2 hR, C.t3 hR} :=
    Subgroup.subset_closure (by simp)
  have m2 : C.t2 hR ∈ Subgroup.closure {C.t1 hR, C.t2 hR, C.t3 hR} :=
    Subgroup.subset_closure (by simp)
  have m3 : C.t3 hR ∈ Subgroup.closure {C.t1 hR, C.t2 hR, C.t3 hR} :=
    Subgroup.subset_closure (by simp)
  exact sq_mem_of_frame hF hp2 hq hs hR (C.W4 hR) (C.t1_mem_K4 hR) (C.t2_mem_K4 hR) m1 m2
    (C.t1_ne_one hR) (C.t2_ne_one hR) (C.t1_ne_t2 hR) (C.t1_sq hR) (C.t2_sq hR)
    (C.t1_t2_comm hR) (by rw [hgu]; exact Subgroup.mul_mem _ m1 m3)
    (by rw [hgu]; exact C.t1_t3_ne_one hR) hτu (by rw [hgg]; exact Subgroup.mul_mem _ m2 m3)
    (by rw [hτg, hV]) x

/-- `X₁ = ⟨t₂, t₃, t₄⟩ ∋ ψ̄₁(x²)`. -/
theorem psi1_sq_mem (hF : Fintype.card F = p ^ k) (hp2 : p ≠ 2) (hq : 7 ≤ p ^ k)
    {s : Fˣ} (hs : ∀ x, x ∈ Subgroup.zpowers s) (hV : C.V = ι (1 - (s : F) ^ 2)⁻¹)
    (x : PGL(2, F)) :
    (C.W1 hR).psiP hR (x ^ 2) ∈ Subgroup.closure {C.t2 hR, C.t3 hR, C.t4 hR} := by
  obtain ⟨gu, hgu, hτu⟩ := C.K1_pair42 hR
  obtain ⟨gg, hgg, hτg⟩ := C.K1_pair23 hR
  have m2 : C.t2 hR ∈ Subgroup.closure {C.t2 hR, C.t3 hR, C.t4 hR} :=
    Subgroup.subset_closure (by simp)
  have m3 : C.t3 hR ∈ Subgroup.closure {C.t2 hR, C.t3 hR, C.t4 hR} :=
    Subgroup.subset_closure (by simp)
  have m4 : C.t4 hR ∈ Subgroup.closure {C.t2 hR, C.t3 hR, C.t4 hR} :=
    Subgroup.subset_closure (by simp)
  exact sq_mem_of_frame hF hp2 hq hs hR (C.W1 hR) (C.t3_mem_K1 hR) (C.t4_mem_K1 hR) m3 m4
    (C.t3_ne_one hR) (C.t4_ne_one hR) (C.t3_ne_t4 hR) (C.t3_sq hR) (C.t4_sq hR)
    (C.t3_t4_comm hR) (by rw [hgu]; exact Subgroup.mul_mem _ m4 m2)
    (by rw [hgu]; exact C.t4_t2_ne_one hR) hτu (by rw [hgg]; exact Subgroup.mul_mem _ m2 m3)
    (by rw [hτg, hV]) x

end LemmaB

/-! ### The Tol frame at `y` and the unipotent radical -/

section Frame

variable {K : Type} [Field K] {σ : K ≃+* K} {F : Type*} [Field F] {ι : F →+* K}
  (hR : RealStr σ ι) (C : Config σ)

/-- `μ = νs`, a `σ`-fixed square root of `N₀ = ν(ν-1)`. -/
def μ : K := C.V * C.S

theorem μ_ne_zero : C.μ ≠ 0 := mul_ne_zero C.V_ne_zero C.hS0
theorem sig_μ : σ C.μ = C.μ := by rw [μ, map_mul, C.hV, C.hS]
theorem μ_sq : C.μ ^ 2 = C.V * (C.V - 1) := by
  rw [μ]; linear_combination (-C.V) * C.hVS

include hR

theorem kappa_ne_zero : C.κ ≠ 0 := by
  intro h
  apply C.sig_kappa_ne hR.invol hR.two_ne_zero
  rw [h, map_zero]

/-- The Tol frame `(y, n/μ, z)`. -/
def frameY : U3OddConcrete.Frame σ :=
  Frame.ofExpand hR.invol C.y (C.μ⁻¹ • C.n) C.z (C.hyy hR.invol hR.two_ne_zero)
    (C.hzz hR.invol hR.two_ne_zero) (C.hyz hR.invol hR.two_ne_zero)
    (by
      rw [herm_smul_left, herm_smul_right, C.hnn hR.invol hR.two_ne_zero, map_inv₀, C.sig_μ,
        ← C.μ_sq]
      have := C.μ_ne_zero
      field_simp)
    (by rw [herm_smul_right, C.hyn hR.invol hR.two_ne_zero, mul_zero])
    (by rw [herm_smul_right, C.hzn hR.invol hR.two_ne_zero, mul_zero])
    (by
      intro v
      have h := (C.W4 hR).eq_mat_mulVec hR v
      rw [WFrame.mat_mulVec] at h
      change v = herm σ C.z v • C.y + (herm σ C.n v / herm σ C.n C.n) • C.n +
        (2 * herm σ C.y v / herm σ C.n C.n) • ((herm σ C.n C.n / 2) • C.z) at h
      conv_lhs => rw [h]
      rw [C.hnn hR.invol hR.two_ne_zero, ← C.μ_sq, herm_smul_left, map_inv₀, C.sig_μ, smul_smul,
        smul_smul]
      have := C.μ_ne_zero
      have h2 := hR.two_ne_zero
      congr 1
      · congr 1
        congr 1
        field_simp
      · congr 1
        field_simp)

theorem frameY_a : (C.frameY hR).a = C.y := rfl
theorem frameY_e : (C.frameY hR).e = C.μ⁻¹ • C.n := rfl

theorem isQ_psi4_unip (b : F) :
    (C.frameY hR).IsQ ((C.W4 hR).psi hR (unip b)) (-(2 * ι b) / C.μ) := by
  refine ⟨(C.W4 hR).psi_unip_y hR b, ?_⟩
  rw [frameY_e, frameY_a, smul_comm, show C.n = (C.W4 hR).n from rfl, WFrame.psi_unip_n,
    show (C.W4 hR).y = C.y from rfl]
  have := C.μ_ne_zero
  rw [smul_sub, smul_smul, sub_eq_add_neg, ← neg_smul]
  congr 2
  field_simp

theorem isQ_psi1_unip (b : F) :
    (C.frameY hR).IsQ ((C.W1 hR).psi hR (unip b)) (-(2 * ι b) / (C.κ * C.μ)) := by
  refine ⟨(C.W1 hR).psi_unip_y hR b, ?_⟩
  have hκ := C.kappa_ne_zero hR
  have hn : C.n = C.κ⁻¹ • (C.W1 hR).n := by
    rw [show (C.W1 hR).n = C.n' from rfl, C.n'_eq hR.invol hR.two_ne_zero, smul_smul,
      inv_mul_cancel₀ hκ, one_smul]
  rw [frameY_e, frameY_a, hn, smul_smul, smul_comm, WFrame.psi_unip_n,
    show (C.W1 hR).y = C.y from rfl, show (C.W1 hR).n = C.n' from rfl,
    C.n'_eq hR.invol hR.two_ne_zero]
  have := C.μ_ne_zero
  rw [smul_sub, smul_smul, smul_smul, sub_eq_add_neg, ← neg_smul]
  congr 2
  field_simp

end Frame

section Main

variable {K : Type} [Field K] {σ : K ≃+* K} {F : Type*} [Field F] [Fintype F] [DecidableEq F]
  {ι : F →+* K} {p k : ℕ} [hp : Fact p.Prime] [CharP F p]
  (hR : RealStr σ ι) (C : Config σ)

/-- The subgroup `H̃ = ⟨t₁, t₂, t₃, t₄⟩`. -/
abbrev Ht : Subgroup (SUid σ 3) := Subgroup.closure {C.t1 hR, C.t2 hR, C.t3 hR, C.t4 hR}

omit [Fintype F] [DecidableEq F] [CharP F p] in
theorem two_ne_zero_F (hR' : RealStr σ ι) : (2 : F) ≠ 0 := by
  intro h; apply hR'.two_ne_zero; rw [← map_ofNat ι 2, h, map_zero]

omit [Fintype F] [DecidableEq F] [CharP F p] in
theorem unip_eq_sq (h2 : (2 : F) ≠ 0) (b : F) :
    PGLTwo.mk (unip b) = PGLTwo.mk (unip (b / 2)) ^ 2 := by
  rw [← map_pow, sq, ← unip_add, ← add_div, ← two_mul, mul_div_cancel_left₀ _ h2]

omit [Fintype F] [DecidableEq F] [CharP F p] in
theorem lunip_eq_sq (h2 : (2 : F) ≠ 0) (c : F) :
    PGLTwo.mk (lunip c) = PGLTwo.mk (lunip (c / 2)) ^ 2 := by
  rw [← map_pow, sq, ← lunip_add, ← add_div, ← two_mul, mul_div_cancel_left₀ _ h2]

variable (hF : Fintype.card F = p ^ k) (hp2 : p ≠ 2) (hq : 7 ≤ p ^ k)
  {s : Fˣ} (hs : ∀ x, x ∈ Subgroup.zpowers s) (hV : C.V = ι (1 - (s : F) ^ 2)⁻¹)
include hF hp2 hq hs hV

theorem psi4_mem (A : GL (Fin 2) F) (hA : ∃ B : GL (Fin 2) F, PGLTwo.mk A = PGLTwo.mk B ^ 2) :
    (C.W4 hR).psi hR A ∈ C.Ht hR := by
  obtain ⟨B, hB⟩ := hA
  have h := C.psi4_sq_mem hR hF hp2 hq hs hV (PGLTwo.mk B)
  rw [← hB, WFrame.psiP_mk] at h
  exact Subgroup.closure_mono (by intro x hx; simp only [Set.mem_insert_iff,
    Set.mem_singleton_iff] at hx ⊢; tauto) h

theorem psi1_mem (A : GL (Fin 2) F) (hA : ∃ B : GL (Fin 2) F, PGLTwo.mk A = PGLTwo.mk B ^ 2) :
    (C.W1 hR).psi hR A ∈ C.Ht hR := by
  obtain ⟨B, hB⟩ := hA
  have h := C.psi1_sq_mem hR hF hp2 hq hs hV (PGLTwo.mk B)
  rw [← hB, WFrame.psiP_mk] at h
  exact Subgroup.closure_mono (by intro x hx; simp only [Set.mem_insert_iff,
    Set.mem_singleton_iff] at hx ⊢; tauto) h

/-- **Prop. 4.4 input**: every parameter `x ∈ K` of the unipotent radical at `y` is realised in
`H̃` (products `ψ₄(unip b₁) ψ₁(unip b₂)`, using `κ ∉ F₀`). -/
theorem exists_isQ (x : K) : ∃ g ∈ C.Ht hR, (C.frameY hR).IsQ g x := by
  have hσ := hR.invol
  have hκ := C.kappa_ne_zero hR
  have hμ := C.μ_ne_zero
  have h2 := hR.two_ne_zero
  set t := C.κ⁻¹
  have ht : σ t ≠ t := by
    intro h
    apply C.sig_kappa_ne hσ h2
    have := congrArg (·⁻¹) h
    simpa [t, map_inv₀] using this
  have hd : t - σ t ≠ 0 := fun h => ht (sub_eq_zero.mp h).symm
  set a2 := (x - σ x) / (t - σ t)
  set a1 := x - a2 * t
  have ha2 : σ a2 = a2 := by
    simp only [a2, map_div₀, map_sub, hσ]
    rw [show σ x - x = -(x - σ x) by ring, show σ t - t = -(t - σ t) by ring, neg_div_neg_eq]
  have ha1 : σ a1 = a1 := by
    simp only [a1, map_sub, map_mul, ha2]
    simp only [a2]
    field_simp
    ring
  obtain ⟨b1, hb1⟩ := hR.exists_eq (-(a1 * C.μ) / 2)
    (by rw [map_div₀, map_neg, map_mul, ha1, C.sig_μ, map_ofNat])
  obtain ⟨b2, hb2⟩ := hR.exists_eq (-(a2 * C.μ) / 2)
    (by rw [map_div₀, map_neg, map_mul, ha2, C.sig_μ, map_ofNat])
  refine ⟨(C.W4 hR).psi hR (unip b1) * (C.W1 hR).psi hR (unip b2),
    Subgroup.mul_mem _ (C.psi4_mem hR hF hp2 hq hs hV _ ⟨_, unip_eq_sq (two_ne_zero_F hR) b1⟩)
      (C.psi1_mem hR hF hp2 hq hs hV _ ⟨_, unip_eq_sq (two_ne_zero_F hR) b2⟩), ?_⟩
  have h := U3OddConcrete.Frame.isQ_mul (C.isQ_psi4_unip hR b1) (C.isQ_psi1_unip hR b2)
  convert h using 1
  rw [hb1, hb2]
  simp only [a1, t]
  field_simp
  ring

/-- `ψ₄(lunip 1) ∈ H̃` moves `⟨y⟩` off `y^⊥`. -/
theorem exists_move :
    ∃ g ∈ C.Ht hR, herm σ (C.frameY hR).a (g • (C.frameY hR).a) ≠ 0 := by
  refine ⟨(C.W4 hR).psi hR (lunip 1),
    C.psi4_mem hR hF hp2 hq hs hV _ ⟨_, lunip_eq_sq (two_ne_zero_F hR) 1⟩,
    ?_⟩
  rw [frameY_a, show C.y = (C.W4 hR).y from rfl, WFrame.psi_lunip_y]
  simp only [herm_sub_right, herm_smul_right, (C.W4 hR).hyy, (C.W4 hR).hyn, (C.W4 hR).hyz,
    map_one]
  have hN := (C.W4 hR).hN0
  have h2 := hR.two_ne_zero
  intro h
  have h0 : (C.W4 hR).N / 2 = 0 := by linear_combination -h
  exact hN ((div_eq_zero_iff.mp h0).resolve_right h2)

end Main

end Config

/-! ### The main theorem -/

section Top

variable {K : Type} [Field K] {σ : K ≃+* K} {F : Type*} [Field F] [Fintype F] [DecidableEq F]
  {ι : F →+* K} {p k : ℕ} [hp : Fact p.Prime] [CharP F p]

theorem exists_norm_ne_one (hσ : IsUnitaryInvolution σ) (h2 : (2 : K) ≠ 0) :
    ∃ s : K, s ≠ 0 ∧ σ s * s ≠ 1 := by
  obtain ⟨c, hc⟩ := hσ.norm_surj 2 (map_ofNat σ 2) h2
  refine ⟨c, ?_, ?_⟩
  · rintro rfl; apply h2; rw [← hc, map_zero, zero_mul]
  · rw [hc]; intro h; apply one_ne_zero (α := K); linear_combination h

/-- **The four reflections generate `SU₃(q)`**, abstract field form. -/
theorem Config.closure_t_eq_top' (hσ : IsUnitaryInvolution σ) (hR : RealStr σ ι) (C : Config σ)
    (hF : Fintype.card F = p ^ k) (hp2 : p ≠ 2) (hq : 7 ≤ p ^ k)
    {s : Fˣ} (hs : ∀ x, x ∈ Subgroup.zpowers s) (hV : C.V = ι (1 - (s : F) ^ 2)⁻¹) :
    Subgroup.closure {C.t1 hR, C.t2 hR, C.t3 hR, C.t4 hR} = ⊤ :=
  FrameQ.top_of_isQ (C.frameY hR) (C.exists_isQ hR hF hp2 hq hs hV)
    (C.exists_move hR hF hp2 hq hs hV) hσ (exists_norm_ne_one hσ hR.two_ne_zero)

end Top

/-- **The four reflections generate `SU₃(q)`, `q = p^k` odd, `q ≥ 7`**:
for `K = 𝔽_{q²}` (`nsE F`), `σ = x ↦ x^q` and any configuration `C` whose `ν` is
`1/(1 - s²)` for a generator `s` of `F₀ˣ` (as produced by `exists_config`),
`⟨t₁, t₂, t₃, t₄⟩ = SUid σ 3`. -/
theorem Config.closure_t_eq_top {F : Type} [Field F] [Fintype F] [DecidableEq F] {p k : ℕ}
    [Fact p.Prime] [CharP F p] (hF : Fintype.card F = p ^ k) (hp2 : p ≠ 2) (hq : 7 ≤ p ^ k)
    {s : Fˣ} (hs : ∀ x, x ∈ Subgroup.zpowers s)
    (C : Config (unitaryInvolution (PSL2.nsE F) p k))
    (hV : C.V = algebraMap F (PSL2.nsE F) (1 - (s : F) ^ 2)⁻¹) :
    Subgroup.closure {C.t1 (realStr hF hp2), C.t2 (realStr hF hp2), C.t3 (realStr hF hp2),
      C.t4 (realStr hF hp2)} = ⊤ :=
  C.closure_t_eq_top' (isUnitaryInvolution_sig hF) (realStr hF hp2) hF hp2 hq hs hV

end CDCompact.U3FourInv
