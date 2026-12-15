/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.Kunneth.Kunneth

/-!
# Homotopies with projections on tensor products

Let `hA i : A_i → A_{i+1}` and `πA i : A_i → A_i` (dimensions `i`, cells `A.S (i + 2)`) satisfy
`dA hA + hA dA = id − πA` (unaugmented: no `hA dA` term in dimension `0`). Then on `A ⊗ B`:
* `HTA (a ⊗ b) = hA a ⊗ b` and `PiA (a ⊗ b) = πA a ⊗ b` satisfy `dT HTA + HTA dT = id − PiA`
  (`dT_HTA`). The vertical terms cancel, so no sign is needed and there is no condition on `B`.

Similarly on the `B` side (`dT_HTB`, with the sign `(-1)^i`).
-/

open Finsupp CDCompact.Smith CDCompact.Smith.PermComplex

namespace CDCompact.Smith.PermComplex.Tensor

variable {G : Type} [Group G] (A B : PermComplex.{0} G ℤ)

section SideA

variable (hA : ∀ i, (A.S (i + 2) →₀ ℤ) →ₗ[ℤ] (A.S (i + 3) →₀ ℤ))
  (πA : ∀ i, (A.S (i + 2) →₀ ℤ) →ₗ[ℤ] (A.S (i + 2) →₀ ℤ))

/-- `HTA (a ⊗ b) = hA a ⊗ b`. -/
noncomputable def HTA : (TT A B →₀ ℤ) →ₗ[ℤ] (TT A B →₀ ℤ) :=
  linearCombination ℤ fun c => tensL A B (c.1.1 + 1) c.1.2 (hA c.1.1 (single c.2.1 1)) (single c.2.2 1)

/-- `PiA (a ⊗ b) = πA a ⊗ b`. -/
noncomputable def PiA : (TT A B →₀ ℤ) →ₗ[ℤ] (TT A B →₀ ℤ) :=
  linearCombination ℤ fun c => tensL A B c.1.1 c.1.2 (πA c.1.1 (single c.2.1 1)) (single c.2.2 1)

