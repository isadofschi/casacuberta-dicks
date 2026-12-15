/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Abstract
import CDCompact.Shared.AlgebraicTopology.Smith.Permutation

/-!
# Acyclic carriers

A *carrier* from a based complex `(S, ∂_S)`, restricted to a subcomplex of cells `A`, to a based
complex `(T, ∂_T)` assigns to each cell `σ ∈ A` a subcomplex `Φ σ` of `T` that is acyclic
(`ExactAt` in every degree, augmentation included) and monotone along boundaries. The classical
acyclic-carrier theorem has two halves here:

* `exists_carriedMap`: any carried map in degree `1` (the augmentation point) extends to a
  carried chain map. Each `σ` is filled inductively inside `Φ σ`.
* `exists_homotopy`: two carried chain maps that agree in degree `1` are chain homotopic,
  through a carried homotopy.

`exactAt_transfer` turns a chain homotopy `g ∘ f ≃ id` into a transfer of exactness; this is
how the nerve lemma ([OS02, Lemma 0.1]) is proved here. All statements are elementwise in the
`ExactAt` style of `CDCompact.Smith.Abstract`.
-/

open Finsupp CDCompact.Smith

namespace CDCompact.Nerve

universe u v

/-- A carrier from `(S, ∂_S)` restricted to `A`, to `(T, ∂_T)`. -/
structure Carrier (S : ℕ → Type u) (T : ℕ → Type v) where
  dS : ∀ n, (S (n + 1) →₀ ℤ) →ₗ[ℤ] (S n →₀ ℤ)
  dT : ∀ n, (T (n + 1) →₀ ℤ) →ₗ[ℤ] (T n →₀ ℤ)
  A : ∀ n, Set (S n)
  Φ : ∀ n, S n → ∀ m, Submodule ℤ (T m →₀ ℤ)
  dS_dS : ∀ n x, dS n (dS (n + 1) x) = 0
  A_closed : ∀ n (σ : S (n + 1)), σ ∈ A (n + 1) → dS n (single σ 1) ∈ supported ℤ ℤ (A n)
  exact : ∀ n σ, σ ∈ A (n + 2) → ∀ m, ExactAt dT (Φ (n + 2) σ) m
  mono : ∀ n (σ : S (n + 1)), σ ∈ A (n + 1) → ∀ τ ∈ (dS n (single σ 1)).support,
    ∀ m, m ≤ n + 1 → Φ n τ m ≤ Φ (n + 1) σ m

namespace Carrier

variable {S : ℕ → Type u} {T : ℕ → Type v} (K : Carrier S T)

/-- Chains supported on `A`. -/
abbrev sup (n : ℕ) : Submodule ℤ (S n →₀ ℤ) := supported ℤ ℤ (K.A n)

lemma dS_mem {n : ℕ} {x : S (n + 1) →₀ ℤ} (hx : x ∈ K.sup (n + 1)) : K.dS n x ∈ K.sup n :=
  map_mem_of_supported _ _ (fun σ hσ => K.A_closed n σ hσ) x hx

/-- `f` sends each cell `σ ∈ A` into `Φ σ`. -/
def Carries {j m : ℕ} (f : (S j →₀ ℤ) →ₗ[ℤ] (T m →₀ ℤ)) : Prop :=
  ∀ σ ∈ K.A j, f (single σ 1) ∈ K.Φ j σ m

variable {K}

lemma carries_d {n m : ℕ} {f : (S n →₀ ℤ) →ₗ[ℤ] (T m →₀ ℤ)} (hf : K.Carries f)
    (hm : m ≤ n + 1) (σ : S (n + 1)) (hσ : σ ∈ K.A (n + 1)) : f (K.dS n (single σ 1)) ∈ K.Φ (n + 1) σ m := by
  have hx : K.dS n (single σ 1) ∈ K.sup n := K.A_closed n σ hσ
  have e : f (K.dS n (single σ 1)) =
      (K.dS n (single σ 1)).sum (fun τ c => c • f (single τ 1)) := by
    conv_lhs => rw [← Finsupp.sum_single (K.dS n (single σ 1))]
    rw [map_finsuppSum]
    exact Finsupp.sum_congr fun τ _ => by rw [← smul_single_one, map_zsmul]
  rw [e]
  refine Submodule.sum_mem _ fun τ hτ => Submodule.smul_mem _ _ ?_
  exact K.mono n σ hσ τ hτ m hm (hf τ ((mem_supported ℤ _).mp hx hτ))

variable (K)

