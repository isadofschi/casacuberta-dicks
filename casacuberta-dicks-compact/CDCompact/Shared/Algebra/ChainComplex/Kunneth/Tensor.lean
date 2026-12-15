/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.Restrict
import CDCompact.Shared.AlgebraicTopology.Smith.PermComplexBasic
import CDCompact.Shared.AlgebraicTopology.Smith.GModule

/-!
# Tensor products of chain-level `G`-complexes

For `A B : PermComplex G ℤ`, the cells of `A ⊗ B` of bidegree `(i, j)` are the pairs
`(a, b) ∈ A.S (i + 2) × B.S (j + 2)`. Only the unaugmented parts are used: dimensions `i, j ≥ 0`.
* `TT A B`: all bigraded cells.
* `tensL i j x y`: the bilinear tensor of chains of bidegree `(i, j)`.
* `dT`: the total differential `d(a ⊗ b) = da ⊗ b + (-1)^i a ⊗ db`. The horizontal part vanishes
  for `i = 0` and the vertical part for `j = 0`.
* `dT_tensL`: the Leibniz rule on tensors; `dT_dT`: `dT ∘ dT = 0`.
-/

open Finsupp CDCompact.Smith CDCompact.Smith.PermComplex

open CDCompact.ChainComplex

namespace CDCompact.Smith.PermComplex.Tensor

variable {G : Type} [Group G] (A B : PermComplex.{0} G ℤ)

/-- All bigraded cells. -/
abbrev TT : Type := Σ p : ℕ × ℕ, A.S (p.1 + 2) × B.S (p.2 + 2)

/-- The cell `a ⊗ b` of bidegree `(i, j)`. -/
abbrev mk (i j : ℕ) (a : A.S (i + 2)) (b : B.S (j + 2)) : TT A B := ⟨(i, j), a, b⟩

/-- The tensor of chains of bidegree `(i, j)`. -/
noncomputable def tensL (i j : ℕ) :
    (A.S (i + 2) →₀ ℤ) →ₗ[ℤ] (B.S (j + 2) →₀ ℤ) →ₗ[ℤ] (TT A B →₀ ℤ) :=
  Finsupp.lsum ℤ fun a => LinearMap.toSpanSingleton ℤ _
    (linearCombination ℤ fun b => single (mk A B i j a b) (1 : ℤ))

@[simp] lemma tensL_single (i j : ℕ) (a : A.S (i + 2)) (b : B.S (j + 2)) (m n : ℤ) :
    tensL A B i j (single a m) (single b n) = single (mk A B i j a b) (m * n) := by
  simp [tensL, LinearMap.toSpanSingleton_apply, linearCombination_single, smul_single, mul_comm]

/-- Horizontal part of the differential on a cell. -/
noncomputable def hd : TT A B → (TT A B →₀ ℤ)
  | ⟨(0, _), _, _⟩ => 0
  | ⟨(i + 1, j), a, b⟩ => tensL A B i j (A.d (i + 2) (single a 1)) (single b 1)

/-- Vertical part of the differential on a cell. -/
noncomputable def vd : TT A B → (TT A B →₀ ℤ)
  | ⟨(_, 0), _, _⟩ => 0
  | ⟨(i, j + 1), a, b⟩ => tensL A B i j (single a 1) (B.d (j + 2) (single b 1))

/-- The total differential. -/
noncomputable def dT : (TT A B →₀ ℤ) →ₗ[ℤ] (TT A B →₀ ℤ) :=
  linearCombination ℤ fun c => hd A B c + ((-1 : ℤ) ^ c.1.1) • vd A B c

/-- The horizontal part on tensors of bidegree `(i, j)`. -/
noncomputable def H : ∀ (i j : ℕ), (A.S (i + 2) →₀ ℤ) → (B.S (j + 2) →₀ ℤ) → (TT A B →₀ ℤ)
  | 0, _, _, _ => 0
  | i + 1, j, x, y => tensL A B i j (A.d (i + 2) x) y