lemma HTA_tensL (i j : ℕ) (x : A.S (i + 2) →₀ ℤ) (y : B.S (j + 2) →₀ ℤ) :
    HTA A B hA (tensL A B i j x y) = tensL A B (i + 1) j (hA i x) y := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x x' hx hx' => simp only [map_add, LinearMap.add_apply, hx, hx']
  | single a m =>
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add y y' hy hy' => simp only [map_add, hy, hy']
    | single b n =>
      rw [tensL_single, HTA, linearCombination_single]
      have ha : single a m = m • single a (1 : ℤ) := by rw [smul_single_one]
      have hb : single b n = n • single b (1 : ℤ) := by rw [smul_single_one]
      rw [ha, hb]
      simp only [map_smul, LinearMap.smul_apply, smul_smul]
      ring_nf

lemma PiA_tensL (i j : ℕ) (x : A.S (i + 2) →₀ ℤ) (y : B.S (j + 2) →₀ ℤ) :
    PiA A B πA (tensL A B i j x y) = tensL A B i j (πA i x) y := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x x' hx hx' => simp only [map_add, LinearMap.add_apply, hx, hx']
  | single a m =>
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add y y' hy hy' => simp only [map_add, hy, hy']
    | single b n =>
      rw [tensL_single, PiA, linearCombination_single]
      have ha : single a m = m • single a (1 : ℤ) := by rw [smul_single_one]
      have hb : single b n = n • single b (1 : ℤ) := by rw [smul_single_one]
      rw [ha, hb]
      simp only [map_smul, LinearMap.smul_apply, smul_smul]
      ring_nf

variable {A B hA πA}

/-- **`dT ∘ HTA + HTA ∘ dT = id − PiA`**, given the homotopy identities on `A`. -/
theorem dT_HTA (hA0 : ∀ x, A.d 2 (hA 0 x) = x - πA 0 x)
    (hAs : ∀ i x, A.d (i + 3) (hA (i + 1) x) + hA i (A.d (i + 2) x) = x - πA (i + 1) x)
    (z : TT A B →₀ ℤ) : dT A B (HTA A B hA z) + HTA A B hA (dT A B z) = z - PiA A B πA z := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy =>
    calc dT A B (HTA A B hA (x + y)) + HTA A B hA (dT A B (x + y))
        = (dT A B (HTA A B hA x) + HTA A B hA (dT A B x)) +
            (dT A B (HTA A B hA y) + HTA A B hA (dT A B y)) := by simp only [map_add]; abel
      _ = (x + y) - PiA A B πA (x + y) := by rw [hx, hy, map_add]; abel
  | single c n =>
    obtain ⟨⟨i, j⟩, a, b⟩ := c
    have hc : single (⟨(i, j), a, b⟩ : TT A B) n = tensL A B i j (single a n) (single b 1) := by
      rw [tensL_single, mul_one]
    rw [hc, HTA_tensL, dT_tensL, dT_tensL, map_add, map_smul, PiA_tensL]
    rcases i with _ | i
    · have key : tensL A B 0 j (A.d 2 (hA 0 (single a n))) (single b 1) =
          tensL A B 0 j (single a n) (single b 1) - tensL A B 0 j (πA 0 (single a n)) (single b 1) := by
        rw [hA0, map_sub, LinearMap.sub_apply]
      rcases j with _ | j
      · simp only [H, V, map_zero, smul_zero, add_zero]
        exact key
      · simp only [H, V, HTA_tensL, map_zero, add_zero, pow_zero, one_smul, pow_one]
        rw [key]
        module
    · have key : tensL A B (i + 1) j (A.d (i + 3) (hA (i + 1) (single a n))) (single b 1) =
          tensL A B (i + 1) j (single a n) (single b 1) -
            tensL A B (i + 1) j (πA (i + 1) (single a n)) (single b 1) -
            tensL A B (i + 1) j (hA i (A.d (i + 2) (single a n))) (single b 1) := by
        rw [eq_sub_of_add_eq (hAs i (single a n)), map_sub, map_sub, LinearMap.sub_apply,
          LinearMap.sub_apply]
      rcases j with _ | j
      · simp only [H, V, HTA_tensL, map_zero, smul_zero, add_zero]
        rw [key]
        abel
      · simp only [H, V, HTA_tensL]
        rw [key]
        simp only [pow_succ]
        rcases neg_one_pow_eq_or ℤ i with hi | hi <;> rw [hi] <;> module

end SideA

section SideB

variable (hB : ∀ j, (B.S (j + 2) →₀ ℤ) →ₗ[ℤ] (B.S (j + 3) →₀ ℤ))
  (πB : ∀ j, (B.S (j + 2) →₀ ℤ) →ₗ[ℤ] (B.S (j + 2) →₀ ℤ))

/-- `HTB (a ⊗ b) = (-1)^i a ⊗ hB b`. -/
noncomputable def HTB : (TT A B →₀ ℤ) →ₗ[ℤ] (TT A B →₀ ℤ) :=
  linearCombination ℤ fun c =>
    ((-1 : ℤ) ^ c.1.1) • tensL A B c.1.1 (c.1.2 + 1) (single c.2.1 1) (hB c.1.2 (single c.2.2 1))

/-- `PiB (a ⊗ b) = a ⊗ πB b`. -/
noncomputable def PiB : (TT A B →₀ ℤ) →ₗ[ℤ] (TT A B →₀ ℤ) :=
  linearCombination ℤ fun c => tensL A B c.1.1 c.1.2 (single c.2.1 1) (πB c.1.2 (single c.2.2 1))

lemma HTB_tensL (i j : ℕ) (x : A.S (i + 2) →₀ ℤ) (y : B.S (j + 2) →₀ ℤ) :
    HTB A B hB (tensL A B i j x y) = ((-1 : ℤ) ^ i) • tensL A B i (j + 1) x (hB j y) := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x x' hx hx' => simp only [map_add, LinearMap.add_apply, hx, hx', smul_add]
  | single a m =>
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add y y' hy hy' => simp only [map_add, hy, hy', smul_add]
    | single b n =>
      rw [tensL_single, HTB, linearCombination_single]
      have ha : single a m = m • single a (1 : ℤ) := by rw [smul_single_one]
      have hb : single b n = n • single b (1 : ℤ) := by rw [smul_single_one]
      rw [ha, hb]
      simp only [map_smul, LinearMap.smul_apply, smul_smul]
      ring_nf

lemma PiB_tensL (i j : ℕ) (x : A.S (i + 2) →₀ ℤ) (y : B.S (j + 2) →₀ ℤ) :
    PiB A B πB (tensL A B i j x y) = tensL A B i j x (πB j y) := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x x' hx hx' => simp only [map_add, LinearMap.add_apply, hx, hx']
  | single a m =>
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add y y' hy hy' => simp only [map_add, hy, hy']
    | single b n =>
      rw [tensL_single, PiB, linearCombination_single]
      have ha : single a m = m • single a (1 : ℤ) := by rw [smul_single_one]
      have hb : single b n = n • single b (1 : ℤ) := by rw [smul_single_one]
      rw [ha, hb]
      simp only [map_smul, LinearMap.smul_apply, smul_smul]
      ring_nf

variable {A B hB πB}

/-- **`dT ∘ HTB + HTB ∘ dT = id − PiB`**, given the homotopy identities on `B`. -/
theorem dT_HTB (hB0 : ∀ y, B.d 2 (hB 0 y) = y - πB 0 y)
    (hBs : ∀ j y, B.d (j + 3) (hB (j + 1) y) + hB j (B.d (j + 2) y) = y - πB (j + 1) y)
    (z : TT A B →₀ ℤ) : dT A B (HTB A B hB z) + HTB A B hB (dT A B z) = z - PiB A B πB z := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy =>
    calc dT A B (HTB A B hB (x + y)) + HTB A B hB (dT A B (x + y))
        = (dT A B (HTB A B hB x) + HTB A B hB (dT A B x)) +
            (dT A B (HTB A B hB y) + HTB A B hB (dT A B y)) := by simp only [map_add]; abel
      _ = (x + y) - PiB A B πB (x + y) := by rw [hx, hy, map_add]; abel
  | single c n =>
    obtain ⟨⟨i, j⟩, a, b⟩ := c
    have hc : single (⟨(i, j), a, b⟩ : TT A B) n = tensL A B i j (single a n) (single b 1) := by
      rw [tensL_single, mul_one]
    rw [hc, HTB_tensL, map_smul, dT_tensL, dT_tensL, map_add, map_smul, PiB_tensL]
    rcases j with _ | j
    · have key : tensL A B i 0 (single a n) (B.d 2 (hB 0 (single b 1))) =
          tensL A B i 0 (single a n) (single b 1) - tensL A B i 0 (single a n) (πB 0 (single b 1)) := by
        rw [hB0, map_sub]
      rcases i with _ | i
      · simp only [H, V, map_zero, smul_zero, zero_add, add_zero, pow_zero, one_smul]
        exact key
      · simp only [H, V, HTB_tensL, map_zero, smul_zero, add_zero]
        rw [key]
        simp only [pow_succ]
        rcases neg_one_pow_eq_or ℤ i with hi | hi <;> rw [hi] <;> module
    · have key : tensL A B i (j + 1) (single a n) (B.d (j + 3) (hB (j + 1) (single b 1))) =
          tensL A B i (j + 1) (single a n) (single b 1) -
            tensL A B i (j + 1) (single a n) (πB (j + 1) (single b 1)) -
            tensL A B i (j + 1) (single a n) (hB j (B.d (j + 2) (single b 1))) := by
        rw [eq_sub_of_add_eq (hBs j (single b 1)), map_sub, map_sub]
      rcases i with _ | i
      · simp only [H, V, HTB_tensL, map_zero, zero_add, pow_zero, one_smul]
        rw [key]
        abel
      · simp only [H, V, HTB_tensL]
        rw [key]
        simp only [pow_succ]
        rcases neg_one_pow_eq_or ℤ i with hi | hi <;> rw [hi] <;> module

/-- **`PiB` is a chain map** when `πB` kills boundaries and lands in cycles. -/
theorem dT_PiB (hdπ : ∀ j y, B.d (j + 2) (πB (j + 1) y) = 0)
    (hπd : ∀ j y, πB j (B.d (j + 2) y) = 0) (z : TT A B →₀ ℤ) :
    dT A B (PiB A B πB z) = PiB A B πB (dT A B z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single c n =>
    obtain ⟨⟨i, j⟩, a, b⟩ := c
    have hc : single (⟨(i, j), a, b⟩ : TT A B) n = tensL A B i j (single a n) (single b 1) := by
      rw [tensL_single, mul_one]
    rw [hc, PiB_tensL, dT_tensL, dT_tensL, map_add, map_smul]
    rcases i with _ | i <;> rcases j with _ | j <;>
      simp only [H, V, PiB_tensL, hdπ, hπd, map_zero, smul_zero, add_zero]

end SideB

/-! ### Reduction of cycles -/

section Reduce

variable {A B}
  {hA : ∀ i, (A.S (i + 2) →₀ ℤ) →ₗ[ℤ] (A.S (i + 3) →₀ ℤ)}
  {πA : ∀ i, (A.S (i + 2) →₀ ℤ) →ₗ[ℤ] (A.S (i + 2) →₀ ℤ)}
  {hB : ∀ j, (B.S (j + 2) →₀ ℤ) →ₗ[ℤ] (B.S (j + 3) →₀ ℤ)}
  {πB : ∀ j, (B.S (j + 2) →₀ ℤ) →ₗ[ℤ] (B.S (j + 2) →₀ ℤ)}

/-- **Every cycle is homologous to `PiA (PiB z)`.** -/
theorem cycle_eq (hA0 : ∀ x, A.d 2 (hA 0 x) = x - πA 0 x)
    (hAs : ∀ i x, A.d (i + 3) (hA (i + 1) x) + hA i (A.d (i + 2) x) = x - πA (i + 1) x)
    (hB0 : ∀ y, B.d 2 (hB 0 y) = y - πB 0 y)
    (hBs : ∀ j y, B.d (j + 3) (hB (j + 1) y) + hB j (B.d (j + 2) y) = y - πB (j + 1) y)
    (hdπ : ∀ j y, B.d (j + 2) (πB (j + 1) y) = 0) (hπd : ∀ j y, πB j (B.d (j + 2) y) = 0)
    (z : TT A B →₀ ℤ) (hz : dT A B z = 0) :
    z = dT A B (HTB A B hB z + HTA A B hA (PiB A B πB z)) + PiA A B πA (PiB A B πB z) := by
  have h1 := dT_HTB (A := A) hB0 hBs z
  have h2 := dT_HTA (B := B) hA0 hAs (PiB A B πB z)
  rw [hz, map_zero, add_zero] at h1
  rw [dT_PiB hdπ hπd, hz, map_zero, map_zero, add_zero] at h2
  rw [map_add, h1, h2]
  abel

/-- `PiA (PiB z)` on a cell. -/
lemma PiA_PiB_single (i j : ℕ) (a : A.S (i + 2)) (b : B.S (j + 2)) (n : ℤ) :
    PiA A B πA (PiB A B πB (single (mk A B i j a b) n)) =
      tensL A B i j (πA i (single a n)) (πB j (single b 1)) := by
  rw [show single (mk A B i j a b) n = tensL A B i j (single a n) (single b 1) by
    rw [tensL_single, mul_one], PiB_tensL, PiA_tensL]

/-- **`PiA (PiB z)` vanishes in total degree `n`** if, in every bidegree `(i, j)` with
`i + j = n`, one of the projections vanishes. -/
theorem PiA_PiB_eq_zero {n : ℕ} (hn : ∀ i j, i + j = n → πA i = 0 ∨ πB j = 0)
    (z : TT A B →₀ ℤ) (hz : z ∈ supported ℤ ℤ (Q A B n)) : PiA A B πA (PiB A B πB z) = 0 := by
  have : supported ℤ ℤ (Q A B n) ≤ LinearMap.ker ((PiA A B πA).comp (PiB A B πB)) := by
    rw [supported_eq_span_single, Submodule.span_le]
    rintro _ ⟨⟨⟨i, j⟩, a, b⟩, hc, rfl⟩
    change i + j = n at hc
    rw [SetLike.mem_coe, LinearMap.mem_ker, LinearMap.comp_apply]
    rw [show (fun c => single c (1 : ℤ)) ⟨(i, j), a, b⟩ = single (mk A B i j a b) 1 from rfl,
      PiA_PiB_single]
    rcases hn i j hc with h | h <;> simp [h]
  exact LinearMap.mem_ker.mp (this hz)

end Reduce

/-! ### Degrees and exactness -/

section Degree

variable {A B}

/-- A linear map raising the total degree by `r` on single cells raises it on all chains. -/
lemma map_mem_Q_of_single (F : (TT A B →₀ ℤ) →ₗ[ℤ] (TT A B →₀ ℤ)) (r : ℕ)
    (hF : ∀ n, ∀ c ∈ Q A B n, F (single c 1) ∈ supported ℤ ℤ (Q A B (n + r))) (n : ℕ)
    (z : TT A B →₀ ℤ) (hz : z ∈ supported ℤ ℤ (Q A B n)) : F z ∈ supported ℤ ℤ (Q A B (n + r)) := by
  have : supported ℤ ℤ (Q A B n) ≤ (supported ℤ ℤ (Q A B (n + r))).comap F := by
    conv_lhs => rw [supported_eq_span_single]
    rw [Submodule.span_le]
    rintro _ ⟨c, hc, rfl⟩
    exact hF n c hc
  exact this hz

lemma HTB_mem_Q (hB : ∀ j, (B.S (j + 2) →₀ ℤ) →ₗ[ℤ] (B.S (j + 3) →₀ ℤ)) (n : ℕ)
    (z : TT A B →₀ ℤ) (hz : z ∈ supported ℤ ℤ (Q A B n)) :
    HTB A B hB z ∈ supported ℤ ℤ (Q A B (n + 1)) :=
  map_mem_Q_of_single _ 1 (fun n c hc => by
    obtain ⟨⟨i, j⟩, a, b⟩ := c
    change i + j = n at hc
    rw [show single (⟨(i, j), a, b⟩ : TT A B) (1 : ℤ) = tensL A B i j (single a 1) (single b 1) by
      rw [tensL_single, mul_one], HTB_tensL]
    refine Submodule.smul_mem _ _ ?_
    have := tensL_mem_Q A B i (j + 1) (single a 1) (hB j (single b 1))
    rwa [show i + (j + 1) = n + 1 by omega] at this) n z hz

lemma HTA_mem_Q (hA : ∀ i, (A.S (i + 2) →₀ ℤ) →ₗ[ℤ] (A.S (i + 3) →₀ ℤ)) (n : ℕ)
    (z : TT A B →₀ ℤ) (hz : z ∈ supported ℤ ℤ (Q A B n)) :
    HTA A B hA z ∈ supported ℤ ℤ (Q A B (n + 1)) :=
  map_mem_Q_of_single _ 1 (fun n c hc => by
    obtain ⟨⟨i, j⟩, a, b⟩ := c
    change i + j = n at hc
    rw [show single (⟨(i, j), a, b⟩ : TT A B) (1 : ℤ) = tensL A B i j (single a 1) (single b 1) by
      rw [tensL_single, mul_one], HTA_tensL]
    have := tensL_mem_Q A B (i + 1) j (hA i (single a 1)) (single b 1)
    rwa [show i + 1 + j = n + 1 by omega] at this) n z hz

lemma PiB_mem_Q (πB : ∀ j, (B.S (j + 2) →₀ ℤ) →ₗ[ℤ] (B.S (j + 2) →₀ ℤ)) (n : ℕ)
    (z : TT A B →₀ ℤ) (hz : z ∈ supported ℤ ℤ (Q A B n)) :
    PiB A B πB z ∈ supported ℤ ℤ (Q A B (n + 0)) :=
  map_mem_Q_of_single _ 0 (fun n c hc => by
    obtain ⟨⟨i, j⟩, a, b⟩ := c
    change i + j = n at hc
    rw [show single (⟨(i, j), a, b⟩ : TT A B) (1 : ℤ) = tensL A B i j (single a 1) (single b 1) by
      rw [tensL_single, mul_one], PiB_tensL]
    have := tensL_mem_Q A B i j (single a 1) (πB j (single b 1))
    rw [hc] at this; simpa using this) n z hz

/-- **Exactness of `A ⊗ B` in total degree `n`** from homotopies with projections on both
factors, when in every bidegree `(i, j)` with `i + j = n` one of the projections vanishes. -/
theorem tensorC_exactAt_of_proj
    {hA : ∀ i, (A.S (i + 2) →₀ ℤ) →ₗ[ℤ] (A.S (i + 3) →₀ ℤ)}
    {πA : ∀ i, (A.S (i + 2) →₀ ℤ) →ₗ[ℤ] (A.S (i + 2) →₀ ℤ)}
    {hB : ∀ j, (B.S (j + 2) →₀ ℤ) →ₗ[ℤ] (B.S (j + 3) →₀ ℤ)}
    {πB : ∀ j, (B.S (j + 2) →₀ ℤ) →ₗ[ℤ] (B.S (j + 2) →₀ ℤ)}
    (hA0 : ∀ x, A.d 2 (hA 0 x) = x - πA 0 x)
    (hAs : ∀ i x, A.d (i + 3) (hA (i + 1) x) + hA i (A.d (i + 2) x) = x - πA (i + 1) x)
    (hB0 : ∀ y, B.d 2 (hB 0 y) = y - πB 0 y)
    (hBs : ∀ j y, B.d (j + 3) (hB (j + 1) y) + hB j (B.d (j + 2) y) = y - πB (j + 1) y)
    (hdπ : ∀ j y, B.d (j + 2) (πB (j + 1) y) = 0) (hπd : ∀ j y, πB j (B.d (j + 2) y) = 0)
    (n : ℕ) (hn : ∀ i j, i + j = n → πA i = 0 ∨ πB j = 0) :
    ExactAt (C := fun m => (tensorC A B).S m →₀ ℤ) (tensorC A B).d (fun _ => ⊤) (n + 1) := by
  have hT : ExactAt (C := fun _ => TT A B →₀ ℤ) (fun _ => dT A B)
      (fun m => supported ℤ ℤ (Pg A B m)) (n + 1) := by
    intro z hz hdz
    change z ∈ supported ℤ ℤ (Q A B n) at hz
    change dT A B z = 0 at hdz
    refine ⟨HTB A B hB z + HTA A B hA (PiB A B πB z), ?_, ?_⟩
    · show _ ∈ supported ℤ ℤ (Q A B (n + 1))
      exact Submodule.add_mem _ (HTB_mem_Q hB n z hz)
        (HTA_mem_Q hA n _ (by simpa using PiB_mem_Q πB n z hz))
    · have := cycle_eq hA0 hAs hB0 hBs hdπ hπd z hdz
      rw [PiA_PiB_eq_zero hn z hz, add_zero] at this
      exact this.symm
  have hiff := Comb.exactAt_iff_of_injective (dA := (tensorC A B).d) (dB := fun _ => dT A B)
    (fun m => (Subtype.val : (tensorC A B).S m → TT A B)) (fun _ => Subtype.val_injective)
    (fun m x => dT_comm A B m x) (fun _ => Set.univ) (n + 1)
  simp only [supported_univ] at hiff
  refine hiff.mpr ?_
  convert hT using 3 with m
  ext c
  constructor
  · rintro ⟨x, -, rfl⟩; exact x.2
  · intro hc; exact ⟨⟨c, hc⟩, trivial, rfl⟩

end Degree

end CDCompact.Smith.PermComplex.Tensor
