/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.Smith.Abstract

/-!
# Elementary collapses of based chain complexes

A based complex has `ℤ`-bases `A n` and differentials `d n : ℤ[A (n+1)] → ℤ[A n]`. A family of
cells `Y` (one set per degree) defines the submodules of chains supported on `Y`, and
`ExactOn d Y` is exactness of those (`Smith.ExactAt` in every degree).

**Free pairs.** Let `a i ∈ Y (n+1)`, `b i ∈ Y n` (`i : ι`) be such that
* the coefficient of `b i` in `d (a i)` is a sign `ε i` (`ε i * ε i = 1`);
* `b i` occurs in the boundary of no other cell of `Y (n+1)`.

Removing all `a i` and `b i` (giving `Y'`) does not change exactness: `Collapse.exactOn_iff`.
The pairs are removed in parallel.

**Triangular collapses** (`TriCollapse`). As above, except that `b i` may also occur in the
boundary of `a j` when `ht i < ht j`, for a height `ht : ι → ℕ`. Again exactness is unchanged
(`TriCollapse.exactOn_iff`). No finiteness is assumed: the family of pairs may be infinite with
unbounded heights (this is what the realization of infinite combinatorial complexes needs).
-/

open Finsupp

namespace CDCompact.Comb.Realization

variable {A : ℕ → Type*} (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))

/-- Exactness of the chains supported on the cell family `Y`, in every degree. -/
def ExactOn (Y : ∀ n, Set (A n)) : Prop :=
  ∀ m, Smith.ExactAt d (fun n => supported ℤ ℤ (Y n)) m