/-- **Filling inside the carriers.** -/
theorem exists_fill {j m : ℕ} (z : (S (j + 2) →₀ ℤ) →ₗ[ℤ] (T (m + 1) →₀ ℤ))
    (hz : ∀ σ ∈ K.A (j + 2),
      z (single σ 1) ∈ K.Φ (j + 2) σ (m + 1) ∧ K.dT m (z (single σ 1)) = 0) :
    ∃ F : (S (j + 2) →₀ ℤ) →ₗ[ℤ] (T (m + 2) →₀ ℤ),
      K.Carries F ∧ ∀ x ∈ K.sup (j + 2), K.dT (m + 1) (F x) = z x := by
  classical
  have hex : ∀ σ, σ ∈ K.A (j + 2) →
      ∃ w ∈ K.Φ (j + 2) σ (m + 2), K.dT (m + 1) w = z (single σ 1) :=
    fun σ hσ => K.exact j σ hσ m _ (hz σ hσ).1 (hz σ hσ).2
  choose! W hW hdW using hex
  let F : (S (j + 2) →₀ ℤ) →ₗ[ℤ] (T (m + 2) →₀ ℤ) :=
    linearCombination ℤ (fun σ => if σ ∈ K.A (j + 2) then W σ else 0)
  refine ⟨F, fun σ hσ => ?_, fun x hx => ?_⟩
  · simp only [F, linearCombination_single, one_smul, hσ, ↓reduceIte]
    exact hW σ hσ
  · have h := map_mem_of_supported (K.dT (m + 1) ∘ₗ F - z) ⊥ (fun σ hσ => by
      rw [Submodule.mem_bot]
      simp only [LinearMap.sub_apply, LinearMap.comp_apply, F, linearCombination_single,
        one_smul, hσ, ↓reduceIte, hdW σ hσ, sub_self]) x hx
    rw [Submodule.mem_bot, LinearMap.sub_apply, sub_eq_zero] at h
    exact h

/-- A chain map on `A`, carried by `Φ`. -/
structure CarriedMap where
  f : ∀ n, (S n →₀ ℤ) →ₗ[ℤ] (T n →₀ ℤ)
  carries : ∀ n, K.Carries (f n)
  chain : ∀ n, ∀ x ∈ K.sup (n + 1), K.dT n (f (n + 1) x) = f n (K.dS n x)

section Map


/-- The inductive data: a carried map in degree `n + 1` whose composite with `∂` is a cycle. -/
def MapInv (n : ℕ) (f : (S (n + 1) →₀ ℤ) →ₗ[ℤ] (T (n + 1) →₀ ℤ)) : Prop :=
  K.Carries f ∧ ∀ x ∈ K.sup (n + 2), K.dT n (f (K.dS (n + 1) x)) = 0

lemma exists_map_step (n : ℕ) (f : (S (n + 1) →₀ ℤ) →ₗ[ℤ] (T (n + 1) →₀ ℤ))
    (hf : K.MapInv n f) :
    ∃ F : (S (n + 2) →₀ ℤ) →ₗ[ℤ] (T (n + 2) →₀ ℤ), K.MapInv (n + 1) F ∧
      ∀ x ∈ K.sup (n + 2), K.dT (n + 1) (F x) = f (K.dS (n + 1) x) := by
  obtain ⟨F, hF, hdF⟩ := K.exists_fill (f ∘ₗ K.dS (n + 1)) (fun σ hσ =>
    ⟨carries_d hf.1 (Nat.le_succ _) σ hσ, hf.2 _ (single_mem_supported ℤ 1 hσ)⟩)
  refine ⟨F, ⟨hF, fun x hx => ?_⟩, fun x hx => hdF x hx⟩
  rw [hdF _ (K.dS_mem hx), LinearMap.comp_apply, K.dS_dS, map_zero]

lemma mapInv_zero (hT0 : IsEmpty (T 0)) (f1 : (S 1 →₀ ℤ) →ₗ[ℤ] (T 1 →₀ ℤ))
    (hf1 : K.Carries f1) : K.MapInv 0 f1 :=
  ⟨hf1, fun _ _ => by ext t; exact hT0.elim t⟩