/-- The vertical part on tensors of bidegree `(i, j)`. -/
noncomputable def V : ∀ (i j : ℕ), (A.S (i + 2) →₀ ℤ) → (B.S (j + 2) →₀ ℤ) → (TT A B →₀ ℤ)
  | _, 0, _, _ => 0
  | i, j + 1, x, y => tensL A B i j x (B.d (j + 2) y)

lemma dT_single (i j : ℕ) (a : A.S (i + 2)) (b : B.S (j + 2)) (c : ℤ) :
    dT A B (single (mk A B i j a b) c) =
      c • (H A B i j (single a 1) (single b 1) + ((-1 : ℤ) ^ i) • V A B i j (single a 1) (single b 1)) := by
  rw [dT, linearCombination_single]
  congr 2
  · rcases i with _ | i <;> rfl
  · rcases j with _ | j <;> rfl

/-- **Leibniz rule.** -/
theorem dT_tensL (i j : ℕ) (x : A.S (i + 2) →₀ ℤ) (y : B.S (j + 2) →₀ ℤ) :
    dT A B (tensL A B i j x y) = H A B i j x y + ((-1 : ℤ) ^ i) • V A B i j x y := by
  induction x using Finsupp.induction_linear with
  | zero =>
    rcases i with _ | i <;> rcases j with _ | j <;> simp [H, V]
  | add x x' hx hx' =>
    rw [map_add, LinearMap.add_apply, map_add, hx, hx']
    rcases i with _ | i <;> rcases j with _ | j <;> simp [H, V, map_add] <;> abel
  | single a m =>
    induction y using Finsupp.induction_linear with
    | zero => rcases i with _ | i <;> rcases j with _ | j <;> simp [H, V]
    | add y y' hy hy' =>
      rw [map_add, map_add, hy, hy']
      rcases i with _ | i <;> rcases j with _ | j <;> simp [H, V, map_add] <;> abel
    | single b n =>
      rw [tensL_single, dT_single]
      have ha : single a m = m • single a (1 : ℤ) := by rw [smul_single_one]
      have hb : single b n = n • single b (1 : ℤ) := by rw [smul_single_one]
      rw [ha, hb]
      rcases i with _ | i <;> rcases j with _ | j <;>
        simp only [H, V, map_smul, LinearMap.smul_apply, smul_smul, smul_add, zero_add,
          add_zero, smul_zero] <;> ring_nf

/-- **`dT ∘ dT = 0`.** -/
theorem dT_dT (z : TT A B →₀ ℤ) : dT A B (dT A B z) = 0 := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
  | single c n =>
    obtain ⟨⟨i, j⟩, a, b⟩ := c
    have hc : single (⟨(i, j), a, b⟩ : TT A B) n = tensL A B i j (single a n) (single b 1) := by
      rw [tensL_single, mul_one]
    rw [hc, dT_tensL, map_add, map_smul]
    rcases i with _ | _ | i <;> rcases j with _ | _ | j <;>
      simp only [H, V, dT_tensL, A.dd, B.dd, map_zero, LinearMap.zero_apply, smul_zero,
        zero_add, add_zero, smul_add, pow_succ, pow_zero, one_mul, mul_neg, mul_one, neg_smul,
        one_smul, smul_neg, neg_neg, smul_smul] <;> abel

/-! ### Supports -/

/-- `tensL` of chains supported on `sx`, `sy` is supported on the corresponding pairs. -/
lemma tensL_mem_supported {i j : ℕ} {sx : Set (A.S (i + 2))} {sy : Set (B.S (j + 2))}
    {x : A.S (i + 2) →₀ ℤ} {y : B.S (j + 2) →₀ ℤ} (hx : x ∈ supported ℤ ℤ sx)
    (hy : y ∈ supported ℤ ℤ sy) (T : Set (TT A B))
    (hT : ∀ a ∈ sx, ∀ b ∈ sy, mk A B i j a b ∈ T) :
    tensL A B i j x y ∈ supported ℤ ℤ T := by
  have hxle : supported ℤ ℤ sx ≤
      (supported ℤ ℤ T).comap ((tensL A B i j).flip y) := by
    rw [supported_eq_span_single, Submodule.span_le]
    rintro _ ⟨a, ha, rfl⟩
    show tensL A B i j (single a 1) y ∈ supported ℤ ℤ T
    have hyle : supported ℤ ℤ sy ≤ (supported ℤ ℤ T).comap (tensL A B i j (single a 1)) := by
      rw [supported_eq_span_single, Submodule.span_le]
      rintro _ ⟨b, hb, rfl⟩
      show tensL A B i j (single a 1) (single b 1) ∈ supported ℤ ℤ T
      rw [tensL_single]
      exact single_mem_supported ℤ _ (hT a ha b hb)
    exact hyle hy
  exact hxle hx

/-- The cells of total degree `k`. -/
def Q (k : ℕ) : Set (TT A B) := {c | c.1.1 + c.1.2 = k}

lemma tensL_mem_Q (i j : ℕ) (x : A.S (i + 2) →₀ ℤ) (y : B.S (j + 2) →₀ ℤ) :
    tensL A B i j x y ∈ supported ℤ ℤ (Q A B (i + j)) := by
  refine tensL_mem_supported A B (sx := Set.univ) (sy := Set.univ) ?_ ?_ _
    (fun a _ b _ => rfl)
  · rw [supported_univ]; exact Submodule.mem_top
  · rw [supported_univ]; exact Submodule.mem_top

/-- `dT` lowers the total degree by one. -/
lemma dT_mem_Q {k : ℕ} {c : TT A B} (hc : c ∈ Q A B (k + 1)) (n : ℤ) :
    dT A B (single c n) ∈ supported ℤ ℤ (Q A B k) := by
  obtain ⟨⟨i, j⟩, a, b⟩ := c
  change i + j = k + 1 at hc
  rw [dT_single]
  refine Submodule.smul_mem _ _ (Submodule.add_mem _ ?_ (Submodule.smul_mem _ _ ?_))
  · rcases i with _ | i
    · exact zero_mem _
    · have := tensL_mem_Q A B i j (A.d (i + 2) (single a 1)) (single b 1)
      rwa [show i + j = k by omega] at this
  · rcases j with _ | j
    · exact zero_mem _
    · have := tensL_mem_Q A B i j (single a 1) (B.d (j + 2) (single b 1))
      rwa [show i + j = k by omega] at this

/-- `dT` vanishes in total degree `0`. -/
lemma dT_Q_zero {c : TT A B} (hc : c ∈ Q A B 0) (n : ℤ) : dT A B (single c n) = 0 := by
  obtain ⟨⟨i, j⟩, a, b⟩ := c
  change i + j = 0 at hc
  obtain ⟨rfl, rfl⟩ : i = 0 ∧ j = 0 := ⟨by omega, by omega⟩
  rw [dT_single]
  simp [H, V]

/-! ### The diagonal action -/

lemma smul_mk (g : G) (i j : ℕ) (a : A.S (i + 2)) (b : B.S (j + 2)) :
    g • mk A B i j a b = mk A B i j (g • a) (g • b) := rfl

lemma act_tensL (g : G) (i j : ℕ) (x : A.S (i + 2) →₀ ℤ) (y : B.S (j + 2) →₀ ℤ) :
    act ℤ g (tensL A B i j x y) = tensL A B i j (act ℤ g x) (act ℤ g y) := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x x' hx hx' => simp only [map_add, LinearMap.add_apply, hx, hx']
  | single a m =>
    induction y using Finsupp.induction_linear with
    | zero => simp
    | add y y' hy hy' => simp only [map_add, hy, hy']
    | single b n => rw [tensL_single, act_single, act_single, act_single, tensL_single]; rfl

/-- **`dT` is equivariant.** -/
theorem dT_act (g : G) (z : TT A B →₀ ℤ) : dT A B (act ℤ g z) = act ℤ g (dT A B z) := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => simp only [map_add, hx, hy]
  | single c n =>
    obtain ⟨⟨i, j⟩, a, b⟩ := c
    rw [act_single]
    show dT A B (single (mk A B i j (g • a) (g • b)) n) = act ℤ g (dT A B (single (mk A B i j a b) n))
    rw [dT_single, dT_single, map_smul, map_add, map_smul]
    congr 2
    · rcases i with _ | i
      · simp [H]
      · simp only [H]
        rw [act_tensL, ← A.equivariant, act_single, act_single]
    · rcases j with _ | j
      · simp [V]
      · simp only [V]
        rw [act_tensL, ← B.equivariant, act_single, act_single]

/-- **(Stab)** for `dT`: the boundary of a `g`-fixed cell is supported on `g`-fixed cells. -/
theorem dT_stab (g : G) (c : TT A B) (hc : g • c = c) :
    dT A B (single c 1) ∈ supported ℤ ℤ {t | g • t = t} := by
  obtain ⟨⟨i, j⟩, a, b⟩ := c
  have hc' : (⟨(i, j), (g • a, g • b)⟩ : TT A B) = ⟨(i, j), (a, b)⟩ := hc
  have hp := Prod.ext_iff.mp (eq_of_heq (Sigma.mk.inj_iff.mp hc').2)
  have ha : g • a = a := hp.1
  have hb : g • b = b := hp.2
  have hT : ∀ {i' j'} (x : A.S (i' + 2) →₀ ℤ) (y : B.S (j' + 2) →₀ ℤ),
      x ∈ supported ℤ ℤ {t | g • t = t} → y ∈ supported ℤ ℤ {t | g • t = t} →
        tensL A B i' j' x y ∈ supported ℤ ℤ {t | g • t = t} := fun x y hx hy =>
    tensL_mem_supported A B hx hy _ fun a' ha' b' hb' => by
      show g • mk A B _ _ a' b' = mk A B _ _ a' b'
      rw [smul_mk, show g • a' = a' from ha', show g • b' = b' from hb']
  have hsa : single a (1 : ℤ) ∈ supported ℤ ℤ {t | g • t = t} := single_mem_supported ℤ 1 ha
  have hsb : single b (1 : ℤ) ∈ supported ℤ ℤ {t | g • t = t} := single_mem_supported ℤ 1 hb
  rw [dT_single, one_smul]
  refine Submodule.add_mem _ ?_ (Submodule.smul_mem _ _ ?_)
  · rcases i with _ | i
    · exact zero_mem _
    · exact hT _ _ (A.stab (i + 2) g a ha) hsb
  · rcases j with _ | j
    · exact zero_mem _
    · exact hT _ _ hsa (B.stab (j + 2) g b hb)

/-! ### The tensor product as a `PermComplex` -/

/-- The graded pieces in the shifted indexing (`S 0 = S 1 = ∅`). -/
def Pg : ℕ → Set (TT A B)
  | 0 => ∅
  | 1 => ∅
  | k + 2 => Q A B k

lemma Pg_smul (n : ℕ) (g : G) (c : TT A B) (hc : c ∈ Pg A B n) : g • c ∈ Pg A B n := by
  match n with
  | 0 => exact hc
  | 1 => exact hc
  | k + 2 => exact hc

lemma dT_mem_Pg (n : ℕ) (x : TT A B →₀ ℤ) (hx : x ∈ supported ℤ ℤ (Pg A B (n + 1))) :
    dT A B x ∈ supported ℤ ℤ (Pg A B n) := by
  have hspan : ∀ (s t : Set (TT A B)), (∀ c ∈ s, dT A B (single c 1) ∈ supported ℤ ℤ t) →
      ∀ x ∈ supported ℤ ℤ s, dT A B x ∈ supported ℤ ℤ t := by
    intro s t h x hx
    have : supported ℤ ℤ s ≤ (supported ℤ ℤ t).comap (dT A B) := by
      rw [supported_eq_span_single, Submodule.span_le]
      rintro _ ⟨c, hc, rfl⟩
      exact h c hc
    exact this hx
  match n with
  | 0 => exact hspan _ _ (fun c hc => (hc : c ∈ (∅ : Set (TT A B))).elim) x hx
  | 1 => exact hspan _ _ (fun c hc => by rw [dT_Q_zero A B hc]; exact zero_mem _) x hx
  | k + 2 => exact hspan _ _ (fun c hc => dT_mem_Q A B hc 1) x hx

/-- **The tensor product `A ⊗ B`** (unaugmented), as a chain-level `G`-complex: its cells in
`S (k + 2)` are the pairs of total dimension `k`. -/
lemma dT_comm (m : ℕ) (y : ↥(Pg A B (m + 1)) →₀ ℤ) :
    dT A B (mapDomain Subtype.val y) =
      mapDomain Subtype.val (dRes (fun _ => dT A B) (Pg A B) m y) :=
  dRes_comm (dT_mem_Pg A B) m y

/-- **The tensor product `A ⊗ B`** (unaugmented), as a chain-level `G`-complex: its cells in
`S (k + 2)` are the pairs of total dimension `k`. -/
noncomputable def tensorC : PermComplex.{0} G ℤ where
  S n := Pg A B n
  mulAction n := Tree.subAction (· ∈ Pg A B n) (fun g c hc => Pg_smul A B n g c hc)
  d n := dRes (fun _ => dT A B) (Pg A B) n
  dd n x := by
    apply mapDomain_injective Subtype.val_injective
    rw [← dT_comm, ← dT_comm, dT_dT, mapDomain_zero]
  equivariant n h x := by
    let _ := fun n => Tree.subAction (· ∈ Pg A B n) (fun g c hc => Pg_smul A B n g c hc)
    apply mapDomain_injective Subtype.val_injective
    have hv : ∀ m (y : ↥(Pg A B m) →₀ ℤ), mapDomain Subtype.val (act ℤ h y) =
        act ℤ h (mapDomain Subtype.val y) := fun m y => by
      simp only [act, lmapDomain_apply, ← mapDomain_comp]
      rfl
    rw [← dT_comm, hv, dT_act, hv, dT_comm]
  stab n h s hs := by
    let _ := fun n => Tree.subAction (· ∈ Pg A B n) (fun g c hc => Pg_smul A B n g c hc)
    have hs' : h • s.1 = s.1 := congrArg Subtype.val hs
    have hT := dT_stab A B h s.1 hs'
    have hc := dT_comm A B n (single s 1)
    rw [mapDomain_single] at hc
    rw [mem_supported] at hT ⊢
    intro t ht
    have : t.1 ∈ (dT A B (single s.1 1)).support := by
      rw [hc, Finsupp.mem_support_iff, mapDomain_apply_of_injective Subtype.val_injective]
      exact Finsupp.mem_support_iff.mp ht
    exact Subtype.ext (hT this)

/-! ### The shifted augmented complex -/

/-- **`C̃[1]`**: the augmented complex shifted up by one, so `S (n + 1) = C.S n`. Its `k`-cells
(index `k + 2`) are the `(k − 1)`-cells of `C`; the augmentation point is the unique `0`-cell.
This is `C(ΣX, x₀)` for the unreduced suspension. -/
noncomputable def shiftC (C : PermComplex.{0} G ℤ) : PermComplex.{0} G ℤ where
  S n := match n with
    | 0 => PEmpty
    | n + 1 => C.S n
  mulAction n := match n with
    | 0 => Comb.CombComplex.trivAct PEmpty
    | n + 1 => C.mulAction n
  d n := match n with
    | 0 => 0
    | n + 1 => C.d n
  dd n x := match n with
    | 0 => rfl
    | n + 1 => C.dd n x
  equivariant n h x := match n with
    | 0 => by simp
    | n + 1 => C.equivariant n h x
  stab n h s hs := match n with
    | 0 => by simp
    | n + 1 => C.stab n h s hs

end CDCompact.Smith.PermComplex.Tensor
