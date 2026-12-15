/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.Homology
import CDCompact.Shared.AlgebraicTopology.Smith.GModule
import CDCompact.Shared.AlgebraicTopology.Smith.PermComplexBasic

/-!
# Relative chain-level `G`-complexes

For a `G`-invariant subcomplex `A` of `C` (a family of cells closed under `d`), the relative
complex `C.rel A` has the cells off `A`, with the projected differential. When `A` is exact, the
projection `C → C.rel A` induces `H(C) ≅ H(C, A)` as `ℤ[G]`-modules (`relHomEquiv`). This is the
first step of the proof of [OS02, Prop. 1.7]: `H_*(X, X') ≅ H̃_*(X)` for an acyclic `X'`.

* `homCEquivOf` (in `Shared/Algebra/ChainComplex/Homology.lean`): a `ℤ[G]`-linear chain map that
  is surjective and injective on homology in degree `m + 1` (elementwise) induces `HomC ≃ₗ HomC`.
-/

open Finsupp MulAction

open CDCompact.ChainComplex

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G] (C : PermComplex.{0} G ℤ) (A : ∀ n, Set (C.S n))

/-- A `G`-invariant subcomplex. -/
structure IsGSub : Prop where
  inv : ∀ n (g : G) (s : C.S n), s ∈ A n → g • s ∈ A n
  closed : ∀ n (s : C.S (n + 1)), s ∈ A (n + 1) → C.d n (single s 1) ∈ supported ℤ ℤ (A n)