/-- The data of a parallel elementary collapse in degree `n` (pairs `(a i, b i)`). -/
structure Collapse (n : ℕ) (Y Y' : ∀ n, Set (A n)) where
  ι : Type*
  a : ι → A (n + 1)
  b : ι → A n
  ε : ι → ℤ
  a_inj : Function.Injective a
  b_inj : Function.Injective b
  ε_sq : ∀ i, ε i * ε i = 1
  dd : ∀ k x, d k (d (k + 1) x) = 0
  eq_ne : ∀ k, k ≠ n → k ≠ n + 1 → Y k = Y' k
  eq_n : Y n = Y' n ∪ Set.range b
  eq_n1 : Y (n + 1) = Y' (n + 1) ∪ Set.range a
  b_not : ∀ i, b i ∉ Y' n
  a_not : ∀ i, a i ∉ Y' (n + 1)
  closed : ∀ c ∈ Y (n + 1), d n (single c 1) ∈ supported ℤ ℤ (Y n)
  coeff_self : ∀ i, d n (single (a i) 1) (b i) = ε i
  coeff_other : ∀ c ∈ Y (n + 1), ∀ i, c ≠ a i → d n (single c 1) (b i) = 0

namespace Collapse

variable {d} {n : ℕ} {Y Y' : ∀ n, Set (A n)} (P : Collapse d n Y Y')
include P

lemma sub (k : ℕ) : Y' k ⊆ Y k := by
  by_cases h0 : k = n
  · subst h0; rw [P.eq_n]; exact Set.subset_union_left
  by_cases h1 : k = n + 1
  · subst h1; rw [P.eq_n1]; exact Set.subset_union_left
  rw [P.eq_ne k h0 h1]

lemma a_mem (i : P.ι) : P.a i ∈ Y (n + 1) := by rw [P.eq_n1]; exact Or.inr ⟨i, rfl⟩

lemma b_mem (i : P.ι) : P.b i ∈ Y n := by rw [P.eq_n]; exact Or.inr ⟨i, rfl⟩

/-- The `b i`-coefficient of the boundary of a chain on `Y (n+1)` is `x (a i) * ε i`. -/
lemma d_apply_b {x : A (n + 1) →₀ ℤ} (hx : x ∈ supported ℤ ℤ (Y (n + 1))) (i : P.ι) :
    d n x (P.b i) = x (P.a i) * P.ε i := by
  classical
  conv_lhs => rw [← x.sum_single]
  rw [map_finsuppSum, Finsupp.sum_apply, Finsupp.sum]
  have hterm : ∀ c ∈ x.support, d n (single c (x c)) (P.b i) =
      if c = P.a i then x c * P.ε i else 0 := by
    intro c hc
    have hcY : c ∈ Y (n + 1) := (mem_supported _ _).mp hx hc
    rw [← smul_single_one, map_smul, Finsupp.smul_apply, smul_eq_mul]
    split_ifs with h
    · subst h; rw [P.coeff_self]
    · rw [P.coeff_other c hcY i h, mul_zero]
  rw [Finset.sum_congr rfl hterm, Finset.sum_ite_eq']
  split_ifs with h
  · rfl
  · rw [Finsupp.notMem_support_iff.mp h, zero_mul]

/-- The correction: `Σ x (b i) ε i · a i`. -/
noncomputable def corr (x : A n →₀ ℤ) : A (n + 1) →₀ ℤ :=
  (comapDomain P.b x P.b_inj.injOn).sum fun i c => single (P.a i) (c * P.ε i)

lemma corr_mem (x : A n →₀ ℤ) : P.corr x ∈ supported ℤ ℤ (Y (n + 1)) :=
  Submodule.sum_mem _ fun _ _ => single_mem_supported ℤ _ (P.a_mem _)

lemma corr_apply_a (x : A n →₀ ℤ) (i : P.ι) : P.corr x (P.a i) = x (P.b i) * P.ε i := by
  classical
  unfold corr
  rw [Finsupp.sum_apply, Finsupp.sum_eq_single i]
  · rw [single_eq_same, comapDomain_apply]
  · intro j _ hji
    rw [single_eq_of_ne (fun h => hji (P.a_inj h).symm)]
  · intro h
    simp
/-- **Correction**: subtracting the boundary of `corr x` kills all `b`-coefficients. -/
lemma sub_d_corr_mem {x : A n →₀ ℤ} (hx : x ∈ supported ℤ ℤ (Y n)) :
    x - d n (P.corr x) ∈ supported ℤ ℤ (Y' n) := by
  have hd : d n (P.corr x) ∈ supported ℤ ℤ (Y n) := by
    have := P.corr_mem x
    rw [mem_supported] at this
    rw [← (P.corr x).sum_single, map_finsuppSum]
    refine Submodule.sum_mem _ fun c hc => ?_
    dsimp only
    rw [← smul_single_one, map_smul]
    exact Submodule.smul_mem _ _ (P.closed c (this hc))
  have hmem := Submodule.sub_mem _ hx hd
  rw [mem_supported] at hmem ⊢
  intro s hs
  have hsY := hmem hs
  rw [P.eq_n] at hsY
  rcases hsY with h | ⟨i, rfl⟩
  · exact h
  · exfalso
    apply Finsupp.mem_support_iff.mp hs
    rw [Finsupp.sub_apply, P.d_apply_b (P.corr_mem x), corr_apply_a, mul_assoc, P.ε_sq, mul_one,
      sub_self]

lemma mem_Y'_of_coeff {x : A (n + 1) →₀ ℤ} (hx : x ∈ supported ℤ ℤ (Y (n + 1)))
    (h : ∀ i, d n x (P.b i) = 0) : x ∈ supported ℤ ℤ (Y' (n + 1)) := by
  rw [mem_supported] at hx ⊢
  intro c hc
  have hcY := hx hc
  rw [P.eq_n1] at hcY
  rcases hcY with h' | ⟨i, rfl⟩
  · exact h'
  · exfalso
    have := h i
    rw [P.d_apply_b ((mem_supported _ _).mpr hx)] at this
    have hε : P.ε i ≠ 0 := fun h0 => by simpa [h0] using P.ε_sq i
    exact Finsupp.mem_support_iff.mp hc ((mul_eq_zero.mp this).resolve_right hε)

lemma sup_le {k : ℕ} : supported ℤ ℤ (Y' k) ≤ supported ℤ ℤ (Y k) :=
  Finsupp.supported_mono (P.sub k)

/-- `Y'` exact ⇒ `Y` exact. -/
theorem exactOn_of_exactOn' (h : ExactOn d Y') : ExactOn d Y := by
  intro m z hz hdz
  by_cases h0 : m + 1 = n
  · subst h0
    obtain ⟨w, hw, hdw⟩ := h m _ (P.sub_d_corr_mem hz)
      (by rw [map_sub, hdz, P.dd, sub_zero])
    refine ⟨w + P.corr z, Submodule.add_mem _ (P.sup_le hw) (P.corr_mem z), ?_⟩
    rw [map_add, hdw, sub_add_cancel]
  by_cases h1 : m = n
  · subst h1
    have hz' := P.mem_Y'_of_coeff hz fun i => by rw [hdz, Finsupp.zero_apply]
    obtain ⟨w, hw, hdw⟩ := h m z hz' hdz
    exact ⟨w, P.sup_le hw, hdw⟩
  have hz' : z ∈ supported ℤ ℤ (Y' (m + 1)) := by
    rwa [← P.eq_ne (m + 1) h0 (by omega)]
  obtain ⟨w, hw, hdw⟩ := h m z hz' hdz
  exact ⟨w, P.sup_le hw, hdw⟩

/-- `Y` exact ⇒ `Y'` exact. -/
theorem exactOn'_of_exactOn (h : ExactOn d Y) : ExactOn d Y' := by
  intro m z hz hdz
  obtain ⟨w, hw, hdw⟩ := h m z (P.sup_le hz) hdz
  by_cases h0 : m + 2 = n
  · subst h0
    refine ⟨w - d (m + 2) (P.corr w), P.sub_d_corr_mem hw, ?_⟩
    rw [map_sub, P.dd, sub_zero, hdw]
  by_cases h1 : m + 1 = n
  · subst h1
    refine ⟨w, P.mem_Y'_of_coeff hw fun i => ?_, hdw⟩
    rw [hdw]
    exact Finsupp.notMem_support_iff.mp fun hs => P.b_not i ((mem_supported _ _).mp hz hs)
  have hw' : w ∈ supported ℤ ℤ (Y' (m + 2)) := by
    rwa [← P.eq_ne (m + 2) h0 (by omega)]
  exact ⟨w, hw', hdw⟩

/-- **An elementary collapse preserves exactness.** -/
theorem exactOn_iff : ExactOn d Y ↔ ExactOn d Y' :=
  ⟨P.exactOn'_of_exactOn, P.exactOn_of_exactOn'⟩

end Collapse

/-! ### Triangular collapses

The pairs carry a height `ht : ι → ℕ`, and `b i` may also occur in the boundary of `a j` when
`ht i < ht j`. No bound on the heights is needed (the family of pairs may be infinite with
unbounded heights): a chain is pushed off the `b i` by induction on the height
(`single_b_mem_pushable`), and each step involves only the finitely many cells in the support
of one boundary. Heights in `ℕ` are what makes this terminate: a half-line with pairs
`(a i, b i)`, `d (a i) = b i - b (i + 1)`, admits no such height, and removing all its pairs
would change `H₀`. -/

/-- The chains of degree `n` that are homologous, by a boundary of a chain on `Y (n + 1)`, to a
chain on `Y' n`. -/
def Pushable (n : ℕ) (Y Y' : ∀ n, Set (A n)) : Submodule ℤ (A n →₀ ℤ) where
  carrier := {x | ∃ w ∈ supported ℤ ℤ (Y (n + 1)), x - d n w ∈ supported ℤ ℤ (Y' n)}
  add_mem' := by
    rintro x y ⟨w, hw, hx⟩ ⟨w', hw', hy⟩
    refine ⟨w + w', Submodule.add_mem _ hw hw', ?_⟩
    have := Submodule.add_mem _ hx hy
    rwa [map_add, add_sub_add_comm]
  zero_mem' := ⟨0, Submodule.zero_mem _, by rw [map_zero, sub_zero]; exact Submodule.zero_mem _⟩
  smul_mem' := by
    rintro c x ⟨w, hw, hx⟩
    refine ⟨c • w, Submodule.smul_mem _ c hw, ?_⟩
    rw [map_smul, ← smul_sub]; exact Submodule.smul_mem _ c hx

/-- A collapse in which the pairs are removed in order of decreasing height: `b i` may also occur
in the boundary of `a j` for `ht i < ht j`. -/
structure TriCollapse (n : ℕ) (Y Y' : ∀ n, Set (A n)) where
  ι : Type*
  a : ι → A (n + 1)
  b : ι → A n
  ε : ι → ℤ
  ht : ι → ℕ
  a_inj : Function.Injective a
  b_inj : Function.Injective b
  ε_sq : ∀ i, ε i * ε i = 1
  dd : ∀ k x, d k (d (k + 1) x) = 0
  eq_ne : ∀ k, k ≠ n → k ≠ n + 1 → Y k = Y' k
  eq_n : Y n = Y' n ∪ Set.range b
  eq_n1 : Y (n + 1) = Y' (n + 1) ∪ Set.range a
  b_not : ∀ i, b i ∉ Y' n
  a_not : ∀ i, a i ∉ Y' (n + 1)
  closed : ∀ c ∈ Y (n + 1), d n (single c 1) ∈ supported ℤ ℤ (Y n)
  coeff_self : ∀ i, d n (single (a i) 1) (b i) = ε i
  coeff_other : ∀ c ∈ Y (n + 1), ∀ i, c ≠ a i → d n (single c 1) (b i) ≠ 0 →
    ∃ j, c = a j ∧ ht i < ht j

namespace TriCollapse

variable {d} {n : ℕ} {Y Y' : ∀ n, Set (A n)} (P : TriCollapse d n Y Y')
include P

lemma sub (k : ℕ) : Y' k ⊆ Y k := by
  by_cases h0 : k = n
  · subst h0; rw [P.eq_n]; exact Set.subset_union_left
  by_cases h1 : k = n + 1
  · subst h1; rw [P.eq_n1]; exact Set.subset_union_left
  rw [P.eq_ne k h0 h1]

lemma sup_le {k : ℕ} : supported ℤ ℤ (Y' k) ≤ supported ℤ ℤ (Y k) :=
  Finsupp.supported_mono (P.sub k)

lemma a_mem (i : P.ι) : P.a i ∈ Y (n + 1) := by rw [P.eq_n1]; exact Or.inr ⟨i, rfl⟩

lemma b_mem (i : P.ι) : P.b i ∈ Y n := by rw [P.eq_n]; exact Or.inr ⟨i, rfl⟩

/-- `b j` occurs in the boundary of `a i` (`j ≠ i`) only for `ht j < ht i`. -/
lemma ht_lt {i j : P.ι} (hji : j ≠ i) (hne : d n (single (P.a i) 1) (P.b j) ≠ 0) :
    P.ht j < P.ht i := by
  obtain ⟨k, hk, hlt⟩ := P.coeff_other _ (P.a_mem i) j (P.a_inj.ne hji.symm) hne
  rwa [← P.a_inj hk] at hlt

omit P in
lemma single_mem_pushable {y : A n} (hy : y ∈ Y' n) (c : ℤ) :
    single y c ∈ Pushable d n Y Y' :=
  ⟨0, Submodule.zero_mem _, by rw [map_zero, sub_zero]; exact single_mem_supported ℤ c hy⟩

/-- **Pushing one `b i`**, by induction on its height. -/
lemma single_b_mem_pushable (i : P.ι) : single (P.b i) 1 ∈ Pushable d n Y Y' := by
  classical
  suffices h : ∀ m, ∀ i, P.ht i = m → single (P.b i) 1 ∈ Pushable d n Y Y' from h _ i rfl
  intro m
  induction m using Nat.strong_induction_on with
  | _ m ih =>
  intro i hi
  set r := single (P.b i) 1 - P.ε i • d n (single (P.a i) 1) with hr_def
  have hrY : r ∈ supported ℤ ℤ (Y n) :=
    Submodule.sub_mem _ (single_mem_supported ℤ _ (P.b_mem i))
      (Submodule.smul_mem _ _ (P.closed _ (P.a_mem i)))
  have hr : r ∈ Pushable d n Y Y' := by
    rw [← r.sum_single]
    refine Submodule.sum_mem _ fun y hy => ?_
    have hyY := (mem_supported _ _).mp hrY hy
    rw [P.eq_n] at hyY
    rcases hyY with hy' | ⟨j, rfl⟩
    · exact single_mem_pushable hy' _
    · have hji : j ≠ i := by
        rintro rfl
        apply Finsupp.mem_support_iff.mp hy
        rw [hr_def, Finsupp.sub_apply, Finsupp.smul_apply, P.coeff_self, single_eq_same,
          smul_eq_mul, P.ε_sq, sub_self]
      have hne : d n (single (P.a i) 1) (P.b j) ≠ 0 := by
        intro h0
        apply Finsupp.mem_support_iff.mp hy
        rw [hr_def, Finsupp.sub_apply, Finsupp.smul_apply, h0,
          single_eq_of_ne (fun h => hji (P.b_inj h)), smul_zero, sub_zero]
      rw [← smul_single_one]
      exact Submodule.smul_mem _ _ (ih _ (hi ▸ P.ht_lt hji hne) j rfl)
  obtain ⟨w, hw, hrw⟩ := hr
  refine ⟨w + P.ε i • single (P.a i) 1, Submodule.add_mem _ hw
    (Submodule.smul_mem _ _ (single_mem_supported ℤ _ (P.a_mem i))), ?_⟩
  convert hrw using 1
  rw [hr_def, map_add, map_smul]
  abel

/-- **Every chain on `Y n` is homologous to a chain on `Y' n`.** -/
lemma mem_pushable {x : A n →₀ ℤ} (hx : x ∈ supported ℤ ℤ (Y n)) : x ∈ Pushable d n Y Y' := by
  rw [supported_eq_span_single] at hx
  refine Submodule.span_le.mpr ?_ hx
  rintro _ ⟨y, hy, rfl⟩
  rw [P.eq_n] at hy
  rcases hy with hy | ⟨i, rfl⟩
  · exact single_mem_pushable hy 1
  · exact P.single_b_mem_pushable i

/-- A chain on `Y (n+1)` whose boundary has no `b`-coefficients lies on `Y' (n+1)`: look at an
`a i` of maximal height in its support. -/
lemma mem_Y'_of_coeff {x : A (n + 1) →₀ ℤ} (hx : x ∈ supported ℤ ℤ (Y (n + 1)))
    (h : ∀ i, d n x (P.b i) = 0) : x ∈ supported ℤ ℤ (Y' (n + 1)) := by
  classical
  by_contra hcon
  rw [mem_supported] at hx hcon
  have hT : (x.support.preimage P.a P.a_inj.injOn).Nonempty := by
    rw [Set.not_subset] at hcon
    obtain ⟨c, hc, hc'⟩ := hcon
    have hcY := hx hc
    rw [P.eq_n1] at hcY
    rcases hcY with h' | ⟨i, rfl⟩
    · exact absurd h' hc'
    · exact ⟨i, Finset.mem_preimage.mpr hc⟩
  obtain ⟨i, hi, hmax⟩ := Finset.exists_max_image _ P.ht hT
  have hcoef : d n x (P.b i) = x (P.a i) * P.ε i := by
    conv_lhs => rw [← x.sum_single]
    rw [map_finsuppSum, Finsupp.sum_apply, Finsupp.sum, Finset.sum_eq_single (P.a i)]
    · rw [← smul_single_one, map_smul, Finsupp.smul_apply, smul_eq_mul, P.coeff_self]
    · intro c hc hca
      rw [← smul_single_one, map_smul, Finsupp.smul_apply, smul_eq_mul]
      by_contra hne
      obtain ⟨j, rfl, hj⟩ := P.coeff_other c (hx hc) i hca (right_ne_zero_of_mul hne)
      exact absurd (hmax j (Finset.mem_preimage.mpr hc)) (not_le.mpr hj)
    · intro hn
      rw [Finsupp.notMem_support_iff.mp hn, single_zero, map_zero, Finsupp.zero_apply]
  have hε : P.ε i ≠ 0 := fun h0 => by simpa [h0] using P.ε_sq i
  rw [h i] at hcoef
  exact Finsupp.mem_support_iff.mp (Finset.mem_preimage.mp hi)
    ((mul_eq_zero.mp hcoef.symm).resolve_right hε)

/-- `Y'` exact ⇒ `Y` exact. -/
theorem exactOn_of_exactOn' (h : ExactOn d Y') : ExactOn d Y := by
  intro m z hz hdz
  by_cases h0 : m + 1 = n
  · subst h0
    obtain ⟨w₀, hw₀, hzw⟩ := P.mem_pushable hz
    obtain ⟨w, hw, hdw⟩ := h m _ hzw (by rw [map_sub, hdz, P.dd, sub_zero])
    refine ⟨w + w₀, Submodule.add_mem _ (P.sup_le hw) hw₀, ?_⟩
    rw [map_add, hdw, sub_add_cancel]
  by_cases h1 : m = n
  · subst h1
    have hz' := P.mem_Y'_of_coeff hz fun i => by rw [hdz, Finsupp.zero_apply]
    obtain ⟨w, hw, hdw⟩ := h m z hz' hdz
    exact ⟨w, P.sup_le hw, hdw⟩
  have hz' : z ∈ supported ℤ ℤ (Y' (m + 1)) := by
    rwa [← P.eq_ne (m + 1) h0 (by omega)]
  obtain ⟨w, hw, hdw⟩ := h m z hz' hdz
  exact ⟨w, P.sup_le hw, hdw⟩

/-- `Y` exact ⇒ `Y'` exact. -/
theorem exactOn'_of_exactOn (h : ExactOn d Y) : ExactOn d Y' := by
  intro m z hz hdz
  obtain ⟨w, hw, hdw⟩ := h m z (P.sup_le hz) hdz
  by_cases h0 : m + 2 = n
  · subst h0
    obtain ⟨w₀, -, hww⟩ := P.mem_pushable hw
    refine ⟨w - d (m + 2) w₀, hww, ?_⟩
    rw [map_sub, P.dd, sub_zero, hdw]
  by_cases h1 : m + 1 = n
  · subst h1
    refine ⟨w, P.mem_Y'_of_coeff hw fun i => ?_, hdw⟩
    rw [hdw]
    exact Finsupp.notMem_support_iff.mp fun hs => P.b_not i ((mem_supported _ _).mp hz hs)
  have hw' : w ∈ supported ℤ ℤ (Y' (m + 2)) := by
    rwa [← P.eq_ne (m + 2) h0 (by omega)]
  exact ⟨w, hw', hdw⟩

/-- **A triangular collapse preserves exactness.** No finiteness is assumed. -/
theorem exactOn_iff : ExactOn d Y ↔ ExactOn d Y' :=
  ⟨P.exactOn'_of_exactOn, P.exactOn_of_exactOn'⟩

end TriCollapse

/-! ### Removing a family of pairs -/

/-- `Y` with the cells `Bs` (degree `n`) and `As` (degree `n + 1`) removed. -/
def rem (Y : ∀ n, Set (A n)) (n : ℕ) (Bs : Set (A n)) (As : Set (A (n + 1))) (k : ℕ) :
    Set (A k) :=
  if h : k = n then h ▸ (Y n \ Bs) else if h' : k = n + 1 then h' ▸ (Y (n + 1) \ As) else Y k

variable {Y : ∀ n, Set (A n)} {n : ℕ} {Bs : Set (A n)} {As : Set (A (n + 1))}

@[simp] lemma rem_n : rem Y n Bs As n = Y n \ Bs := by simp [rem]
@[simp] lemma rem_n1 : rem Y n Bs As (n + 1) = Y (n + 1) \ As := by simp [rem]
lemma rem_ne {k : ℕ} (h0 : k ≠ n) (h1 : k ≠ n + 1) : rem Y n Bs As k = Y k := by
  simp [rem, h0, h1]

/-- A triangular collapse removing the pairs `(a i, b i)` from `Y`, ordered by a height
`ht : ι → ℕ` (`b i` occurs in the boundary of `a j ≠ a i` only for `ht i < ht j`). -/
noncomputable def TriCollapse.ofRemHt (ι : Type*) (a : ι → A (n + 1)) (b : ι → A n)
    (ht : ι → ℕ) (a_inj : Function.Injective a) (b_inj : Function.Injective b)
    (dd : ∀ k x, d k (d (k + 1) x) = 0)
    (a_mem : ∀ i, a i ∈ Y (n + 1)) (b_mem : ∀ i, b i ∈ Y n)
    (ε_sq : ∀ i, d n (single (a i) 1) (b i) * d n (single (a i) 1) (b i) = 1)
    (closed : ∀ c ∈ Y (n + 1), d n (single c 1) ∈ supported ℤ ℤ (Y n))
    (coeff_other : ∀ c ∈ Y (n + 1), ∀ i, c ≠ a i → d n (single c 1) (b i) ≠ 0 →
      ∃ j, c = a j ∧ ht i < ht j) :
    TriCollapse d n Y (rem Y n (Set.range b) (Set.range a)) where
  ι := ι
  a := a
  b := b
  ε i := d n (single (a i) 1) (b i)
  ht := ht
  a_inj := a_inj
  b_inj := b_inj
  ε_sq := ε_sq
  dd := dd
  eq_ne k h0 h1 := (rem_ne h0 h1).symm
  eq_n := by
    rw [rem_n, Set.sdiff_union_self, Set.union_eq_left.mpr]
    rintro _ ⟨i, rfl⟩; exact b_mem i
  eq_n1 := by
    rw [rem_n1, Set.sdiff_union_self, Set.union_eq_left.mpr]
    rintro _ ⟨i, rfl⟩; exact a_mem i
  b_not i := by rw [rem_n]; exact fun h => h.2 ⟨i, rfl⟩
  a_not i := by rw [rem_n1]; exact fun h => h.2 ⟨i, rfl⟩
  closed := closed
  coeff_self _ := rfl
  coeff_other := coeff_other

/-- A triangular collapse removing the pairs `(a i, b i)` from `Y`, ordered by a bounded rank
(`b i` occurs in the boundary of `a j ≠ a i` only for `rank j < rank i`); the height is
`R - rank`. -/
noncomputable def TriCollapse.ofRem (ι : Type*) (a : ι → A (n + 1)) (b : ι → A n) (rank : ι → ℕ) (R : ℕ)
    (rank_lt : ∀ i, rank i < R) (a_inj : Function.Injective a) (b_inj : Function.Injective b)
    (dd : ∀ k x, d k (d (k + 1) x) = 0)
    (a_mem : ∀ i, a i ∈ Y (n + 1)) (b_mem : ∀ i, b i ∈ Y n)
    (ε_sq : ∀ i, d n (single (a i) 1) (b i) * d n (single (a i) 1) (b i) = 1)
    (closed : ∀ c ∈ Y (n + 1), d n (single c 1) ∈ supported ℤ ℤ (Y n))
    (coeff_other : ∀ c ∈ Y (n + 1), ∀ i, c ≠ a i → d n (single c 1) (b i) ≠ 0 →
      ∃ j, c = a j ∧ rank j < rank i) :
    TriCollapse d n Y (rem Y n (Set.range b) (Set.range a)) :=
  TriCollapse.ofRemHt d ι a b (fun i => R - rank i) a_inj b_inj dd a_mem b_mem ε_sq closed
    fun c hc i hci hne => by
      obtain ⟨j, hj, hlt⟩ := coeff_other c hc i hci hne
      exact ⟨j, hj, by have := rank_lt i; omega⟩

end CDCompact.Comb.Realization