/-- The inductively constructed carried maps. -/
noncomputable def mapSeq (hT0 : IsEmpty (T 0)) (f1 : (S 1 →₀ ℤ) →ₗ[ℤ] (T 1 →₀ ℤ))
    (hf1 : K.Carries f1) : ∀ n, {f : (S (n + 1) →₀ ℤ) →ₗ[ℤ] (T (n + 1) →₀ ℤ) // K.MapInv n f}
  | 0 => ⟨f1, K.mapInv_zero hT0 f1 hf1⟩
  | n + 1 => ⟨Classical.choose (K.exists_map_step n _ (mapSeq hT0 f1 hf1 n).2),
      (Classical.choose_spec (K.exists_map_step n _ (mapSeq hT0 f1 hf1 n).2)).1⟩

lemma mapSeq_succ (hT0 : IsEmpty (T 0)) (f1 : (S 1 →₀ ℤ) →ₗ[ℤ] (T 1 →₀ ℤ))
    (hf1 : K.Carries f1) (n : ℕ) (x : S (n + 2) →₀ ℤ) (hx : x ∈ K.sup (n + 2)) :
    K.dT (n + 1) ((K.mapSeq hT0 f1 hf1 (n + 1)).1 x) =
      (K.mapSeq hT0 f1 hf1 n).1 (K.dS (n + 1) x) :=
  (Classical.choose_spec (K.exists_map_step n _ (K.mapSeq hT0 f1 hf1 n).2)).2 x hx

/-- **Carried chain maps exist.** -/
theorem exists_carriedMap (hT0 : IsEmpty (T 0)) (f1 : (S 1 →₀ ℤ) →ₗ[ℤ] (T 1 →₀ ℤ))
    (hf1 : K.Carries f1) : ∃ F : K.CarriedMap, F.f 1 = f1 := by
  refine ⟨⟨fun n => match n with
      | 0 => 0
      | n + 1 => (K.mapSeq hT0 f1 hf1 n).1,
    fun n => ?_, fun n => ?_⟩, rfl⟩
  · match n with
    | 0 => exact fun σ _ => by simp
    | n + 1 => exact (K.mapSeq hT0 f1 hf1 n).2.1
  · match n with
    | 0 => exact fun x _ => by ext t; exact hT0.elim t
    | n + 1 => exact K.mapSeq_succ hT0 f1 hf1 n

end Map

section Homotopy

variable {K} (F G : K.CarriedMap)

/-- The inductive data for the homotopy. -/
def HtpInv (n : ℕ) (k : (S (n + 1) →₀ ℤ) →ₗ[ℤ] (T (n + 2) →₀ ℤ)) : Prop :=
  K.Carries k ∧ ∀ x ∈ K.sup (n + 2),
    K.dT (n + 1) (k (K.dS (n + 1) x)) = (F.f (n + 1) - G.f (n + 1)) (K.dS (n + 1) x)

lemma exists_htp_step (n : ℕ) (k : (S (n + 1) →₀ ℤ) →ₗ[ℤ] (T (n + 2) →₀ ℤ))
    (hk : HtpInv F G n k) :
    ∃ k' : (S (n + 2) →₀ ℤ) →ₗ[ℤ] (T (n + 3) →₀ ℤ), HtpInv F G (n + 1) k' ∧
      ∀ x ∈ K.sup (n + 2), K.dT (n + 2) (k' x) =
        (F.f (n + 2) - G.f (n + 2)) x - k (K.dS (n + 1) x) := by
  obtain ⟨k', hk', hdk'⟩ := K.exists_fill
    ((F.f (n + 2) - G.f (n + 2)) - k ∘ₗ K.dS (n + 1)) (fun σ hσ => by
      refine ⟨?_, ?_⟩
      · simp only [LinearMap.sub_apply, LinearMap.comp_apply]
        exact sub_mem (sub_mem (F.carries _ σ hσ) (G.carries _ σ hσ)) (carries_d hk.1 le_rfl σ hσ)
      · have hs : single σ (1 : ℤ) ∈ K.sup (n + 2) := single_mem_supported ℤ 1 hσ
        simp only [LinearMap.sub_apply, LinearMap.comp_apply, map_sub,
          F.chain _ _ hs, G.chain _ _ hs, hk.2 _ hs, sub_self])
  refine ⟨k', ⟨hk', fun x hx => ?_⟩, fun x hx => ?_⟩
  · rw [hdk' _ (K.dS_mem hx)]
    simp only [LinearMap.sub_apply, LinearMap.comp_apply, K.dS_dS, map_zero, sub_zero]
  · rw [hdk' x hx]
    simp only [LinearMap.sub_apply, LinearMap.comp_apply]

lemma htpInv_zero (h1 : ∀ x ∈ K.sup 1, F.f 1 x = G.f 1 x) : HtpInv F G 0 0 := by
  refine ⟨fun σ _ => by simp, fun x hx => ?_⟩
  simp only [LinearMap.zero_apply, map_zero, LinearMap.sub_apply]
  rw [h1 _ (K.dS_mem hx), sub_self]

/-- The inductively constructed homotopy. -/
noncomputable def htpSeq (h1 : ∀ x ∈ K.sup 1, F.f 1 x = G.f 1 x) : ∀ n, {k : (S (n + 1) →₀ ℤ) →ₗ[ℤ] (T (n + 2) →₀ ℤ) // HtpInv F G n k}
  | 0 => ⟨0, htpInv_zero F G h1⟩
  | n + 1 => ⟨Classical.choose (exists_htp_step F G n _ (htpSeq h1 n).2),
      (Classical.choose_spec (exists_htp_step F G n _ (htpSeq h1 n).2)).1⟩

/-- **Carried chain maps agreeing in degree `1` are chain homotopic.** -/
theorem exists_homotopy (h1 : ∀ x ∈ K.sup 1, F.f 1 x = G.f 1 x) :
    ∃ h : ∀ n, (S n →₀ ℤ) →ₗ[ℤ] (T (n + 1) →₀ ℤ), (∀ n, K.Carries (h n)) ∧
      ∀ n, ∀ x ∈ K.sup (n + 1),
        K.dT (n + 1) (h (n + 1) x) + h n (K.dS n x) = F.f (n + 1) x - G.f (n + 1) x := by
  refine ⟨fun n => match n with
      | 0 => 0
      | n + 1 => (htpSeq F G h1 n).1, fun n => ?_, fun n => ?_⟩
  · match n with
    | 0 => exact fun σ _ => by simp
    | n + 1 => exact (htpSeq F G h1 n).2.1
  · match n with
    | 0 =>
      intro x hx
      change K.dT 1 ((0 : (S 1 →₀ ℤ) →ₗ[ℤ] (T 2 →₀ ℤ)) x) + (0 : (S 0 →₀ ℤ) →ₗ[ℤ] _) _ = _
      rw [h1 x hx]
      simp
    | n + 1 =>
      intro x hx
      have := (Classical.choose_spec (exists_htp_step F G n _ (htpSeq F G h1 n).2)).2 x hx
      change K.dT (n + 2) ((htpSeq F G h1 (n + 1)).1 x) + (htpSeq F G h1 n).1 (K.dS (n + 1) x) = _
      rw [show (htpSeq F G h1 (n + 1)).1 =
        Classical.choose (exists_htp_step F G n _ (htpSeq F G h1 n).2) from rfl, this]
      simp only [LinearMap.sub_apply]
      abel

end Homotopy

end Carrier

/-- **Transfer of exactness along a homotopy retraction.** If `g ∘ f ≃ id` on `T` and `S` is
exact at `m`, then `T` is exact at `m`. -/
theorem exactAt_transfer {S : ℕ → Type u} {T : ℕ → Type v}
    {dS : ∀ n, (S (n + 1) →₀ ℤ) →ₗ[ℤ] (S n →₀ ℤ)} {dT : ∀ n, (T (n + 1) →₀ ℤ) →ₗ[ℤ] (T n →₀ ℤ)}
    {PS : ∀ n, Submodule ℤ (S n →₀ ℤ)} {PT : ∀ n, Submodule ℤ (T n →₀ ℤ)} (m : ℕ)
    (f : ∀ n, (T n →₀ ℤ) →ₗ[ℤ] (S n →₀ ℤ)) (g : ∀ n, (S n →₀ ℤ) →ₗ[ℤ] (T n →₀ ℤ))
    (h : ∀ n, (T n →₀ ℤ) →ₗ[ℤ] (T (n + 1) →₀ ℤ)) (hexS : ExactAt dS PS m)
    (hf : ∀ x ∈ PT (m + 1), f (m + 1) x ∈ PS (m + 1))
    (hfc : ∀ x ∈ PT (m + 1), dS m (f (m + 1) x) = f m (dT m x))
    (hg : ∀ w ∈ PS (m + 2), g (m + 2) w ∈ PT (m + 2))
    (hgc : ∀ w ∈ PS (m + 2), dT (m + 1) (g (m + 2) w) = g (m + 1) (dS (m + 1) w))
    (hh : ∀ x ∈ PT (m + 1), h (m + 1) x ∈ PT (m + 2))
    (hhc : ∀ x ∈ PT (m + 1),
      dT (m + 1) (h (m + 1) x) + h m (dT m x) = x - g (m + 1) (f (m + 1) x)) :
    ExactAt dT PT m := by
  intro z hz hdz
  obtain ⟨w, hw, hdw⟩ := hexS (f (m + 1) z) (hf z hz) (by rw [hfc z hz, hdz, map_zero])
  refine ⟨g (m + 2) w + h (m + 1) z, add_mem (hg w hw) (hh z hz), ?_⟩
  have := hhc z hz
  rw [hdz, map_zero, add_zero] at this
  rw [map_add, hgc w hw, hdw, this]
  abel

end CDCompact.Nerve