/-- The cells off `A`. -/
abbrev RelS (n : ℕ) := {s : C.S n // s ∉ A n}

variable {C A}

lemma smul_notMem (hA : C.IsGSub A) {n : ℕ} (g : G) {s : C.S n} (hs : s ∉ A n) :
    g • s ∉ A n := fun h => hs (by simpa using hA.inv n g⁻¹ _ h)

/-- `G` acts on the cells off `A`. -/
@[reducible] def relAct (hA : C.IsGSub A) (n : ℕ) : MulAction G (C.RelS A n) where
  smul g s := ⟨g • s.1, smul_notMem hA g s.2⟩
  one_smul s := Subtype.ext (one_smul G s.1)
  mul_smul g h s := Subtype.ext (mul_smul g h s.1)

variable (C A)

/-- Projection onto the cells off `A`. -/
noncomputable def proj (n : ℕ) : (C.S n →₀ ℤ) →ₗ[ℤ] (C.RelS A n →₀ ℤ) :=
  Finsupp.lcomapDomain Subtype.val Subtype.val_injective

/-- Inclusion of chains off `A`. -/
noncomputable def incl (n : ℕ) : (C.RelS A n →₀ ℤ) →ₗ[ℤ] (C.S n →₀ ℤ) :=
  Finsupp.lmapDomain ℤ ℤ Subtype.val

variable {C A}

lemma proj_apply (n : ℕ) (y : C.S n →₀ ℤ) (s : C.RelS A n) : C.proj A n y s = y s.1 := rfl

lemma proj_incl (n : ℕ) (x : C.RelS A n →₀ ℤ) : C.proj A n (C.incl A n x) = x := by
  ext s
  rw [proj_apply, incl, lmapDomain_apply, mapDomain_apply_of_injective Subtype.val_injective]

lemma proj_eq_zero_iff (n : ℕ) (y : C.S n →₀ ℤ) :
    C.proj A n y = 0 ↔ y ∈ supported ℤ ℤ (A n) := by
  rw [mem_supported']
  constructor
  · intro h s hs
    by_contra hy
    exact hy (by simpa [proj_apply] using congrArg (fun f => f ⟨s, hs⟩) h)
  · intro h
    ext s
    rw [proj_apply, h s.1 s.2, Finsupp.coe_zero, Pi.zero_apply]

lemma sub_incl_proj_mem (n : ℕ) (y : C.S n →₀ ℤ) :
    y - C.incl A n (C.proj A n y) ∈ supported ℤ ℤ (A n) := by
  rw [← proj_eq_zero_iff, map_sub, proj_incl, sub_self]

lemma d_mem_of_mem (hA : C.IsGSub A) {n : ℕ} {a : C.S (n + 1) →₀ ℤ}
    (ha : a ∈ supported ℤ ℤ (A (n + 1))) : C.d n a ∈ supported ℤ ℤ (A n) := by
  exact map_mem_of_supported _ _ (fun s hs => hA.closed n s hs) a ha
variable (C A) in
/-- The relative differential. -/
noncomputable def relD (n : ℕ) : (C.RelS A (n + 1) →₀ ℤ) →ₗ[ℤ] (C.RelS A n →₀ ℤ) :=
  C.proj A n ∘ₗ C.d n ∘ₗ C.incl A (n + 1)

lemma relD_apply (n : ℕ) (x : C.RelS A (n + 1) →₀ ℤ) :
    C.relD A n x = C.proj A n (C.d n (C.incl A (n + 1) x)) := rfl

/-- The projection is a chain map. -/
lemma relD_proj (hA : C.IsGSub A) (n : ℕ) (y : C.S (n + 1) →₀ ℤ) :
    C.relD A n (C.proj A (n + 1) y) = C.proj A n (C.d n y) := by
  have h := (proj_eq_zero_iff (A := A) n (C.d n (y - C.incl A (n + 1) (C.proj A (n + 1) y)))).mpr
    (d_mem_of_mem hA (sub_incl_proj_mem _ y))
  rw [map_sub, map_sub, sub_eq_zero] at h
  rw [relD_apply]
  exact h.symm

lemma act_proj (hA : C.IsGSub A) (n : ℕ) (g : G) (y : C.S n →₀ ℤ) :
    letI := relAct hA n
    act ℤ g (C.proj A n y) = C.proj A n (act ℤ g y) := by
  letI := relAct hA n
  ext s
  rw [act_apply, proj_apply, proj_apply, act_apply]
  rfl

lemma act_incl (hA : C.IsGSub A) (n : ℕ) (g : G) (x : C.RelS A n →₀ ℤ) :
    letI := relAct hA n
    act ℤ g (C.incl A n x) = C.incl A n (act ℤ g x) := by
  letI := relAct hA n
  simp only [act, incl, lmapDomain_apply, ← mapDomain_comp]
  rfl

/-- **The relative complex.** -/
noncomputable def rel (hA : C.IsGSub A) : PermComplex.{0} G ℤ where
  S := C.RelS A
  mulAction n := relAct hA n
  d := C.relD A
  dd n x := by
    rw [show C.relD A (n + 1) x = C.proj A (n + 1) (C.d (n + 1) (C.incl A (n + 2) x)) from rfl,
      relD_proj hA, C.dd, map_zero]
  equivariant n g x := by
    letI := relAct hA n
    letI := relAct hA (n + 1)
    rw [relD_apply, relD_apply, ← act_incl hA, C.equivariant, act_proj hA]
  stab n g s hs := by
    letI := relAct hA n
    letI := relAct hA (n + 1)
    have hg : g • s.1 = s.1 := congrArg Subtype.val hs
    have h1 := C.stab n g s.1 hg
    rw [relD_apply, incl, lmapDomain_apply, mapDomain_single, mem_supported]
    intro t ht
    have : t.1 ∈ (C.d n (single s.1 1)).support := by
      rw [Finset.mem_coe, Finsupp.mem_support_iff] at ht
      rw [Finsupp.mem_support_iff]
      rwa [proj_apply] at ht
    exact Subtype.ext ((mem_supported ℤ _).mp h1 this)

/-- **`H(C) ≅ H(C, A)`** in degree `k + 2` (shifted indexing), when `A` is exact in degrees `k`
and `k + 1`. -/
noncomputable def relHomEquiv [Finite G] (hA : C.IsGSub A) (k : ℕ)
    (hk : ExactAt C.d (fun n => supported ℤ ℤ (A n)) k)
    (hk1 : ExactAt C.d (fun n => supported ℤ ℤ (A n)) (k + 1)) :
    ChainComplex.HomC C.dG (k + 2) ≃ₗ[MonoidAlgebra ℤ G] ChainComplex.HomC (C.rel hA).dG (k + 2) :=
  ChainComplex.homCEquivOf (dC := C.dG) (dD := (C.rel hA).dG) (k + 1)
    (liftG (C.proj A (k + 2)) (fun g y => (act_proj hA _ g y).symm))
    (liftG (C.proj A (k + 1)) (fun g y => (act_proj hA _ g y).symm))
    (liftG (C.proj A (k + 3)) (fun g y => (act_proj hA _ g y).symm))
    (fun x => relD_proj hA (k + 1) x)
    (fun x => relD_proj hA (k + 2) x)
    (fun z hz => by
      let z0 : C.RelS A (k + 2) →₀ ℤ := z
      have hz' : C.relD A (k + 1) z0 = 0 := hz
      have hdx : C.d (k + 1) (C.incl A (k + 2) z0) ∈ supported ℤ ℤ (A (k + 1)) := by
        rw [← proj_eq_zero_iff]; exact hz'
      obtain ⟨a, ha, had⟩ := hk _ hdx (C.dd k _)
      let x0 : C.S (k + 2) →₀ ℤ := C.incl A (k + 2) z0 - a
      refine ⟨x0, ?_, 0, ?_⟩
      · show C.d (k + 1) x0 = 0
        rw [map_sub, had, sub_self]
      · show z0 - C.proj A (k + 2) x0 = C.relD A (k + 2) 0
        rw [map_zero, map_sub, proj_incl, (proj_eq_zero_iff _ a).mpr ha, sub_zero, sub_self])
    (fun x hx w hw => by
      let x0 : C.S (k + 2) →₀ ℤ := x
      let w0 : C.RelS A (k + 3) →₀ ℤ := w
      have hx' : C.d (k + 1) x0 = 0 := hx
      have hw' : C.proj A (k + 2) x0 = C.relD A (k + 2) w0 := hw
      have hmem : x0 - C.d (k + 2) (C.incl A (k + 3) w0) ∈ supported ℤ ℤ (A (k + 2)) := by
        rw [← proj_eq_zero_iff, map_sub, ← relD_proj hA, proj_incl, hw', sub_self]
      have hcyc : C.d (k + 1) (x0 - C.d (k + 2) (C.incl A (k + 3) w0)) = 0 := by
        rw [map_sub, hx', C.dd, sub_zero]
      obtain ⟨a, ha, had⟩ := hk1 _ hmem hcyc
      let v0 : C.S (k + 3) →₀ ℤ := C.incl A (k + 3) w0 + a
      exact ⟨v0, by
        show x0 = C.d (k + 2) v0
        rw [map_add, had]; abel⟩)

end CDCompact.Smith.PermComplex
